package id.tvstabil.player;

import android.R;
import android.app.Activity;
import android.app.AlarmManager;
import android.app.AlertDialog;
import android.app.PendingIntent;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.content.pm.PackageInstaller;
import android.content.res.Configuration;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Color;
import android.graphics.Matrix;
import android.graphics.SurfaceTexture;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.StateListDrawable;
import android.media.AudioAttributes;
import android.media.MediaPlayer;
import android.net.ConnectivityManager;
import android.net.Network;
import android.net.NetworkCapabilities;
import android.net.TrafficStats;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.PowerManager;
import android.os.Process;
import android.text.TextUtils;
import android.util.Base64;
import android.util.Log;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.Surface;
import android.view.TextureView;
import android.view.View;
import android.view.ViewGroup;
import android.webkit.WebResourceError;
import android.webkit.WebResourceRequest;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.AdapterView;
import android.widget.ArrayAdapter;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.ProgressBar;
import android.widget.TextView;
import android.widget.Toast;
import java.io.BufferedInputStream;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.OutputStream;
import java.lang.Thread;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import org.json.JSONObject;

/* loaded from: classes.dex */
public class MainActivity extends Activity implements TextureView.SurfaceTextureListener {
    private static final String[] MIRRORS = {"https://iptv-org.github.io/iptv/countries/id.m3u", "https://raw.githubusercontent.com/iptv-org/iptv/master/countries/id.m3u"};
    private static final int VERSION_CODE = 7;
    private ArrayAdapter<Channel> adapter;
    private LinearLayout bodyLayout;
    private LinearLayout chipsRow;
    private TextView connectionView;
    private LinearLayout controlsBar;
    private TextView errorView;
    private LinearLayout headerBar;
    private LinearLayout hudPanel;
    private ListView listView;
    private ProgressBar loadingBar;
    private TextView nowView;
    private ArrayAdapter<Channel> overlayAdapter;
    private ListView overlayList;
    private LinearLayout overlayPanel;
    private Button playPauseBtn;
    private MediaPlayer player;
    private FrameLayout playerBox;
    private Surface playerSurface;
    private SharedPreferences prefs;
    private LocalProxy proxy;
    private LinearLayout rootView;
    private LinearLayout sidePanel;
    private TextView statusView;
    private TextureView surfaceView;
    private PowerManager.WakeLock wakeLock;
    private WebView webView;
    private Handler mainHandler = new Handler(Looper.getMainLooper());
    private ExecutorService refreshExec = Executors.newSingleThreadExecutor();
    private ExecutorService logoExec = Executors.newFixedThreadPool(3);
    private Map<String, Bitmap> logoCache = new ConcurrentHashMap();
    private List<Channel> allChannels = new ArrayList();
    private List<Channel> visibleChannels = new ArrayList();
    private Set<String> wantedIds = new HashSet();
    private List<String> wantedOrder = new ArrayList();
    private int lastOrientation = -1;
    private Set<String> favoriteKeys = new HashSet();
    private boolean surfaceReady = false;
    private boolean isPlaying = false;
    private boolean playbackFailed = false;
    private boolean fullscreen = false;
    private boolean safeMode = false;
    private int videoW = 0;
    private int videoH = 0;
    private Channel current = null;
    private int retryCount = 0;
    private int autoFailStreak = 0;
    private Set<String> triedUrls = new HashSet();
    private long lastBackMs = 0;
    private boolean proxyOk = false;
    private boolean proxyStage = false;
    private long lastActivityMs = System.currentTimeMillis();
    private boolean dialogShowing = false;
    private Set<String> deadHosts = new HashSet();
    private long lastRxBytes = -1;
    private long lastRxTimeMs = 0;
    private boolean userPaused = false;
    private int lastPos = -1;
    private long lastPosChangeMs = 0;
    private int stallRecoveries = 0;
    private Runnable retryRunnable = new Runnable() { // from class: id.tvstabil.player.MainActivity.1
        @Override // java.lang.Runnable
        public void run() {
            if (MainActivity.this.current != null && !MainActivity.this.isPlaying) {
                MainActivity.this.playChannel(MainActivity.this.current, false);
            }
        }
    };
    private Runnable hideUiRunnable = new Runnable() { // from class: id.tvstabil.player.MainActivity.2
        @Override // java.lang.Runnable
        public void run() {
            if (MainActivity.this.fullscreen) {
                if (MainActivity.this.dialogShowing) {
                    MainActivity.this.mainHandler.postDelayed(this, 1000L);
                    return;
                }
                if (MainActivity.this.loadingBar == null || MainActivity.this.loadingBar.getVisibility() != 0) {
                    long currentTimeMillis = System.currentTimeMillis() - MainActivity.this.lastActivityMs;
                    if (currentTimeMillis >= 4000) {
                        MainActivity.this.hideFullscreenUi();
                        return;
                    } else {
                        MainActivity.this.mainHandler.postDelayed(this, 4000 - currentTimeMillis);
                        return;
                    }
                }
                MainActivity.this.mainHandler.postDelayed(this, 2000L);
            }
        }
    };
    private Runnable hideOverlayRunnable = new Runnable() { // from class: id.tvstabil.player.MainActivity.3
        @Override // java.lang.Runnable
        public void run() {
            MainActivity.this.hideOverlay();
        }
    };
    private Runnable nextRunnable = new Runnable() { // from class: id.tvstabil.player.MainActivity.5
        @Override // java.lang.Runnable
        public void run() {
            if (!MainActivity.this.isPlaying) {
                MainActivity.this.playRelative(1, true);
            }
        }
    };
    private Runnable prepareTimeoutRunnable = new Runnable() { // from class: id.tvstabil.player.MainActivity.6
        @Override // java.lang.Runnable
        public void run() {
            if (MainActivity.this.current != null && !MainActivity.this.isPlaying && !MainActivity.this.userPaused) {
                MainActivity.this.setStatus("Memuat terlalu lama — mencoba lagi…");
                try {
                    if (MainActivity.this.player != null) {
                        MainActivity.this.player.reset();
                    }
                } catch (Throwable th) {
                }
                MainActivity.this.handlePlaybackError();
            }
        }
    };
    private Runnable stallRunnable = new Runnable() { // from class: id.tvstabil.player.MainActivity.7
        @Override // java.lang.Runnable
        public void run() {
            MainActivity.this.updateConnectionStatus();
            MainActivity.this.checkStall();
            MainActivity.this.mainHandler.postDelayed(this, 3000L);
        }
    };
    private ConnectivityManager.NetworkCallback networkCallback = new ConnectivityManager.NetworkCallback() { // from class: id.tvstabil.player.MainActivity.8
        @Override // android.net.ConnectivityManager.NetworkCallback
        public void onAvailable(Network network) {
            MainActivity.this.mainHandler.post(new Runnable() { // from class: id.tvstabil.player.MainActivity.8.1
                @Override // java.lang.Runnable
                public void run() {
                    MainActivity.this.updateConnectionStatus();
                    if (MainActivity.this.current != null && MainActivity.this.playbackFailed && !MainActivity.this.isPlaying) {
                        MainActivity.this.setStatus("Koneksi kembali — mencoba memutar lagi…");
                        MainActivity.this.retryCount = 0;
                        MainActivity.this.playChannel(MainActivity.this.current, false);
                    }
                }
            });
        }

        @Override // android.net.ConnectivityManager.NetworkCallback
        public void onLost(Network network) {
            MainActivity.this.mainHandler.post(new Runnable() { // from class: id.tvstabil.player.MainActivity.8.2
                @Override // java.lang.Runnable
                public void run() {
                    MainActivity.this.updateConnectionStatus();
                }
            });
        }

        @Override // android.net.ConnectivityManager.NetworkCallback
        public void onCapabilitiesChanged(Network network, NetworkCapabilities networkCapabilities) {
            MainActivity.this.mainHandler.post(new Runnable() { // from class: id.tvstabil.player.MainActivity.8.3
                @Override // java.lang.Runnable
                public void run() {
                    MainActivity.this.updateConnectionStatus();
                }
            });
        }
    };
    private final BroadcastReceiver configReceiver = new BroadcastReceiver() { // from class: id.tvstabil.player.MainActivity.9
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            MainActivity.this.handleConfigIntent(intent);
        }
    };
    private final List<String> recentErrors = Collections.synchronizedList(new ArrayList());
    private String currentFilter = "Semua";

    private String hostOf(String str) {
        try {
            String host = Uri.parse(str).getHost();
            return host != null ? host.toLowerCase(Locale.ROOT) : "";
        } catch (Throwable th) {
            return "";
        }
    }

    private boolean isProxyHopeless(String str) {
        String hostOf = hostOf(str);
        return hostOf.contains("cnbcindonesia.com") || hostOf.contains("video.detik.com") || hostOf.contains("bpmedialive.com");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void hideFullscreenUi() {
        this.mainHandler.removeCallbacks(this.hideUiRunnable);
        if (this.hudPanel != null) {
            this.hudPanel.setVisibility(8);
        }
        if (this.controlsBar != null) {
            this.controlsBar.setVisibility(8);
        }
        if (this.overlayPanel != null) {
            this.overlayPanel.setVisibility(8);
        }
        if (this.surfaceView != null) {
            this.surfaceView.requestFocus();
        }
    }

    private void showFullscreenUi(boolean z) {
        if (this.hudPanel != null) {
            this.hudPanel.setVisibility(0);
        }
        if (this.controlsBar != null) {
            this.controlsBar.setVisibility(0);
        }
        this.mainHandler.removeCallbacks(this.hideUiRunnable);
        if (this.fullscreen) {
            this.mainHandler.postDelayed(this.hideUiRunnable, 4000L);
        }
        if (z) {
            showOverlay(false);
        }
    }

    private void showHud() {
        if (this.fullscreen) {
            showFullscreenUi(false);
        } else if (this.hudPanel != null) {
            this.hudPanel.setVisibility(0);
            this.mainHandler.removeCallbacks(this.hideUiRunnable);
        }
    }

    private void showControls() {
        if (this.controlsBar == null) {
            return;
        }
        this.controlsBar.setVisibility(0);
        this.mainHandler.removeCallbacks(this.hideUiRunnable);
        if (this.fullscreen) {
            this.mainHandler.postDelayed(this.hideUiRunnable, 4000L);
        }
    }

    private boolean isOverlayVisible() {
        return this.overlayPanel != null && this.overlayPanel.getVisibility() == 0;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void hideOverlay() {
        if (this.overlayPanel != null) {
            this.overlayPanel.setVisibility(8);
        }
        this.mainHandler.removeCallbacks(this.hideOverlayRunnable);
    }

    private void showOverlay(boolean z) {
        final int i;
        if (this.overlayPanel == null || this.overlayList == null) {
            return;
        }
        this.overlayPanel.setVisibility(0);
        if (this.controlsBar != null) {
            this.controlsBar.bringToFront();
        }
        if (this.overlayAdapter != null) {
            this.overlayAdapter.notifyDataSetChanged();
        }
        if (this.current != null) {
            i = 0;
            while (i < this.visibleChannels.size()) {
                if (this.visibleChannels.get(i).url.equals(this.current.url)) {
                    break;
                } else {
                    i++;
                }
            }
        }
        i = -1;
        if (i >= 0) {
            this.overlayList.setSelection(i);
            this.overlayList.setItemChecked(i, true);
            this.overlayList.post(new Runnable() { // from class: id.tvstabil.player.MainActivity.4
                @Override // java.lang.Runnable
                public void run() {
                    MainActivity.this.overlayList.setSelection(i);
                    MainActivity.this.overlayList.setItemChecked(i, true);
                }
            });
        }
        if (this.hudPanel != null) {
            this.hudPanel.setVisibility(0);
        }
        if (this.controlsBar != null) {
            this.controlsBar.setVisibility(0);
        }
        this.mainHandler.removeCallbacks(this.hideUiRunnable);
        this.mainHandler.postDelayed(this.hideUiRunnable, 4000L);
        if (z) {
            this.overlayList.requestFocus();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void checkStall() {
        long currentTimeMillis = System.currentTimeMillis();
        if (this.player == null || this.current == null || !this.isPlaying || this.userPaused) {
            this.lastPos = -1;
            this.lastPosChangeMs = currentTimeMillis;
            return;
        }
        try {
            int currentPosition = this.player.getCurrentPosition();
            if (currentPosition != this.lastPos) {
                this.lastPos = currentPosition;
                this.lastPosChangeMs = currentTimeMillis;
            } else if (currentTimeMillis - this.lastPosChangeMs > 12000) {
                this.lastPosChangeMs = currentTimeMillis;
                logError("STALL " + this.current.name);
                setStatus("Sinyal lemah — gambar " + this.current.name + " macet");
                showHud();
            }
        } catch (Throwable th) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void applyQuality(String str, boolean z) {
        if (z) {
            this.prefs.edit().putString("quality", str).apply();
        }
        if (this.proxy != null) {
            if ("terbaik".equals(str)) {
                this.proxy.setQuality(0L, 0);
            } else if ("sedang".equals(str)) {
                this.proxy.setQuality(5000000L, 720);
            } else {
                this.proxy.setQuality(2500000L, 540);
            }
        }
        if (z && this.current != null && !this.userPaused) {
            playChannel(this.current, false);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String qualityLabel() {
        String string = this.prefs.getString("quality", "hemat");
        return "terbaik".equals(string) ? "Terbaik (tanpa batas)" : "sedang".equals(string) ? "Sedang (maks 720p)" : "Hemat (maks 540p)";
    }

    /* JADX WARN: Removed duplicated region for block: B:17:0x0043 A[RETURN] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private long measuredSpeedBps() {
        long j;
        try {
            long uidRxBytes = TrafficStats.getUidRxBytes(Process.myUid());
            long currentTimeMillis = System.currentTimeMillis();
            if (uidRxBytes >= 0) {
                if (this.lastRxBytes >= 0 && this.lastRxTimeMs > 0 && currentTimeMillis > this.lastRxTimeMs) {
                    long j2 = uidRxBytes - this.lastRxBytes;
                    if (j2 >= 0) {
                        j = ((j2 * 8) * 1000) / (currentTimeMillis - this.lastRxTimeMs);
                        this.lastRxBytes = uidRxBytes;
                        this.lastRxTimeMs = currentTimeMillis;
                        if (j >= 0) {
                            return j;
                        }
                    }
                }
                j = -1;
                this.lastRxBytes = uidRxBytes;
                this.lastRxTimeMs = currentTimeMillis;
                if (j >= 0) {
                }
            }
        } catch (Throwable th) {
        }
        if (this.proxy != null) {
            return this.proxy.getSpeedBps();
        }
        return 0L;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void rebuildWantedFromAll() {
        this.wantedIds.clear();
        this.wantedOrder.clear();
        for (Channel channel : this.allChannels) {
            if (channel.f0id != null && channel.f0id.length() > 0 && !this.wantedIds.contains(channel.f0id)) {
                this.wantedIds.add(channel.f0id);
                this.wantedOrder.add(channel.f0id);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void cliLog(String str) {
        Log.i("TVStabilCLI", str);
    }

    private void logError(String str) {
        synchronized (this.recentErrors) {
            this.recentErrors.add(0, str);
            while (this.recentErrors.size() > 12) {
                this.recentErrors.remove(this.recentErrors.size() - 1);
            }
        }
        Log.w("TVStabilCLI", str);
    }

    private String describeState() {
        StringBuilder sb = new StringBuilder("STATE");
        sb.append(" ver=").append(VERSION_CODE);
        sb.append(" ch=").append(this.current != null ? this.current.name : "none");
        sb.append(" playing=").append(this.isPlaying);
        sb.append(" paused=").append(this.userPaused);
        try {
            if (this.player != null) {
                sb.append(" pos=").append(this.player.getCurrentPosition()).append("/").append(this.player.getDuration());
            }
        } catch (Throwable th) {
        }
        sb.append(" fs=").append(this.fullscreen);
        sb.append(" filter=").append(this.currentFilter);
        sb.append(" channels=").append(this.allChannels.size());
        sb.append(" speedBps=").append(measuredSpeedBps());
        sb.append(" quality=").append(this.prefs.getString("quality", "hemat"));
        sb.append(" customUrl=").append(this.prefs.getString("custom_playlist_url", "-"));
        sb.append(" configUrl=").append(this.prefs.getString("config_url", "-"));
        sb.append(" webview=").append(this.webView != null && this.webView.getVisibility() == 0);
        sb.append(" proxyStage=").append(this.proxyStage);
        return sb.toString();
    }

    private void handleCliCommand(String str) {
        try {
            String[] split = str.trim().split("\\s+", 2);
            int i = 0;
            String lowerCase = split[0].toLowerCase(Locale.ROOT);
            String trim = split.length > 1 ? split[1].trim() : "";
            if ("ping".equals(lowerCase)) {
                cliLog("PONG ver=7 channels=" + this.allChannels.size());
                return;
            }
            if ("status".equals(lowerCase)) {
                cliLog(describeState());
                return;
            }
            if ("play".equals(lowerCase)) {
                Channel channel = null;
                try {
                    int parseInt = Integer.parseInt(trim);
                    if (parseInt >= 1 && parseInt <= this.allChannels.size()) {
                        channel = this.allChannels.get(parseInt - 1);
                    }
                } catch (Throwable th) {
                }
                if (channel == null && trim.length() > 0) {
                    Iterator<Channel> it = this.allChannels.iterator();
                    while (true) {
                        if (!it.hasNext()) {
                            break;
                        }
                        Channel next = it.next();
                        if (next.name.toLowerCase(Locale.ROOT).contains(trim.toLowerCase(Locale.ROOT))) {
                            channel = next;
                            break;
                        }
                    }
                }
                if (channel != null) {
                    playChannel(channel, true);
                    cliLog("PLAY ok -> " + channel.name);
                } else {
                    cliLog("PLAY_ERROR not found: " + trim);
                }
                return;
            }
            if ("next".equals(lowerCase)) {
                playRelative(1, true);
                cliLog("NEXT -> " + (this.current != null ? this.current.name : "none"));
                return;
            }
            if ("prev".equals(lowerCase)) {
                playRelative(-1, true);
                cliLog("PREV -> " + (this.current != null ? this.current.name : "none"));
                return;
            }
            if ("reload".equals(lowerCase)) {
                refreshInBackground();
                cliLog("RELOAD started");
                return;
            }
            if ("quality".equals(lowerCase) && trim.length() > 0) {
                applyQuality(trim, true);
                cliLog("QUALITY -> " + qualityLabel());
                return;
            }
            if (!"playlist".equals(lowerCase)) {
                if ("errors".equals(lowerCase)) {
                    if (this.recentErrors.isEmpty()) {
                        cliLog("ERRORS none");
                        return;
                    }
                    Iterator<String> it2 = this.recentErrors.iterator();
                    while (it2.hasNext()) {
                        cliLog("ERR " + it2.next());
                    }
                    return;
                }
                if ("resetplaylist".equals(lowerCase)) {
                    this.prefs.edit().remove("playlist_overridden").apply();
                    try {
                        cacheFile().delete();
                    } catch (Throwable th2) {
                    }
                    loadInitialPlaylist();
                    applyFilter(this.currentFilter);
                    cliLog("RESETPLAYLIST ok channels=" + this.allChannels.size());
                    return;
                }
                if ("help".equals(lowerCase)) {
                    cliLog("CMDS ping|status|play <n|nama>|next|prev|reload|quality <hemat|sedang|terbaik>|playlist|errors|resetplaylist");
                    return;
                } else {
                    cliLog("UNKNOWN_CMD " + str);
                    return;
                }
            }
            while (i < this.allChannels.size()) {
                Channel channel2 = this.allChannels.get(i);
                i++;
                cliLog(String.format(Locale.ROOT, "CH %02d %s | %s", Integer.valueOf(i), channel2.name, channel2.url));
            }
        } catch (Throwable th3) {
            cliLog("CMD_ERROR " + th3.getMessage());
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void handleConfigIntent(Intent intent) {
        boolean z;
        if (intent == null) {
            return;
        }
        try {
            String stringExtra = intent.getStringExtra("cmd");
            if (stringExtra != null && stringExtra.length() > 0) {
                handleCliCommand(stringExtra);
            }
            String stringExtra2 = intent.getStringExtra("quality");
            if (stringExtra2 != null && stringExtra2.length() > 0) {
                applyQuality(stringExtra2, true);
            }
            String stringExtra3 = intent.getStringExtra("autoplay");
            if (stringExtra3 != null) {
                SharedPreferences.Editor edit = this.prefs.edit();
                if (!"1".equals(stringExtra3) && !"true".equalsIgnoreCase(stringExtra3)) {
                    z = false;
                    edit.putBoolean("autoplay_enabled", z).apply();
                }
                z = true;
                edit.putBoolean("autoplay_enabled", z).apply();
            }
            String stringExtra4 = intent.getStringExtra("default_url");
            if (stringExtra4 != null && stringExtra4.length() > 0) {
                this.prefs.edit().putString("last_url", stringExtra4).apply();
            }
            String stringExtra5 = intent.getStringExtra("config_url");
            if (stringExtra5 != null && stringExtra5.length() > 0) {
                this.prefs.edit().putString("config_url", stringExtra5).apply();
                checkUpdates();
            }
            String stringExtra6 = intent.getStringExtra("playlist_url");
            if (stringExtra6 != null && stringExtra6.length() > 0) {
                this.prefs.edit().putString("custom_playlist_url", stringExtra6).apply();
                setStatus("URL playlist kustom disimpan — menyegarkan dari sumber…");
                refreshInBackground();
            }
            String stringExtra7 = intent.getStringExtra("playlist_b64");
            if (stringExtra7 != null && stringExtra7.length() > 0) {
                byte[] decode = Base64.decode(stringExtra7, 0);
                List<Channel> parse = PlaylistParser.parse(new ByteArrayInputStream(decode));
                if (parse.size() >= 5) {
                    try {
                        File file = new File(getFilesDir(), "playlist_cache.tmp");
                        FileOutputStream fileOutputStream = new FileOutputStream(file);
                        fileOutputStream.write(decode);
                        fileOutputStream.close();
                        if (!file.renameTo(cacheFile())) {
                            file.delete();
                        }
                    } catch (Throwable th) {
                    }
                    this.allChannels = parse;
                    this.prefs.edit().putBoolean("playlist_overridden", true).apply();
                    rebuildWantedFromAll();
                    applyFilter(this.currentFilter);
                    setStatus("Playlist diperbarui dari jarak jauh • " + parse.size() + " channel");
                    toast("Playlist channel diperbarui");
                }
            }
        } catch (Throwable th2) {
        }
    }

    private void checkUpdates() {
        final String string = this.prefs.getString("config_url", "");
        if (string == null || string.length() == 0) {
            return;
        }
        this.refreshExec.execute(new Runnable() { // from class: id.tvstabil.player.MainActivity.10
            @Override // java.lang.Runnable
            public void run() {
                final File downloadApk;
                try {
                    String fetchText = MainActivity.this.fetchText(string, 200000);
                    if (fetchText == null) {
                        return;
                    }
                    JSONObject jSONObject = new JSONObject(fetchText);
                    int optInt = jSONObject.optInt("version_code", 0);
                    String optString = jSONObject.optString("apk_url", "");
                    String optString2 = jSONObject.optString("playlist_url", "");
                    if (optString2.length() > 0 && !optString2.equals(MainActivity.this.prefs.getString("custom_playlist_url", ""))) {
                        MainActivity.this.prefs.edit().putString("custom_playlist_url", optString2).apply();
                        MainActivity.this.mainHandler.post(new Runnable() { // from class: id.tvstabil.player.MainActivity.10.1
                            @Override // java.lang.Runnable
                            public void run() {
                                MainActivity.this.refreshInBackground();
                            }
                        });
                    }
                    if (optInt > MainActivity.VERSION_CODE && optString.length() > 0 && (downloadApk = MainActivity.this.downloadApk(optString)) != null) {
                        MainActivity.this.mainHandler.post(new Runnable() { // from class: id.tvstabil.player.MainActivity.10.2
                            @Override // java.lang.Runnable
                            public void run() {
                                MainActivity.this.promptInstallApk(downloadApk);
                            }
                        });
                    }
                } catch (Throwable th) {
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String fetchText(String str, int i) {
        try {
            HttpURLConnection httpURLConnection = (HttpURLConnection) new URL(str).openConnection();
            httpURLConnection.setConnectTimeout(10000);
            httpURLConnection.setReadTimeout(15000);
            httpURLConnection.setRequestProperty("User-Agent", "TVStabil/1.1 Android");
            if (httpURLConnection.getResponseCode() >= 200 && httpURLConnection.getResponseCode() < 300) {
                BufferedInputStream bufferedInputStream = new BufferedInputStream(httpURLConnection.getInputStream());
                ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                byte[] bArr = new byte[8192];
                int i2 = 0;
                do {
                    int read = bufferedInputStream.read(bArr);
                    if (read <= 0) {
                        break;
                    }
                    byteArrayOutputStream.write(bArr, 0, read);
                    i2 += read;
                } while (i2 <= i);
                bufferedInputStream.close();
                return new String(byteArrayOutputStream.toByteArray(), "UTF-8");
            }
            return null;
        } catch (Throwable th) {
            return null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public File downloadApk(String str) {
        try {
            HttpURLConnection httpURLConnection = (HttpURLConnection) new URL(str).openConnection();
            httpURLConnection.setConnectTimeout(15000);
            httpURLConnection.setReadTimeout(60000);
            httpURLConnection.setRequestProperty("User-Agent", "TVStabil/1.1 Android");
            if (httpURLConnection.getResponseCode() < 200 || httpURLConnection.getResponseCode() >= 300 || httpURLConnection.getContentLengthLong() > 20971520) {
                return null;
            }
            File file = new File(getCacheDir(), "update.apk");
            BufferedInputStream bufferedInputStream = new BufferedInputStream(httpURLConnection.getInputStream());
            FileOutputStream fileOutputStream = new FileOutputStream(file);
            byte[] bArr = new byte[16384];
            long j = 0;
            do {
                int read = bufferedInputStream.read(bArr);
                if (read > 0) {
                    fileOutputStream.write(bArr, 0, read);
                    j += read;
                } else {
                    bufferedInputStream.close();
                    fileOutputStream.close();
                    return file;
                }
            } while (j <= 20971520);
            bufferedInputStream.close();
            fileOutputStream.close();
            file.delete();
            return null;
        } catch (Throwable th) {
            return null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void promptInstallApk(File file) {
        boolean z;
        try {
            z = Build.VERSION.SDK_INT >= 26 ? getPackageManager().canRequestPackageInstalls() : true;
        } catch (Throwable th) {
            z = true;
        }
        try {
            if (!z) {
                setStatus("Update tersedia — izinkan instalasi dari aplikasi ini…");
                Intent intent = new Intent("android.settings.MANAGE_UNKNOWN_APP_SOURCES", Uri.parse("package:" + getPackageName()));
                intent.addFlags(268435456);
                startActivity(intent);
                return;
            }
            PackageInstaller packageInstaller = getPackageManager().getPackageInstaller();
            PackageInstaller.Session openSession = packageInstaller.openSession(packageInstaller.createSession(new PackageInstaller.SessionParams(1)));
            FileInputStream fileInputStream = new FileInputStream(file);
            OutputStream openWrite = openSession.openWrite("tvstabil.apk", 0L, file.length());
            byte[] bArr = new byte[16384];
            while (true) {
                int read = fileInputStream.read(bArr);
                if (read <= 0) {
                    openSession.fsync(openWrite);
                    openWrite.close();
                    fileInputStream.close();
                    Intent intent2 = new Intent("id.tvstabil.player.INSTALL_RESULT");
                    intent2.setPackage(getPackageName());
                    openSession.commit(PendingIntent.getBroadcast(this, 0, intent2, 167772160).getIntentSender());
                    openSession.close();
                    setStatus("Update terunduh — konfirmasi pemasangan di layar…");
                    Toast.makeText(this, "Update terunduh — konfirmasi pemasangan di layar", 1).show();
                    return;
                }
                openWrite.write(bArr, 0, read);
            }
        } catch (Throwable th2) {
            Log.e("TVStabilUpdater", "install prompt gagal", th2);
            setStatus("Gagal menyiapkan update: " + th2.getMessage());
            Toast.makeText(this, "Gagal menyiapkan update: " + th2.getMessage(), 1).show();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateConnectionStatus() {
        int parseColor;
        String str;
        String str2;
        if (this.connectionView == null) {
            return;
        }
        try {
            ConnectivityManager connectivityManager = (ConnectivityManager) getSystemService("connectivity");
            Network activeNetwork = connectivityManager != null ? connectivityManager.getActiveNetwork() : null;
            if (activeNetwork == null) {
                str = "● Offline • memakai cache terakhir";
                parseColor = Color.parseColor("#FF9F43");
            } else {
                String str3 = "Online";
                NetworkCapabilities networkCapabilities = connectivityManager.getNetworkCapabilities(activeNetwork);
                if (networkCapabilities != null) {
                    if (networkCapabilities.hasTransport(1)) {
                        str3 = "WiFi";
                    } else if (networkCapabilities.hasTransport(3)) {
                        str3 = "LAN";
                    } else if (networkCapabilities.hasTransport(0)) {
                        str3 = "Seluler";
                    } else if (networkCapabilities.hasTransport(4)) {
                        str3 = "VPN";
                    }
                }
                long measuredSpeedBps = measuredSpeedBps();
                if (measuredSpeedBps >= 1000000) {
                    str2 = String.format(Locale.getDefault(), "%.1f Mbps", Double.valueOf(measuredSpeedBps / 1000000.0d));
                } else if (measuredSpeedBps >= 1000) {
                    str2 = String.format(Locale.getDefault(), "%d Kbps", Long.valueOf(measuredSpeedBps / 1000));
                } else {
                    str2 = "— Kbps";
                }
                str = "● Online • " + str3 + " • Unduh " + str2;
                parseColor = Color.parseColor("#35E08A");
            }
        } catch (Throwable th) {
            parseColor = Color.parseColor("#9FB3A8");
            str = "● Status koneksi tidak diketahui";
        }
        this.connectionView.setText(str);
        this.connectionView.setTextColor(parseColor);
    }

    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this.prefs = getSharedPreferences("tvstabil", 0);
        installCrashHandler();
        checkSafeMode();
        getWindow().setFlags(128, 128);
        setVolumeControlStream(3);
        this.proxy = new LocalProxy(new File(getCacheDir(), "segments"));
        this.proxyOk = this.proxy.start();
        applyQuality(this.prefs.getString("quality", "hemat"), false);
        this.favoriteKeys = new HashSet(this.prefs.getStringSet("favorites", new HashSet()));
        buildUi();
        setupList();
        loadInitialPlaylist();
        applyFilter("Semua");
        final int findLastIndex = findLastIndex();
        if (findLastIndex >= 0) {
            this.listView.setSelection(findLastIndex);
            this.mainHandler.post(new Runnable() { // from class: id.tvstabil.player.MainActivity.11
                @Override // java.lang.Runnable
                public void run() {
                    MainActivity.this.listView.requestFocus();
                    MainActivity.this.listView.setSelection(findLastIndex);
                }
            });
            if (!this.safeMode && this.prefs.getBoolean("autoplay_enabled", true)) {
                final Channel channel = this.allChannels.get(findLastIndex);
                this.mainHandler.postDelayed(new Runnable() { // from class: id.tvstabil.player.MainActivity.12
                    @Override // java.lang.Runnable
                    public void run() {
                        MainActivity.this.playChannel(channel, true);
                    }
                }, 900L);
            }
        } else {
            this.mainHandler.post(new Runnable() { // from class: id.tvstabil.player.MainActivity.13
                @Override // java.lang.Runnable
                public void run() {
                    MainActivity.this.listView.requestFocus();
                }
            });
        }
        refreshInBackground();
        checkUpdates();
        try {
            ConnectivityManager connectivityManager = (ConnectivityManager) getSystemService("connectivity");
            if (connectivityManager != null) {
                connectivityManager.registerDefaultNetworkCallback(this.networkCallback);
            }
        } catch (Throwable th) {
        }
        try {
            IntentFilter intentFilter = new IntentFilter("id.tvstabil.player.CONFIG");
            if (Build.VERSION.SDK_INT >= 33) {
                registerReceiver(this.configReceiver, intentFilter, 2);
            } else {
                registerReceiver(this.configReceiver, intentFilter);
            }
        } catch (Throwable th2) {
        }
        this.mainHandler.postDelayed(this.stallRunnable, 3000L);
        this.mainHandler.postDelayed(new Runnable() { // from class: id.tvstabil.player.MainActivity.14
            @Override // java.lang.Runnable
            public void run() {
                MainActivity.this.prefs.edit().putInt("crash_count", 0).remove("crash_first").apply();
            }
        }, 30000L);
    }

    private void installCrashHandler() {
        Thread.setDefaultUncaughtExceptionHandler(new Thread.UncaughtExceptionHandler() { // from class: id.tvstabil.player.MainActivity.15
            @Override // java.lang.Thread.UncaughtExceptionHandler
            public void uncaughtException(Thread thread, Throwable th) {
                try {
                    SharedPreferences sharedPreferences = MainActivity.this.getSharedPreferences("tvstabil", 0);
                    long currentTimeMillis = System.currentTimeMillis();
                    long j = sharedPreferences.getLong("crash_first", currentTimeMillis);
                    int i = sharedPreferences.getInt("crash_count", 0);
                    int i2 = 1;
                    if (currentTimeMillis - j > 60000) {
                        j = currentTimeMillis;
                    } else {
                        i2 = 1 + i;
                    }
                    sharedPreferences.edit().putLong("crash_first", j).putInt("crash_count", i2).apply();
                    if (i2 < 3) {
                        Intent intent = new Intent(MainActivity.this, (Class<?>) MainActivity.class);
                        intent.addFlags(268468224);
                        PendingIntent activity = PendingIntent.getActivity(MainActivity.this, 0, intent, 201326592);
                        AlarmManager alarmManager = (AlarmManager) MainActivity.this.getSystemService("alarm");
                        if (alarmManager != null) {
                            alarmManager.set(0, currentTimeMillis + 1200, activity);
                        }
                    }
                } catch (Throwable th2) {
                }
                Process.killProcess(Process.myPid());
                System.exit(10);
            }
        });
    }

    private void checkSafeMode() {
        long currentTimeMillis = System.currentTimeMillis();
        long j = this.prefs.getLong("crash_first", 0L);
        boolean z = false;
        if (this.prefs.getInt("crash_count", 0) >= 3 && j > 0 && currentTimeMillis - j < 60000) {
            z = true;
        }
        this.safeMode = z;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int dp(int i) {
        return (int) ((i * getResources().getDisplayMetrics().density) + 0.5f);
    }

    private StateListDrawable selector(int i, int i2) {
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(i);
        gradientDrawable.setCornerRadius(dp(10));
        gradientDrawable.setStroke(dp(1), Color.parseColor("#1E4D33"));
        GradientDrawable gradientDrawable2 = new GradientDrawable();
        gradientDrawable2.setColor(i2);
        gradientDrawable2.setCornerRadius(dp(10));
        gradientDrawable2.setStroke(dp(3), Color.parseColor("#A7F3D0"));
        StateListDrawable stateListDrawable = new StateListDrawable();
        stateListDrawable.addState(new int[]{R.attr.state_focused}, gradientDrawable2);
        stateListDrawable.addState(new int[]{R.attr.state_selected}, gradientDrawable2);
        stateListDrawable.addState(new int[]{R.attr.state_pressed}, gradientDrawable2);
        stateListDrawable.addState(new int[0], gradientDrawable);
        return stateListDrawable;
    }

    private Button makeButton(String str) {
        Button button = new Button(this);
        button.setText(str);
        button.setAllCaps(false);
        button.setTextColor(-1);
        button.setTextSize(15.0f);
        button.setFocusable(true);
        button.setFocusableInTouchMode(true);
        button.setMinHeight(dp(48));
        button.setMinWidth(dp(56));
        button.setPadding(dp(14), dp(8), dp(14), dp(8));
        button.setBackground(selector(Color.parseColor("#0E2A1D"), Color.parseColor("#14532D")));
        return button;
    }

    private Button makeControlButton(String str) {
        Button makeButton = makeButton(str);
        makeButton.setMinWidth(dp(36));
        makeButton.setMinHeight(dp(28));
        makeButton.setTextSize(12.0f);
        makeButton.setPadding(dp(6), dp(2), dp(6), dp(2));
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(0);
        gradientDrawable.setCornerRadius(dp(20));
        GradientDrawable gradientDrawable2 = new GradientDrawable();
        gradientDrawable2.setColor(Color.parseColor("#14532D"));
        gradientDrawable2.setCornerRadius(dp(20));
        StateListDrawable stateListDrawable = new StateListDrawable();
        stateListDrawable.addState(new int[]{R.attr.state_focused}, gradientDrawable2);
        stateListDrawable.addState(new int[]{R.attr.state_selected}, gradientDrawable2);
        stateListDrawable.addState(new int[]{R.attr.state_pressed}, gradientDrawable2);
        stateListDrawable.addState(new int[0], gradientDrawable);
        makeButton.setBackground(stateListDrawable);
        return makeButton;
    }

    private void buildUi() {
        LinearLayout.LayoutParams layoutParams;
        LinearLayout.LayoutParams layoutParams2;
        LinearLayout linearLayout = new LinearLayout(this);
        linearLayout.setOrientation(1);
        linearLayout.setBackgroundColor(Color.parseColor("#06110B"));
        linearLayout.setPadding(dp(12), dp(10), dp(12), dp(10));
        this.rootView = linearLayout;
        setContentView(linearLayout);
        this.headerBar = new LinearLayout(this);
        this.headerBar.setOrientation(0);
        this.headerBar.setGravity(16);
        TextView textView = new TextView(this);
        textView.setText("TV STABIL");
        textView.setTextColor(Color.parseColor("#35E08A"));
        textView.setTextSize(20.0f);
        textView.setTypeface(Typeface.DEFAULT_BOLD);
        this.headerBar.addView(textView);
        this.statusView = new TextView(this);
        this.statusView.setTextColor(Color.parseColor("#9FB3A8"));
        this.statusView.setTextSize(13.0f);
        this.statusView.setMaxLines(2);
        this.statusView.setEllipsize(TextUtils.TruncateAt.END);
        LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(0, -2, 1.0f);
        layoutParams3.setMargins(dp(14), 0, dp(8), 0);
        this.statusView.setLayoutParams(layoutParams3);
        this.headerBar.addView(this.statusView);
        Button makeButton = makeButton("Segarkan");
        makeButton.setOnClickListener(new View.OnClickListener() { // from class: id.tvstabil.player.MainActivity.16
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.refreshInBackground();
            }
        });
        this.headerBar.addView(makeButton);
        Button makeButton2 = makeButton("Menu");
        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-2, -2);
        layoutParams4.setMargins(dp(8), 0, 0, 0);
        makeButton2.setLayoutParams(layoutParams4);
        makeButton2.setOnClickListener(new View.OnClickListener() { // from class: id.tvstabil.player.MainActivity.17
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.showMenuDialog();
            }
        });
        this.headerBar.addView(makeButton2);
        linearLayout.addView(this.headerBar);
        this.connectionView = new TextView(this);
        this.connectionView.setTextSize(12.0f);
        this.connectionView.setTextColor(Color.parseColor("#35E08A"));
        this.connectionView.setPadding(0, dp(4), 0, 0);
        this.nowView = new TextView(this);
        this.nowView.setText("Pilih channel — tekan OK / tombol tengah remote untuk memutar");
        this.nowView.setTextColor(-1);
        this.nowView.setTextSize(16.0f);
        this.nowView.setPadding(0, dp(6), 0, dp(4));
        int i = getResources().getConfiguration().orientation == 2 ? 1 : 0;
        this.lastOrientation = getResources().getConfiguration().orientation;
        LinearLayout linearLayout2 = new LinearLayout(this);
        this.bodyLayout = linearLayout2;
        linearLayout2.setOrientation(i ^ 1);
        linearLayout.addView(linearLayout2, new LinearLayout.LayoutParams(-1, 0, 1.0f));
        this.playerBox = new FrameLayout(this);
        this.playerBox.setBackgroundColor(-16777216);
        if (i != 0) {
            layoutParams = new LinearLayout.LayoutParams(0, -1, 1.5f);
        } else {
            layoutParams = new LinearLayout.LayoutParams(-1, 0, 1.2f);
        }
        this.playerBox.setLayoutParams(layoutParams);
        this.surfaceView = new TextureView(this);
        this.surfaceView.setFocusable(true);
        this.surfaceView.setFocusableInTouchMode(true);
        this.surfaceView.setSurfaceTextureListener(this);
        this.playerBox.addView(this.surfaceView);
        try {
            this.webView = new WebView(this);
            this.webView.setFocusable(true);
            this.webView.setFocusableInTouchMode(true);
            WebSettings settings = this.webView.getSettings();
            settings.setJavaScriptEnabled(true);
            settings.setDomStorageEnabled(true);
            settings.setMediaPlaybackRequiresUserGesture(false);
            settings.setLoadWithOverviewMode(false);
            settings.setUseWideViewPort(false);
            this.webView.setInitialScale(100);
            settings.setTextZoom(100);
            settings.setUserAgentString("Mozilla/5.0 (Linux; Android 16) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36");
            this.webView.setWebViewClient(new WebViewClient() { // from class: id.tvstabil.player.MainActivity.18
                @Override // android.webkit.WebViewClient
                public void onPageStarted(WebView webView, String str, Bitmap bitmap) {
                    if (MainActivity.this.loadingBar != null) {
                        MainActivity.this.loadingBar.setVisibility(0);
                    }
                }

                @Override // android.webkit.WebViewClient
                public void onPageFinished(WebView webView, String str) {
                    if (MainActivity.this.loadingBar != null) {
                        MainActivity.this.loadingBar.setVisibility(8);
                    }
                    if (str == null || !str.contains("about:blank")) {
                        if (MainActivity.this.errorView != null) {
                            MainActivity.this.errorView.setVisibility(8);
                        }
                        MainActivity.this.injectFix(webView);
                    }
                }

                @Override // android.webkit.WebViewClient
                public void onReceivedError(WebView webView, WebResourceRequest webResourceRequest, WebResourceError webResourceError) {
                    if (webResourceRequest.isForMainFrame()) {
                        if (MainActivity.this.loadingBar != null) {
                            MainActivity.this.loadingBar.setVisibility(8);
                        }
                        MainActivity.this.stopWebViewMedia();
                        if (MainActivity.this.webView != null) {
                            MainActivity.this.webView.setVisibility(8);
                        }
                        if (MainActivity.this.surfaceView != null) {
                            MainActivity.this.surfaceView.setVisibility(0);
                        }
                        MainActivity.this.handlePlaybackError();
                    }
                }
            });
            this.webView.setLayoutParams(new FrameLayout.LayoutParams(-1, -1));
            this.webView.setVisibility(8);
            this.playerBox.addView(this.webView);
        } catch (Throwable th) {
            this.webView = null;
        }
        this.hudPanel = new LinearLayout(this);
        this.hudPanel.setOrientation(1);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setColor(-1509949440);
        gradientDrawable.setCornerRadius(dp(10));
        this.hudPanel.setBackground(gradientDrawable);
        this.hudPanel.setPadding(dp(10), dp(6), dp(10), dp(6));
        FrameLayout.LayoutParams layoutParams5 = new FrameLayout.LayoutParams(-2, -2);
        layoutParams5.gravity = 51;
        layoutParams5.setMargins(dp(12), dp(12), 0, 0);
        this.hudPanel.setLayoutParams(layoutParams5);
        this.connectionView.setPadding(0, 0, 0, 0);
        this.hudPanel.addView(this.connectionView);
        this.nowView.setPadding(0, 0, 0, 0);
        this.hudPanel.addView(this.nowView);
        this.playerBox.addView(this.hudPanel);
        this.loadingBar = new ProgressBar(this);
        FrameLayout.LayoutParams layoutParams6 = new FrameLayout.LayoutParams(-2, -2);
        layoutParams6.gravity = 17;
        this.loadingBar.setLayoutParams(layoutParams6);
        this.loadingBar.setVisibility(8);
        this.playerBox.addView(this.loadingBar);
        this.errorView = new TextView(this);
        this.errorView.setTextSize(16.0f);
        this.errorView.setTextColor(-1);
        this.errorView.setGravity(17);
        this.errorView.setPadding(dp(18), dp(14), dp(18), dp(14));
        GradientDrawable gradientDrawable2 = new GradientDrawable();
        gradientDrawable2.setColor(-872415232);
        gradientDrawable2.setCornerRadius(dp(12));
        this.errorView.setBackground(gradientDrawable2);
        FrameLayout.LayoutParams layoutParams7 = new FrameLayout.LayoutParams(-2, -2);
        layoutParams7.gravity = 17;
        this.errorView.setLayoutParams(layoutParams7);
        this.errorView.setVisibility(8);
        this.playerBox.addView(this.errorView);
        this.controlsBar = new LinearLayout(this);
        this.controlsBar.setOrientation(0);
        this.controlsBar.setGravity(17);
        GradientDrawable gradientDrawable3 = new GradientDrawable();
        gradientDrawable3.setColor(-1291845632);
        gradientDrawable3.setCornerRadius(dp(20));
        this.controlsBar.setBackground(gradientDrawable3);
        this.controlsBar.setPadding(dp(3), dp(3), dp(3), dp(3));
        FrameLayout.LayoutParams layoutParams8 = new FrameLayout.LayoutParams(-2, -2);
        layoutParams8.gravity = 83;
        layoutParams8.setMargins(dp(12), 0, 0, dp(10));
        this.controlsBar.setLayoutParams(layoutParams8);
        this.controlsBar.setVisibility(8);
        Button makeControlButton = makeControlButton("▲");
        makeControlButton.setOnClickListener(new View.OnClickListener() { // from class: id.tvstabil.player.MainActivity.19
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.playRelative(-1, true);
            }
        });
        this.controlsBar.addView(makeControlButton);
        this.playPauseBtn = makeControlButton("Jeda");
        LinearLayout.LayoutParams layoutParams9 = new LinearLayout.LayoutParams(-2, -2);
        layoutParams9.setMargins(dp(4), 0, dp(4), 0);
        this.playPauseBtn.setLayoutParams(layoutParams9);
        this.playPauseBtn.setOnClickListener(new View.OnClickListener() { // from class: id.tvstabil.player.MainActivity.20
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.togglePlayPause();
            }
        });
        this.controlsBar.addView(this.playPauseBtn);
        Button makeControlButton2 = makeControlButton("▼");
        makeControlButton2.setOnClickListener(new View.OnClickListener() { // from class: id.tvstabil.player.MainActivity.21
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.playRelative(1, true);
            }
        });
        this.controlsBar.addView(makeControlButton2);
        Button makeControlButton3 = makeControlButton("Penuh");
        LinearLayout.LayoutParams layoutParams10 = new LinearLayout.LayoutParams(-2, -2);
        layoutParams10.setMargins(dp(4), 0, 0, 0);
        makeControlButton3.setLayoutParams(layoutParams10);
        makeControlButton3.setOnClickListener(new View.OnClickListener() { // from class: id.tvstabil.player.MainActivity.22
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.setFullscreen(!MainActivity.this.fullscreen);
            }
        });
        this.controlsBar.addView(makeControlButton3);
        this.playerBox.addView(this.controlsBar);
        this.overlayPanel = new LinearLayout(this);
        this.overlayPanel.setOrientation(1);
        this.overlayPanel.setBackground(new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{855638016, -234614261}));
        this.overlayPanel.setPadding(dp(36), dp(12), dp(10), dp(12));
        FrameLayout.LayoutParams layoutParams11 = new FrameLayout.LayoutParams(dp(330), -1);
        layoutParams11.gravity = 21;
        this.overlayPanel.setLayoutParams(layoutParams11);
        TextView textView2 = new TextView(this);
        textView2.setText("CHANNEL");
        textView2.setTextColor(Color.parseColor("#35E08A"));
        textView2.setTextSize(13.0f);
        textView2.setTypeface(Typeface.DEFAULT_BOLD);
        textView2.setPadding(dp(10), 0, 0, dp(6));
        this.overlayPanel.addView(textView2);
        this.overlayList = new ListView(this);
        this.overlayList.setDivider(new ColorDrawable(0));
        this.overlayList.setDividerHeight(dp(4));
        this.overlayList.setSelector(selector(0, Color.parseColor("#14532D")));
        this.overlayList.setChoiceMode(1);
        this.overlayList.setBackgroundColor(0);
        this.overlayList.setLayoutParams(new LinearLayout.LayoutParams(-1, 0, 1.0f));
        this.overlayPanel.addView(this.overlayList);
        this.overlayPanel.setVisibility(8);
        this.playerBox.addView(this.overlayPanel);
        this.controlsBar.bringToFront();
        this.surfaceView.setOnClickListener(new View.OnClickListener() { // from class: id.tvstabil.player.MainActivity.23
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.toggleControls();
            }
        });
        this.playerBox.addOnLayoutChangeListener(new View.OnLayoutChangeListener() { // from class: id.tvstabil.player.MainActivity.24
            @Override // android.view.View.OnLayoutChangeListener
            public void onLayoutChange(View view, int i2, int i3, int i4, int i5, int i6, int i7, int i8, int i9) {
                if (MainActivity.this.videoW > 0 && MainActivity.this.videoH > 0) {
                    MainActivity.this.updateTextureTransform();
                }
            }
        });
        linearLayout2.addView(this.playerBox);
        this.sidePanel = new LinearLayout(this);
        this.sidePanel.setOrientation(1);
        if (i != 0) {
            layoutParams2 = new LinearLayout.LayoutParams(0, -1, 1.0f);
        } else {
            layoutParams2 = new LinearLayout.LayoutParams(-1, 0, 1.0f);
        }
        if (i != 0) {
            layoutParams2.setMargins(dp(10), 0, 0, 0);
        } else {
            layoutParams2.setMargins(0, dp(10), 0, 0);
        }
        this.sidePanel.setLayoutParams(layoutParams2);
        HorizontalScrollView horizontalScrollView = new HorizontalScrollView(this);
        horizontalScrollView.setHorizontalScrollBarEnabled(false);
        this.chipsRow = new LinearLayout(this);
        this.chipsRow.setOrientation(0);
        horizontalScrollView.addView(this.chipsRow);
        this.sidePanel.addView(horizontalScrollView);
        this.listView = new ListView(this);
        this.listView.setDivider(new ColorDrawable(0));
        this.listView.setDividerHeight(dp(6));
        this.listView.setSelector(selector(0, Color.parseColor("#14532D")));
        this.listView.setChoiceMode(1);
        LinearLayout.LayoutParams layoutParams12 = new LinearLayout.LayoutParams(-1, 0, 1.0f);
        layoutParams12.setMargins(0, dp(8), 0, 0);
        this.listView.setLayoutParams(layoutParams12);
        this.sidePanel.addView(this.listView);
        linearLayout2.addView(this.sidePanel);
    }

    private void setupList() {
        int i = 0;
        this.adapter = new ArrayAdapter<Channel>(this, i, this.visibleChannels) { // from class: id.tvstabil.player.MainActivity.25
            @Override // android.widget.ArrayAdapter, android.widget.Adapter
            public View getView(int i2, View view, ViewGroup viewGroup) {
                LinearLayout linearLayout;
                if (view == null) {
                    LinearLayout linearLayout2 = new LinearLayout(MainActivity.this);
                    linearLayout2.setOrientation(0);
                    linearLayout2.setGravity(16);
                    linearLayout2.setPadding(MainActivity.this.dp(8), MainActivity.this.dp(8), MainActivity.this.dp(8), MainActivity.this.dp(8));
                    ImageView imageView = new ImageView(MainActivity.this);
                    LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(MainActivity.this.dp(64), MainActivity.this.dp(40));
                    layoutParams.setMargins(0, 0, MainActivity.this.dp(10), 0);
                    imageView.setLayoutParams(layoutParams);
                    imageView.setScaleType(ImageView.ScaleType.FIT_CENTER);
                    imageView.setBackgroundColor(Color.parseColor("#10241A"));
                    linearLayout2.addView(imageView);
                    LinearLayout linearLayout3 = new LinearLayout(MainActivity.this);
                    linearLayout3.setOrientation(1);
                    linearLayout3.setLayoutParams(new LinearLayout.LayoutParams(0, -2, 1.0f));
                    TextView textView = new TextView(MainActivity.this);
                    textView.setTextColor(-1);
                    textView.setTextSize(17.0f);
                    linearLayout3.addView(textView);
                    TextView textView2 = new TextView(MainActivity.this);
                    textView2.setTextColor(Color.parseColor("#9FB3A8"));
                    textView2.setTextSize(12.0f);
                    linearLayout3.addView(textView2);
                    linearLayout2.addView(linearLayout3);
                    TextView textView3 = new TextView(MainActivity.this);
                    textView3.setTextSize(20.0f);
                    textView3.setPadding(MainActivity.this.dp(8), 0, MainActivity.this.dp(4), 0);
                    linearLayout2.addView(textView3);
                    linearLayout2.setTag(new Object[]{imageView, textView, textView2, textView3});
                    linearLayout = linearLayout2;
                } else {
                    linearLayout = (LinearLayout) view;
                }
                Object[] objArr = (Object[]) linearLayout.getTag();
                ImageView imageView2 = (ImageView) objArr[0];
                TextView textView4 = (TextView) objArr[1];
                TextView textView5 = (TextView) objArr[2];
                TextView textView6 = (TextView) objArr[3];
                Channel channel = (Channel) MainActivity.this.visibleChannels.get(i2);
                int indexOf = MainActivity.this.allChannels.indexOf(channel);
                textView4.setText(String.format(Locale.ROOT, "%02d  %s", Integer.valueOf(indexOf >= 0 ? indexOf + 1 : i2 + 1), channel.name));
                String displayGroup = channel.displayGroup();
                if (MainActivity.this.current != null && channel.url.equals(MainActivity.this.current.url)) {
                    displayGroup = "▶ Sedang diputar • " + displayGroup;
                }
                textView5.setText(displayGroup);
                boolean contains = MainActivity.this.favoriteKeys.contains(channel.favKey());
                textView6.setText(contains ? "★" : "☆");
                textView6.setTextColor(Color.parseColor(contains ? "#FFD34D" : "#5A6B60"));
                imageView2.setTag(channel.logo);
                MainActivity.this.loadLogo(channel.logo, imageView2);
                return linearLayout;
            }
        };
        this.listView.setAdapter((ListAdapter) this.adapter);
        this.listView.setOnItemClickListener(new AdapterView.OnItemClickListener() { // from class: id.tvstabil.player.MainActivity.26
            @Override // android.widget.AdapterView.OnItemClickListener
            public void onItemClick(AdapterView<?> adapterView, View view, int i2, long j) {
                MainActivity.this.playChannel((Channel) MainActivity.this.visibleChannels.get(i2), true);
            }
        });
        this.listView.setOnItemLongClickListener(new AdapterView.OnItemLongClickListener() { // from class: id.tvstabil.player.MainActivity.27
            @Override // android.widget.AdapterView.OnItemLongClickListener
            public boolean onItemLongClick(AdapterView<?> adapterView, View view, int i2, long j) {
                MainActivity.this.toggleFavorite((Channel) MainActivity.this.visibleChannels.get(i2));
                return true;
            }
        });
        this.overlayAdapter = new ArrayAdapter<Channel>(this, i, this.visibleChannels) { // from class: id.tvstabil.player.MainActivity.28
            @Override // android.widget.ArrayAdapter, android.widget.Adapter
            public View getView(int i2, View view, ViewGroup viewGroup) {
                TextView textView;
                if (view instanceof TextView) {
                    textView = (TextView) view;
                } else {
                    textView = new TextView(MainActivity.this);
                    textView.setPadding(MainActivity.this.dp(12), MainActivity.this.dp(10), MainActivity.this.dp(12), MainActivity.this.dp(10));
                    textView.setTextSize(16.0f);
                }
                Channel channel = (Channel) MainActivity.this.visibleChannels.get(i2);
                boolean z = MainActivity.this.current != null && channel.url.equals(MainActivity.this.current.url);
                int indexOf = MainActivity.this.allChannels.indexOf(channel);
                textView.setText(String.format(Locale.ROOT, "%02d  %s", Integer.valueOf(indexOf >= 0 ? indexOf + 1 : i2 + 1), channel.name));
                textView.setTextColor(z ? Color.parseColor("#35E08A") : -1);
                textView.setTypeface(z ? Typeface.DEFAULT_BOLD : Typeface.DEFAULT);
                return textView;
            }
        };
        this.overlayList.setAdapter((ListAdapter) this.overlayAdapter);
        this.overlayList.setOnItemClickListener(new AdapterView.OnItemClickListener() { // from class: id.tvstabil.player.MainActivity.29
            @Override // android.widget.AdapterView.OnItemClickListener
            public void onItemClick(AdapterView<?> adapterView, View view, int i2, long j) {
                MainActivity.this.playChannel((Channel) MainActivity.this.visibleChannels.get(i2), true);
                MainActivity.this.hideOverlay();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void loadLogo(final String str, final ImageView imageView) {
        if (str == null || str.length() == 0) {
            imageView.setImageBitmap(null);
            return;
        }
        Bitmap bitmap = this.logoCache.get(str);
        if (bitmap != null) {
            imageView.setImageBitmap(bitmap);
        } else {
            imageView.setImageBitmap(null);
            this.logoExec.execute(new Runnable() { // from class: id.tvstabil.player.MainActivity.30
                @Override // java.lang.Runnable
                public void run() {
                    try {
                        HttpURLConnection httpURLConnection = (HttpURLConnection) new URL(str).openConnection();
                        httpURLConnection.setConnectTimeout(8000);
                        httpURLConnection.setReadTimeout(8000);
                        httpURLConnection.setRequestProperty("User-Agent", "TVStabil/1.0");
                        BufferedInputStream bufferedInputStream = new BufferedInputStream(httpURLConnection.getInputStream());
                        BitmapFactory.Options options = new BitmapFactory.Options();
                        int i = 1;
                        options.inJustDecodeBounds = true;
                        BitmapFactory.decodeStream(bufferedInputStream, null, options);
                        bufferedInputStream.close();
                        while (true) {
                            int i2 = i * 2;
                            if (options.outWidth / i2 <= 240 || options.outHeight / i2 <= 160) {
                                break;
                            } else {
                                i = i2;
                            }
                        }
                        BufferedInputStream bufferedInputStream2 = new BufferedInputStream(((HttpURLConnection) new URL(str).openConnection()).getInputStream());
                        options.inJustDecodeBounds = false;
                        options.inSampleSize = i;
                        final Bitmap decodeStream = BitmapFactory.decodeStream(bufferedInputStream2, null, options);
                        bufferedInputStream2.close();
                        if (decodeStream != null) {
                            MainActivity.this.logoCache.put(str, decodeStream);
                            MainActivity.this.mainHandler.post(new Runnable() { // from class: id.tvstabil.player.MainActivity.30.1
                                @Override // java.lang.Runnable
                                public void run() {
                                    if (str.equals(imageView.getTag())) {
                                        imageView.setImageBitmap(decodeStream);
                                    }
                                }
                            });
                        }
                    } catch (Throwable th) {
                    }
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void injectFix(final WebView webView) {
        if (webView == null) {
            return;
        }
        try {
            webView.evaluateJavascript("(function(){var st=document.createElement('style');st.innerHTML='html,body{margin:0!important;padding:0!important;background:#000!important;width:100%!important;height:100%!important}video{width:100vw!important;height:100vh!important;object-fit:contain!important}';(document.head||document.documentElement).appendChild(st);var vs=document.querySelectorAll('video');for(var i=0;i<vs.length;i++){var e=vs[i];e.muted=false;e.volume=1;e.style.width='100%';e.style.height='100%';e.style.objectFit='contain';if(e.paused){try{e.play();}catch(x){}}}var b=document.querySelector('.jw-volume-complete,.vjs-mute-control,[aria-label*=\"mute\" i],[aria-label*=\"volume\" i]');if(b){try{b.click();}catch(x){}}})()", null);
            Runnable runnable = new Runnable() { // from class: id.tvstabil.player.MainActivity.31
                @Override // java.lang.Runnable
                public void run() {
                    try {
                        webView.evaluateJavascript("(function(){var st=document.createElement('style');st.innerHTML='html,body{margin:0!important;padding:0!important;background:#000!important;width:100%!important;height:100%!important}video{width:100vw!important;height:100vh!important;object-fit:contain!important}';(document.head||document.documentElement).appendChild(st);var vs=document.querySelectorAll('video');for(var i=0;i<vs.length;i++){var e=vs[i];e.muted=false;e.volume=1;e.style.width='100%';e.style.height='100%';e.style.objectFit='contain';if(e.paused){try{e.play();}catch(x){}}}var b=document.querySelector('.jw-volume-complete,.vjs-mute-control,[aria-label*=\"mute\" i],[aria-label*=\"volume\" i]');if(b){try{b.click();}catch(x){}}})()", null);
                    } catch (Throwable th) {
                    }
                }
            };
            webView.postDelayed(runnable, 2000L);
            webView.postDelayed(runnable, 5000L);
        } catch (Throwable th) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void stopWebViewMedia() {
        if (this.webView == null) {
            return;
        }
        try {
            stopWebViewMedia();
        } catch (Throwable th) {
        }
        try {
            this.webView.evaluateJavascript("(function(){var vs=document.querySelectorAll('video');for(var i=0;i<vs.length;i++){try{vs[i].pause();vs[i].muted=true;}catch(e){}}})()", null);
        } catch (Throwable th2) {
        }
        try {
            this.webView.onPause();
        } catch (Throwable th3) {
        }
        try {
            this.webView.loadUrl("about:blank");
        } catch (Throwable th4) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void toggleControls() {
        if (isOverlayVisible()) {
            hideFullscreenUi();
        } else {
            showFullscreenUi(true);
        }
    }

    private void applyFullscreenVisibility() {
        if (this.headerBar == null || this.sidePanel == null || this.controlsBar == null) {
            return;
        }
        int i = this.fullscreen ? 8 : 0;
        this.headerBar.setVisibility(i);
        this.sidePanel.setVisibility(i);
        showControls();
        if (!this.fullscreen && this.hudPanel != null) {
            this.hudPanel.setVisibility(0);
        }
        if (this.rootView != null) {
            this.rootView.setPadding(this.fullscreen ? 0 : dp(12), this.fullscreen ? 0 : dp(10), this.fullscreen ? 0 : dp(12), this.fullscreen ? 0 : dp(10));
        }
        try {
            getWindow().getDecorView().setSystemUiVisibility(this.fullscreen ? 5894 : 0);
        } catch (Throwable th) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setFullscreen(boolean z) {
        this.fullscreen = z;
        applyFullscreenVisibility();
        if (!z) {
            hideOverlay();
        }
        setRequestedOrientation(z ? 6 : -1);
        if (z) {
            this.mainHandler.post(new Runnable() { // from class: id.tvstabil.player.MainActivity.32
                @Override // java.lang.Runnable
                public void run() {
                    if (MainActivity.this.surfaceView != null) {
                        MainActivity.this.surfaceView.requestFocus();
                    }
                }
            });
        }
        if (!z) {
            this.mainHandler.post(new Runnable() { // from class: id.tvstabil.player.MainActivity.33
                @Override // java.lang.Runnable
                public void run() {
                    MainActivity.this.listView.requestFocus();
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public File cacheFile() {
        return new File(getFilesDir(), "playlist_cache.m3u");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void loadInitialPlaylist() {
        List<Channel> arrayList = new ArrayList<>();
        try {
            File cacheFile = cacheFile();
            if (cacheFile.exists() && cacheFile.length() > 0) {
                arrayList = PlaylistParser.parse(new FileInputStream(cacheFile));
            }
        } catch (Throwable th) {
        }
        List<Channel> arrayList2 = new ArrayList<>();
        try {
            arrayList2 = PlaylistParser.parse(getAssets().open("nasional.m3u"));
        } catch (Throwable th2) {
            if (arrayList.size() < 5) {
                setStatus("Gagal memuat daftar channel: " + th2.getMessage());
            }
        }
        boolean z = false;
        if (this.prefs != null && this.prefs.getBoolean("playlist_overridden", false)) {
            z = true;
        }
        if (!z || arrayList.size() < 5) {
            if (arrayList.size() < 5 || arrayList2.size() < 5) {
                if (arrayList.size() >= 5) {
                    this.allChannels = arrayList;
                } else {
                    this.allChannels = arrayList2;
                }
            } else {
                this.allChannels = new ArrayList(arrayList2);
                HashSet hashSet = new HashSet();
                Iterator<Channel> it = arrayList2.iterator();
                while (it.hasNext()) {
                    hashSet.add(it.next().url);
                }
                for (Channel channel : arrayList) {
                    if (!hashSet.contains(channel.url)) {
                        this.allChannels.add(channel);
                    }
                }
            }
        } else {
            this.allChannels = arrayList;
        }
        rebuildWantedFromAll();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void refreshInBackground() {
        this.refreshExec.execute(new Runnable() { // from class: id.tvstabil.player.MainActivity.34
            @Override // java.lang.Runnable
            public void run() {
                String string = MainActivity.this.prefs.getString("custom_playlist_url", "");
                ArrayList<String> arrayList = new ArrayList();
                if (string != null && string.length() > 0) {
                    arrayList.add(string);
                }
                for (String str : MainActivity.MIRRORS) {
                    arrayList.add(str);
                }
                for (final String str2 : arrayList) {
                    try {
                        HttpURLConnection httpURLConnection = (HttpURLConnection) new URL(str2).openConnection();
                        httpURLConnection.setConnectTimeout(10000);
                        httpURLConnection.setReadTimeout(20000);
                        httpURLConnection.setRequestProperty("User-Agent", "TVStabil/1.0 Android");
                        int responseCode = httpURLConnection.getResponseCode();
                        if (responseCode >= 200 && responseCode < 300) {
                            BufferedInputStream bufferedInputStream = new BufferedInputStream(httpURLConnection.getInputStream());
                            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                            byte[] bArr = new byte[8192];
                            int i = 0;
                            do {
                                int read = bufferedInputStream.read(bArr);
                                if (read <= 0) {
                                    break;
                                }
                                byteArrayOutputStream.write(bArr, 0, read);
                                i += read;
                            } while (i <= 4194304);
                            bufferedInputStream.close();
                            List<Channel> parse = PlaylistParser.parse(new ByteArrayInputStream(byteArrayOutputStream.toByteArray()));
                            boolean z = string != null && string.equals(str2);
                            final ArrayList<Channel> arrayList2 = new ArrayList();
                            if (z) {
                                arrayList2.addAll(parse);
                            } else {
                                for (Channel channel : parse) {
                                    if (MainActivity.this.wantedIds.contains(channel.f0id)) {
                                        arrayList2.add(channel);
                                    }
                                }
                            }
                            HashSet hashSet = new HashSet();
                            for (Channel channel2 : parse) {
                                if (channel2.f0id != null && channel2.f0id.length() > 0) {
                                    hashSet.add(channel2.f0id);
                                }
                            }
                            HashSet hashSet2 = new HashSet();
                            for (Channel channel3 : arrayList2) {
                                if (channel3.f0id != null && channel3.f0id.length() > 0) {
                                    hashSet2.add(channel3.f0id);
                                }
                            }
                            Iterator it = new ArrayList(MainActivity.this.allChannels).iterator();
                            while (it.hasNext()) {
                                Channel channel4 = (Channel) it.next();
                                if (!z && channel4.f0id != null && channel4.f0id.length() > 0 && !hashSet.contains(channel4.f0id) && !hashSet2.contains(channel4.f0id)) {
                                    arrayList2.add(channel4);
                                }
                            }
                            final ArrayList arrayList3 = new ArrayList(MainActivity.this.wantedOrder);
                            Collections.sort(arrayList2, new Comparator<Channel>() { // from class: id.tvstabil.player.MainActivity.34.1
                                @Override // java.util.Comparator
                                public int compare(Channel channel5, Channel channel6) {
                                    int indexOf = arrayList3.indexOf(channel5.f0id);
                                    int indexOf2 = arrayList3.indexOf(channel6.f0id);
                                    if (indexOf < 0) {
                                        indexOf = 999;
                                    }
                                    if (indexOf2 < 0) {
                                        indexOf2 = 999;
                                    }
                                    return indexOf - indexOf2;
                                }
                            });
                            if (arrayList2.size() >= 10) {
                                File cacheFile = MainActivity.this.cacheFile();
                                File file = new File(MainActivity.this.getFilesDir(), "playlist_cache.tmp");
                                FileOutputStream fileOutputStream = new FileOutputStream(file);
                                fileOutputStream.write("#EXTM3U\n".getBytes("UTF-8"));
                                Iterator it2 = arrayList2.iterator();
                                while (it2.hasNext()) {
                                    fileOutputStream.write(((Channel) it2.next()).toM3uEntry().getBytes("UTF-8"));
                                }
                                fileOutputStream.close();
                                if (!file.renameTo(cacheFile)) {
                                    file.delete();
                                }
                                MainActivity.this.mainHandler.post(new Runnable() { // from class: id.tvstabil.player.MainActivity.34.2
                                    @Override // java.lang.Runnable
                                    public void run() {
                                        MainActivity.this.allChannels = arrayList2;
                                        MainActivity.this.rebuildWantedFromAll();
                                        MainActivity.this.applyFilter(MainActivity.this.currentFilter);
                                        MainActivity.this.setStatus("Sumber online (" + MainActivity.this.mirrorHost(str2) + ") • " + arrayList2.size() + " channel • cache diperbarui");
                                    }
                                });
                                return;
                            }
                            continue;
                        }
                    } catch (Throwable th) {
                    }
                }
                MainActivity.this.mainHandler.post(new Runnable() { // from class: id.tvstabil.player.MainActivity.34.3
                    @Override // java.lang.Runnable
                    public void run() {
                        if (MainActivity.this.allChannels.size() > 0) {
                            MainActivity.this.setStatus("Offline/tidak terjangkau — memakai cache terakhir (" + MainActivity.this.allChannels.size() + " channel)");
                        }
                    }
                });
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public String mirrorHost(String str) {
        try {
            return new URL(str).getHost();
        } catch (Throwable th) {
            return str;
        }
    }

    private void rebuildChips() {
        this.chipsRow.removeAllViews();
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        linkedHashSet.add("Semua");
        linkedHashSet.add("Anak");
        linkedHashSet.add("Favorit");
        Iterator it = linkedHashSet.iterator();
        while (it.hasNext()) {
            final String str = (String) it.next();
            Button makeButton = makeButton(str);
            makeButton.setSelected(str.equals(this.currentFilter));
            makeButton.setTextColor(str.equals(this.currentFilter) ? Color.parseColor("#35E08A") : -1);
            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
            layoutParams.setMargins(0, 0, dp(8), 0);
            makeButton.setLayoutParams(layoutParams);
            makeButton.setOnClickListener(new View.OnClickListener() { // from class: id.tvstabil.player.MainActivity.35
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    MainActivity.this.applyFilter(str);
                    MainActivity.this.listView.requestFocus();
                }
            });
            this.chipsRow.addView(makeButton);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void applyFilter(String str) {
        this.currentFilter = str;
        this.visibleChannels.clear();
        for (Channel channel : this.allChannels) {
            if ("Anak".equals(str)) {
                String lowerCase = channel.group != null ? channel.group.toLowerCase(Locale.ROOT) : "";
                if (lowerCase.contains("kids") || lowerCase.contains("animation")) {
                    this.visibleChannels.add(channel);
                }
            } else if ("Favorit".equals(str)) {
                if (this.favoriteKeys.contains(channel.favKey())) {
                    this.visibleChannels.add(channel);
                }
            } else {
                this.visibleChannels.add(channel);
            }
        }
        if (this.adapter != null) {
            this.adapter.notifyDataSetChanged();
        }
        if (this.overlayAdapter != null) {
            this.overlayAdapter.notifyDataSetChanged();
        }
        rebuildChips();
        if (this.visibleChannels.isEmpty()) {
            setStatus("Tidak ada channel untuk " + str + ".");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void toggleFavorite(Channel channel) {
        if (this.favoriteKeys.contains(channel.favKey())) {
            this.favoriteKeys.remove(channel.favKey());
            toast(channel.name + " dihapus dari favorit");
        } else {
            this.favoriteKeys.add(channel.favKey());
            toast(channel.name + " ditambahkan ke favorit");
        }
        this.prefs.edit().putStringSet("favorites", new HashSet(this.favoriteKeys)).apply();
        if (this.adapter != null) {
            this.adapter.notifyDataSetChanged();
        }
        if ("Favorit".equals(this.currentFilter)) {
            applyFilter("Favorit");
        }
    }

    private int findLastIndex() {
        String string = this.prefs.getString("last_url", "");
        String string2 = this.prefs.getString("last_id", "");
        for (int i = 0; i < this.allChannels.size(); i++) {
            Channel channel = this.allChannels.get(i);
            if (channel.url.equals(string) || (string2.length() > 0 && channel.f0id.equals(string2))) {
                return i;
            }
        }
        return -1;
    }

    private void ensurePlayer() {
        if (this.player != null) {
            return;
        }
        this.player = new MediaPlayer();
        try {
            PowerManager powerManager = (PowerManager) getSystemService("power");
            if (powerManager != null) {
                this.wakeLock = powerManager.newWakeLock(1, "TVStabil:Player");
                this.player.setWakeMode(this, 1);
            }
        } catch (Throwable th) {
        }
        try {
            this.player.setAudioAttributes(new AudioAttributes.Builder().setUsage(1).setContentType(3).build());
        } catch (Throwable th2) {
        }
        this.player.setOnPreparedListener(new MediaPlayer.OnPreparedListener() { // from class: id.tvstabil.player.MainActivity.36
            @Override // android.media.MediaPlayer.OnPreparedListener
            public void onPrepared(MediaPlayer mediaPlayer) {
                MainActivity.this.mainHandler.removeCallbacks(MainActivity.this.prepareTimeoutRunnable);
                MainActivity.this.loadingBar.setVisibility(8);
                MainActivity.this.isPlaying = true;
                MainActivity.this.cliLog("PREPARED " + (MainActivity.this.current != null ? MainActivity.this.current.name : "none"));
                if (MainActivity.this.errorView != null) {
                    MainActivity.this.errorView.setVisibility(8);
                }
                MainActivity.this.playbackFailed = false;
                MainActivity.this.autoFailStreak = 0;
                if (MainActivity.this.wakeLock != null && !MainActivity.this.wakeLock.isHeld()) {
                    MainActivity.this.wakeLock.acquire();
                }
                mediaPlayer.start();
                MainActivity.this.updatePlayPauseLabel();
                MainActivity.this.setStatus("Memutar • " + MainActivity.this.allChannels.size() + " channel tersedia");
                if (MainActivity.this.adapter != null) {
                    MainActivity.this.adapter.notifyDataSetChanged();
                }
            }
        });
        this.player.setOnErrorListener(new MediaPlayer.OnErrorListener() { // from class: id.tvstabil.player.MainActivity.37
            @Override // android.media.MediaPlayer.OnErrorListener
            public boolean onError(MediaPlayer mediaPlayer, int i, int i2) {
                MainActivity.this.loadingBar.setVisibility(8);
                MainActivity.this.isPlaying = false;
                MainActivity.this.updatePlayPauseLabel();
                MainActivity.this.handlePlaybackError();
                return true;
            }
        });
        this.player.setOnInfoListener(new MediaPlayer.OnInfoListener() { // from class: id.tvstabil.player.MainActivity.38
            @Override // android.media.MediaPlayer.OnInfoListener
            public boolean onInfo(MediaPlayer mediaPlayer, int i, int i2) {
                if (i == 701) {
                    MainActivity.this.loadingBar.setVisibility(0);
                } else if (i == 702) {
                    MainActivity.this.loadingBar.setVisibility(8);
                }
                return false;
            }
        });
        this.player.setOnVideoSizeChangedListener(new MediaPlayer.OnVideoSizeChangedListener() { // from class: id.tvstabil.player.MainActivity.39
            @Override // android.media.MediaPlayer.OnVideoSizeChangedListener
            public void onVideoSizeChanged(MediaPlayer mediaPlayer, int i, int i2) {
                MainActivity.this.videoW = i;
                MainActivity.this.videoH = i2;
                MainActivity.this.updateTextureTransform();
            }
        });
        this.player.setOnCompletionListener(new MediaPlayer.OnCompletionListener() { // from class: id.tvstabil.player.MainActivity.40
            @Override // android.media.MediaPlayer.OnCompletionListener
            public void onCompletion(MediaPlayer mediaPlayer) {
                MainActivity.this.isPlaying = false;
                MainActivity.this.handlePlaybackError();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updateTextureTransform() {
        if (this.surfaceView == null || this.videoW <= 0 || this.videoH <= 0) {
            return;
        }
        int width = this.surfaceView.getWidth();
        int height = this.surfaceView.getHeight();
        if (width == 0 || height == 0) {
            return;
        }
        float f = width;
        float f2 = f / this.videoW;
        float f3 = height;
        float f4 = f3 / this.videoH;
        float min = Math.min(1.0f, f4 / f2);
        float min2 = Math.min(1.0f, f2 / f4);
        Matrix matrix = new Matrix();
        matrix.postScale(min, min2, f / 2.0f, f3 / 2.0f);
        this.surfaceView.setTransform(matrix);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void playChannel(Channel channel, boolean z) {
        if (channel == null || channel.url == null || channel.url.length() == 0) {
            return;
        }
        boolean z2 = this.fullscreen;
        if (this.errorView != null) {
            this.errorView.setVisibility(8);
        }
        this.mainHandler.removeCallbacks(this.retryRunnable);
        this.mainHandler.removeCallbacks(this.nextRunnable);
        this.mainHandler.removeCallbacks(this.prepareTimeoutRunnable);
        if (z) {
            this.retryCount = 0;
            this.triedUrls.clear();
            this.stallRecoveries = 0;
            this.proxyStage = isProxyHopeless(channel.url);
        }
        this.userPaused = false;
        int i = -1;
        this.lastPos = -1;
        this.lastPosChangeMs = System.currentTimeMillis();
        this.current = channel;
        this.triedUrls.add(channel.url);
        this.isPlaying = false;
        this.playbackFailed = false;
        int i2 = 0;
        while (true) {
            if (i2 >= this.allChannels.size()) {
                break;
            }
            if (this.allChannels.get(i2).url.equals(channel.url)) {
                i = i2;
                break;
            }
            i2++;
        }
        this.nowView.setText("▶ " + (i >= 0 ? String.format(Locale.ROOT, "%02d • ", Integer.valueOf(i + 1)) : "") + channel.name + "  •  " + channel.displayGroup());
        this.prefs.edit().putString("last_url", channel.url).putString("last_id", channel.f0id).apply();
        if (this.adapter != null && this.visibleChannels.contains(channel)) {
            this.listView.setItemChecked(this.visibleChannels.indexOf(channel), true);
        }
        if (channel.url != null && channel.url.startsWith("webview:")) {
            this.proxyStage = true;
            if (this.player != null) {
                try {
                    this.player.stop();
                } catch (Throwable th) {
                }
            }
            if (this.webView != null) {
                this.surfaceView.setVisibility(8);
                this.webView.setVisibility(0);
                this.loadingBar.setVisibility(0);
                try {
                    this.webView.onResume();
                } catch (Throwable th2) {
                }
                this.webView.loadUrl(channel.url.substring("webview:".length()));
                setStatus("Memutar " + channel.name + " (web player)…");
                if (z && !this.fullscreen) {
                    setFullscreen(true);
                }
                if (z2) {
                    showOverlay(false);
                }
                showHud();
                return;
            }
            handlePlaybackError();
            return;
        }
        if (this.webView != null && this.webView.getVisibility() == 0) {
            stopWebViewMedia();
            this.webView.setVisibility(8);
            this.surfaceView.setVisibility(0);
        }
        ensurePlayer();
        this.loadingBar.setVisibility(0);
        updatePlayPauseLabel();
        try {
            this.player.reset();
            String str = channel.userAgent.length() > 0 ? channel.userAgent : "Mozilla/5.0 (Linux; Android 16) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Mobile Safari/537.36";
            if (this.proxyOk && this.proxyStage) {
                this.player.setDataSource(this.proxy.urlFor(channel.url, str, channel.referrer));
            } else {
                this.player.setDataSource(channel.url);
            }
            if (this.playerSurface != null) {
                try {
                    this.player.setSurface(this.playerSurface);
                } catch (Throwable th3) {
                }
            }
            this.player.prepareAsync();
            this.mainHandler.postDelayed(this.prepareTimeoutRunnable, 7000L);
            setStatus("Memuat " + channel.name + "…");
            if (z && !this.fullscreen) {
                setFullscreen(true);
            }
            if (z2) {
                showOverlay(false);
            }
            showHud();
        } catch (Throwable th4) {
            this.loadingBar.setVisibility(8);
            handlePlaybackError();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void handlePlaybackError() {
        this.playbackFailed = true;
        if (this.current == null) {
            return;
        }
        logError("FAIL " + this.current.name + " host=" + hostOf(this.current.url) + " stage=" + (this.proxyStage ? "proxy" : "direct"));
        this.loadingBar.setVisibility(8);
        this.isPlaying = false;
        updatePlayPauseLabel();
        if (this.errorView != null) {
            this.errorView.setText("Channel tidak tersedia saat ini\n" + this.current.name + "\nTekan Atas/Bawah untuk pindah channel");
            this.errorView.setVisibility(0);
        }
        setStatus("Channel tidak tersedia — " + this.current.name);
        showHud();
        try {
            Toast.makeText(this, "Channel tidak tersedia saat ini", 1).show();
        } catch (Throwable th) {
        }
    }

    private String normalizeName(String str) {
        return str.toLowerCase(Locale.ROOT).replaceAll("\\([^)]*\\)", "").replaceAll("[^a-z0-9]", "");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void playRelative(int i, boolean z) {
        int i2;
        Channel channel;
        if (this.visibleChannels.size() == 0) {
            return;
        }
        if (this.current != null) {
            i2 = 0;
            while (i2 < this.visibleChannels.size()) {
                if (this.visibleChannels.get(i2).url.equals(this.current.url)) {
                    break;
                } else {
                    i2++;
                }
            }
        }
        i2 = -1;
        if (i2 < 0) {
            i2 = i <= 0 ? 0 : -1;
        }
        int i3 = 0;
        while (true) {
            int i4 = i3 + 1;
            if (i3 < this.visibleChannels.size()) {
                i2 += i;
                if (i2 < 0) {
                    i2 = this.visibleChannels.size() - 1;
                }
                if (i2 >= this.visibleChannels.size()) {
                    i2 = 0;
                }
                channel = this.visibleChannels.get(i2);
                if (this.autoFailStreak <= 0 || !this.deadHosts.contains(hostOf(channel.url))) {
                    break;
                } else {
                    i3 = i4;
                }
            } else {
                this.listView.setSelection(i2);
                playChannel(this.visibleChannels.get(i2), z);
                return;
            }
        }
        this.listView.setSelection(i2);
        playChannel(channel, z);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void togglePlayPause() {
        if (this.player == null || this.current == null) {
            if (this.current != null) {
                playChannel(this.current, true);
                return;
            }
            return;
        }
        try {
            if (this.player.isPlaying()) {
                this.player.pause();
                this.isPlaying = false;
                this.userPaused = true;
                if (this.wakeLock != null && this.wakeLock.isHeld()) {
                    this.wakeLock.release();
                }
            } else {
                this.player.start();
                this.isPlaying = true;
                this.userPaused = false;
                this.lastPos = -1;
                this.lastPosChangeMs = System.currentTimeMillis();
                if (this.wakeLock != null && !this.wakeLock.isHeld()) {
                    this.wakeLock.acquire();
                }
            }
        } catch (Throwable th) {
            playChannel(this.current, true);
        }
        updatePlayPauseLabel();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updatePlayPauseLabel() {
        if (this.playPauseBtn != null) {
            this.playPauseBtn.setText(this.isPlaying ? "Jeda" : "Putar");
        }
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public void onSurfaceTextureAvailable(SurfaceTexture surfaceTexture, int i, int i2) {
        this.surfaceReady = true;
        this.playerSurface = new Surface(surfaceTexture);
        if (this.player != null) {
            try {
                this.player.setSurface(this.playerSurface);
            } catch (Throwable th) {
            }
        }
        updateTextureTransform();
        if (this.current != null && this.current.url != null && !this.current.url.startsWith("webview:") && !this.isPlaying && !this.playbackFailed) {
            playChannel(this.current, false);
        }
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public void onSurfaceTextureSizeChanged(SurfaceTexture surfaceTexture, int i, int i2) {
        updateTextureTransform();
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public boolean onSurfaceTextureDestroyed(SurfaceTexture surfaceTexture) {
        this.surfaceReady = false;
        if (this.player != null) {
            try {
                this.player.setSurface(null);
            } catch (Throwable th) {
            }
        }
        if (this.playerSurface != null) {
            try {
                this.playerSurface.release();
            } catch (Throwable th2) {
            }
            this.playerSurface = null;
            return true;
        }
        return true;
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public void onSurfaceTextureUpdated(SurfaceTexture surfaceTexture) {
    }

    @Override // android.app.Activity, android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration configuration) {
        LinearLayout.LayoutParams layoutParams;
        LinearLayout.LayoutParams layoutParams2;
        super.onConfigurationChanged(configuration);
        int i = configuration.orientation;
        if (i == this.lastOrientation) {
            return;
        }
        this.lastOrientation = i;
        int i2 = i == 2 ? 1 : 0;
        if (this.bodyLayout != null) {
            this.bodyLayout.setOrientation(i2 ^ 1);
        }
        if (this.playerBox != null) {
            FrameLayout frameLayout = this.playerBox;
            if (i2 != 0) {
                layoutParams2 = new LinearLayout.LayoutParams(0, -1, 1.5f);
            } else {
                layoutParams2 = new LinearLayout.LayoutParams(-1, 0, 1.2f);
            }
            frameLayout.setLayoutParams(layoutParams2);
        }
        if (this.sidePanel != null) {
            if (i2 != 0) {
                layoutParams = new LinearLayout.LayoutParams(0, -1, 1.0f);
            } else {
                layoutParams = new LinearLayout.LayoutParams(-1, 0, 1.0f);
            }
            if (i2 != 0) {
                layoutParams.setMargins(dp(10), 0, 0, 0);
            } else {
                layoutParams.setMargins(0, dp(10), 0, 0);
            }
            this.sidePanel.setLayoutParams(layoutParams);
        }
        this.mainHandler.post(new Runnable() { // from class: id.tvstabil.player.MainActivity.41
            @Override // java.lang.Runnable
            public void run() {
                MainActivity.this.updateTextureTransform();
            }
        });
    }

    private boolean isDescendant(View view, View view2) {
        while (view != null) {
            if (view == view2) {
                return true;
            }
            if (!(view.getParent() instanceof View)) {
                return false;
            }
            view = (View) view.getParent();
        }
        return false;
    }

    @Override // android.app.Activity
    public void onUserInteraction() {
        super.onUserInteraction();
        this.lastActivityMs = System.currentTimeMillis();
        if (this.fullscreen) {
            if (isOverlayVisible() || ((this.controlsBar != null && this.controlsBar.getVisibility() == 0) || (this.hudPanel != null && this.hudPanel.getVisibility() == 0))) {
                this.mainHandler.removeCallbacks(this.hideUiRunnable);
                this.mainHandler.postDelayed(this.hideUiRunnable, 4000L);
            }
        }
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public boolean dispatchTouchEvent(MotionEvent motionEvent) {
        if (motionEvent.getAction() == 0) {
            this.lastActivityMs = System.currentTimeMillis();
            if (this.fullscreen && this.webView != null && this.webView.getVisibility() == 0) {
                showFullscreenUi(true);
            }
        }
        return super.dispatchTouchEvent(motionEvent);
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public boolean dispatchKeyEvent(KeyEvent keyEvent) {
        if (keyEvent.getAction() == 0) {
            int keyCode = keyEvent.getKeyCode();
            this.lastActivityMs = System.currentTimeMillis();
            if (keyCode == 4 && this.webView != null && this.webView.getVisibility() == 0) {
                stopWebViewMedia();
                this.webView.setVisibility(8);
                if (this.surfaceView != null) {
                    this.surfaceView.setVisibility(0);
                }
                return true;
            }
            if (this.fullscreen && keyCode != 4) {
                showHud();
                if (keyCode == 19 || keyCode == 20) {
                    showOverlay(false);
                }
            }
            if (keyCode == 82 || keyCode == 172) {
                if (this.fullscreen) {
                    View currentFocus = getCurrentFocus();
                    if (isOverlayVisible() && currentFocus != null && this.overlayList != null && isDescendant(currentFocus, this.overlayList)) {
                        hideFullscreenUi();
                        showMenuDialog();
                    } else {
                        showOverlay(true);
                    }
                } else {
                    showMenuDialog();
                }
                return true;
            }
            if (this.webView != null && this.webView.getVisibility() == 0 && (keyCode == 23 || keyCode == 66 || keyCode == 21 || keyCode == 22)) {
                this.webView.requestFocus();
                return super.dispatchKeyEvent(keyEvent);
            }
            View currentFocus2 = getCurrentFocus();
            boolean z = (currentFocus2 == null || this.controlsBar == null || !isDescendant(currentFocus2, this.controlsBar)) ? false : true;
            if (this.fullscreen) {
                if (keyCode == 19) {
                    playRelative(-1, true);
                    return true;
                }
                if (keyCode == 20) {
                    playRelative(1, true);
                    return true;
                }
                if (!z) {
                    if ((keyCode == 23 || keyCode == 66) && ((this.webView == null || this.webView.getVisibility() != 0) && (!isOverlayVisible() || currentFocus2 == null || this.overlayList == null || !isDescendant(currentFocus2, this.overlayList)))) {
                        showOverlay(false);
                        togglePlayPause();
                        return true;
                    }
                    if (keyCode == 22 && (this.webView == null || this.webView.getVisibility() != 0)) {
                        showControls();
                        this.playPauseBtn.requestFocus();
                        return true;
                    }
                    if (keyCode == 21 && (this.webView == null || this.webView.getVisibility() != 0)) {
                        setFullscreen(false);
                        return true;
                    }
                }
            } else {
                if (z && (keyCode == 19 || keyCode == 20)) {
                    playRelative(keyCode != 19 ? 1 : -1, true);
                    return true;
                }
                if (!z && currentFocus2 != null && this.listView != null && isDescendant(currentFocus2, this.listView) && keyCode == 22) {
                    setFullscreen(true);
                    return true;
                }
            }
        }
        return super.dispatchKeyEvent(keyEvent);
    }

    @Override // android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyDown(int i, KeyEvent keyEvent) {
        if (i == 166) {
            playRelative(-1, true);
            return true;
        }
        if (i == 167) {
            playRelative(1, true);
            return true;
        }
        if (i == 82 || i == 172) {
            showMenuDialog();
            return true;
        }
        if (this.fullscreen) {
            if (i == 19) {
                playRelative(-1, true);
                return true;
            }
            if (i == 20) {
                playRelative(1, true);
                return true;
            }
            if (i == 21 || i == 22) {
                try {
                    if (this.player != null) {
                        this.player.seekTo(Math.max(0, this.player.getCurrentPosition() + (i == 21 ? -10000 : 10000)));
                    }
                } catch (Throwable th) {
                }
                return true;
            }
            if (i == 23 || i == 66) {
                togglePlayPause();
                return true;
            }
        }
        return super.onKeyDown(i, keyEvent);
    }

    @Override // android.app.Activity
    public void onBackPressed() {
        if (this.webView != null && this.webView.getVisibility() == 0) {
            stopWebViewMedia();
            this.webView.setVisibility(8);
            if (this.surfaceView != null) {
                this.surfaceView.setVisibility(0);
                return;
            }
            return;
        }
        if (this.fullscreen && (isOverlayVisible() || ((this.controlsBar != null && this.controlsBar.getVisibility() == 0) || (this.hudPanel != null && this.hudPanel.getVisibility() == 0)))) {
            hideFullscreenUi();
            return;
        }
        if (this.fullscreen) {
            setFullscreen(false);
            return;
        }
        long currentTimeMillis = System.currentTimeMillis();
        if (currentTimeMillis - this.lastBackMs < 2000) {
            finishAffinity();
        } else {
            this.lastBackMs = currentTimeMillis;
            toast("Tekan Back sekali lagi untuk keluar");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Channel focusedChannel() {
        if (this.listView != null) {
            int selectedItemPosition = this.listView.getSelectedItemPosition();
            if (selectedItemPosition >= 0 && selectedItemPosition < this.visibleChannels.size()) {
                return this.visibleChannels.get(selectedItemPosition);
            }
            int checkedItemPosition = this.listView.getCheckedItemPosition();
            if (checkedItemPosition >= 0 && checkedItemPosition < this.visibleChannels.size()) {
                return this.visibleChannels.get(checkedItemPosition);
            }
        }
        return this.current;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showMenuDialog() {
        AlertDialog show = new AlertDialog.Builder(this).setTitle("Menu TV Stabil").setItems(new String[]{"Putar ulang channel ini", "Favoritkan / batalkan favorit channel yang disorot", "Kualitas stream: " + qualityLabel() + " — ubah", "Segarkan daftar channel dari sumber", "Bantuan tombol remote", "Hapus cache playlist"}, new DialogInterface.OnClickListener() { // from class: id.tvstabil.player.MainActivity.42
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                if (i == 0 && MainActivity.this.current != null) {
                    MainActivity.this.playChannel(MainActivity.this.current, true);
                    return;
                }
                if (i == 1) {
                    Channel focusedChannel = MainActivity.this.focusedChannel();
                    if (focusedChannel != null) {
                        MainActivity.this.toggleFavorite(focusedChannel);
                        return;
                    }
                    return;
                }
                if (i == 2) {
                    String str = "hemat";
                    String string = MainActivity.this.prefs.getString("quality", "hemat");
                    if ("hemat".equals(string)) {
                        str = "sedang";
                    } else if ("sedang".equals(string)) {
                        str = "terbaik";
                    }
                    MainActivity.this.applyQuality(str, true);
                    MainActivity.this.toast("Kualitas: " + MainActivity.this.qualityLabel());
                    return;
                }
                if (i == 3) {
                    MainActivity.this.refreshInBackground();
                    return;
                }
                if (i == 4) {
                    MainActivity.this.showHelpDialog();
                } else if (i == 5) {
                    try {
                        MainActivity.this.cacheFile().delete();
                    } catch (Throwable th) {
                    }
                    MainActivity.this.toast("Cache dihapus — memakai paket bawaan");
                    MainActivity.this.loadInitialPlaylist();
                    MainActivity.this.applyFilter(MainActivity.this.currentFilter);
                }
            }
        }).setNegativeButton("Tutup", (DialogInterface.OnClickListener) null).show();
        this.dialogShowing = true;
        show.setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: id.tvstabil.player.MainActivity.43
            @Override // android.content.DialogInterface.OnDismissListener
            public void onDismiss(DialogInterface dialogInterface) {
                MainActivity.this.dialogShowing = false;
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showHelpDialog() {
        AlertDialog show = new AlertDialog.Builder(this).setTitle("Bantuan remote").setMessage("Navigasi remote (Atas/Bawah, Kiri/Kanan, OK, Menu, Kembali, Volume):\n• Atas / Bawah — pindah channel yang disorot\n• OK (tengah) — putar channel / pilih tombol\n• Kiri / Kanan — pindah tombol\n• Di daftar channel, Kanan — masuk layar penuh\n• Di layar penuh: Atas/Bawah ganti channel, Tengah = jeda/putar, Kiri = kembali ke daftar, Kanan = tampilkan tombol\n• Di layar penuh, daftar channel muncul sesaat di sisi kanan setiap ganti channel, lalu tertutup sendiri\n• Kategori di atas daftar: Semua / Anak / Favorit (Kiri/Kanan untuk pindah)\n• Menu — favoritkan channel, atur kualitas stream (Hemat/Sedang/Terbaik), segarkan sumber, bantuan\n• Kualitas Hemat membatasi stream ke maks 540p agar tidak buffering di koneksi lambat. Kalau macet >12 detik, aplikasi memuat ulang sendiri.\n• Tekan lama OK pada channel — tambah/hapus favorit\n• Volume + / − — besar kecilkan suara\n• Kembali — keluar layar penuh; tekan dua kali untuk keluar aplikasi\n\nKalau sumber channel mati, aplikasi otomatis mencoba lagi, pindah server, lalu pindah channel. Daftar channel tersimpan offline dan tidak akan hilang.").setPositiveButton("Mengerti", (DialogInterface.OnClickListener) null).show();
        this.dialogShowing = true;
        show.setOnDismissListener(new DialogInterface.OnDismissListener() { // from class: id.tvstabil.player.MainActivity.44
            @Override // android.content.DialogInterface.OnDismissListener
            public void onDismiss(DialogInterface dialogInterface) {
                MainActivity.this.dialogShowing = false;
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setStatus(final String str) {
        this.mainHandler.post(new Runnable() { // from class: id.tvstabil.player.MainActivity.45
            @Override // java.lang.Runnable
            public void run() {
                if (MainActivity.this.statusView != null) {
                    MainActivity.this.statusView.setText(str);
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void toast(String str) {
        Toast.makeText(this, str, 0).show();
    }

    @Override // android.app.Activity
    protected void onPause() {
        super.onPause();
        if (this.webView != null) {
            try {
                this.webView.onPause();
            } catch (Throwable th) {
            }
        }
    }

    @Override // android.app.Activity
    protected void onResume() {
        super.onResume();
        if (this.webView != null && this.webView.getVisibility() == 0) {
            try {
                this.webView.onResume();
            } catch (Throwable th) {
            }
        }
    }

    @Override // android.app.Activity
    protected void onDestroy() {
        this.mainHandler.removeCallbacks(this.retryRunnable);
        this.mainHandler.removeCallbacks(this.nextRunnable);
        try {
            ConnectivityManager connectivityManager = (ConnectivityManager) getSystemService("connectivity");
            if (connectivityManager != null) {
                connectivityManager.unregisterNetworkCallback(this.networkCallback);
            }
        } catch (Throwable th) {
        }
        try {
            unregisterReceiver(this.configReceiver);
        } catch (Throwable th2) {
        }
        if (this.player != null) {
            try {
                this.player.release();
            } catch (Throwable th3) {
            }
            this.player = null;
        }
        if (this.wakeLock != null && this.wakeLock.isHeld()) {
            this.wakeLock.release();
        }
        if (this.proxy != null) {
            this.proxy.stop();
        }
        if (this.webView != null) {
            try {
                this.webView.destroy();
            } catch (Throwable th4) {
            }
        }
        this.refreshExec.shutdownNow();
        this.logoExec.shutdownNow();
        super.onDestroy();
    }
}
