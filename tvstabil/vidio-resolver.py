#!/usr/bin/env python3
"""
Resolver Vidio untuk TV Stabil (v3, remux ffmpeg).

Kenapa remux? Stream Vidio adalah HLS fMP4/CMAF (EXT-X-MAP + segmen .mp4,
codec AV1 untuk rendisi atas) yang ditolak Android MediaPlayer
(MEDIA_ERROR_MALFORMED). Server ini:
  1. Mint URL master Vidio segar (guest, tanpa login) — alur streamlink:
     streamSignature dari halaman live + api-key AES + header x-*.
     Token Akamai preview hanya berumur ~5 menit.
  2. Saring master: buang variant AV1, utamakan AVC 720p.
  3. ffmpeg stream-copy (tanpa re-encode) me-remux HLS fMP4 -> TS-HLS
     lokal yang dipahami MediaPlayer.
  4. Supervisor me-restart ffmpeg dengan token segar saat token lama
     habis / ffmpeg mati. Incarnation directory diganti atomik.

Endpoint:
  GET /vidio/<id>.m3u8                -> playlist TS-HLS lokal (live)
  GET /vidio/<id>/<incarnation>/segNNNNN.ts -> segmen TS

ID channel: 204=SCTV 205=Indosiar 782=ANTV 875=MDTV

Jalankan:  python3 vidio-resolver.py   (PORT env, default 18080)
Di playlist TV Stabil cukup entry biasa, contoh:
  http://192.168.1.28:18080/vidio/204.m3u8
"""
import json
import os
import re
import shutil
import ssl
import subprocess
import threading
import time
import urllib.error
import urllib.parse
import urllib.request
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

for _k in list(os.environ):
    if "proxy" in _k.lower():
        del os.environ[_k]

CTX = ssl._create_unverified_context()
UA = ("Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 "
      "(KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36")
AES_KEY = b"dPr0QImQ7bc5o9LMntNba2DOsSbZcjUh"
AES_IV = b"C8RWsrtFsoeyCyPt"
OUT_ROOT = "/tmp/opencode/vidio-out"
IDLE_STOP_SEC = 180

lock = threading.Lock()
sessions = {}  # sid(str) -> dict


def fetch(url, data=None, headers=None, timeout=25):
    req = urllib.request.Request(url, data=data,
                                   headers={"User-Agent": UA, **(headers or {})})
    return urllib.request.urlopen(req, timeout=timeout, context=CTX)


def mint_master(streamid):
    """Ambil (master_url, master_text) segar dari API Vidio."""
    html = fetch(f"https://www.vidio.com/live/{streamid}-x").read().decode("utf-8", "ignore")
    m = re.search(r'streamSignature\\":\{\\"clientId\\":\\"([^"]+)\\",\\"signature\\":\\"([^"]+)\\"\}', html)
    if not m:
        m = re.search(r'"clientId":"([^"]+)","signature":"([0-9a-f]{64})"', html)
    if not m:
        raise RuntimeError("streamSignature tidak ditemukan di halaman live")
    client, sig = m.group(1), m.group(2)
    api_key = json.loads(fetch("https://api.vidio.com/auth", data=b"").read())["api_key"]
    enc = subprocess.run(
        ["openssl", "enc", "-aes-256-cbc", "-K", AES_KEY.hex(), "-iv", AES_IV.hex(),
         "-base64", "-A"],
        input=api_key.encode(), capture_output=True, check=True).stdout.decode().strip()
    d = json.loads(fetch(
        f"https://api.vidio.com/livestreamings/{streamid}/stream?initialize=true",
        headers={"Origin": "https://www.vidio.com", "Referer": "https://www.vidio.com/",
                 "x-api-key": enc, "x-api-platform": "web-desktop", "x-client": client,
                 "x-secure-level": "2", "x-signature": sig}).read())
    master_url = d["data"]["attributes"]["hls"]
    text = fetch(master_url).read().decode("utf-8", "ignore")
    return master_url, text


def filtered_master(master_url, text):
    """Buang variant AV1, jadikan URI absolut, urutkan AVC 720p paling depan."""
    lines = text.splitlines()
    blocks = []  # (sortprio, [streaminf..., uri])
    pending = []
    kept = []
    for ln in lines:
        if ln.startswith("#EXT-X-STREAM-INF"):
            pending = [ln]
        elif ln.strip() and not ln.startswith("#"):
            if pending:
                inf = pending[0]
                if "av01" not in inf:
                    prio = 0
                    if "1280x720" in inf:
                        prio = -2
                    elif "853x480" in inf or "854x480" in inf:
                        prio = -1
                    elif "1920x1080" in inf:
                        prio = 1
                    abs_uri = urllib.parse.urljoin(master_url, ln.strip())
                    kept.append((prio, pending[0], abs_uri))
                pending = []
            else:
                kept.append((0, None, urllib.parse.urljoin(master_url, ln.strip())))
        elif pending and ln.startswith("#"):
            pending = []
    # baris non-variant (header + EXT-X-MEDIA audio absolut)
    out = ["#EXTM3U", "#EXT-X-VERSION:3"]
    for ln in lines:
        if ln.startswith("#EXT-X-MEDIA:"):
            mm = re.search(r'URI="([^"]+)"', ln)
            if mm:
                abs_uri = urllib.parse.urljoin(master_url, mm.group(1))
                ln = ln[:mm.start(1)] + abs_uri + ln[mm.end(1):]
            out.append(ln)
    kept.sort(key=lambda x: x[0])
    for _, inf, uri in kept:
        if inf:
            out.append(inf)
        out.append(uri)
    return "\n".join(out) + "\n"


def spawn_ffmpeg(sess):
    sid = sess["sid"]
    master_url, text = mint_master(sid)
    filt = filtered_master(master_url, text)
    sess["incarnation"] += 1
    inc = sess["incarnation"]
    incdir = os.path.join(OUT_ROOT, sid, str(inc))
    os.makedirs(incdir, exist_ok=True)
    input_path = os.path.join(incdir, "input.m3u8")
    with open(input_path, "w") as f:
        f.write(filt)
    sess["filtered_text"] = filt
    index_path = os.path.join(incdir, "index.m3u8")
    seg_pattern = os.path.join(incdir, "seg%05d.ts")
    port = os.environ.get("PORT", "18080")
    cmd = ["ffmpeg", "-nostdin", "-hide_banner", "-loglevel", "warning", "-y",
           "-protocol_whitelist", "file,http,https,tcp,tls,dp,crypto,data",
           "-allowed_extensions", "ALL",
           "-user_agent", UA,
           "-re", "-i", f"http://127.0.0.1:{port}/internal/{sid}.m3u8",
           "-map", "0:v:0", "-map", "0:a:0?",
           "-c", "copy",
           "-f", "hls", "-hls_time", "6", "-hls_list_size", "12",
           "-hls_playlist_type", "event",
           "-hls_flags", "delete_segments+omit_endlist",
           "-hls_segment_filename", seg_pattern,
           index_path]
    print(f"[ffmpeg] start sid={sid} inc={inc} master={master_url[:80]}...", flush=True)
    proc = subprocess.Popen(cmd, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    sess["proc"] = proc
    sess["incdir"] = incdir
    sess["ready_dir"] = None  # diisi setelah index punya segmen
    # bersihkan incarnation lama (sisakan incarnation sebelumnya untuk request in-flight)
    base = os.path.join(OUT_ROOT, sid)
    try:
        for name in os.listdir(base):
            if name.isdigit() and int(name) < inc - 1:
                shutil.rmtree(os.path.join(base, name), ignore_errors=True)
    except FileNotFoundError:
        pass


def ensure_session(sid):
    with lock:
        sess = sessions.get(sid)
        if sess is None:
            sess = {"sid": sid, "proc": None, "incarnation": 0,
                    "incdir": None, "ready_dir": None, "last_access": time.time()}
            sessions[sid] = sess
        sess["last_access"] = time.time()
        alive = sess["proc"] is not None and sess["proc"].poll() is None
        if alive:
            # tandai ready jika index sudah ada segmen
            if sess["ready_dir"] is None and sess["incdir"]:
                idx = os.path.join(sess["incdir"], "index.m3u8")
                if os.path.exists(idx):
                    try:
                        txt = open(idx).read()
                        if ".ts" in txt:
                            sess["ready_dir"] = sess["incdir"]
                    except OSError:
                        pass
            return sess
        spawn_ffmpeg(sess)
        return sess


def idle_reaper():
    while True:
        time.sleep(30)
        with lock:
            now = time.time()
            for sess in sessions.values():
                proc = sess.get("proc")
                if proc and proc.poll() is None and now - sess["last_access"] > IDLE_STOP_SEC:
                    print(f"[ffmpeg] stop idle sid={sess['sid']}", flush=True)
                    proc.terminate()


class Handler(BaseHTTPRequestHandler):
    protocol_version = "HTTP/1.1"

    def log_message(self, fmt, *args):
        print("[%s] %s" % (self.log_date_time_string(), fmt % args), flush=True)

    def _send(self, code, body, ctype):
        self.send_response(code)
        self.send_header("Content-Type", ctype)
        self.send_header("Content-Length", str(len(body)))
        self.send_header("Connection", "close")
        self.end_headers()
        self.wfile.write(body)

    def do_GET(self):
        try:
            self._handle()
        except Exception as e:  # noqa: BLE001
            print("ERR", self.path, type(e).__name__, e, flush=True)
            try:
                self._send(502, f"resolver error: {e}".encode(), "text/plain")
            except Exception:
                pass

    def _handle(self):
        path = urllib.parse.urlparse(self.path).path
        host = self.headers.get("Host", "192.168.1.28:18080")

        m = re.fullmatch(r"/internal/(\d+)\.m3u8", path)
        if m:  # master hasil saring untuk ffmpeg (input HTTP agar UA berlaku)
            with lock:
                sess = sessions.get(m.group(1))
                txt = sess.get("filtered_text") if sess else None
            if not txt:
                self._send(404, b"no filtered master", "text/plain")
                return
            self._send(200, txt.encode(), "application/vnd.apple.mpegurl")
            return

        m = re.fullmatch(r"/vidio/(\d+)\.m3u8", path)
        if m:  # playlist TS-HLS lokal
            sid = m.group(1)
            sess = ensure_session(sid)
            # tunggu index siap (maks ~25 detik)
            deadline = time.time() + 25
            while time.time() < deadline:
                with lock:
                    ready = sess.get("ready_dir")
                    incdir = sess.get("incdir")
                if ready:
                    break
                if incdir:
                    idx = os.path.join(incdir, "index.m3u8")
                    if os.path.exists(idx):
                        try:
                            if ".ts" in open(idx).read():
                                with lock:
                                    sess["ready_dir"] = incdir
                                ready = incdir
                                break
                        except OSError:
                            pass
                # ffmpeg mati di tengah jalan? spawn ulang sekali
                proc = sess.get("proc")
                if proc is not None and proc.poll() is not None:
                    with lock:
                        spawn_ffmpeg(sess)
                time.sleep(0.5)
            with lock:
                ready = sess.get("ready_dir") or sess.get("incdir")
                inc_n = sess["incarnation"]
            if not ready:
                self._send(502, b"index not ready", "text/plain")
                return
            try:
                text = open(os.path.join(ready, "index.m3u8")).read()
            except OSError:
                self._send(404, b"index gone", "text/plain")
                return
            out = []
            for ln in text.splitlines():
                s = ln.strip()
                if s and not s.startswith("#"):
                    out.append(f"http://{host}/vidio/{sid}/{inc_n}/{os.path.basename(s)}")
                else:
                    out.append(ln)
            self._send(200, ("\n".join(out) + "\n").encode(), "application/vnd.apple.mpegurl")
            return

        m = re.fullmatch(r"/vidio/(\d+)/(\d+)/(seg\d+\.ts)", path)
        if m:  # segmen TS dari incarnation tertentu
            sid, inc, name = m.group(1), m.group(2), m.group(3)
            with lock:
                sess = sessions.get(sid)
                if sess:
                    sess["last_access"] = time.time()
            fpath = os.path.join(OUT_ROOT, sid, inc, name)
            try:
                with open(fpath, "rb") as f:
                    body = f.read()
            except OSError:
                self._send(404, b"seg gone", "text/plain")
                return
            self._send(200, body, "video/MP2T")
            return

        self._send(404, b"not found", "text/plain")


def _prewarm(sid):
    try:
        ensure_session(sid)
        print(f"[prewarm] sid={sid} spawned", flush=True)
    except Exception as e:  # noqa: BLE001
        print(f"[prewarm] sid={sid} ERR {e}", flush=True)


if __name__ == "__main__":
    threading.Thread(target=idle_reaper, daemon=True).start()
    for _sid in ("204", "205", "782", "875"):
        threading.Thread(target=_prewarm, args=(_sid,), daemon=True).start()
    port = int(os.environ.get("PORT", "18080"))
    print(f"[vidio-resolver v3 remux] listening on 0.0.0.0:{port}", flush=True)
    ThreadingHTTPServer(("0.0.0.0", port), Handler).serve_forever()
