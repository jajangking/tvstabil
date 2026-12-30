package id.tvstabil.player;

import android.util.Base64;
import android.util.Log;
import java.io.BufferedReader;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.InetAddress;
import java.net.ServerSocket;
import java.net.Socket;
import java.net.URL;
import java.nio.charset.Charset;
import java.security.MessageDigest;
import java.util.ArrayDeque;
import java.util.Arrays;
import java.util.Comparator;
import java.util.Deque;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* loaded from: classes.dex */
public class LocalProxy {
    private static final Pattern URI_ATTR = Pattern.compile("URI=\"([^\"]+)\"");
    private Thread acceptThread;
    private final File cacheDir;
    private ServerSocket server;
    private volatile boolean running = false;
    private ExecutorService exec = Executors.newCachedThreadPool();
    private volatile long maxBandwidth = 2500000;
    private volatile int maxHeight = 540;
    private final Object pruneLock = new Object();
    private final Deque<long[]> speedSamples = new ArrayDeque();
    private final Map<String, String> cookieJar = new ConcurrentHashMap();

    private void captureCookies(HttpURLConnection httpURLConnection, String str) {
        try {
            List<String> list = httpURLConnection.getHeaderFields().get("Set-Cookie");
            if (list != null && !list.isEmpty()) {
                StringBuilder sb = new StringBuilder();
                for (String str2 : list) {
                    int indexOf = str2.indexOf(59);
                    if (indexOf >= 0) {
                        str2 = str2.substring(0, indexOf);
                    }
                    String trim = str2.trim();
                    if (sb.length() > 0) {
                        sb.append("; ");
                    }
                    sb.append(trim);
                }
                if (sb.length() > 0) {
                    this.cookieJar.put(str, sb.toString());
                }
            }
        } catch (Throwable th) {
        }
    }

    private void addSample(int i) {
        if (i <= 0) {
            return;
        }
        long currentTimeMillis = System.currentTimeMillis();
        synchronized (this.speedSamples) {
            this.speedSamples.addLast(new long[]{currentTimeMillis, i});
            while (!this.speedSamples.isEmpty() && this.speedSamples.peekFirst()[0] < currentTimeMillis - 10000) {
                this.speedSamples.pollFirst();
            }
        }
    }

    public long getSpeedBps() {
        long j;
        long currentTimeMillis = System.currentTimeMillis();
        synchronized (this.speedSamples) {
            while (!this.speedSamples.isEmpty() && this.speedSamples.peekFirst()[0] < currentTimeMillis - 5000) {
                this.speedSamples.pollFirst();
            }
            Iterator<long[]> it = this.speedSamples.iterator();
            j = 0;
            while (it.hasNext()) {
                j += it.next()[1];
            }
        }
        return (j * 8) / 5;
    }

    public LocalProxy(File file) {
        this.cacheDir = file;
        if (this.cacheDir == null || this.cacheDir.exists()) {
            return;
        }
        this.cacheDir.mkdirs();
    }

    public void setQuality(long j, int i) {
        this.maxBandwidth = j;
        this.maxHeight = i;
    }

    private File cacheFileFor(String str) {
        if (this.cacheDir == null) {
            return null;
        }
        try {
            byte[] digest = MessageDigest.getInstance("SHA-256").digest(str.getBytes(Charset.forName("UTF-8")));
            StringBuilder sb = new StringBuilder();
            for (byte b : digest) {
                sb.append(String.format("%02x", Byte.valueOf(b)));
            }
            return new File(this.cacheDir, sb.toString() + ".bin");
        } catch (Throwable th) {
            return null;
        }
    }

    private String guessContentType(String str, String str2) {
        if (str2 != null && str2.contains("/") && !"application/octet-stream".equals(str2)) {
            return str2;
        }
        String lowerCase = str.toLowerCase(Locale.ROOT);
        int indexOf = lowerCase.indexOf(63);
        if (indexOf >= 0) {
            lowerCase = lowerCase.substring(0, indexOf);
        }
        return lowerCase.endsWith(".ts") ? "video/MP2T" : lowerCase.endsWith(".m4s") ? "video/iso.segment" : lowerCase.endsWith(".mp4") ? "video/mp4" : lowerCase.endsWith(".aac") ? "audio/aac" : lowerCase.endsWith(".mp3") ? "audio/mpeg" : lowerCase.endsWith(".vtt") ? "text/vtt" : str2 != null ? str2 : "application/octet-stream";
    }

    private void pruneCache() {
        File[] listFiles;
        if (this.cacheDir == null) {
            return;
        }
        synchronized (this.pruneLock) {
            try {
                listFiles = this.cacheDir.listFiles();
            } catch (Throwable th) {
            }
            if (listFiles == null) {
                return;
            }
            long j = 0;
            for (File file : listFiles) {
                if (file.isFile()) {
                    j += file.length();
                }
            }
            if (j <= 83886080) {
                return;
            }
            Arrays.sort(listFiles, new Comparator<File>() { // from class: id.tvstabil.player.LocalProxy.1
                @Override // java.util.Comparator
                public int compare(File file2, File file3) {
                    return Long.compare(file2.lastModified(), file3.lastModified());
                }
            });
            for (File file2 : listFiles) {
                if (j <= 83886080) {
                    break;
                }
                long length = file2.length();
                if (file2.delete()) {
                    j -= length;
                }
            }
        }
    }

    public synchronized boolean start() {
        if (this.running) {
            return true;
        }
        try {
            this.server = new ServerSocket(0, 50, InetAddress.getByName("127.0.0.1"));
            this.running = true;
            this.acceptThread = new Thread(new Runnable() { // from class: id.tvstabil.player.LocalProxy.2
                @Override // java.lang.Runnable
                public void run() {
                    while (LocalProxy.this.running) {
                        try {
                            final Socket accept = LocalProxy.this.server.accept();
                            LocalProxy.this.exec.execute(new Runnable() { // from class: id.tvstabil.player.LocalProxy.2.1
                                @Override // java.lang.Runnable
                                public void run() {
                                    LocalProxy.this.handle(accept);
                                }
                            });
                        } catch (Throwable th) {
                            if (!LocalProxy.this.running) {
                                return;
                            }
                        }
                    }
                }
            }, "tvstabil-proxy-accept");
            this.acceptThread.start();
            return true;
        } catch (Throwable th) {
            return false;
        }
    }

    public synchronized void stop() {
        this.running = false;
        try {
            if (this.server != null) {
                this.server.close();
            }
        } catch (Throwable th) {
        }
        if (this.exec != null) {
            this.exec.shutdownNow();
        }
    }

    public int port() {
        if (this.server != null) {
            return this.server.getLocalPort();
        }
        return -1;
    }

    public String urlFor(String str, String str2, String str3) {
        StringBuilder append = new StringBuilder().append(str).append("\n");
        if (str2 == null) {
            str2 = "";
        }
        StringBuilder append2 = append.append(str2).append("\n");
        if (str3 == null) {
            str3 = "";
        }
        return "http://127.0.0.1:" + port() + "/p/" + Base64.encodeToString(append2.append(str3).toString().getBytes(Charset.forName("UTF-8")), 10);
    }

    private static class Target {
        String referrer;
        String ua;
        String url;

        private Target() {
        }
    }

    private Target decodeToken(String str) {
        try {
            String[] split = new String(Base64.decode(str, 8), Charset.forName("UTF-8")).split("\n", -1);
            Target target = new Target();
            target.url = split.length > 0 ? split[0] : "";
            target.ua = split.length > 1 ? split[1] : "";
            target.referrer = split.length > 2 ? split[2] : "";
            return target;
        } catch (Throwable th) {
            return null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void handle(Socket socket) {
        try {
            try {
                socket.setSoTimeout(20000);
                BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(socket.getInputStream(), Charset.forName("ISO-8859-1")));
                String readLine = bufferedReader.readLine();
                if (readLine == null) {
                    socket.close();
                    try {
                        socket.close();
                        return;
                    } catch (Throwable th) {
                        return;
                    }
                }
                String str = null;
                while (true) {
                    String readLine2 = bufferedReader.readLine();
                    if (readLine2 == null || readLine2.length() <= 0) {
                        break;
                    }
                    int indexOf = readLine2.indexOf(58);
                    if (indexOf > 0 && "range".equals(readLine2.substring(0, indexOf).trim().toLowerCase(Locale.ROOT))) {
                        str = readLine2.substring(indexOf + 1).trim();
                    }
                }
                String[] split = readLine.split(" ");
                if (split.length >= 2 && "GET".equals(split[0])) {
                    String str2 = split[1];
                    int indexOf2 = str2.indexOf(63);
                    if (indexOf2 >= 0) {
                        str2 = str2.substring(0, indexOf2);
                    }
                    Target decodeToken = decodeToken(str2.startsWith("/p/") ? str2.substring(3) : "");
                    if (decodeToken != null && decodeToken.url.length() != 0) {
                        serve(socket, decodeToken, str);
                        socket.close();
                        return;
                    }
                    writeSimple(socket, 404, "Not Found", "bad token");
                    try {
                        socket.close();
                        return;
                    } catch (Throwable th2) {
                        return;
                    }
                }
                writeSimple(socket, 405, "Method Not Allowed", "GET only");
                try {
                    socket.close();
                } catch (Throwable th3) {
                }
            } catch (Throwable th4) {
            }
        } catch (Throwable th5) {
            try {
                Log.w("TVProxy", "handle error", th5);
                try {
                    writeSimple(socket, 502, "Bad Gateway", String.valueOf(th5));
                } catch (Throwable th6) {
                }
                socket.close();
            } catch (Throwable th7) {
                try {
                    socket.close();
                } catch (Throwable th8) {
                }
                throw th7;
            }
        }
    }

    private void serve(Socket socket, Target target, String str) throws Exception {
        File file;
        File file2;
        HttpURLConnection httpURLConnection = (HttpURLConnection) new URL(target.url).openConnection();
        boolean contains = target.url.toLowerCase(Locale.ROOT).contains(".m3u8");
        httpURLConnection.setConnectTimeout(contains ? 6000 : 15000);
        httpURLConnection.setReadTimeout(contains ? 10000 : 30000);
        httpURLConnection.setInstanceFollowRedirects(true);
        String host = httpURLConnection.getURL().getHost();
        String str2 = this.cookieJar.get(host);
        if (str2 != null && str2.length() > 0) {
            httpURLConnection.setRequestProperty("Cookie", str2);
        }
        if (target.ua != null && target.ua.length() > 0) {
            httpURLConnection.setRequestProperty("User-Agent", target.ua);
        }
        if (target.referrer != null && target.referrer.length() > 0) {
            httpURLConnection.setRequestProperty("Referer", target.referrer);
        }
        if (str != null && str.length() > 0) {
            httpURLConnection.setRequestProperty("Range", str);
        }
        int responseCode = httpURLConnection.getResponseCode();
        captureCookies(httpURLConnection, host);
        Log.w("TVProxy", host + " -> " + responseCode + " " + target.url);
        String contentType = httpURLConnection.getContentType();
        boolean contains2 = target.url.toLowerCase(Locale.ROOT).contains(".m3u8");
        OutputStream outputStream = socket.getOutputStream();
        if (contains2 && responseCode >= 200 && responseCode < 300) {
            InputStream inputStream = httpURLConnection.getInputStream();
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            byte[] bArr = new byte[8192];
            int i = 0;
            do {
                int read = inputStream.read(bArr);
                if (read <= 0) {
                    break;
                }
                addSample(read);
                byteArrayOutputStream.write(bArr, 0, read);
                i += read;
            } while (i <= 4194304);
            inputStream.close();
            byte[] bytes = rewritePlaylist(new String(byteArrayOutputStream.toByteArray(), Charset.forName("UTF-8")), target).getBytes(Charset.forName("UTF-8"));
            writeHead(outputStream, responseCode, "application/vnd.apple.mpegurl", bytes.length, httpURLConnection);
            outputStream.write(bytes);
            outputStream.flush();
            return;
        }
        FileOutputStream fileOutputStream = null;
        if (str == null && responseCode >= 200 && responseCode < 300) {
            file = cacheFileFor(target.url);
        } else {
            file = null;
        }
        if (file != null && file.exists() && file.length() > 0) {
            writeHead(outputStream, 200, guessContentType(target.url, contentType), file.length(), null);
            FileInputStream fileInputStream = new FileInputStream(file);
            byte[] bArr2 = new byte[16384];
            while (true) {
                int read2 = fileInputStream.read(bArr2);
                if (read2 <= 0) {
                    fileInputStream.close();
                    outputStream.flush();
                    return;
                }
                outputStream.write(bArr2, 0, read2);
            }
        } else {
            InputStream errorStream = responseCode >= 400 ? httpURLConnection.getErrorStream() : httpURLConnection.getInputStream();
            writeHead(outputStream, responseCode, contentType == null ? "application/octet-stream" : contentType, httpURLConnection.getContentLengthLong(), httpURLConnection);
            if (file != null && errorStream != null) {
                try {
                    file2 = new File(this.cacheDir, file.getName() + ".tmp");
                    try {
                        fileOutputStream = new FileOutputStream(file2);
                    } catch (Throwable th) {
                    }
                } catch (Throwable th2) {
                    file2 = null;
                }
            } else {
                file2 = null;
            }
            if (errorStream != null) {
                byte[] bArr3 = new byte[16384];
                while (true) {
                    try {
                        int read3 = errorStream.read(bArr3);
                        if (read3 <= 0) {
                            break;
                        }
                        addSample(read3);
                        outputStream.write(bArr3, 0, read3);
                        if (fileOutputStream != null) {
                            fileOutputStream.write(bArr3, 0, read3);
                        }
                    } finally {
                    }
                }
                errorStream.close();
                if (fileOutputStream != null) {
                    try {
                        fileOutputStream.close();
                    } catch (Throwable th3) {
                    }
                    try {
                        file2.renameTo(file);
                    } catch (Throwable th4) {
                    }
                    pruneCache();
                }
            }
            outputStream.flush();
        }
    }

    private long bandwidthOf(String str) {
        Matcher matcher = Pattern.compile("BANDWIDTH=(\\d+)").matcher(str);
        if (matcher.find()) {
            try {
                return Long.parseLong(matcher.group(1));
            } catch (Throwable th) {
            }
        }
        Matcher matcher2 = Pattern.compile("AVERAGE-BANDWIDTH=(\\d+)").matcher(str);
        if (matcher2.find()) {
            try {
                return Long.parseLong(matcher2.group(1));
            } catch (Throwable th2) {
                return 0L;
            }
        }
        return 0L;
    }

    private int heightOf(String str) {
        Matcher matcher = Pattern.compile("RESOLUTION=\\d+x(\\d+)").matcher(str);
        if (matcher.find()) {
            try {
                return Integer.parseInt(matcher.group(1));
            } catch (Throwable th) {
                return 0;
            }
        }
        return 0;
    }

    private boolean variantKept(String str) {
        long bandwidthOf = bandwidthOf(str);
        int heightOf = heightOf(str);
        if (this.maxBandwidth <= 0 || bandwidthOf <= this.maxBandwidth) {
            return this.maxHeight <= 0 || heightOf <= this.maxHeight;
        }
        return false;
    }

    private String rewritePlaylist(String str, Target target) {
        int i;
        int i2;
        String[] split = str.split("\n", -1);
        int length = split.length;
        int i3 = 0;
        boolean z = false;
        boolean z2 = false;
        while (true) {
            i = 1;
            if (i3 >= length) {
                break;
            }
            String trim = split[i3].trim();
            if (trim.startsWith("#EXT-X-STREAM-INF")) {
                if (variantKept(trim)) {
                    z = true;
                    z2 = true;
                } else {
                    z = true;
                }
            }
            i3++;
        }
        StringBuilder sb = new StringBuilder();
        int length2 = split.length;
        int i4 = 0;
        int i5 = 0;
        while (i4 < length2) {
            String trim2 = split[i4].trim();
            if (trim2.length() == 0) {
                sb.append("\n");
                i2 = length2;
            } else if (trim2.startsWith("#EXT-X-STREAM-INF")) {
                int i6 = (z && z2 && !variantKept(trim2)) ? 0 : i;
                int i7 = i6 ^ 1;
                if (i6 != 0) {
                    sb.append(trim2).append("\n");
                }
                i2 = length2;
                i5 = i7;
            } else {
                if (!trim2.startsWith("#EXT-X-I-FRAME-STREAM-INF")) {
                    i2 = length2;
                } else {
                    long bandwidthOf = bandwidthOf(trim2);
                    i2 = length2;
                    if (this.maxBandwidth > 0 && bandwidthOf > this.maxBandwidth) {
                    }
                }
                if (trim2.startsWith("#")) {
                    Matcher matcher = URI_ATTR.matcher(trim2);
                    StringBuffer stringBuffer = new StringBuffer();
                    while (matcher.find()) {
                        matcher.appendReplacement(stringBuffer, Matcher.quoteReplacement("URI=\"" + urlFor(resolve(target.url, matcher.group(i)), target.ua, target.referrer) + "\""));
                        i = 1;
                    }
                    matcher.appendTail(stringBuffer);
                    sb.append(stringBuffer.toString()).append("\n");
                } else if (i5 != 0) {
                    i5 = 0;
                } else {
                    sb.append(urlFor(resolve(target.url, trim2), target.ua, target.referrer)).append("\n");
                }
            }
            i4++;
            length2 = i2;
            i = 1;
        }
        return sb.toString();
    }

    private String resolve(String str, String str2) {
        try {
            return new URL(new URL(str), str2).toString();
        } catch (Throwable th) {
            return str2;
        }
    }

    private void writeHead(OutputStream outputStream, int i, String str, long j, HttpURLConnection httpURLConnection) throws Exception {
        StringBuilder sb = new StringBuilder();
        sb.append("HTTP/1.1 ").append(i).append(" OK\r\n");
        sb.append("Content-Type: ").append(str).append("\r\n");
        if (j >= 0) {
            sb.append("Content-Length: ").append(j).append("\r\n");
        }
        if (httpURLConnection != null) {
            String headerField = httpURLConnection.getHeaderField("Accept-Ranges");
            if (headerField != null) {
                sb.append("Accept-Ranges: ").append(headerField).append("\r\n");
            }
            String headerField2 = httpURLConnection.getHeaderField("ETag");
            if (headerField2 != null) {
                sb.append("ETag: ").append(headerField2).append("\r\n");
            }
        }
        sb.append("Connection: close\r\n");
        sb.append("Cache-Control: no-cache\r\n");
        sb.append("\r\n");
        outputStream.write(sb.toString().getBytes(Charset.forName("ISO-8859-1")));
    }

    private void writeSimple(Socket socket, int i, String str, String str2) throws Exception {
        OutputStream outputStream = socket.getOutputStream();
        byte[] bytes = str2.getBytes(Charset.forName("UTF-8"));
        outputStream.write(("HTTP/1.1 " + i + " " + str + "\r\nContent-Type: text/plain\r\nContent-Length: " + bytes.length + "\r\nConnection: close\r\n\r\n").getBytes(Charset.forName("ISO-8859-1")));
        outputStream.write(bytes);
        outputStream.flush();
    }
}
