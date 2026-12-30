#!/usr/bin/env python3
"""
Auto-refresh token poclive (RCTI/MNCTV/GTV/iNews) untuk TV Stabil.

Token poclive dari API RCTI+ berumur ~10 jam; khusus GTV/iNews status
guest-nya limited viewing 660 detik. Script ini tiap 9 menit:
  1. Mint token poclive segar (mint-rctiplus.py) untuk keempat channel.
  2. Splice ke playlist runtime (nasional-live.m3u), sekalian perbarui
     IP host resolver Vidio sesuai serial ADB yang sedang terhubung.
  3. Push playlist ke app via broadcast CONFIG playlist_b64.
  4. Jika channel yang sedang diputar GTV/iNews, putar ulang channel
     yang sama (index sama) agar token barunya dipakai.

Device dicari otomatis dari `adb devices` tiap siklus (toleran ganti IP).
Jalankan:  python3 auto-refresh-poclive.py
"""
import base64
import importlib.util
import os
import re
import subprocess
import time

BASE = "/root/tv/tvstabil"
LIVE_PLAYLIST = os.path.join(BASE, "nasional-live.m3u")
SRC_PLAYLIST = os.path.join(BASE, "nasional-v5.m3u")
INTERVAL = 540  # 9 menit

spec = importlib.util.spec_from_file_location(
    "mintmod", os.path.join(BASE, "mint-rctiplus.py"))
mintmod = importlib.util.module_from_spec(spec)
spec.loader.exec_module(mintmod)


def log(msg):
    print(f"[{time.strftime('%H:%M:%S')}] {msg}", flush=True)


def adb(*args, timeout=30):
    r = subprocess.run(["adb"] + list(args), capture_output=True, text=True,
                       timeout=timeout)
    return (r.stdout + r.stderr).strip()


def discover_serial():
    out = adb("devices", "-l")
    for line in out.splitlines():
        parts = line.split()
        if len(parts) >= 2 and parts[1] == "device" and "X6855" in line:
            return parts[0]
    for line in out.splitlines():
        parts = line.split()
        if len(parts) >= 2 and parts[1] == "device":
            return parts[0]
    return None


def broadcast(serial, extra_key, value):
    adb("-s", serial, "shell",
        f'am broadcast -a id.tvstabil.player.CONFIG --es {extra_key} "{value}"')


def cli(serial, cmd):
    adb("-s", serial, "logcat", "-c")
    broadcast(serial, "cmd", cmd)
    time.sleep(2)
    out = adb("-s", serial, "logcat", "-d", "-s", "TVStabilCLI")
    lines = []
    for ln in out.splitlines():
        if "TVStabilCLI:" in ln:
            lines.append(ln.split("TVStabilCLI:", 1)[-1].strip())
    return lines


def channel_index(playlist_text, name):
    names = [ln.rsplit(",", 1)[-1].strip()
             for ln in playlist_text.splitlines() if ln.startswith("#EXTINF")]
    for i, n in enumerate(names, 1):
        if n.lower() == name.lower():
            return i
    for i, n in enumerate(names, 1):
        if name.lower() in n.lower():
            return i
    return None


def mint_fresh():
    """Kembalikan dict prefix->url poclive segar."""
    apikey, jwt = mintmod.guest_credentials()
    import json as _json
    fresh = {}
    for i in (1, 2, 3, 4):
        d = _json.loads(mintmod.fetch(
            f"https://toutatis.rctiplus.com/video/live/api/v1/live/{i}/url?appierid=",
            {"Authorization": jwt, "apikey": apikey,
             "Referer": "https://www.rctiplus.com/"}).read())
        url = d["data"]["url"]
        fresh[url.split("/")[3].split("-")[0]] = url
    return fresh


def main():
    if not os.path.exists(LIVE_PLAYLIST):
        with open(SRC_PLAYLIST) as f, open(LIVE_PLAYLIST, "w") as g:
            g.write(f.read())
        log(f"playlist runtime dibuat dari {SRC_PLAYLIST}")
    while True:
        try:
            serial = discover_serial()
            if not serial:
                log("device tidak ditemukan, tunggu 60s (connect ADB manual bila perlu)")
                time.sleep(60)
                continue
            if ":" in serial:
                host = serial.rsplit(":", 1)[0]
            else:
                ipout = adb("-s", serial, "shell",
                            "ip -4 addr show wlan0 2>/dev/null")
                mm = re.search(r"inet (\d+\.\d+\.\d+\.\d+)", ipout)
                host = mm.group(1) if mm else serial
            if not adb("-s", serial, "shell", "pidof id.tvstabil.player"):
                adb("-s", serial, "shell", "am start -n id.tvstabil.player/.MainActivity")
                time.sleep(5)
            status_lines = cli(serial, "status")
            state = next((l for l in status_lines if l.startswith("STATE")), "")
            m = re.search(r"ch=(\S.*?)(?: playing=|$)", state)
            current = m.group(1).strip() if m else ""
            log(f"serial={serial} current='{current}'")

            fresh = mint_fresh()
            text = open(LIVE_PLAYLIST).read()
            out = []
            for ln in text.splitlines():
                if "poclive.rctiplus.id" in ln:
                    key = ln.split("/")[3].split("-")[0]
                    out.append(fresh.get(key, ln))
                else:
                    out.append(re.sub(r"http://[\d.]+:18080", f"http://{host}:18080", ln))
            new_text = "\n".join(out) + "\n"
            if new_text != text:
                open(LIVE_PLAYLIST, "w").write(new_text)
                log("token poclive diperbarui, push playlist...")
            else:
                log("token sama, tetap push untuk sinkronisasi")
            b64 = base64.b64encode(new_text.encode()).decode()
            adb("-s", serial, "shell", "am broadcast -a id.tvstabil.player.CONFIG --es playlist_b64 " + b64)
            time.sleep(2)
            if current in ("GTV", "iNews"):
                idx = channel_index(new_text, current)
                if idx:
                    log(f"replay {current} index={idx} dengan token baru")
                    broadcast(serial, "cmd", f"play {idx}")
            log("siklus selesai, tidur 9 menit")
        except Exception as e:  # noqa: BLE001
            log(f"ERR {type(e).__name__}: {e}")
        time.sleep(INTERVAL)


if __name__ == "__main__":
    main()
