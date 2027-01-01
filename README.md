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
| Indosiar | in-app VidioMint + ExoPlayer (FakePlayer) | **live sungguhan** |
| ANTV, MDTV | in-app VidioMint + ExoPlayer | preview window 180 dtk tertunda per sesi token |
| SCTV | in-app VidioMint + ExoPlayer | sama seperti ANTV, tapi saat ini sedang `right_blocked` di server Vidio (IP/program) — di jaringan lain/waktu lain terbuka lagi |
| CNBC Indonesia (Web) | WebEmbed detik | autoplay |
| CNN Indonesia (Web) | WebEmbed detik | perlu 1× tap/OK |
| Kompas TV (Web) | kompas.tv/live | perlu 1× tap/OK, player kecil di halaman |
| RTV | in-app VidioMint (`vidio:1561`) | anak/keluarga Indonesia, live |
| Mentari TV | in-app VidioMint (`vidio:8237`) | anak Indonesia (dub), live |
| TVRI Sport | ott-balancer resmi (eds `SportHD`) | olahraga nasional, live |
| BBC Earth | Amagi/Vizio FAST resmi | dokumenter alam (Inggris) |
| Love Nature HD | smartplaytv (Love Nature) | alam/satwa (Inggris) |
| INWILD | Amagi/Samsung UK | satwa liar (Inggris) |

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
6. **Fix FC transisi WebView→player** — `stopWebViewMedia()` asli memanggil
   dirinya sendiri tanpa henti (rekursi → stack overflow → SIGSEGV setiap
   pindah dari channel WebView ke channel player). Panggilan rekursif
   di-nop-kan di smali; fungsi tetap menjalankan pause JS + `about:blank`.
   Sweep 1–30 channel setelah fix: **nol FC**, satu proses bertahan semua.
7. versionCode 8 / `1.5.2-patched`. **Signer baru** — keystore TIDAK ada di
   repo (lihat `.gitignore`); simpan `tvstabil-debug.keystore` di tempat aman
   di luar repo. Update dari APK asli wajib uninstall dulu (signer beda).

Decode referensi Java ada di `tvstabil/jadx/`, APK asli di `tvstabil/pull/`.

## Mode standalone (tanpa server pendamping) — DEFAULT

APK `1.5.2-standalone` (`tvstabil/build-standalone.sh`) **tidak butuh server
pendamping sama sekali**:

- **ExoPlayer** menggantikan MediaPlayer lewat `FakePlayer`
  (`tvstabil/fakeplayer-src/`) — HLS fMP4/CMAF Vidio bisa diputar langsung.
- **`VidioMint`** di dalam app me-mint token Vidio guest (signature halaman +
  AES api-key, alur streamlink) untuk entry playlist berskema `vidio:<id>`,
  dan me-remint otomatis saat error/ended/token habis.
- **`PocliveMinter`** di dalam app me-refresh token poclive RCTI+ yang
  kedaluwarsa (dipanggil LocalProxy sebelum fetch upstream; GTV/iNews
  di-remint tiap 540 detik). Token poclive kedaluwarsa di playlist tidak
  masalah — app yang me-mint ulang sendiri.

```sh
# 1) pasang APK standalone (signer sama dengan build sebelumnya: install -r)
adb install -r tvstabil/build/tvstabil-1.5.2-standalone.apk

# Playlist 36 channel SUDAH built-in di APK (assets/nasional.m3u) —
# fresh install langsung 36 channel, tidak perlu push/server apa pun.
# Push hanya bila mau mengganti playlist dari file lokal:
SERIAL=<ip:port-adb> sh tvstabil/push-playlist.sh tvstabil/nasional-v6.m3u
```

Catatan: IP/port ADB wireless bisa berubah (DHCP/hotspot) — hanya untuk
perintah adb manual. Playlist standalone tidak mengandung IP host sama sekali.

### Komponen legacy (opsional, tidak wajib lagi)

- **`tvstabil/vidio-resolver.py`** — server remux Vidio lama (port 18080,
  ffmpeg). Hanya diperlukan untuk build lama (final2, MediaPlayer).
- **`tvstabil/auto-refresh-poclive.py`** — loop mint token poclive dari luar
  via ADB. Tidak wajib lagi sejak PocliveMinter in-app.
- **`tvstabil/mint-rctiplus.py`** — mint URL poclive segar (sekali jalan, dari host).
- **`tvstabil/push-playlist.sh`** — dorong playlist manual ke device.
- **`tvstabil/tvstabil-debug.sh`** — CLI debug app (`ping/status/play/...`).
- **`keep-adb-stabil.sh`** — jaga koneksi ADB wireless tetap tersambung.

## Build APK

```sh
# Standalone (disarankan): smali + classes2.dex (ExoPlayer + minter)
sh tvstabil/build-standalone.sh
adb install -r tvstabil/build/tvstabil-1.5.2-standalone.apk

# Hanya smali (tanpa ExoPlayer/minter, build lama):
apktool b tvstabil/apktool -o build-unsigned.apk
apksigner sign --ks tvstabil-debug.keystore --out tvstabil-1.5.2-final.apk build-unsigned.apk
adb install -r tvstabil-1.5.2-final.apk   # signer sama dengan yang terinstal
```

Build rilis resmi **1.6.1** (`build/tvstabil-1.6.1.apk`, playlist 36 channel
built-in): ikon launcher baru
(TV+antena, semua density + adaptive + round), banner Android TV 320×180,
`allowBackup=false`, ditandatangani keystore rilis `tvstabil-release.keystore`
(CN=TV Stabil — file & password di luar git, dipegang pemilik).

## Repo

- Remote: https://github.com/jajangking/tvstabil (private, branch `main`)
- Keystore signing & playlist runtime (token kedaluwarsa) di-ignore git —
  lihat `.gitignore`. Backup keystore di luar repo!
