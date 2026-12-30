# TV Stabil — Pengembangan & Perbaikan

Player TV Android (MediaPlayer + WebView + LocalProxy) yang diperbaiki sampai
semua channel TV nasional bisa diputar stabil di device. Repo ini berisi
hasil bongkaran APK asli, patch smali, script pendukung, dan playlist final.

## Status channel (30, terverifikasi di device)

| Channel | Jalur | Catatan |
|---|---|---|
| 17 bawaan (TVRI World/Jkt, Metro, tvOne, Trans TV/7 Web, Nusantara, DAAI, Moji, BTV, Spacetoon, Cartoon Network Asia, LEGO, 90s Kids, 3× Nickelodeon) | sesuai playlist bawaan | — |
| RCTI, MNCTV | poclive RCTI+ via LocalProxy app | token ~10 jam, auto-refresh |
| GTV, iNews | poclive RCTI+ via LocalProxy app | guest limited 660 dtk → auto-refresh me-replay |
| TVRI Nasional | ott-balancer.tvri.go.id (resmi) | langsung |
| BeritaSatu | tenbytecdn (halaman resmi) | langsung |
| Indosiar | Vidio guest token → resolver remux | **live sungguhan** |
| SCTV, ANTV, MDTV | Vidio guest token → resolver remux | preview window 180 dtk tertunda per sesi token |
| CNBC Indonesia (Web) | WebEmbed detik | autoplay |
| CNN Indonesia (Web) | WebEmbed detik | perlu 1× tap/OK |
| Kompas TV (Web) | kompas.tv/live | perlu 1× tap/OK, player kecil di halaman |

Detail pencarian source & hasil tes: `tvstabil/SUMBER-TVNASIONAL.md`.
Bongkaran APK asli: `tvstabil/LAPORAN.md`.

## Patch pada APK (`tvstabil/apktool/`, build 1.5.2-patched)

1. **Routing poclive lewat proxy** — `poclive.rctiplus.id` ditambahkan ke
   `isProxyHopeless()` agar header Referer RCTI+ terpasang oleh LocalProxy.
2. **Token proxy pendek** — `urlFor()` mendaftarkan target ke
   `ConcurrentHashMap` dan mengembalikan ID hex 8 karakter (dulu base64
   payload ~450 char). `decodeToken()` lookup map, fallback base64 lama.
3. **Ekstensi `.m3u8` pada URL proxy** — akar masalah semua master playlist
   lewat proxy gagal: MediaPlayer mengenali HLS dari akhiran URL.
   `urlFor` kini menambah `.m3u8`, `handle()` men-strip sebelum decode.
4. **`launchMode="singleTop"`** — tidak ada lagi instance MainActivity dobel
   (broadcast CONFIG dulu tereksekusi dua kali).
5. **Timeout prepare 30 detik** (sebelumnya 7 detik) untuk channel lambat.
6. versionCode 8 / `1.5.2-patched`. **Signer baru** — keystore TIDAK ada di
   repo (lihat `.gitignore`); simpan `tvstabil-debug.keystore` di tempat aman
   di luar repo. Update dari APK asli wajib uninstall dulu (signer beda).

Decode referensi Java ada di `tvstabil/jadx/`, APK asli di `tvstabil/pull/`.

## Komponen pendukung (host LAN yang sama dengan device)

- **`tvstabil/vidio-resolver.py`** — server remux Vidio (port 18080).
  Mint guest token (alur streamlink: signature halaman + AES api-key),
  saring master (buang AV1), ffmpeg stream-copy fMP4→TS-HLS lokal,
  supervisor restart saat token habis. Vidio fMP4/CMAF tidak bisa
  dimainkan MediaPlayer langsung — ini jembatannya.
- **`tvstabil/mint-rctiplus.py`** — mint URL poclive segar (sekali jalan).
- **`tvstabil/auto-refresh-poclive.py`** — loop background: mint token
  poclive tiap 9 menit, splice ke `nasional-live.m3u`, push ke app via
  broadcast `playlist_b64`; GTV/iNews di-replay otomatis.
- **`tvstabil/push-playlist.sh`** — dorong playlist manual ke device.
- **`tvstabil/tvstabil-debug.sh`** — CLI debug app (`ping/status/play/...`).
- **`keep-adb-stabil.sh`** — jaga koneksi ADB wireless tetap tersambung.

## Menjalankan

```sh
# 1) resolver Vidio + auto-refresh (background, di host satu LAN dengan TV/HP)
python3 tvstabil/vidio-resolver.py &
python3 tvstabil/auto-refresh-poclive.py &

# 2) dorong playlist final (30 channel) ke device
SERIAL=<ip:port-adb> sh tvstabil/push-playlist.sh tvstabil/nasional-live.m3u
```

Catatan: IP/port ADB wireless dan IP LAN device bisa berubah (DHCP/hotspot).
Script auto-refresh menemukan device dari `adb devices` dan memperbarui
IP resolver di playlist runtime secara otomatis. Entry Vidio di playlist
memakai `http://<IP-LAN>:18080/vidio/<id>.m3u8` — ganti IP-nya bila pindah jaringan.

## Build APK patched

```sh
apktool b tvstabil/apktool -o build-unsigned.apk
apksigner sign --ks tvstabil-debug.keystore --out tvstabil-1.5.2-final.apk build-unsigned.apk
adb install -r tvstabil-1.5.2-final.apk   # signer sama dengan yang terinstal
```

## Repo

- Remote: https://github.com/jajangking/tvstabil (private, branch `main`)
- Keystore signing & playlist runtime (token kedaluwarsa) di-ignore git —
  lihat `.gitignore`. Backup keystore di luar repo!
