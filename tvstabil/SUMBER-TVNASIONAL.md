# Source TV Nasional yang Belum Ada — Hasil Pencarian & Tes (2026-12-30)

Playlist_final: `nasional-v3.m3u` (23 channel = 17 lama + 6 baru). Sudah didorong ke device
via `playlist_b64` (device melaporkan `channels=23`).

## Ringkasan hasil

| Channel | Source | Status di server | Status di device (app saat ini) |
|---|---|---|---|
| **RCTI** | poclive RCTI+ (token) | ✅ master+variant 200 (s.d. 720p) | ❌ FAIL `stage=direct` — wajib Referer, direct tidak bisa pasang header |
| **MNCTV** | poclive RCTI+ (token) | ✅ sama | ❌ FAIL `stage=direct` (sama) |
| **GTV** | poclive RCTI+ (token) | ✅ playlist OK, guest limited 660 dtk | ❌ FAIL `stage=direct` (sama) |
| **iNews** | poclive RCTI+ (token) | ✅ playlist OK, guest limited 660 dtk | ❌ belum dites, tapi host sama → pasti FAIL direct |
| **TVRI Nasional** | `ott-balancer.tvri.go.id/live/eds/Nasional/...` (resmi TVRI) | ✅ s.d. 1080p | ✅ **PREPARED, playing=true** |
| **BeritaSatu** | tenbytecdn di halaman resmi beritasatu.com | ✅ 200 (dengan/tanpa referer) | ✅ **PREPARED, playing=true** |
| SCTV | Vidio live/204 (`webview:`) | halaman resmi (redirect dari sctv.co.id) | ❌ tembok login "Masuk dulu buat nonton ini" |
| Indosiar | Vidio live/205 (`webview:`) | halaman resmi | ❌ tembok login (sama) |
| MDTV | Vidio live/875 (`webview:`) | halaman resmi | ❌ tembok login (sama) |
| Kompas TV | `kompas.tv/live` (`webview:`) | player YouTube (videoId di halaman) | ❌ tidak autoplay (thumbnail + tombol play) |
| CNN Indonesia | `cnnindonesia.com/tv` (`webview:`) | player Detik di bawah lipatan halaman | ⚠️ halaman tampil, player di bawah fold — tidak layak |
| CNBC Indonesia | `cnbcindonesia.com/tv` (`webview:`) | halaman 200 | ⚠️ belum dites, pola sama dengan CNN |
| **ANTV** | — | **belum ketemu** | — (lihat percobaan di bawah) |

## 1. MNC Group (RCTI, MNCTV, GTV, iNews) — ketemu di API resmi RCTI+

Halaman `https://www.rctiplus.com/tv/rcti` memuat API key + guest JWT untuk:

```
GET https://toutatis.rctiplus.com/video/live/api/v1/live/<id>/url?appierid=
Headers: Authorization: <guest JWT dari halaman>, apikey: <dari halaman>
Referer: https://www.rctiplus.com/
  id 1 = RCTI    id 2 = MNCTV    id 3 = GTV    id 4 = iNews
```

Respons `data.url` adalah URL poclive bertoken, contoh:
`https://poclive.rctiplus.id/rcti-sdi.m3u8?hdnts=exp=<unix>~hmac=<...>`

Fakta yang sudah diverifikasi:
- Token berlaku **~10 jam** (mint 08:49 → exp ±18:49 hari yang sama). Tanpa token: 403.
- poclive **wajib header Referer** — tanpa referer 403, dengan
  `Referer: https://www.rctiplus.com/` 200. User-Agent **tidak** terikat token
  (UA apa pun jalan asal referer benar).
- Varian: 144p/240p/360p/480p/720p, bandwidth 223K–1,27M — cocok untuk mode hemat.
- RCTI & MNCTV: `status.code=0`, tidak dibatasi.
  GTV & iNews: `code=41`, `limited_viewing=true`, durasi guest **660 detik** lalu minta login.

Script mint ulang (ambil apikey+JWT segar dari halaman setiap jalan):
`python3 mint-rctiplus.py` → mencetak entry M3U siap tempel.

### Yang harus diubah di aplikasi (1 baris + 1 perbaikan)

Di device, poclive gagal karena `playChannel()` memilih jalur **direct** untuk host ini.
Proxy hanya dipakai bila `isProxyHopeless(host)` true (MainActivity:273).
Patch minimal di source Java developer:

```java
private boolean isProxyHopeless(String str) {
    String hostOf = hostOf(str);
    return hostOf.contains("poclive.rctiplus.id")        // <-- TAMBAHKAN
        || hostOf.contains("cnbcindonesia.com")
        || hostOf.contains("video.detik.com")
        || hostOf.contains("bpmedialive.com");
}
```

Perbaikan yang lebih benar sekalian: proxy dipakai bila channel punya referrer/UA
kustom (bukan daftar host). Nama fungsi/loader `proxyStage` saat ini menyesatkan
(`true` = pakai proxy).

### Token kedaluwarsa — strategi jangka panjang

Jangan bakar URL bertoken ke `assets/nasional.m3u` sebagai solusi permanen.
Pilihan diurut dari yang benar:
1. **Resolver di app (paling benar):** URL channel ditulis skema khusus,
   mis. `rctiplus:1`. Di `playChannel()`/`LocalProxy`, deteksi skema itu,
   panggil API toutatis (apikey+guest JWT tertanam/di-scrape), cache URL
   sampai mendekati `exp`, lalu putar lewat proxy dengan referer RCTI+.
2. **Operasional sementara:** jalankan `mint-rctiplus.py` tiap token habis,
   rakit ulang playlist, dorong via CONFIG `playlist_b64` (script `push-playlist.sh`),
   atau host file v3 di suatu URL lalu set `custom_playlist_url` + `reload`.
   Tetap butuh patch proxy di atas agar poclive bisa diputar.
3. Catatan: `tvg-id` entry poclive sengaja dibuat unik (`@RCTIPLUS`) supaya
   refresh dari iptv-org tidak menimpanya dengan URL server mati `202.150.172.59`.

## 2. TVRI Nasional & BeritaSatu — langsung bisa, sudah terbukti di device

- TVRI Nasional: `https://ott-balancer.tvri.go.id/live/eds/Nasional/hls/Nasional.m3u8`
  (server resmi, pola sama dengan TVRI World/Jakarta yang sudah ada). Tanpa token/referer.
- BeritaSatu: `https://lnd0t3b922.tenbytecdn.com/ta-sg1/e6b57b20-.../master.m3u8`
  (diambil dari player halaman resmi beritasatu.com). Tanpa referer juga jalan.
  Isi tayangannya setara BTV yang sudah ada di playlist.

## 3. Yang sudah dicoba dan buntu (jangan diulang tanpa cara baru)

- **iptv-org (46K, 176 channel):** RCTI/GTV/Indosiar/SCTV/TVRI-HD semua dari
  `202.150.172.59` — **timeout** dari jaringan sini (curl exit 28). ANTV dari
  `103.58.160.157:8278` → **401**. Kompas TV (dens `swiftservehd`) & BeritaSatu
  (bpmedialive) → **DNS tidak resolve**. MDTV `wahyu1ptv.pages.dev` → **404**.
  MNCTV & iNews **tidak ada** di iptv-org sama sekali.
- **ANTV:** `antvklik.com` sekarang redirect ke jagodangdut.com; `an.tv` tidak ada
  path live; streaming resmi tinggal Vision+ (berbayar) / Vidio (perlu login).
  Belum ada source langsung — kandidat terakhir: cek halaman live ANTV di Vidio
  via pencarian situs, atau MIVO. Status: **belum ketemu**.
- **SCTV/Indosiar/MDTV via Vidio:** id resmi 204/205/875 benar (title halaman cocok),
  tapi WebView mentok login. Tanpa sesi login user di WebView, tidak akan jalan.
- **CNN/CNBC via Detik:** URL chunklist iptv-org (`video.detik.com/livecnn/...`)
  putus di tengah respon (HTTP/2 stream error) dari jaringan sini; halaman `/tv`
  resmi ada tapi player di bawah lipatan. CNBC `/live` = 404, yang benar `/tv`.
- **Kompas TV:** player resmi berbasis YouTube iframe — tidak autoplay di WebView app.

## 4. File hasil

- `nasional-v3.m3u` — 23 channel (17 lama + RCTI, MNCTV, GTV, iNews, TVRI Nasional, BeritaSatu)
- `nasional-v2.m3u` — versi 29 channel termasuk kandidat webview yang gagal (arsip percobaan)
- `mint-rctiplus.py` — mint token poclive segar (MNC group)
- `push-playlist.sh` — dorong file M3U ke device via broadcast `playlist_b64`
- `iptv-org-id.m3u` — snapshot referensi iptv-org saat pencarian

---

## 6. UPDATE — Mode standalone tanpa server pendamping (2026-12-30 malam)

APK final `build/tvstabil-1.5.2-standalone.apk` tidak bergantung ke server
pendamping sama sekali. Dua dependensi lama dihapus:

### 6a. Poclive (RCTI/MNCTV/GTV/iNews) — mint di dalam app

`PocliveMinter` (di `classes2.dex`, dipanggil `LocalProxy.serve()` sebelum
fetch upstream) me-refresh token poclive yang kedaluwarsa dari dalam app:
scrape apikey+JWT tamu RCTI+ → API toutatis → URL master baru; variant &
segmen diterjemahkan dari cache master segar. GTV/iNews di-remint setelah
540 detik dipakai (guest limited-viewing 660 detik).

**Bug yang ditemukan saat tes:** fast-path lama mengembalikan URL token lama
hanya karena `exp`-nya masih >600 detik — padahal sesi guest GTV-nya sudah
mati. Diperbaiki: semua request poclive selalu diterjemahkan lewat cache
master (remint bila cache stale), segmen di luar window playlist baru
diganti segmen terbaru. `FakePlayer.onPlayerError` juga me-retry sumber
yang sama 1×/30 detik (proxy/minter akan me-refresh token).

Terbukti: playlist dengan token kedaluwarsa tetap bisa putar RCTI & GTV
setelah auto-refresh luar dimatikan; GTV bertahan melewati 660 detik
berkat remint minter (cek 00:09, started 23:57).

### 6b. Vidio (SCTV/Indosiar/ANTV/MDTV) — ExoPlayer + VidioMint in-app

MediaPlayer (Stagefright) menolak HLS fMP4/CMAF Vidio
(`MEDIA_ERROR_MALFORMED`), dan URL proxy tanpa ekstensi `.m3u8` membuat
sniffing gagal total. Solusi in-app:

- `FakePlayer extends MediaPlayer` berbasis **ExoPlayer** (Media3 1.5.1,
  di-dex sebagai `classes2.dex`): API MediaPlayer yang dipakai app
  di-override ke ExoPlayer (setDataSource/prepareAsync/start/pause/
  getCurrentPosition/getDuration/setSurface/listener, dll).
  Titik patch: satu-satunya `new MediaPlayer()` di `ensurePlayer()`.
- Entry playlist `vidio:<id>` ditangani `VidioMint` di dalam app:
  scrape `streamSignature` halaman live (parsing manual `indexOf` —
  regex ICU Android tidak cocok untuk pola ini), POST `/auth`,
  AES-256-CBC encrypt api-key, GET `api.vidio.com/livestreamings/<id>/stream`.
  Token ±5 menit; `FakePlayer` me-remint saat error/ended.
- Master Vidio berisi variant AV1 di urutan atas — ExoPlayer memilih
  sendiri; di device uji (Helio) playback jalan di variant AVC.

Hasil tes standalone (resolver & auto-refresh luar **dimatikan**):
Indosiar ✅ live, ANTV ✅, MDTV (mint OK, struktur sama dengan ANTV),
SCTV ⚠️ saat ini dibalas Vidio dengan `right_blocked` (10050002) dari
jaringan/IP ini — Python dari jaringan yang sama juga kena; di pagi hari
dari jaringan rumah SCTV mint-nya berhasil. Ini keputusan hak siar
server, bukan bug client; akan terbuka lagi mengikuti IP/program.

### 6c. File baru

- `fakeplayer-src/tvstabil/{FakePlayer,PocliveMinter,VidioMint}.java`
  — source Java yang di-compile ke `classes2.dex`
- `build-standalone.sh` — build lengkap standalone (download dep Media3/
  Guava/Kotlin bila belum ada → javac → d8 → apktool → zip dex → sign)
- `nasional-v6.m3u` — playlist standalone 30 channel
  (entry Vidio `vidio:204/205/782/875`, poclive boleh token basi —
  di-refresh PocliveMinter)
- `build/tvstabil-1.5.2-standalone.apk` — APK standalone terinstal

### Dependensi runtime standalone

Hanya butuh: internet + playlist v6 terpasang. Resolver
(`vidio-resolver.py`) dan auto-refresh luar kini **opsional/legacy**
— tetap disimpan di repo sebagai jalur lama/fallback.

---

## 7. Fix FC transisi WebView→player + sweep final (2026-12-31)

Tes channel satu-satu (1–30) menemukan **force close deterministik** pada
transisi dari channel WebView (Trans TV/Trans7) ke channel player
berikutnya (TVRI World, Nusantara). Crash buffer menunjukkan native
SIGSEGV dengan ratusan frame `MainActivity.stopWebViewMedia+10` —
**rekursi tak berujung di kode asli**:

```java
public void stopWebViewMedia() {
    if (webView == null) return;
    try { stopWebViewMedia(); } catch (Throwable th) {}   // ← bug asli
    webView.evaluateJavascript("...pause video...", null);
    webView.onPause();
    webView.loadUrl("about:blank");
}
```

Fix: panggilan rekursif di-nop-kan di smali
(`MainActivity.smali` di `stopWebViewMedia()`, try pertama).
Sisa fungsi (pause via JS, onPause, about:blank) tetap jalan.

Sweep ulang 1–30 dengan build final: **nol FC di semua channel**
(satu PID bertahan dari awal sampai akhir). Catatan per channel:

- CH07 Nusantara & CH26 ANTV sempat `playing=false` di jendela cek
  harness 7 detik — keduanya lambat prepare (mint+buffer), bukan gagal:
  verifikasi ulang dengan tunggu lebih lama keduanya `PREPARED`.
- ANTV pada satu saat dibalas Vidio `right_blocked` (403, kode 10050002)
  untuk program/IP saat itu — error tertangani rapi (UI error, aplikasi
  tidak crash). SCTV/ANTV/MDTV memang bergantung keputusan hak siar
  server Vidio per program/IP/waktu; di waktu lain mint-nya berhasil
  (SCTV & ANTV & MDTV sempat playing=true di sesi yang sama).
- Channel Web (Trans TV/Trans7/CNBC/CNN/Kompas) melaporkan
  `playing=false` di STATE by design (flag MediaPlayer) — tampilannya
  terverifikasi via screenshot (CNBC autoplay, CNN/Kompas tap 1×).

---

## 8. Tambah channel anak Indonesia: RTV + Mentari TV (2026-12-31)

Dua channel anak Bahasa Indonesia ditambahkan sebagai entry
`vidio:` (mint in-app, tanpa server pendamping):

- **RTV** — `vidio:1561` (Vidio live/1561-rtv). Mint OK, struktur live
  (tanpa window VOD), terverifikasi `PREPARED` + playing di device.
- **Mentari TV** — `vidio:8237` (Vidio live/8237-mentari-tv, SCM).
  Mint OK, terverifikasi playing (animasi Indonesia "Bedul").

Total playlist 32 channel. Kandidat anak lain yang dites dan buntu:
Biznet Kids (stream mati, balik HTML), My Kidz (403 + format DASH),
Nickelodeon Asia Indonesia (server timeout), Kids TV mediacdn.ru
(200 tapi channel Rusia, bukan Indo), VTV (SSL putus).

---

## 5. LANJUTAN — Semua channel terbuka (2026-12-30, build 1.5.2-patched)

### Patch aplikasi (di `apktool/`, APK final: `build/tvstabil-1.5.2-final2.apk`)

1. `poclive.rctiplus.id` ditambahkan ke `isProxyHopeless()` → RCTI/MNCTV/GTV/iNews
   lewat LocalProxy (referer terpasang). **TERBUKTI: keempatnya PREPARED/playing.**
2. **Token proxy diperpendek** (`LocalProxy.urlFor`): dulu base64 payload
   ~450 karakter; sekarang ID hex 8 karakter + `ConcurrentHashMap` di memori
   (`decodeToken` lookup map dulu, fallback base64 lama tetap ada).
3. **FIX KRITIS — ekstensi `.m3u8` pada URL proxy:** MediaPlayer/GenericSource
   mengenali HLS dari akhiran URL `.m3u8`; URL proxy `/p/<token>` tanpa ekstensi
   menyebabkan "cannot create extractor" untuk semua master playlist lewat proxy.
   Sekarang `urlFor` menambah akhiran `.m3u8` dan `handle()` men-strip-nya
   sebelum decode token. **Ini akar masalah kenapa jalur proxy tidak pernah jalan.**
4. `launchMode="singleTop"` pada MainActivity — cegah instance dobel
   (broadcast CONFIG dulu dieksekusi dua kali).
5. Timeout prepare 7 detik → **30 detik** (0x1b58 → 0x7530) untuk channel
   yang butuh waktu (resolver Vidio).
6. versionCode 7→8, versionName `1.5.2-patched`. **Signer BARU**
   (`tvstabil-debug.keystore`, di-gitignore — backup di luar repo!).
   Update dari APK asli wajib uninstall dulu (signer beda).

### Vidio (SCTV 204 / Indosiar 205 / ANTV 782 / MDTV 875) — via resolver remux

Stream Vidio adalah HLS fMP4/CMAF yang ditolak MediaPlayer
(`MEDIA_ERROR_MALFORMED`), jadi tidak bisa dimainkan langsung.
`vidio-resolver.py` (port 18080 di host LAN yang sama dengan device):

- Mint guest token memakai alur streamlink: `streamSignature` dari halaman
  live + api-key AES-256-CBC (`/auth`) + header `x-signature/x-api-key/...`
  ke `api.vidio.com/livestreamings/<id>/stream?initialize=true`.
- Saring master (buang AV1, 720p AVC dulu), lalu **ffmpeg stream-copy
  me-remux fMP4 → TS-HLS lokal** (`-protocol_whitelist ...tls...`,
  `-user_agent` Chrome — Akamai memberi 404 untuk UA Lavf — input via
  endpoint internal HTTP, `-re` pacing, playlist EVENT).
- Supervisor me-restart ffmpeg dengan token baru saat token Akamai
  (±5–15 menit) habis; prewarm semua channel saat resolver start;
  idle-stop setelah 180 detik tak dipakai.

Karakter per channel (preview-tokenized guest):
- **Indosiar: live sungguhan** (sliding playlist, tanpa ENDLIST) ✅
- **SCTV/ANTV/MDTV:** window DVR preview 180 detik per sesi token
  (±5–25 menit di belakang live, maju tiap sesi token baru ±30 menit).
  Terbuka & bisa ditonton, tapi tertunda dan berganti window per sesi.

Entry playlist: `http://<IP-LAN>:18080/vidio/<id>.m3u8` (direct, bukan proxy app).

### CNN / CNBC / Kompas TV — WebEmbed/WebView

- Stream langsung CNN/CNBC (`live.cnnindonesia.com`, `live.cnbcindonesia.com`)
  me-reset koneksi curl/python/Java dari jaringan ini (TLS fingerprint),
  tapi **Chromium WebView bisa**: CNBC embed autoplay penuh ✅,
  CNN embed & Kompas (`kompas.tv/live`, player YouTube) perlu **satu kali tap/OK** ✅.
  Ketiganya masuk playlist sebagai `webview:`.

### Status akhir terverifikasi di device (30 channel)

17 bawaan + RCTI ✅, MNCTV ✅, GTV ✅, iNews ✅, TVRI Nasional ✅,
BeritaSatu ✅, SCTV ✅ (resolver, tertunda), Indosiar ✅ (resolver, live),
ANTV ✅ (resolver, tertunda), MDTV ✅ (resolver, tertunda),
CNBC (Web) ✅ autoplay, CNN (Web) ✅ tap, Kompas TV (Web) ✅ tap.

### File baru

- `nasional-v5.m3u` — playlist final 30 channel di device
  (IP resolver 18080 mengikuti LAN saat push; token poclive di dalamnya
  berumur ~10 jam — sumber hidupnya `nasional-live.m3u` hasil auto-refresh)
- `vidio-resolver.py` — resolver remux Vidio (ffmpeg)
- `auto-refresh-poclive.py` — loop: mint token poclive tiap 9 menit,
  splice + push playlist; GTV/iNews di-replay otomatis agar token barunya
  dipakai (guest limited-viewing 660 detik)
- `build/tvstabil-1.5.2-final2.apk` — APK patched terinstal saat ini

---

## 9. Tambah TVRI Sport (2026-12-31)

Satu channel ditambahkan sesuai permintaan spesifik (total **33 channel**,
posisi #33 di playlist v6):

- **TVRI Sport** — `https://ott-balancer.tvri.go.id/live/eds/SportHD/hls/SportHD.m3u8`
  (server resmi TVRI, pola eds yang sama dengan TVRI Nasional;
  tebakan `Sport`/`TVRISport`/`Olahraga` 404, yang benar `SportHD`).
  Terverifikasi playing di device (pertandingan live France vs Italy).

---

## 10. Tambah dokumenter alam: BBC Earth, Love Nature HD, INWILD (2026-12-31)

Tiga channel dokumenter alam/satwa ditambahkan (total **36 channel**),
semuanya stream FAST resmi dan terverifikasi playing di device:

- **BBC Earth** — Amagi/Vizio (`amg00793...amagi.tv`)
- **Love Nature HD** — `mumbai-edge.smartplaytv.in/LoveNature`
- **INWILD** — Amagi/Samsung UK (`amg00861...amagi.tv`), terverifikasi
  visual via screenshot (dokumenter gurita laut)

**PBS Nature dicoba lalu dihapus:** master/variant playlist-nya terbuka,
tapi semua segmen video (±.ts) dibalas 403 oleh CloudFront dari IP
Indonesia pada semua variasi header (UA/referer/Range/Origin) — geo-block
segmen. Entry dihapus dari playlist; routing `cloudfront.net` di
`isProxyHopeless()` dipertahankan di APK (tidak terpakai saat ini).

Kandidat lain yang dites buntu: Real Wild (403), Samsung Wildlife (403),
DW English (403 dari jaringan ini), Love Nature 4K (hidup tapi ±52 Mbps,
terlalu berat), Animal Planet (hidup tapi server restream bajakan —
tidak dimasukkan), Magna Channel (server sumber mati).

---

## 11. Finalisasi aplikasi resmi 1.6.0 (2026-12-31)

- **Ikon launcher baru**: TV + antena + segitiga play di atas gradasi hijau
  app (semua density mipmap + `ic_launcher_round` + adaptive icon
  `mipmap-anydpi-v26` dengan foreground safe-zone 66% dan warna background
  `#06231A`). Dibangkitkan prosedural (PIL), file di `apktool/res/mipmap-*`.
- **Banner Android TV** 320×180 (`drawable-xhdpi/tv_banner.png`, ditautkan
  via `android:banner` di MainActivity) agar tampil benar di launcher TV.
- `android:roundIcon` + `android:allowBackup="false"` di manifest.
- Versi **1.6.0** (versionCode 9).
- **Keystore rilis terpisah** `tvstabil-release.keystore`
  (CN=TV Stabil, O=TV Stabil, L=Jakarta, C=ID; validitas 25 tahun;
  file & password di luar git — dipegang pemilik). APK rilis
  `build/tvstabil-1.6.0.apk` ditandatangani keystore ini; APK dev
  sebelumnya memakai keystore debug. Migrasi signer = uninstall dulu di
  device lama; device baru (proyektor) langsung pakai yang rilis.
- Status lingkungan: targetSdk 34 (sideload), permission hanya
  INTERNET/ACCESS_NETWORK_STATE/WAKE_LOCK, `usesCleartextTraffic`
  tetap untuk stream HTTP, tak ada dependensi server pendamping.

---

## 12. Playlist built-in di APK (1.6.1) + tes proyektor (2026-12-31)

Playlist final 36 channel sekarang **dibake ke dalam APK**
(`apktool/assets/nasional.m3u` = isi `nasional-v6.m3u`), jadi fresh
install langsung mendapat 36 channel tanpa ADB push/server:

- Token poclive kedaluwarsa di playlist bawaan tidak masalah —
  `PocliveMinter` me-mint ulang dari dalam app saat pertama diputar.
- tvg-id TVRI Sport diganti `TVRISport.id@OTT` (sebelumnya
  `TVRISport.id@SD` akan tertimpa URL mati `202.150.172.59` saat
  refresh otomatis dari iptv-org; id unik membuatnya dipertahankan).
- Versi naik ke **1.6.1** (versionCode 10), APK rilis
  `build/tvstabil-1.6.1.apk` (signer keystore rilis yang sama).

**Bukti fresh-install (tanpa push):**
- HP: uninstall build lama → instal 1.6.1 → `PONG channels=36`,
  TVRI Sport langsung playing.
- Proyektor (10.97.210.28, Askey `adt3`, Android 11, 720p):
  instal 1.6.1 → `pm clear` → `PONG channels=36` dari bawaan,
  RCTI & MNCTV playing via PocliveMinter in-app (log
  `PocliveMinter mint rcti/mnctv`), screenshot terverifikasi.

  **Re-verifikasi artefak final** (sha256 `1075ea63…`, build pasca
  fix chunklist/fast-path): fresh uninstall→install di HP dan di
  proyektor sama-sama langsung `channels=36` dari bawaan; RCTI,
  TVRI Nasional, TVRI Sport playing di kedua device; TVRI Sport
  terverifikasi visual (live Croatia vs Argentina). Satu kematian
  proses di HP saat tes ternyata bukan crash (crash buffer kosong —
  app ditutup manual di tengah tes), dan relaunch langsung normal.

---

## 14. Audit stabilitas proyektor + perbaikan Metro & Love Nature (2027-01-01)

Sweep penuh 36 channel di proyektor (adt3, Android 11) pada build final:

- **Nol FC** di semua transisi (termasuk WebView→player pasca fix §7);
  satu PID bertahan sepanjang sweep.
- Channel yang terlihat gagal pada jendela cek pendek ternyata
  **lambat prepare di SoC proyektor** (Moji, BTV, Cartoon Network,
  Nickelodeon Toons, GTV, INWILD) — dengan tunggu 22–30 dtk semuanya
  `PREPARED` + playing. Cartoon Network/INWILD/RCTI/MNCTV sempat
  error audio-decoder lalu sembuh via retry-on-error FakePlayer.
- **Metro TV diperbaiki**: jalur direct edge.medcom.id gagal permanen
  di proyektor (sesi `chunklist_w..._sleng` kedaluwarsa dalam
  hitungan detik; varian 404 untuk semua variasi header/koneksi).
  Entry diganti ke **Vidio `vidio:777`** (tvg-id unik
  `MetroTV.id@VidioResolver`) — terverifikasi playing di proyektor
  dan HP. Dukungan chunklist di `PocliveMinter` + routing
  `medcom.id`/`cloudfront.net` di `isProxyHopeless()` dipertahankan
  di APK (tidak terpakai untuk Metro lagi).
- **Love Nature HD diperbaiki**: stream HD-nya ber-audio AC-3 yang
  tidak didecode SoC proyektor (`MediaCodecAudioRenderer error`).
  Entry diganti ke master **Love Nature 4K** Akamai yang audionya
  AAC (`mp4a.40.2`) — terverifikasi playing (visual jernih).
- **SCTV** intermiten `right_blocked` dari Vidio per program/IP
  (terbukti berubah-ubah di sesi yang sama) — perilaku server.
- WebView di proyektor: Trans TV & CNBC tampil normal; CNN mentok
  di poster (tap/OK tidak memulai player di WebView lama adt3),
  Kompas hitam (iframe YouTube tidak ter-render WebView lama).
  Keduanya normal di HP.
- Artefak repo diperbarui ke build ini:
  `build/tvstabil-1.6.1.apk` sha256 `e38cac1d…`.

---

## 15. Audit proyektor lanjutan: BTV dihapus, endurance (2027-01-01)

- **BTV dihapus dari playlist (36 → 35 channel):** sesi master
  `90369cf5…` di tenbytecdn balas 404 dari semua client (sesi mati),
  dan BTV adalah channel yang sama dengan BeritaSatu (sesi
  `e6b57b20…` masih hidup & sudah ada di playlist). Entry BTV yang
  mati itu sempat tampil sebagai frame membeku + overlay error
  di proyektor sebelum dihapus.
- **Endurance RCTI (poclive hemat, proyektor):** PSS stabil
  118–127 MB selama 6 menit (tanpa pertumbuhan — tidak ada leak
  teramati); traffic menit awal ±19 MB (buffer awal), lalu turun
  (baru ±1 menit bersih sebelum user berpindah channel via remote
  di tengah tes — data sesudah itu tidak dipakai).
- **Endurance BBC Earth 720p:** ±2,1–2,7 Mbps steady-state
  (±0,9–1,2 GB/jam) — jauh di bawah batas varian 720p-nya;
  PSS naik ke ±139 MB lalu plateau.
- Konteks pemakaian: poclive hemat ±0,5–1 Mbps (±0,2–0,4 GB/jam),
  BBC Earth ±2–2,7 Mbps (±0,9–1,2 GB/jam); surfing cepat 36 channel
  @3,5 dtk tanpa FC (buffer awal per klik yang dominan).
- Suhu: API baterai/thermal board ini tidak melaporkan data
  (selalu 0) — tidak ada tanda throttling selama tes.

---

## 15. Urutan channel direstrukturisasi (2027-01-01)

Playlist ditata ulang per blok berdasarkan frekuensi pakai (total tetap
36 channel, isi sama — hanya urutan & tvg-id TVRI Sport):

1. **Umum & Berita (1–23):** RCTI, MNCTV, SCTV, Indosiar, GTV, iNews,
   TVRI Nasional, Trans TV, Trans7, ANTV, MDTV, Metro TV, tvOne,
   CNBC, CNN, Kompas TV, BeritaSatu, BTV, Nusantara TV, DAAI TV,
   Moji, TVRI World, TVRI Jakarta
2. **Anak (24–32):** Mentari TV, RTV, Spacetoon, Cartoon Network Asia,
   LEGO Kids TV, 90s Kids TV 2, Nickelodeon Classics,
   Nickelodeon Toons, Nickelodeon Pluto TV
3. **Olahraga (33):** TVRI Sport
4. **Alam/Dokumenter (34–36):** BBC Earth, Love Nature HD, INWILD

* Playlist `nasional-v6.m3u` ditulis ulang dengan urutan ini (entry
  dipetakan via tvg-id, tidak ada isi yang berubah selain urutan dan
  tvg-id TVRI Sport `TVRISport.id@OTT` dari §12).
* Urutan baru **di-bake ke APK** (`apktool/assets/nasional.m3u`), build
  1.6.1 diperbarui (sha256 `a6295aef…`, signer rilis sama) dan
  terinstal di HP + proyektor (`install -r`) + playlist cache
  diperbarui via push. Fresh install langsung mendapat urutan ini.
* Spot-check pasca-rombak: RCTI (#1), Mentari TV (#24), TVRI Sport
  (#33) playing di HP dan proyektor.

---

## 15. WebView proyektor mentok di Chrome 83 (Trans TV/Trans7/CNN/Kompas)

Gejala: di proyektor adt3, Trans TV & Trans7 (WebView Detik/JWPlayer)
hanya menampilkan poster + tombol play — autoplay, tap, Enter remote
(DPAD_CENTER ke tombol yang fokus), reload berulang, dan kunjungan
penghangat ke detik.com semuanya tidak memulai pemutaran. CNN sama;
Kompas (iframe YouTube) hitam. CNBC embed dan Trans TV sebelum
`pm clear` justru sempat autoplay normal.

Akar masalah di sisi device, bukan app:
- Provider WebView aktif adalah **AOSP `com.android.webview` 83.0.4103.120
  (Chrome 83, 2020)**, terpaku oleh konfigurasi ROM board ini.
- Google WebView 159 berhasil diinstal dari Play Store
  (`com.google.android.webview` 159.0.8154.107 terpasang), tetapi
  `cmd webviewupdate set-webview-implementation` menolaknya
  ("Failed to switch") dan daftar provider valid hanya berisi paket
  AOSP — ROM hanya mengizinkan provider bersertifikat platform.
  `pm disable com.android.webview` juga ditolak shell
  (SecurityException), dan device tidak punya `su`.
- Di HP (WebView modern) channel yang sama autoplay normal,
  termasuk dari profil segar pasca-reinstall.

Implikasi: Trans TV/Trans7/CNN/Kompas via WebView tidak bisa
dipastikan jalan di proyektor ini sampai firmware/WebView-nya
diperbarui oleh produsen. Tidak ada jalur stream langsung yang
terbuka dari client non-browser (edge Detik me-reset TLS non-browser;
Vidio untuk Trans TV/Trans7 adalah paket TV Extra berbayar,
mint guest balas `401 not_logged_in`).

---

## 13. Sweep proyektor asli (2026-12-31) — temuan per channel

Device uji: proyektor Askey `adt3` (Android 11, 720p) di
`10.97.210.28:5555`. Sweep 1–36 channel via CLI (jeda ±9 dtk/channel):

- **Tidak ada FC sama sekali** (satu PID bertahan sepanjang sweep).
- **27 channel langsung `playing=true`** dalam jendela harness.
- **5 channel WebView** (Trans TV, Trans7, CNBC, CNN, Kompas):
  flag MediaPlayer selalu `false` by design; Trans TV & CNBC
  terverifikasi tampil via screenshot, CNN/Kompas perlu 1× tap/OK.
- **6 channel sempat terindikasi gagal padahal cuma lambat prepare**
  di SoC proyektor yang lebih pelan (Moji, BTV, Cartoon Network,
  Nickelodeon Toons, GTV, INWILD): dengan tunggu 22–25 dtk semuanya
  `PREPARED` + playing. Cartoon Network/INWILD sempat error audio
  decoder lalu sembuh via retry-on-error di FakePlayer.
- **SCTV**: saat sweep dibalas `right_blocked` Vidio (per-program/IP,
  berubah-ubah) — di sesi lain playing normal. Bukan bug app.
- **Metro TV: satu-satunya gagal permanen di proyektor ini.**
  Di HP (Android 16) normal. Penyebab: sesi `chunklist_w..._sleng`
  edge.medcom.id kedaluwarsa dalam hitungan detik + varian ditolak
  untuk fingerprint TLS stack lama (Android 11 adt3) — dari host
  pun varian balas 404 pada semua variasi header/koneksi persisten,
  sementara master selalu 200. Routing via LocalProxy +
  `PocliveMinter.resolveChunklist` (master segar per 5 dtk) sudah
  dicoba dan tetap 404 di segmen. Jalur WebView ke
  `video.medcom.id/streaming/tv` membuka halaman artikel, bukan
  player. Kesimpulan: keterbatasan device proyektor ini untuk
  edge Metro; di HP/TV box Android baru Metro playing normal.

---

## 16. Cek limit grup MNC di proyektor (2027-01-02)

Sifat limit dari API toutatis (properties per channel):

- **RCTI & MNCTV:** `limited=false`, durasi 0, `access_flow=off` —
  tidak kena guest limit sama sekali (token ±10 jam saja yang
  di-refresh PocliveMinter).
- **GTV & iNews:** `limited=true`, `limited_viewing_duration=660`,
  `access_flow=limited_viewing_first` — guest dibatasi 660 detik
  per sesi token.

Endurance GTV 13 menit di proyektor (build final): `playing=true`
terus di setiap sampling menit 1–13, melewati titik 660 detik
(±01:59) tanpa putus dan **nol respons non-200** di proxy.
Mekanismenya: `PocliveMinter` me-remint master GTV/iNews setelah
540 detik dipakai (sebelum 660 detik), dan perbaikan fast-path
(§6/§14) memastikan segmen selalu diterjemahkan ke token segar —
kegagalan lama di ±660 dtk sudah tidak terjadi. iNews memakai
mekanisme identik (prefix sama di daftar TTL guest minter).
