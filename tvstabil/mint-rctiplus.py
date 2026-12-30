#!/usr/bin/env python3
"""
Mint URL poclive.rctiplus.id (RCTI/MNCTV/GTV/iNews) yang masih fresh.

Sumber: halaman https://www.rctiplus.com/tv/rcti memuat apikey + guest JWT
untuk API toutatis.rctiplus.com/video/live/api/v1/live/<id>/url
  id 1 = RCTI   id 2 = MNCTV   id 3 = GTV   id 4 = iNews
Token hdnts berlaku ~10 jam. poclive WAJIB kena header Referer:
https://www.rctiplus.com/  (tanpa referer -> 403). Di aplikasi TV Stabil
referer ini disuntikkan LocalProxy, jadi entry playlist harus lewat proxy.

Pakai:  python3 mint-rctiplus.py            # cetak entry M3U
        python3 mint-rctiplus.py --ids 1,2  # subset
GTV & iNews berstatus limited-viewing (guest 660 detik lalu minta login),
RCTI & MNCTV tidak dibatasi.
"""
import json, re, ssl, sys, urllib.request

UA = ("Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 "
      "(KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36")
CTX = ssl._create_unverified_context()
NAMES = {1: ("RCTI", "RCTI.id@RCTIPLUS", "General"),
         2: ("MNCTV", "MNCTV.id@RCTIPLUS", "General"),
         3: ("GTV", "GTV.id@RCTIPLUS", "General"),
         4: ("iNews", "iNews.id@RCTIPLUS", "News")}


def fetch(url, headers=None):
    req = urllib.request.Request(url, headers={"User-Agent": UA, **(headers or {})})
    return urllib.request.urlopen(req, timeout=25, context=CTX)


def guest_credentials():
    html = fetch("https://www.rctiplus.com/tv/rcti").read().decode("utf-8", "ignore")
    apikey = re.search(r"""apikey["']?\s*[:=]\s*["']([A-Za-z0-9]+)["']""", html)
    jwt = re.search(r"(eyJ0eXAiOiJKV1Qi[A-Za-z0-9_\-.]+)", html)
    if not apikey or not jwt:
        raise SystemExit("Gagal mengambil apikey/JWT tamu dari halaman RCTI+ "
                         "(halaman berubah?) — cek manual: curl rctiplus.com/tv/rcti | grep apikey")
    return apikey.group(1), jwt.group(1)


def main():
    ids = [1, 2, 3, 4]
    if "--ids" in sys.argv:
        ids = [int(x) for x in sys.argv[sys.argv.index("--ids") + 1].split(",")]
    apikey, jwt = guest_credentials()
    print("#EXTM3U")
    for i in ids:
        name, tvgid, group = NAMES[i]
        d = json.load(fetch(
            f"https://toutatis.rctiplus.com/video/live/api/v1/live/{i}/url?appierid=",
            {"Authorization": jwt, "apikey": apikey,
             "Referer": "https://www.rctiplus.com/"}))
        url = d["data"]["url"]
        status = d["data"]["player"]["status"]
        print(f'#EXTINF:-1 tvg-id="{tvgid}" group-title="{group}",{name}')
        print("#EXTVLCOPT:http-referrer=https://www.rctiplus.com/")
        print(f"#EXTVLCOPT:http-user-agent={UA}")
        print(url)
        print(f"# minted live/{i} {name}: status_code={status.get('code')} "
              f"limited={d['data']['properties']['is_limited_viewing']} "
              f"dur={d['data']['properties']['limited_viewing_duration']}s", file=sys.stderr)


if __name__ == "__main__":
    main()
