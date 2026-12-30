# TV Stabil — Laporan Tarik & Bongkar (Debug)

Tanggal tarik: 2026-12-30 08:36–08:39 WIB dari `192.168.1.28:5555` (Infinix X6855, Android 16)

## 1. Identitas APK

| Item | Nilai |
|---|---|
| Paket | `id.tvstabil.player` |
| Label | TV Stabil |
| Versi | 1.5.1 (versionCode 7) |
| Ukuran | 103.274 byte (~101 KB), 1 file `base.apk` (tidak split) |
| SHA-256 | `34f91ef46f715df46f2b989cd04656588a534e2b11fa005ca3096e7c76ba885d` |
| minSdk / targetSdk | 24 / 34 (compileSdk 34) |
| CPU ABI | null — tidak ada native `.so` sama sekali |
| Permission | `INTERNET`, `ACCESS_NETWORK_STATE`, `WAKE_LOCK` saja |
| Signature | v2+v3, 1 signer, **debug cert** `CN=Android Debug, O=TVStabil, C=ID` (SHA-256 `2ba56ef4…d010d`) |
| Dipasang | 2026-12-29 23:30, update terakhir 2026-12-30 02:09 |

Isi APK cuma 12 file: `AndroidManifest.xml`, `classes.dex` (87 KB), `resources.arsc`,
5× `ic_launcher.png`, `assets/nasional.m3u`, 3 file `META-INF`. Manifest mendukung
`LEANBACK_LAUNCHER` + `usesCleartextTraffic=true`, 1 activity `.MainActivity`,
1 receiver `.InstallResultReceiver` (non-exported).

## 2. Lokasi hasil bongkaran

```
/root/tv/tvstabil/
├── pull/tvstabil-1.5.1.apk       APK asli dari device
├── unzip/                        unzip mentah
├── apktool/                      hasil apktool (smali, manifest, assets) — 63 file smali
└── jadx/sources/id/tvstabil/player/
    ├── MainActivity.java         2638 baris (semua UI + player + updater + CLI)
    ├── LocalProxy.java           610 baris (proxy HLS lokal 127.0.0.1)
    ├── PlaylistParser.java       103 baris
    ├── Channel.java              59 baris
    └── InstallResultReceiver.java 28 baris
```

## 3. Cara kerja aplikasi

- **Player:** `android.media.MediaPlayer` + `TextureView` (bukan ExoPlayer — itu sebabnya APK kecil).
  Channel berawalan `webview:` diputar lewat `WebView` (Trans TV & Trans7 dari detik.com).
- **Playlist:** bawaan `assets/nasional.m3u` (17 channel) digabung cache `playlist_cache.m3u`,
  lalu di-refresh dari mirror iptv-org (`iptv-org.github.io/iptv/countries/id.m3u`, fallback
  `raw.githubusercontent.com/.../id.m3u`) dan **difilter hanya untuk tvg-id yang sudah ada**
  di playlist bawaan/cache (`wantedIds`), atau pakai `custom_playlist_url` bila diset.
- **LocalProxy:** server HTTP di `127.0.0.1:<port-acak>`. Semua URL target di-base64 ke
  token `/p/...`. Proxy:
  - menyuntikkan header `User-Agent`/`Referer` per-channel dan menyimpan cookie per-host,
  - me-rewrite playlist HLS (`#EXT-X-STREAM-INF`) membuang varian di atas batas kualitas,
  - mencatat kecepatan (sample 10 dtk) dan men-cache segmen (SHA-256 nama file, dibatasi 80 MB).
- **Kualitas:** `hemat` = maks 540p/2,5 Mbps (default), `sedang` = 720p/5 Mbps, `terbaik` = tanpa batas.
- **Stabilisasi:** `WakeLock` + `FLAG_KEEP_SCREEN_ON`, deteksi stall tiap 3 dtk
  (posisi tidak berubah >12 dtk → status "Sinyal lemah…macet"), timeout prepare 7 dtk,
  crash-handler restart via AlarmManager (<3 crash/60 dtk; ≥3 → safe-mode tanpa autoplay),
  callback jaringan (reconnect saat jaringan balik), retry counter & daftar host mati.
- **Self-update:** bila pref `config_url` diisi, app membaca JSON `{version_code, apk_url, playlist_url}`,
  mengunduh APK (maks 20 MB) ke `cache/update.apk`, lalu prompt install via `PackageInstaller`
  (`InstallResultReceiver` menampilkan toast). Playlist juga bisa didorong dari jauh via
  extra `playlist_b64` (≥5 channel) / `playlist_url` lewat broadcast CONFIG.

## 4. Fitur debug bawaan (CLI via broadcast) — sudah dites live ✅

Activity mendaftarkan receiver dinamis `id.tvstabil.player.CONFIG`
(dengan flag `RECEIVER_EXPORTED` di Android 13+). Perintah dibaca dari extra `cmd`,
hasilnya di-log ke tag `TVStabilCLI`:

```sh
adb -s 192.168.1.28:5555 shell am broadcast -a id.tvstabil.player.CONFIG --es cmd "ping"
adb -s 192.168.1.28:5555 shell am broadcast -a id.tvstabil.player.CONFIG --es cmd "status"
adb -s 192.168.1.28:5555 shell am broadcast -a id.tvstabil.player.CONFIG --es cmd "play Metro"
adb -s 192.168.1.28:5555 shell am broadcast -a id.tvstabil.player.CONFIG --es cmd "next"
adb -s 192.168.1.28:5555 shell am broadcast -a id.tvstabil.player.CONFIG --es cmd "quality hemat"
adb -s 192.168.1.28:5555 shell am broadcast -a id.tvstabil.player.CONFIG --es cmd "playlist"
adb -s 192.168.1.28:5555 shell am broadcast -a id.tvstabil.player.CONFIG --es cmd "errors"
adb -s 192.168.1.28:5555 shell am broadcast -a id.tvstabil.player.CONFIG --es cmd "reload"
adb -s 192.168.1.28:5555 shell am broadcast -a id.tvstabil.player.CONFIG --es cmd "resetplaylist"
# lalu lihat hasilnya:
adb -s 192.168.1.28:5555 logcat -d -s TVStabilCLI TVProxy
```

Atau pakai script: `sh /root/tv/tvstabil/tvstabil-debug.sh status`

Hasil tes live 08:38: `PONG ver=7 channels=17`, status `ch=Trans TV … webview=true
proxyStage=true quality=hemat`, `ERRORS none`, playlist 17 channel sesuai `nasional.m3u`.

Extras lain di broadcast yang sama: `quality`, `autoplay` (1/0), `default_url`,
`config_url` (+langsung `checkUpdates()`), `playlist_url`, `playlist_b64`.

## 5. Temuan debug (perlu perhatian)

1. **Kualitas hemat tidak berlaku untuk kebanyakan channel.** `proxyStage` hanya `true`
   untuk host `cnbcindonesia.com`, `video.detik.com`, `bpmedialive.com`
   (`isProxyHopeless()`, MainActivity:273-276, 2000, 2067). Channel lain diputar
   **direct** melewati LocalProxy, jadi filter BANDWIDTH/RESOLUTION di proxy tidak jalan.
   Nama variabelnya juga membingungkan (`proxyStage=true` artinya "pakai proxy").
   → Kalau niatnya semua channel dibatasi 540p/2,5 Mbps, `proxyStage` harus selalu true
     saat `proxyOk`, atau rename/logikanya dibalik & diperbaiki.
2. **Receiver CONFIG exported.** `registerReceiver(..., 2)` = `RECEIVER_EXPORTED`:
   aplikasi apa pun di device bisa mengirim broadcast ini — termasuk mengganti
   playlist (`playlist_b64`/`playlist_url`), `config_url` (pemicu self-update!), dan `cmd`.
   Berguna untuk debugging ADB, tapi sebaiknya batasi (mis. hanya kirim dari shell
   tidak bisa dibedakan; pertimbangkan flag `RECEIVER_NOT_EXPORTED` untuk build rilis
   atau cek UID pengirim).
3. **Self-update tanpa verifikasi.** `downloadApk()` (MainActivity:767) hanya cek
   HTTP 2xx + ukuran ≤20 MB; tidak ada cek hash/signature sebelum `promptInstallApk()`.
   Siapa pun yang mengendalikan `config_url`/`apk_url` bisa memasang APK apa pun
   (tetap butuh konfirmasi user di dialog sistem). Tambahkan SHA-256 di JSON config.
4. **Auto-recovery stall/error lemah.** `checkStall()` hanya mencatat `STALL` + status UI,
   tidak memutar ulang. `prepareTimeoutRunnable` (7 dtk) dan `OnErrorListener` sama-sama
   berhenti di `handlePlaybackError()` (UI error), tidak retry/auto-next channel —
   padahal `nextRunnable`/`retryRunnable` sudah disiapkan (nextRunnable bahkan tidak pernah
   di-`post`). Untuk TV tak dijaga, ini titik paling gampang "macet diam".
5. **Anomali log saat tes CLI:** tiap perintah tercatat **2×** di logcat (PONG/STATE/ERRORS/
   playlist dobel, PID sama). Perlu dicek: apakah receiver terdaftar dua kali di jalur
   tertentu, atau `am start` membuat instance kedua saat tes. Manifest tidak memasang
   `launchMode` (default `standard`) — pertimbangkan `singleTop`/`singleTask`
   agar tidak menumpuk instance MainActivity.
6. **Debug certificate.** APK ditandatangani debug key (`CN=Android Debug, O=TVStabil`).
   Jangan rilis ke publik dengan key ini; ganti ke keystore rilis khusus TV Stabil
   (update via PackageInstaller mewajibkan signer yang sama dengan versi terpasang).
7. Hal kecil: `measuredSpeedBps()` di MainActivity dianotasi JADX "Removed duplicated
   region" — logika fallback TrafficStats→proxy perlu dicek manual di smali bila
   angka kecepatan di HUD terlihat aneh. `fetchText()` membaca sampai `i` byte tapi
   loop berhenti saat `read<=0`, batasnya longgar (aman untuk config kecil).

## 6. Channel bawaan (`assets/nasional.m3u` — 17)

TVRI World, TVRI Jakarta, Metro TV, tvOne HD (dens.tv, butuh referrer+UA khusus),
Trans TV & Trans7 (`webview:` detik.com), Nusantara TV, DAAI TV, Moji (dens.tv),
BTV, Spacetoon, Cartoon Network Asia, LEGO Kids TV, 90s Kids TV 2,
Nickelodeon Classics, Nickelodeon Toons, Nickelodeon Pluto TV.
