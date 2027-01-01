package tvstabil;

import android.util.Log;

import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * Menyegarkan URL poclive.rctiplus.id yang tokennya (hdnts) sudah dekat
 * kedaluwarsa, langsung dari dalam app. Dipanggil LocalProxy sebelum
 * mengambil URL upstream. Jika gagal, URL asli dikembalikan apa adanya.
 */
public final class PocliveMinter {
    private static final String UA =
            "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 "
                    + "(KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36";
    private static final Object LOCK = new Object();
    private static final Map<String, Integer> IDS = new HashMap<>();

    static {
        IDS.put("rcti", 1);
        IDS.put("mnctv", 2);
        IDS.put("gtv", 3);
        IDS.put("inews", 4);
    }

    private static final class Master {
        String url;
        long exp;
        long mintedAt;
        final Map<String, String> variants = new HashMap<>(); // basename -> abs url
    }

    private static final ConcurrentHashMap<String, Master> MASTERS = new ConcurrentHashMap<>();
    private static final ConcurrentHashMap<String, String> VARIANT_TEXT = new ConcurrentHashMap<>();
    private static final ConcurrentHashMap<String, Long> VARIANT_TEXT_AT = new ConcurrentHashMap<>();

    private PocliveMinter() {
    }

    private static String httpGet(String url, Map<String, String> headers, boolean referer) throws Exception {
        HttpURLConnection c = (HttpURLConnection) new URL(url).openConnection();
        c.setConnectTimeout(12000);
        c.setReadTimeout(15000);
        c.setRequestProperty("User-Agent", UA);
        c.setRequestProperty("Accept-Encoding", "identity");
        if (referer) {
            c.setRequestProperty("Referer", "https://www.rctiplus.com/");
        }
        if (headers != null) {
            for (Map.Entry<String, String> e : headers.entrySet()) {
                c.setRequestProperty(e.getKey(), e.getValue());
            }
        }
        int code = c.getResponseCode();
        InputStream in = code >= 200 && code < 300 ? c.getInputStream() : c.getErrorStream();
        ByteArrayOutputStream bos = new ByteArrayOutputStream();
        if (in != null) {
            byte[] buf = new byte[8192];
            int n;
            while ((n = in.read(buf)) > 0) {
                bos.write(buf, 0, n);
            }
            in.close();
        }
        if (code < 200 || code >= 300) {
            throw new Exception("HTTP " + code);
        }
        return new String(bos.toByteArray(), StandardCharsets.UTF_8);
    }

    private static String basename(String url) {
        String u = url;
        int q = u.indexOf('?');
        if (q >= 0) {
            u = u.substring(0, q);
        }
        int s = u.lastIndexOf('/');
        return s >= 0 ? u.substring(s + 1) : u;
    }

    private static String prefixOf(String file) {
        for (String p : IDS.keySet()) {
            if (file.startsWith(p + "-") || file.startsWith(p + ".")) {
                return p;
            }
        }
        return null;
    }

    private static long parseExp(String url, long fallback) {
        Matcher m = Pattern.compile("[?&]hdnts=exp=(\\d+)").matcher(url);
        if (!m.find()) {
            m = Pattern.compile("exp=(\\d+)").matcher(url);
        }
        if (m.find()) {
            try {
                return Long.parseLong(m.group(1));
            } catch (Exception ignored) {
            }
        }
        return fallback;
    }

    private static String resolveRelative(String baseUrl, String uri) {
        if (uri.startsWith("http://") || uri.startsWith("https://")) {
            return uri;
        }
        int s = baseUrl.lastIndexOf('/');
        String dir = s >= 0 ? baseUrl.substring(0, s + 1) : baseUrl;
        int q = dir.indexOf('?');
        if (q >= 0) {
            dir = dir.substring(0, q);
        }
        return dir + uri;
    }

    private static Master mintMaster(String prefix) throws Exception {
        String page = httpGet("https://www.rctiplus.com/tv/rcti", null, false);
        Matcher mk = Pattern.compile("apikey[\"']?\\s*[:=]\\s*[\"']([A-Za-z0-9]+)[\"']").matcher(page);
        Matcher mj = Pattern.compile("(eyJ0eXAiOiJKV1Qi[A-Za-z0-9_\\-.]+)").matcher(page);
        if (!mk.find() || !mj.find()) {
            throw new Exception("apikey/JWT tidak ditemukan");
        }
        Map<String, String> h = new HashMap<>();
        h.put("Authorization", mj.group(1));
        h.put("apikey", mk.group(1));
        String json = httpGet("https://toutatis.rctiplus.com/video/live/api/v1/live/"
                + IDS.get(prefix) + "/url?appierid=", h, true);
        String murl = new JSONObject(json).getJSONObject("data").getString("url");
        String text = httpGet(murl, null, true);
        Master m = new Master();
        m.url = murl;
        m.mintedAt = System.currentTimeMillis() / 1000;
        m.exp = parseExp(murl, m.mintedAt + 3600);
        for (String ln : text.split("\n")) {
            String s = ln.trim();
            if (s.isEmpty() || s.startsWith("#")) {
                continue;
            }
            m.variants.put(basename(s), resolveRelative(murl, s));
        }
        MASTERS.put(prefix, m);
        Log.w("TVFake", "PocliveMinter mint " + prefix + " expIn=" + (m.exp - m.mintedAt) + "s variants=" + m.variants.size());
        return m;
    }

    private static boolean stale(Master m, String prefix, long now) {
        if (m == null) {
            return true;
        }
        if (m.exp - now <= 600) {
            return true;
        }
        // GTV/iNews: guest limited viewing — mint ulang tiap 9 menit saat dipakai
        if ((prefix.equals("gtv") || prefix.equals("inews")) && now - m.mintedAt > 540) {
            return true;
        }
        return false;
    }

    private static final ConcurrentHashMap<String, String[]> CHUNK_CACHE = new ConcurrentHashMap<>();

    /** Sesi chunklist_w..._sleng (Metro/detik) kedaluwarsa dalam hitungan detik:
     *  ambil master terbaru (cache 5 dtk) lalu cocokkan varian dari suffix bitrate. */
    private static String resolveChunklist(String url) throws Exception {
        int slash = url.lastIndexOf('/');
        String dir = url.substring(0, slash + 1);
        String masterUrl = dir + "playlist.m3u8";
        long now = System.currentTimeMillis() / 1000;
        String[] ent = CHUNK_CACHE.get(masterUrl);
        String text;
        if (ent != null && now - Long.parseLong(ent[0]) < 5) {
            text = ent[1];
        } else {
            text = httpGet(masterUrl, null, false);
            CHUNK_CACHE.put(masterUrl, new String[]{String.valueOf(now), text});
        }
        String file = basename(url);
        int bi = file.indexOf("_b");
        String suffix = bi >= 0 ? file.substring(bi) : file;
        for (String ln : text.split("\n")) {
            String s = ln.trim();
            if (!s.isEmpty() && !s.startsWith("#") && s.endsWith(suffix)) {
                return resolveRelative(masterUrl, s);
            }
        }
        return url;
    }

    /** Dipanggil LocalProxy.serve() sebelum fetch upstream. Tidak pernah throw. */
    public static String resolve(String url) {
        try {
            if (url == null) {
                return url;
            }
            if (url.contains("chunklist_w") && url.contains("_sleng")) {
                try {
                    String fresh = resolveChunklist(url);
                    if (fresh != null) {
                        return fresh;
                    }
                } catch (Throwable t) {
                    Log.w("TVFake", "chunklist resolve gagal, pakai URL asli: " + t);
                }
                return url;
            }
            if (!url.contains("poclive.rctiplus.id")) {
                return url;
            }
            long now = System.currentTimeMillis() / 1000;
            String file = basename(url);
            String prefix = prefixOf(file);
            if (prefix == null) {
                return url;
            }
            synchronized (LOCK) {
                Master m = MASTERS.get(prefix);
                if (stale(m, prefix, now)) {
                    m = mintMaster(prefix);
                }
                if (file.endsWith("-sdi.m3u8")) {
                    return m.url;
                }
                if (file.contains("-avc1_")) {
                    String v = m.variants.get(file);
                    return v != null ? v : url;
                }
                if (file.endsWith(".ts")) {
                    int b = file.indexOf("-begin=");
                    if (b < 0) {
                        return url;
                    }
                    String varBase = file.substring(0, b) + ".m3u8";
                    String varUrl = m.variants.get(varBase);
                    if (varUrl == null) {
                        return url;
                    }
                    String cacheKey = prefix + "/" + varBase;
                    String media = VARIANT_TEXT.get(cacheKey);
                    Long at = VARIANT_TEXT_AT.get(cacheKey);
                    if (media == null || at == null || now - at > 30) {
                        media = httpGet(varUrl, null, true);
                        VARIANT_TEXT.put(cacheKey, media);
                        VARIANT_TEXT_AT.put(cacheKey, now);
                    }
                    String lastSeg = null;
                    for (String ln : media.split("\n")) {
                        String s = ln.trim();
                        if (!s.isEmpty() && !s.startsWith("#")) {
                            lastSeg = resolveRelative(varUrl, s);
                            if (basename(s).equals(file)) {
                                return lastSeg;
                            }
                        }
                    }
                    // Segmen yang diminta sudah keluar dari window playlist baru:
                    // pakai segmen terbaru agar tidak mati karena 403 token lama.
                    return lastSeg != null ? lastSeg : url;
                }
                return url;
            }
        } catch (Throwable t) {
            Log.w("TVFake", "PocliveMinter.resolve gagal, pakai URL asli: " + t);
            return url;
        }
    }
}
