.class public Lid/tvstabil/player/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;


# static fields
.field private static final MIRRORS:[Ljava/lang/String;

.field private static final VERSION_CODE:I = 0x7


# instance fields
.field private adapter:Landroid/widget/ArrayAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/widget/ArrayAdapter<",
            "Lid/tvstabil/player/Channel;",
            ">;"
        }
    .end annotation
.end field

.field private allChannels:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lid/tvstabil/player/Channel;",
            ">;"
        }
    .end annotation
.end field

.field private autoFailStreak:I

.field private bodyLayout:Landroid/widget/LinearLayout;

.field private chipsRow:Landroid/widget/LinearLayout;

.field private final configReceiver:Landroid/content/BroadcastReceiver;

.field private connectionView:Landroid/widget/TextView;

.field private controlsBar:Landroid/widget/LinearLayout;

.field private current:Lid/tvstabil/player/Channel;

.field private currentFilter:Ljava/lang/String;

.field private deadHosts:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private dialogShowing:Z

.field private errorView:Landroid/widget/TextView;

.field private favoriteKeys:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private fullscreen:Z

.field private headerBar:Landroid/widget/LinearLayout;

.field private hideOverlayRunnable:Ljava/lang/Runnable;

.field private hideUiRunnable:Ljava/lang/Runnable;

.field private hudPanel:Landroid/widget/LinearLayout;

.field private isPlaying:Z

.field private lastActivityMs:J

.field private lastBackMs:J

.field private lastOrientation:I

.field private lastPos:I

.field private lastPosChangeMs:J

.field private lastRxBytes:J

.field private lastRxTimeMs:J

.field private listView:Landroid/widget/ListView;

.field private loadingBar:Landroid/widget/ProgressBar;

.field private logoCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private logoExec:Ljava/util/concurrent/ExecutorService;

.field private mainHandler:Landroid/os/Handler;

.field private networkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

.field private nextRunnable:Ljava/lang/Runnable;

.field private nowView:Landroid/widget/TextView;

.field private overlayAdapter:Landroid/widget/ArrayAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/widget/ArrayAdapter<",
            "Lid/tvstabil/player/Channel;",
            ">;"
        }
    .end annotation
.end field

.field private overlayList:Landroid/widget/ListView;

.field private overlayPanel:Landroid/widget/LinearLayout;

.field private playPauseBtn:Landroid/widget/Button;

.field private playbackFailed:Z

.field private player:Landroid/media/MediaPlayer;

.field private playerBox:Landroid/widget/FrameLayout;

.field private playerSurface:Landroid/view/Surface;

.field private prefs:Landroid/content/SharedPreferences;

.field private prepareTimeoutRunnable:Ljava/lang/Runnable;

.field private proxy:Lid/tvstabil/player/LocalProxy;

.field private proxyOk:Z

.field private proxyStage:Z

.field private final recentErrors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private refreshExec:Ljava/util/concurrent/ExecutorService;

.field private retryCount:I

.field private retryRunnable:Ljava/lang/Runnable;

.field private rootView:Landroid/widget/LinearLayout;

.field private safeMode:Z

.field private sidePanel:Landroid/widget/LinearLayout;

.field private stallRecoveries:I

.field private stallRunnable:Ljava/lang/Runnable;

.field private statusView:Landroid/widget/TextView;

.field private surfaceReady:Z

.field private surfaceView:Landroid/view/TextureView;

.field private triedUrls:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private userPaused:Z

.field private videoH:I

.field private videoW:I

.field private visibleChannels:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lid/tvstabil/player/Channel;",
            ">;"
        }
    .end annotation
.end field

.field private wakeLock:Landroid/os/PowerManager$WakeLock;

.field private wantedIds:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private wantedOrder:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private webView:Landroid/webkit/WebView;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 89
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "https://iptv-org.github.io/iptv/countries/id.m3u"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "https://raw.githubusercontent.com/iptv-org/iptv/master/countries/id.m3u"

    aput-object v2, v0, v1

    sput-object v0, Lid/tvstabil/player/MainActivity;->MIRRORS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 6

    .line 85
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 94
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lid/tvstabil/player/MainActivity;->mainHandler:Landroid/os/Handler;

    .line 95
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lid/tvstabil/player/MainActivity;->refreshExec:Ljava/util/concurrent/ExecutorService;

    .line 96
    const/4 v0, 0x3

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lid/tvstabil/player/MainActivity;->logoExec:Ljava/util/concurrent/ExecutorService;

    .line 97
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lid/tvstabil/player/MainActivity;->logoCache:Ljava/util/Map;

    .line 100
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lid/tvstabil/player/MainActivity;->allChannels:Ljava/util/List;

    .line 101
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lid/tvstabil/player/MainActivity;->visibleChannels:Ljava/util/List;

    .line 102
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lid/tvstabil/player/MainActivity;->wantedIds:Ljava/util/Set;

    .line 103
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lid/tvstabil/player/MainActivity;->wantedOrder:Ljava/util/List;

    .line 104
    const/4 v0, -0x1

    iput v0, p0, Lid/tvstabil/player/MainActivity;->lastOrientation:I

    .line 105
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Lid/tvstabil/player/MainActivity;->favoriteKeys:Ljava/util/Set;

    .line 131
    const/4 v1, 0x0

    iput-boolean v1, p0, Lid/tvstabil/player/MainActivity;->surfaceReady:Z

    .line 132
    iput-boolean v1, p0, Lid/tvstabil/player/MainActivity;->isPlaying:Z

    .line 133
    iput-boolean v1, p0, Lid/tvstabil/player/MainActivity;->playbackFailed:Z

    .line 134
    iput-boolean v1, p0, Lid/tvstabil/player/MainActivity;->fullscreen:Z

    .line 135
    iput-boolean v1, p0, Lid/tvstabil/player/MainActivity;->safeMode:Z

    .line 136
    iput v1, p0, Lid/tvstabil/player/MainActivity;->videoW:I

    iput v1, p0, Lid/tvstabil/player/MainActivity;->videoH:I

    .line 138
    const/4 v2, 0x0

    iput-object v2, p0, Lid/tvstabil/player/MainActivity;->current:Lid/tvstabil/player/Channel;

    .line 139
    iput v1, p0, Lid/tvstabil/player/MainActivity;->retryCount:I

    .line 140
    iput v1, p0, Lid/tvstabil/player/MainActivity;->autoFailStreak:I

    .line 141
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    iput-object v2, p0, Lid/tvstabil/player/MainActivity;->triedUrls:Ljava/util/Set;

    .line 142
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lid/tvstabil/player/MainActivity;->lastBackMs:J

    .line 145
    iput-boolean v1, p0, Lid/tvstabil/player/MainActivity;->proxyOk:Z

    .line 146
    iput-boolean v1, p0, Lid/tvstabil/player/MainActivity;->proxyStage:Z

    .line 147
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iput-wide v4, p0, Lid/tvstabil/player/MainActivity;->lastActivityMs:J

    .line 148
    iput-boolean v1, p0, Lid/tvstabil/player/MainActivity;->dialogShowing:Z

    .line 149
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    iput-object v4, p0, Lid/tvstabil/player/MainActivity;->deadHosts:Ljava/util/Set;

    .line 164
    const-wide/16 v4, -0x1

    iput-wide v4, p0, Lid/tvstabil/player/MainActivity;->lastRxBytes:J

    .line 165
    iput-wide v2, p0, Lid/tvstabil/player/MainActivity;->lastRxTimeMs:J

    .line 166
    iput-boolean v1, p0, Lid/tvstabil/player/MainActivity;->userPaused:Z

    .line 167
    iput v0, p0, Lid/tvstabil/player/MainActivity;->lastPos:I

    .line 168
    iput-wide v2, p0, Lid/tvstabil/player/MainActivity;->lastPosChangeMs:J

    .line 169
    iput v1, p0, Lid/tvstabil/player/MainActivity;->stallRecoveries:I

    .line 171
    new-instance v0, Lid/tvstabil/player/MainActivity$1;

    invoke-direct {v0, p0}, Lid/tvstabil/player/MainActivity$1;-><init>(Lid/tvstabil/player/MainActivity;)V

    iput-object v0, p0, Lid/tvstabil/player/MainActivity;->retryRunnable:Ljava/lang/Runnable;

    .line 177
    new-instance v0, Lid/tvstabil/player/MainActivity$2;

    invoke-direct {v0, p0}, Lid/tvstabil/player/MainActivity$2;-><init>(Lid/tvstabil/player/MainActivity;)V

    iput-object v0, p0, Lid/tvstabil/player/MainActivity;->hideUiRunnable:Ljava/lang/Runnable;

    .line 220
    new-instance v0, Lid/tvstabil/player/MainActivity$3;

    invoke-direct {v0, p0}, Lid/tvstabil/player/MainActivity$3;-><init>(Lid/tvstabil/player/MainActivity;)V

    iput-object v0, p0, Lid/tvstabil/player/MainActivity;->hideOverlayRunnable:Ljava/lang/Runnable;

    .line 262
    new-instance v0, Lid/tvstabil/player/MainActivity$5;

    invoke-direct {v0, p0}, Lid/tvstabil/player/MainActivity$5;-><init>(Lid/tvstabil/player/MainActivity;)V

    iput-object v0, p0, Lid/tvstabil/player/MainActivity;->nextRunnable:Ljava/lang/Runnable;

    .line 268
    new-instance v0, Lid/tvstabil/player/MainActivity$6;

    invoke-direct {v0, p0}, Lid/tvstabil/player/MainActivity$6;-><init>(Lid/tvstabil/player/MainActivity;)V

    iput-object v0, p0, Lid/tvstabil/player/MainActivity;->prepareTimeoutRunnable:Ljava/lang/Runnable;

    .line 278
    new-instance v0, Lid/tvstabil/player/MainActivity$7;

    invoke-direct {v0, p0}, Lid/tvstabil/player/MainActivity$7;-><init>(Lid/tvstabil/player/MainActivity;)V

    iput-object v0, p0, Lid/tvstabil/player/MainActivity;->stallRunnable:Ljava/lang/Runnable;

    .line 328
    new-instance v0, Lid/tvstabil/player/MainActivity$8;

    invoke-direct {v0, p0}, Lid/tvstabil/player/MainActivity$8;-><init>(Lid/tvstabil/player/MainActivity;)V

    iput-object v0, p0, Lid/tvstabil/player/MainActivity;->networkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    .line 371
    new-instance v0, Lid/tvstabil/player/MainActivity$9;

    invoke-direct {v0, p0}, Lid/tvstabil/player/MainActivity$9;-><init>(Lid/tvstabil/player/MainActivity;)V

    iput-object v0, p0, Lid/tvstabil/player/MainActivity;->configReceiver:Landroid/content/BroadcastReceiver;

    .line 389
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lid/tvstabil/player/MainActivity;->recentErrors:Ljava/util/List;

    .line 1415
    const-string v0, "Semua"

    iput-object v0, p0, Lid/tvstabil/player/MainActivity;->currentFilter:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lid/tvstabil/player/MainActivity;)Lid/tvstabil/player/Channel;
    .locals 0

    .line 85
    iget-object p0, p0, Lid/tvstabil/player/MainActivity;->current:Lid/tvstabil/player/Channel;

    return-object p0
.end method

.method static synthetic access$100(Lid/tvstabil/player/MainActivity;)Z
    .locals 0

    .line 85
    iget-boolean p0, p0, Lid/tvstabil/player/MainActivity;->isPlaying:Z

    return p0
.end method

.method static synthetic access$1000(Lid/tvstabil/player/MainActivity;)Landroid/widget/ListView;
    .locals 0

    .line 85
    iget-object p0, p0, Lid/tvstabil/player/MainActivity;->overlayList:Landroid/widget/ListView;

    return-object p0
.end method

.method static synthetic access$102(Lid/tvstabil/player/MainActivity;Z)Z
    .locals 0

    .line 85
    iput-boolean p1, p0, Lid/tvstabil/player/MainActivity;->isPlaying:Z

    return p1
.end method

.method static synthetic access$1100(Lid/tvstabil/player/MainActivity;IZ)V
    .locals 0

    .line 85
    invoke-direct {p0, p1, p2}, Lid/tvstabil/player/MainActivity;->playRelative(IZ)V

    return-void
.end method

.method static synthetic access$1200(Lid/tvstabil/player/MainActivity;)Z
    .locals 0

    .line 85
    iget-boolean p0, p0, Lid/tvstabil/player/MainActivity;->userPaused:Z

    return p0
.end method

.method static synthetic access$1300(Lid/tvstabil/player/MainActivity;Ljava/lang/String;)V
    .locals 0

    .line 85
    invoke-direct {p0, p1}, Lid/tvstabil/player/MainActivity;->setStatus(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1400(Lid/tvstabil/player/MainActivity;)Landroid/media/MediaPlayer;
    .locals 0

    .line 85
    iget-object p0, p0, Lid/tvstabil/player/MainActivity;->player:Landroid/media/MediaPlayer;

    return-object p0
.end method

.method static synthetic access$1500(Lid/tvstabil/player/MainActivity;)V
    .locals 0

    .line 85
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->handlePlaybackError()V

    return-void
.end method

.method static synthetic access$1600(Lid/tvstabil/player/MainActivity;)V
    .locals 0

    .line 85
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->updateConnectionStatus()V

    return-void
.end method

.method static synthetic access$1700(Lid/tvstabil/player/MainActivity;)V
    .locals 0

    .line 85
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->checkStall()V

    return-void
.end method

.method static synthetic access$1800(Lid/tvstabil/player/MainActivity;)Z
    .locals 0

    .line 85
    iget-boolean p0, p0, Lid/tvstabil/player/MainActivity;->playbackFailed:Z

    return p0
.end method

.method static synthetic access$1802(Lid/tvstabil/player/MainActivity;Z)Z
    .locals 0

    .line 85
    iput-boolean p1, p0, Lid/tvstabil/player/MainActivity;->playbackFailed:Z

    return p1
.end method

.method static synthetic access$1902(Lid/tvstabil/player/MainActivity;I)I
    .locals 0

    .line 85
    iput p1, p0, Lid/tvstabil/player/MainActivity;->retryCount:I

    return p1
.end method

.method static synthetic access$200(Lid/tvstabil/player/MainActivity;Lid/tvstabil/player/Channel;Z)V
    .locals 0

    .line 85
    invoke-direct {p0, p1, p2}, Lid/tvstabil/player/MainActivity;->playChannel(Lid/tvstabil/player/Channel;Z)V

    return-void
.end method

.method static synthetic access$2000(Lid/tvstabil/player/MainActivity;Landroid/content/Intent;)V
    .locals 0

    .line 85
    invoke-direct {p0, p1}, Lid/tvstabil/player/MainActivity;->handleConfigIntent(Landroid/content/Intent;)V

    return-void
.end method

.method static synthetic access$2100(Lid/tvstabil/player/MainActivity;Ljava/lang/String;I)Ljava/lang/String;
    .locals 0

    .line 85
    invoke-direct {p0, p1, p2}, Lid/tvstabil/player/MainActivity;->fetchText(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2200(Lid/tvstabil/player/MainActivity;)Landroid/content/SharedPreferences;
    .locals 0

    .line 85
    iget-object p0, p0, Lid/tvstabil/player/MainActivity;->prefs:Landroid/content/SharedPreferences;

    return-object p0
.end method

.method static synthetic access$2300(Lid/tvstabil/player/MainActivity;)V
    .locals 0

    .line 85
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->refreshInBackground()V

    return-void
.end method

.method static synthetic access$2400(Lid/tvstabil/player/MainActivity;Ljava/lang/String;)Ljava/io/File;
    .locals 0

    .line 85
    invoke-direct {p0, p1}, Lid/tvstabil/player/MainActivity;->downloadApk(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2500(Lid/tvstabil/player/MainActivity;Ljava/io/File;)V
    .locals 0

    .line 85
    invoke-direct {p0, p1}, Lid/tvstabil/player/MainActivity;->promptInstallApk(Ljava/io/File;)V

    return-void
.end method

.method static synthetic access$2600(Lid/tvstabil/player/MainActivity;)Landroid/widget/ListView;
    .locals 0

    .line 85
    iget-object p0, p0, Lid/tvstabil/player/MainActivity;->listView:Landroid/widget/ListView;

    return-object p0
.end method

.method static synthetic access$2700(Lid/tvstabil/player/MainActivity;)V
    .locals 0

    .line 85
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->showMenuDialog()V

    return-void
.end method

.method static synthetic access$2800(Lid/tvstabil/player/MainActivity;)Landroid/widget/TextView;
    .locals 0

    .line 85
    iget-object p0, p0, Lid/tvstabil/player/MainActivity;->errorView:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$2900(Lid/tvstabil/player/MainActivity;Landroid/webkit/WebView;)V
    .locals 0

    .line 85
    invoke-direct {p0, p1}, Lid/tvstabil/player/MainActivity;->injectFix(Landroid/webkit/WebView;)V

    return-void
.end method

.method static synthetic access$300(Lid/tvstabil/player/MainActivity;)Z
    .locals 0

    .line 85
    iget-boolean p0, p0, Lid/tvstabil/player/MainActivity;->fullscreen:Z

    return p0
.end method

.method static synthetic access$3000(Lid/tvstabil/player/MainActivity;)V
    .locals 0

    .line 85
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->stopWebViewMedia()V

    return-void
.end method

.method static synthetic access$3100(Lid/tvstabil/player/MainActivity;)Landroid/webkit/WebView;
    .locals 0

    .line 85
    iget-object p0, p0, Lid/tvstabil/player/MainActivity;->webView:Landroid/webkit/WebView;

    return-object p0
.end method

.method static synthetic access$3200(Lid/tvstabil/player/MainActivity;)Landroid/view/TextureView;
    .locals 0

    .line 85
    iget-object p0, p0, Lid/tvstabil/player/MainActivity;->surfaceView:Landroid/view/TextureView;

    return-object p0
.end method

.method static synthetic access$3300(Lid/tvstabil/player/MainActivity;)V
    .locals 0

    .line 85
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->togglePlayPause()V

    return-void
.end method

.method static synthetic access$3400(Lid/tvstabil/player/MainActivity;Z)V
    .locals 0

    .line 85
    invoke-direct {p0, p1}, Lid/tvstabil/player/MainActivity;->setFullscreen(Z)V

    return-void
.end method

.method static synthetic access$3500(Lid/tvstabil/player/MainActivity;)V
    .locals 0

    .line 85
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->toggleControls()V

    return-void
.end method

.method static synthetic access$3600(Lid/tvstabil/player/MainActivity;)I
    .locals 0

    .line 85
    iget p0, p0, Lid/tvstabil/player/MainActivity;->videoW:I

    return p0
.end method

.method static synthetic access$3602(Lid/tvstabil/player/MainActivity;I)I
    .locals 0

    .line 85
    iput p1, p0, Lid/tvstabil/player/MainActivity;->videoW:I

    return p1
.end method

.method static synthetic access$3700(Lid/tvstabil/player/MainActivity;)I
    .locals 0

    .line 85
    iget p0, p0, Lid/tvstabil/player/MainActivity;->videoH:I

    return p0
.end method

.method static synthetic access$3702(Lid/tvstabil/player/MainActivity;I)I
    .locals 0

    .line 85
    iput p1, p0, Lid/tvstabil/player/MainActivity;->videoH:I

    return p1
.end method

.method static synthetic access$3800(Lid/tvstabil/player/MainActivity;)V
    .locals 0

    .line 85
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->updateTextureTransform()V

    return-void
.end method

.method static synthetic access$3900(Lid/tvstabil/player/MainActivity;I)I
    .locals 0

    .line 85
    invoke-direct {p0, p1}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$400(Lid/tvstabil/player/MainActivity;)Z
    .locals 0

    .line 85
    iget-boolean p0, p0, Lid/tvstabil/player/MainActivity;->dialogShowing:Z

    return p0
.end method

.method static synthetic access$4000(Lid/tvstabil/player/MainActivity;)Ljava/util/List;
    .locals 0

    .line 85
    iget-object p0, p0, Lid/tvstabil/player/MainActivity;->visibleChannels:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$402(Lid/tvstabil/player/MainActivity;Z)Z
    .locals 0

    .line 85
    iput-boolean p1, p0, Lid/tvstabil/player/MainActivity;->dialogShowing:Z

    return p1
.end method

.method static synthetic access$4100(Lid/tvstabil/player/MainActivity;)Ljava/util/List;
    .locals 0

    .line 85
    iget-object p0, p0, Lid/tvstabil/player/MainActivity;->allChannels:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$4102(Lid/tvstabil/player/MainActivity;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 85
    iput-object p1, p0, Lid/tvstabil/player/MainActivity;->allChannels:Ljava/util/List;

    return-object p1
.end method

.method static synthetic access$4200(Lid/tvstabil/player/MainActivity;)Ljava/util/Set;
    .locals 0

    .line 85
    iget-object p0, p0, Lid/tvstabil/player/MainActivity;->favoriteKeys:Ljava/util/Set;

    return-object p0
.end method

.method static synthetic access$4300(Lid/tvstabil/player/MainActivity;Ljava/lang/String;Landroid/widget/ImageView;)V
    .locals 0

    .line 85
    invoke-direct {p0, p1, p2}, Lid/tvstabil/player/MainActivity;->loadLogo(Ljava/lang/String;Landroid/widget/ImageView;)V

    return-void
.end method

.method static synthetic access$4400(Lid/tvstabil/player/MainActivity;Lid/tvstabil/player/Channel;)V
    .locals 0

    .line 85
    invoke-direct {p0, p1}, Lid/tvstabil/player/MainActivity;->toggleFavorite(Lid/tvstabil/player/Channel;)V

    return-void
.end method

.method static synthetic access$4500(Lid/tvstabil/player/MainActivity;)Ljava/util/Map;
    .locals 0

    .line 85
    iget-object p0, p0, Lid/tvstabil/player/MainActivity;->logoCache:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$4600()[Ljava/lang/String;
    .locals 1

    .line 85
    sget-object v0, Lid/tvstabil/player/MainActivity;->MIRRORS:[Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$4700(Lid/tvstabil/player/MainActivity;)Ljava/util/Set;
    .locals 0

    .line 85
    iget-object p0, p0, Lid/tvstabil/player/MainActivity;->wantedIds:Ljava/util/Set;

    return-object p0
.end method

.method static synthetic access$4800(Lid/tvstabil/player/MainActivity;)Ljava/util/List;
    .locals 0

    .line 85
    iget-object p0, p0, Lid/tvstabil/player/MainActivity;->wantedOrder:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$4900(Lid/tvstabil/player/MainActivity;)Ljava/io/File;
    .locals 0

    .line 85
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->cacheFile()Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$500(Lid/tvstabil/player/MainActivity;)Landroid/os/Handler;
    .locals 0

    .line 85
    iget-object p0, p0, Lid/tvstabil/player/MainActivity;->mainHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$5000(Lid/tvstabil/player/MainActivity;)V
    .locals 0

    .line 85
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->rebuildWantedFromAll()V

    return-void
.end method

.method static synthetic access$5100(Lid/tvstabil/player/MainActivity;)Ljava/lang/String;
    .locals 0

    .line 85
    iget-object p0, p0, Lid/tvstabil/player/MainActivity;->currentFilter:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$5200(Lid/tvstabil/player/MainActivity;Ljava/lang/String;)V
    .locals 0

    .line 85
    invoke-direct {p0, p1}, Lid/tvstabil/player/MainActivity;->applyFilter(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$5300(Lid/tvstabil/player/MainActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 85
    invoke-direct {p0, p1}, Lid/tvstabil/player/MainActivity;->mirrorHost(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$5400(Lid/tvstabil/player/MainActivity;)Ljava/lang/Runnable;
    .locals 0

    .line 85
    iget-object p0, p0, Lid/tvstabil/player/MainActivity;->prepareTimeoutRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$5500(Lid/tvstabil/player/MainActivity;Ljava/lang/String;)V
    .locals 0

    .line 85
    invoke-direct {p0, p1}, Lid/tvstabil/player/MainActivity;->cliLog(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$5602(Lid/tvstabil/player/MainActivity;I)I
    .locals 0

    .line 85
    iput p1, p0, Lid/tvstabil/player/MainActivity;->autoFailStreak:I

    return p1
.end method

.method static synthetic access$5700(Lid/tvstabil/player/MainActivity;)Landroid/os/PowerManager$WakeLock;
    .locals 0

    .line 85
    iget-object p0, p0, Lid/tvstabil/player/MainActivity;->wakeLock:Landroid/os/PowerManager$WakeLock;

    return-object p0
.end method

.method static synthetic access$5800(Lid/tvstabil/player/MainActivity;)V
    .locals 0

    .line 85
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->updatePlayPauseLabel()V

    return-void
.end method

.method static synthetic access$5900(Lid/tvstabil/player/MainActivity;)Landroid/widget/ArrayAdapter;
    .locals 0

    .line 85
    iget-object p0, p0, Lid/tvstabil/player/MainActivity;->adapter:Landroid/widget/ArrayAdapter;

    return-object p0
.end method

.method static synthetic access$600(Lid/tvstabil/player/MainActivity;)Landroid/widget/ProgressBar;
    .locals 0

    .line 85
    iget-object p0, p0, Lid/tvstabil/player/MainActivity;->loadingBar:Landroid/widget/ProgressBar;

    return-object p0
.end method

.method static synthetic access$6000(Lid/tvstabil/player/MainActivity;)Lid/tvstabil/player/Channel;
    .locals 0

    .line 85
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->focusedChannel()Lid/tvstabil/player/Channel;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$6100(Lid/tvstabil/player/MainActivity;Ljava/lang/String;Z)V
    .locals 0

    .line 85
    invoke-direct {p0, p1, p2}, Lid/tvstabil/player/MainActivity;->applyQuality(Ljava/lang/String;Z)V

    return-void
.end method

.method static synthetic access$6200(Lid/tvstabil/player/MainActivity;)Ljava/lang/String;
    .locals 0

    .line 85
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->qualityLabel()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$6300(Lid/tvstabil/player/MainActivity;Ljava/lang/String;)V
    .locals 0

    .line 85
    invoke-direct {p0, p1}, Lid/tvstabil/player/MainActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$6400(Lid/tvstabil/player/MainActivity;)V
    .locals 0

    .line 85
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->showHelpDialog()V

    return-void
.end method

.method static synthetic access$6500(Lid/tvstabil/player/MainActivity;)V
    .locals 0

    .line 85
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->loadInitialPlaylist()V

    return-void
.end method

.method static synthetic access$6600(Lid/tvstabil/player/MainActivity;)Landroid/widget/TextView;
    .locals 0

    .line 85
    iget-object p0, p0, Lid/tvstabil/player/MainActivity;->statusView:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$700(Lid/tvstabil/player/MainActivity;)J
    .locals 2

    .line 85
    iget-wide v0, p0, Lid/tvstabil/player/MainActivity;->lastActivityMs:J

    return-wide v0
.end method

.method static synthetic access$800(Lid/tvstabil/player/MainActivity;)V
    .locals 0

    .line 85
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->hideFullscreenUi()V

    return-void
.end method

.method static synthetic access$900(Lid/tvstabil/player/MainActivity;)V
    .locals 0

    .line 85
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->hideOverlay()V

    return-void
.end method

.method private applyFilter(Ljava/lang/String;)V
    .locals 4

    .line 1438
    iput-object p1, p0, Lid/tvstabil/player/MainActivity;->currentFilter:Ljava/lang/String;

    .line 1439
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->visibleChannels:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1440
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->allChannels:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lid/tvstabil/player/Channel;

    .line 1441
    const-string v2, "Anak"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 1442
    iget-object v2, v1, Lid/tvstabil/player/Channel;->group:Ljava/lang/String;

    if-eqz v2, :cond_0

    iget-object v2, v1, Lid/tvstabil/player/Channel;->group:Ljava/lang/String;

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_0
    const-string v2, ""

    .line 1443
    :goto_1
    const-string v3, "kids"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, "animation"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    :cond_1
    iget-object v2, p0, Lid/tvstabil/player/MainActivity;->visibleChannels:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1444
    :cond_2
    goto :goto_2

    :cond_3
    const-string v2, "Favorit"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 1445
    iget-object v2, p0, Lid/tvstabil/player/MainActivity;->favoriteKeys:Ljava/util/Set;

    invoke-virtual {v1}, Lid/tvstabil/player/Channel;->favKey()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    iget-object v2, p0, Lid/tvstabil/player/MainActivity;->visibleChannels:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 1447
    :cond_4
    iget-object v2, p0, Lid/tvstabil/player/MainActivity;->visibleChannels:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1449
    :cond_5
    :goto_2
    goto :goto_0

    .line 1450
    :cond_6
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->adapter:Landroid/widget/ArrayAdapter;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->adapter:Landroid/widget/ArrayAdapter;

    invoke-virtual {v0}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V

    .line 1451
    :cond_7
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->overlayAdapter:Landroid/widget/ArrayAdapter;

    if-eqz v0, :cond_8

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->overlayAdapter:Landroid/widget/ArrayAdapter;

    invoke-virtual {v0}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V

    .line 1452
    :cond_8
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->rebuildChips()V

    .line 1453
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->visibleChannels:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Tidak ada channel untuk "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lid/tvstabil/player/MainActivity;->setStatus(Ljava/lang/String;)V

    .line 1454
    :cond_9
    return-void
.end method

.method private applyFullscreenVisibility()V
    .locals 7

    .line 1260
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->headerBar:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->sidePanel:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->controlsBar:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    goto/16 :goto_7

    .line 1261
    :cond_0
    iget-boolean v0, p0, Lid/tvstabil/player/MainActivity;->fullscreen:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    const/16 v0, 0x8

    goto :goto_0

    :cond_1
    move v0, v1

    .line 1262
    :goto_0
    iget-object v2, p0, Lid/tvstabil/player/MainActivity;->headerBar:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1263
    iget-object v2, p0, Lid/tvstabil/player/MainActivity;->sidePanel:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1264
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->showControls()V

    .line 1265
    iget-boolean v0, p0, Lid/tvstabil/player/MainActivity;->fullscreen:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->hudPanel:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->hudPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1268
    :cond_2
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->rootView:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_7

    .line 1269
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->rootView:Landroid/widget/LinearLayout;

    iget-boolean v2, p0, Lid/tvstabil/player/MainActivity;->fullscreen:Z

    const/16 v3, 0xc

    if-eqz v2, :cond_3

    move v2, v1

    goto :goto_1

    :cond_3
    invoke-direct {p0, v3}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v2

    :goto_1
    iget-boolean v4, p0, Lid/tvstabil/player/MainActivity;->fullscreen:Z

    const/16 v5, 0xa

    if-eqz v4, :cond_4

    move v4, v1

    goto :goto_2

    :cond_4
    invoke-direct {p0, v5}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v4

    :goto_2
    iget-boolean v6, p0, Lid/tvstabil/player/MainActivity;->fullscreen:Z

    if-eqz v6, :cond_5

    move v3, v1

    goto :goto_3

    :cond_5
    invoke-direct {p0, v3}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v3

    :goto_3
    iget-boolean v6, p0, Lid/tvstabil/player/MainActivity;->fullscreen:Z

    if-eqz v6, :cond_6

    move v5, v1

    goto :goto_4

    :cond_6
    invoke-direct {p0, v5}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v5

    :goto_4
    invoke-virtual {v0, v2, v4, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1272
    :cond_7
    :try_start_0
    invoke-virtual {p0}, Lid/tvstabil/player/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    iget-boolean v2, p0, Lid/tvstabil/player/MainActivity;->fullscreen:Z

    if-eqz v2, :cond_8

    .line 1273
    const/16 v1, 0x1706

    goto :goto_5

    .line 1275
    :cond_8
    nop

    .line 1272
    :goto_5
    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_6

    .line 1276
    :catchall_0
    move-exception v0

    :goto_6
    nop

    .line 1277
    return-void

    .line 1260
    :cond_9
    :goto_7
    return-void
.end method

.method private applyQuality(Ljava/lang/String;Z)V
    .locals 4

    .line 310
    if-eqz p2, :cond_0

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "quality"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 311
    :cond_0
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->proxy:Lid/tvstabil/player/LocalProxy;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 312
    const-string v0, "terbaik"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p1, p0, Lid/tvstabil/player/MainActivity;->proxy:Lid/tvstabil/player/LocalProxy;

    const-wide/16 v2, 0x0

    invoke-virtual {p1, v2, v3, v1}, Lid/tvstabil/player/LocalProxy;->setQuality(JI)V

    goto :goto_0

    .line 313
    :cond_1
    const-string v0, "sedang"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lid/tvstabil/player/MainActivity;->proxy:Lid/tvstabil/player/LocalProxy;

    const-wide/32 v2, 0x4c4b40

    const/16 v0, 0x2d0

    invoke-virtual {p1, v2, v3, v0}, Lid/tvstabil/player/LocalProxy;->setQuality(JI)V

    goto :goto_0

    .line 314
    :cond_2
    iget-object p1, p0, Lid/tvstabil/player/MainActivity;->proxy:Lid/tvstabil/player/LocalProxy;

    const-wide/32 v2, 0x2625a0

    const/16 v0, 0x21c

    invoke-virtual {p1, v2, v3, v0}, Lid/tvstabil/player/LocalProxy;->setQuality(JI)V

    .line 316
    :cond_3
    :goto_0
    if-eqz p2, :cond_4

    iget-object p1, p0, Lid/tvstabil/player/MainActivity;->current:Lid/tvstabil/player/Channel;

    if-eqz p1, :cond_4

    iget-boolean p1, p0, Lid/tvstabil/player/MainActivity;->userPaused:Z

    if-nez p1, :cond_4

    .line 317
    iget-object p1, p0, Lid/tvstabil/player/MainActivity;->current:Lid/tvstabil/player/Channel;

    invoke-direct {p0, p1, v1}, Lid/tvstabil/player/MainActivity;->playChannel(Lid/tvstabil/player/Channel;Z)V

    .line 319
    :cond_4
    return-void
.end method

.method private buildUi()V
    .locals 16

    .line 832
    move-object/from16 v1, p0

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 833
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 834
    const-string v3, "#06110B"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 835
    const/16 v3, 0xc

    invoke-direct {v1, v3}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v4

    const/16 v5, 0xa

    invoke-direct {v1, v5}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v6

    invoke-direct {v1, v3}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v7

    invoke-direct {v1, v5}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v8

    invoke-virtual {v0, v4, v6, v7, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 836
    iput-object v0, v1, Lid/tvstabil/player/MainActivity;->rootView:Landroid/widget/LinearLayout;

    .line 837
    invoke-virtual {v1, v0}, Lid/tvstabil/player/MainActivity;->setContentView(Landroid/view/View;)V

    .line 839
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, v1, Lid/tvstabil/player/MainActivity;->headerBar:Landroid/widget/LinearLayout;

    .line 840
    iget-object v4, v1, Lid/tvstabil/player/MainActivity;->headerBar:Landroid/widget/LinearLayout;

    const/4 v6, 0x0

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 841
    iget-object v4, v1, Lid/tvstabil/player/MainActivity;->headerBar:Landroid/widget/LinearLayout;

    const/16 v7, 0x10

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 842
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 843
    const-string v7, "TV STABIL"

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 844
    const-string v7, "#35E08A"

    invoke-static {v7}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 845
    const/high16 v8, 0x41a00000    # 20.0f

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 846
    sget-object v8, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 847
    iget-object v8, v1, Lid/tvstabil/player/MainActivity;->headerBar:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 849
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v4, v1, Lid/tvstabil/player/MainActivity;->statusView:Landroid/widget/TextView;

    .line 850
    iget-object v4, v1, Lid/tvstabil/player/MainActivity;->statusView:Landroid/widget/TextView;

    const-string v8, "#9FB3A8"

    invoke-static {v8}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 851
    iget-object v4, v1, Lid/tvstabil/player/MainActivity;->statusView:Landroid/widget/TextView;

    const/high16 v8, 0x41500000    # 13.0f

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 852
    iget-object v4, v1, Lid/tvstabil/player/MainActivity;->statusView:Landroid/widget/TextView;

    const/4 v9, 0x2

    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 853
    iget-object v4, v1, Lid/tvstabil/player/MainActivity;->statusView:Landroid/widget/TextView;

    sget-object v10, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 854
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v4, v6, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 855
    const/16 v12, 0xe

    invoke-direct {v1, v12}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v13

    const/16 v14, 0x8

    invoke-direct {v1, v14}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v15

    invoke-virtual {v4, v13, v6, v15, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 856
    iget-object v13, v1, Lid/tvstabil/player/MainActivity;->statusView:Landroid/widget/TextView;

    invoke-virtual {v13, v4}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 857
    iget-object v4, v1, Lid/tvstabil/player/MainActivity;->headerBar:Landroid/widget/LinearLayout;

    iget-object v13, v1, Lid/tvstabil/player/MainActivity;->statusView:Landroid/widget/TextView;

    invoke-virtual {v4, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 859
    const-string v4, "Segarkan"

    invoke-direct {v1, v4}, Lid/tvstabil/player/MainActivity;->makeButton(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v4

    .line 860
    new-instance v13, Lid/tvstabil/player/MainActivity$16;

    invoke-direct {v13, v1}, Lid/tvstabil/player/MainActivity$16;-><init>(Lid/tvstabil/player/MainActivity;)V

    invoke-virtual {v4, v13}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 863
    iget-object v13, v1, Lid/tvstabil/player/MainActivity;->headerBar:Landroid/widget/LinearLayout;

    invoke-virtual {v13, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 865
    const-string v4, "Menu"

    invoke-direct {v1, v4}, Lid/tvstabil/player/MainActivity;->makeButton(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v4

    .line 866
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v13, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 867
    invoke-direct {v1, v14}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v15

    invoke-virtual {v13, v15, v6, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 868
    invoke-virtual {v4, v13}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 869
    new-instance v13, Lid/tvstabil/player/MainActivity$17;

    invoke-direct {v13, v1}, Lid/tvstabil/player/MainActivity$17;-><init>(Lid/tvstabil/player/MainActivity;)V

    invoke-virtual {v4, v13}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 872
    iget-object v13, v1, Lid/tvstabil/player/MainActivity;->headerBar:Landroid/widget/LinearLayout;

    invoke-virtual {v13, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 873
    iget-object v4, v1, Lid/tvstabil/player/MainActivity;->headerBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 875
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v4, v1, Lid/tvstabil/player/MainActivity;->connectionView:Landroid/widget/TextView;

    .line 876
    iget-object v4, v1, Lid/tvstabil/player/MainActivity;->connectionView:Landroid/widget/TextView;

    const/high16 v13, 0x41400000    # 12.0f

    invoke-virtual {v4, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 877
    iget-object v4, v1, Lid/tvstabil/player/MainActivity;->connectionView:Landroid/widget/TextView;

    invoke-static {v7}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v13

    invoke-virtual {v4, v13}, Landroid/widget/TextView;->setTextColor(I)V

    .line 878
    iget-object v4, v1, Lid/tvstabil/player/MainActivity;->connectionView:Landroid/widget/TextView;

    const/4 v13, 0x4

    invoke-direct {v1, v13}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v15

    invoke-virtual {v4, v6, v15, v6, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 881
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v4, v1, Lid/tvstabil/player/MainActivity;->nowView:Landroid/widget/TextView;

    .line 882
    iget-object v4, v1, Lid/tvstabil/player/MainActivity;->nowView:Landroid/widget/TextView;

    const-string v15, "Pilih channel \u2014 tekan OK / tombol tengah remote untuk memutar"

    invoke-virtual {v4, v15}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 883
    iget-object v4, v1, Lid/tvstabil/player/MainActivity;->nowView:Landroid/widget/TextView;

    const/4 v15, -0x1

    invoke-virtual {v4, v15}, Landroid/widget/TextView;->setTextColor(I)V

    .line 884
    iget-object v4, v1, Lid/tvstabil/player/MainActivity;->nowView:Landroid/widget/TextView;

    const/high16 v8, 0x41800000    # 16.0f

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 885
    iget-object v4, v1, Lid/tvstabil/player/MainActivity;->nowView:Landroid/widget/TextView;

    const/4 v12, 0x6

    invoke-direct {v1, v12}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v8

    invoke-direct {v1, v13}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {v4, v6, v8, v6, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 888
    invoke-virtual/range {p0 .. p0}, Lid/tvstabil/player/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v3

    iget v3, v3, Landroid/content/res/Configuration;->orientation:I

    if-ne v3, v9, :cond_0

    move v3, v2

    goto :goto_0

    :cond_0
    move v3, v6

    .line 889
    :goto_0
    invoke-virtual/range {p0 .. p0}, Lid/tvstabil/player/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v4

    iget v4, v4, Landroid/content/res/Configuration;->orientation:I

    iput v4, v1, Lid/tvstabil/player/MainActivity;->lastOrientation:I

    .line 890
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 891
    iput-object v4, v1, Lid/tvstabil/player/MainActivity;->bodyLayout:Landroid/widget/LinearLayout;

    .line 892
    xor-int/lit8 v8, v3, 0x1

    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 893
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v15, v6, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 894
    invoke-virtual {v0, v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 896
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lid/tvstabil/player/MainActivity;->playerBox:Landroid/widget/FrameLayout;

    .line 897
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->playerBox:Landroid/widget/FrameLayout;

    const/high16 v8, -0x1000000

    invoke-virtual {v0, v8}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 898
    if-eqz v3, :cond_1

    .line 899
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3fc00000    # 1.5f

    invoke-direct {v0, v6, v15, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    goto :goto_1

    .line 900
    :cond_1
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const v8, 0x3f99999a    # 1.2f

    invoke-direct {v0, v15, v6, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 901
    :goto_1
    iget-object v8, v1, Lid/tvstabil/player/MainActivity;->playerBox:Landroid/widget/FrameLayout;

    invoke-virtual {v8, v0}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 902
    new-instance v0, Landroid/view/TextureView;

    invoke-direct {v0, v1}, Landroid/view/TextureView;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lid/tvstabil/player/MainActivity;->surfaceView:Landroid/view/TextureView;

    .line 903
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->surfaceView:Landroid/view/TextureView;

    invoke-virtual {v0, v2}, Landroid/view/TextureView;->setFocusable(Z)V

    .line 904
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->surfaceView:Landroid/view/TextureView;

    invoke-virtual {v0, v2}, Landroid/view/TextureView;->setFocusableInTouchMode(Z)V

    .line 905
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->surfaceView:Landroid/view/TextureView;

    invoke-virtual {v0, v1}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 906
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->playerBox:Landroid/widget/FrameLayout;

    iget-object v8, v1, Lid/tvstabil/player/MainActivity;->surfaceView:Landroid/view/TextureView;

    invoke-virtual {v0, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 908
    :try_start_0
    new-instance v0, Landroid/webkit/WebView;

    invoke-direct {v0, v1}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lid/tvstabil/player/MainActivity;->webView:Landroid/webkit/WebView;

    .line 909
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->setFocusable(Z)V

    .line 910
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->setFocusableInTouchMode(Z)V

    .line 911
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    .line 912
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 913
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 914
    invoke-virtual {v0, v6}, Landroid/webkit/WebSettings;->setMediaPlaybackRequiresUserGesture(Z)V

    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v8

    iget-object v9, v1, Lid/tvstabil/player/MainActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v8, v9, v2}, Landroid/webkit/CookieManager;->setAcceptThirdPartyCookies(Landroid/webkit/WebView;Z)V

    const/16 v8, 0x2

    invoke-virtual {v0, v8}, Landroid/webkit/WebSettings;->setCacheMode(I)V

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setDatabaseEnabled(Z)V

    .line 915
    invoke-virtual {v0, v6}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    .line 916
    invoke-virtual {v0, v6}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    .line 917
    iget-object v8, v1, Lid/tvstabil/player/MainActivity;->webView:Landroid/webkit/WebView;

    const/16 v9, 0x64

    invoke-virtual {v8, v9}, Landroid/webkit/WebView;->setInitialScale(I)V

    .line 918
    invoke-virtual {v0, v9}, Landroid/webkit/WebSettings;->setTextZoom(I)V

    .line 919
    const-string v8, "Mozilla/5.0 (Linux; Android 16) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36"

    invoke-virtual {v0, v8}, Landroid/webkit/WebSettings;->setUserAgentString(Ljava/lang/String;)V

    .line 920
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->webView:Landroid/webkit/WebView;

    new-instance v8, Lid/tvstabil/player/MainActivity$18;

    invoke-direct {v8, v1}, Lid/tvstabil/player/MainActivity$18;-><init>(Lid/tvstabil/player/MainActivity;)V

    invoke-virtual {v0, v8}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 940
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->webView:Landroid/webkit/WebView;

    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v8, v15, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v8}, Landroid/webkit/WebView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 941
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0, v14}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 942
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->playerBox:Landroid/widget/FrameLayout;

    iget-object v8, v1, Lid/tvstabil/player/MainActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 945
    goto :goto_2

    .line 943
    :catchall_0
    move-exception v0

    .line 944
    const/4 v0, 0x0

    iput-object v0, v1, Lid/tvstabil/player/MainActivity;->webView:Landroid/webkit/WebView;

    .line 947
    :goto_2
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lid/tvstabil/player/MainActivity;->hudPanel:Landroid/widget/LinearLayout;

    .line 948
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->hudPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 949
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 950
    const/high16 v8, -0x5a000000

    invoke-virtual {v0, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-direct {v1, v5}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v0, v8}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 951
    iget-object v8, v1, Lid/tvstabil/player/MainActivity;->hudPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 952
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->hudPanel:Landroid/widget/LinearLayout;

    invoke-direct {v1, v5}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v8

    invoke-direct {v1, v12}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v9

    invoke-direct {v1, v5}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v11

    invoke-direct {v1, v12}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {v0, v8, v9, v11, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 953
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v10, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 954
    const/16 v2, 0x33

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 955
    const/16 v2, 0xc

    invoke-direct {v1, v2}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v8

    invoke-direct {v1, v2}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v9

    invoke-virtual {v0, v8, v9, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 956
    iget-object v2, v1, Lid/tvstabil/player/MainActivity;->hudPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 957
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->connectionView:Landroid/widget/TextView;

    invoke-virtual {v0, v6, v6, v6, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 958
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->hudPanel:Landroid/widget/LinearLayout;

    iget-object v2, v1, Lid/tvstabil/player/MainActivity;->connectionView:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 959
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->nowView:Landroid/widget/TextView;

    invoke-virtual {v0, v6, v6, v6, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 960
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->hudPanel:Landroid/widget/LinearLayout;

    iget-object v2, v1, Lid/tvstabil/player/MainActivity;->nowView:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 961
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->playerBox:Landroid/widget/FrameLayout;

    iget-object v2, v1, Lid/tvstabil/player/MainActivity;->hudPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 962
    new-instance v0, Landroid/widget/ProgressBar;

    invoke-direct {v0, v1}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lid/tvstabil/player/MainActivity;->loadingBar:Landroid/widget/ProgressBar;

    .line 963
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v10, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 964
    const/16 v2, 0x11

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 965
    iget-object v8, v1, Lid/tvstabil/player/MainActivity;->loadingBar:Landroid/widget/ProgressBar;

    invoke-virtual {v8, v0}, Landroid/widget/ProgressBar;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 966
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->loadingBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v14}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 967
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->playerBox:Landroid/widget/FrameLayout;

    iget-object v8, v1, Lid/tvstabil/player/MainActivity;->loadingBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 968
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lid/tvstabil/player/MainActivity;->errorView:Landroid/widget/TextView;

    .line 969
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->errorView:Landroid/widget/TextView;

    const/high16 v8, 0x41800000    # 16.0f

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 970
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->errorView:Landroid/widget/TextView;

    invoke-virtual {v0, v15}, Landroid/widget/TextView;->setTextColor(I)V

    .line 971
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->errorView:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 972
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->errorView:Landroid/widget/TextView;

    const/16 v8, 0x12

    invoke-direct {v1, v8}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v9

    const/16 v11, 0xe

    invoke-direct {v1, v11}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v12

    invoke-direct {v1, v8}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v8

    invoke-direct {v1, v11}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v11

    invoke-virtual {v0, v9, v12, v8, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 973
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 974
    const/high16 v8, -0x34000000    # -3.3554432E7f

    invoke-virtual {v0, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v8, 0xc

    invoke-direct {v1, v8}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v9

    int-to-float v8, v9

    invoke-virtual {v0, v8}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 975
    iget-object v8, v1, Lid/tvstabil/player/MainActivity;->errorView:Landroid/widget/TextView;

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 976
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v10, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 977
    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 978
    iget-object v8, v1, Lid/tvstabil/player/MainActivity;->errorView:Landroid/widget/TextView;

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 979
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->errorView:Landroid/widget/TextView;

    invoke-virtual {v0, v14}, Landroid/widget/TextView;->setVisibility(I)V

    .line 980
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->playerBox:Landroid/widget/FrameLayout;

    iget-object v8, v1, Lid/tvstabil/player/MainActivity;->errorView:Landroid/widget/TextView;

    invoke-virtual {v0, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 982
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lid/tvstabil/player/MainActivity;->controlsBar:Landroid/widget/LinearLayout;

    .line 983
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->controlsBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 984
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->controlsBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 985
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 986
    const/high16 v2, -0x4d000000

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v2, 0x14

    invoke-direct {v1, v2}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 987
    iget-object v2, v1, Lid/tvstabil/player/MainActivity;->controlsBar:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 988
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->controlsBar:Landroid/widget/LinearLayout;

    const/4 v2, 0x3

    invoke-direct {v1, v2}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v8

    invoke-direct {v1, v2}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v9

    invoke-direct {v1, v2}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v11

    invoke-direct {v1, v2}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {v0, v8, v9, v11, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 989
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v10, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 990
    const/16 v2, 0x53

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 991
    const/16 v2, 0xc

    invoke-direct {v1, v2}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v8

    invoke-direct {v1, v5}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {v0, v8, v6, v6, v2}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 992
    iget-object v2, v1, Lid/tvstabil/player/MainActivity;->controlsBar:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 993
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->controlsBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v14}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 995
    const-string v0, "\u25b2"

    invoke-direct {v1, v0}, Lid/tvstabil/player/MainActivity;->makeControlButton(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v0

    .line 996
    new-instance v2, Lid/tvstabil/player/MainActivity$19;

    invoke-direct {v2, v1}, Lid/tvstabil/player/MainActivity$19;-><init>(Lid/tvstabil/player/MainActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 999
    iget-object v2, v1, Lid/tvstabil/player/MainActivity;->controlsBar:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1001
    const-string v0, "Jeda"

    invoke-direct {v1, v0}, Lid/tvstabil/player/MainActivity;->makeControlButton(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v0

    iput-object v0, v1, Lid/tvstabil/player/MainActivity;->playPauseBtn:Landroid/widget/Button;

    .line 1002
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1003
    invoke-direct {v1, v13}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {v1, v13}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v8

    invoke-virtual {v0, v2, v6, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1004
    iget-object v2, v1, Lid/tvstabil/player/MainActivity;->playPauseBtn:Landroid/widget/Button;

    invoke-virtual {v2, v0}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1005
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->playPauseBtn:Landroid/widget/Button;

    new-instance v2, Lid/tvstabil/player/MainActivity$20;

    invoke-direct {v2, v1}, Lid/tvstabil/player/MainActivity$20;-><init>(Lid/tvstabil/player/MainActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1008
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->controlsBar:Landroid/widget/LinearLayout;

    iget-object v2, v1, Lid/tvstabil/player/MainActivity;->playPauseBtn:Landroid/widget/Button;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1010
    const-string v0, "\u25bc"

    invoke-direct {v1, v0}, Lid/tvstabil/player/MainActivity;->makeControlButton(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v0

    .line 1011
    new-instance v2, Lid/tvstabil/player/MainActivity$21;

    invoke-direct {v2, v1}, Lid/tvstabil/player/MainActivity$21;-><init>(Lid/tvstabil/player/MainActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1014
    iget-object v2, v1, Lid/tvstabil/player/MainActivity;->controlsBar:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1016
    const-string v0, "Penuh"

    invoke-direct {v1, v0}, Lid/tvstabil/player/MainActivity;->makeControlButton(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v0

    .line 1017
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1018
    invoke-direct {v1, v13}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v8

    invoke-virtual {v2, v8, v6, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1019
    invoke-virtual {v0, v2}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1020
    new-instance v2, Lid/tvstabil/player/MainActivity$22;

    invoke-direct {v2, v1}, Lid/tvstabil/player/MainActivity$22;-><init>(Lid/tvstabil/player/MainActivity;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1023
    iget-object v2, v1, Lid/tvstabil/player/MainActivity;->controlsBar:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1024
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->playerBox:Landroid/widget/FrameLayout;

    iget-object v2, v1, Lid/tvstabil/player/MainActivity;->controlsBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 1027
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lid/tvstabil/player/MainActivity;->overlayPanel:Landroid/widget/LinearLayout;

    .line 1028
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->overlayPanel:Landroid/widget/LinearLayout;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1029
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v2, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/high16 v8, 0x33000000

    const v9, -0xdfbedf5

    filled-new-array {v8, v9}, [I

    move-result-object v8

    invoke-direct {v0, v2, v8}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 1031
    iget-object v2, v1, Lid/tvstabil/player/MainActivity;->overlayPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1032
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->overlayPanel:Landroid/widget/LinearLayout;

    const/16 v2, 0x24

    invoke-direct {v1, v2}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v2

    const/16 v8, 0xc

    invoke-direct {v1, v8}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v9

    invoke-direct {v1, v5}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v10

    invoke-direct {v1, v8}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v8

    invoke-virtual {v0, v2, v9, v10, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1033
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v2, 0x14a

    invoke-direct {v1, v2}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v2

    invoke-direct {v0, v2, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 1034
    const/16 v2, 0x15

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 1035
    iget-object v2, v1, Lid/tvstabil/player/MainActivity;->overlayPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1036
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1037
    const-string v2, "CHANNEL"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1038
    invoke-static {v7}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1039
    const/high16 v2, 0x41500000    # 13.0f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1040
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1041
    invoke-direct {v1, v5}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v2

    const/4 v7, 0x6

    invoke-direct {v1, v7}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v8

    invoke-virtual {v0, v2, v6, v6, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1042
    iget-object v2, v1, Lid/tvstabil/player/MainActivity;->overlayPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1043
    new-instance v0, Landroid/widget/ListView;

    invoke-direct {v0, v1}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lid/tvstabil/player/MainActivity;->overlayList:Landroid/widget/ListView;

    .line 1044
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->overlayList:Landroid/widget/ListView;

    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v2, v6}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 1045
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->overlayList:Landroid/widget/ListView;

    invoke-direct {v1, v13}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setDividerHeight(I)V

    .line 1046
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->overlayList:Landroid/widget/ListView;

    const-string v2, "#14532D"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v7

    invoke-direct {v1, v6, v7}, Lid/tvstabil/player/MainActivity;->selector(II)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v7

    invoke-virtual {v0, v7}, Landroid/widget/ListView;->setSelector(Landroid/graphics/drawable/Drawable;)V

    .line 1047
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->overlayList:Landroid/widget/ListView;

    const/4 v7, 0x1

    invoke-virtual {v0, v7}, Landroid/widget/ListView;->setChoiceMode(I)V

    .line 1048
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->overlayList:Landroid/widget/ListView;

    invoke-virtual {v0, v6}, Landroid/widget/ListView;->setBackgroundColor(I)V

    .line 1050
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v0, v15, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1051
    iget-object v7, v1, Lid/tvstabil/player/MainActivity;->overlayList:Landroid/widget/ListView;

    invoke-virtual {v7, v0}, Landroid/widget/ListView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1052
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->overlayPanel:Landroid/widget/LinearLayout;

    iget-object v7, v1, Lid/tvstabil/player/MainActivity;->overlayList:Landroid/widget/ListView;

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1053
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->overlayPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v14}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1054
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->playerBox:Landroid/widget/FrameLayout;

    iget-object v7, v1, Lid/tvstabil/player/MainActivity;->overlayPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 1055
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->controlsBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->bringToFront()V

    .line 1057
    nop

    .line 1058
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->surfaceView:Landroid/view/TextureView;

    new-instance v7, Lid/tvstabil/player/MainActivity$23;

    invoke-direct {v7, v1}, Lid/tvstabil/player/MainActivity$23;-><init>(Lid/tvstabil/player/MainActivity;)V

    invoke-virtual {v0, v7}, Landroid/view/TextureView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1061
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->playerBox:Landroid/widget/FrameLayout;

    new-instance v7, Lid/tvstabil/player/MainActivity$24;

    invoke-direct {v7, v1}, Lid/tvstabil/player/MainActivity$24;-><init>(Lid/tvstabil/player/MainActivity;)V

    invoke-virtual {v0, v7}, Landroid/widget/FrameLayout;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 1066
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->playerBox:Landroid/widget/FrameLayout;

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1068
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lid/tvstabil/player/MainActivity;->sidePanel:Landroid/widget/LinearLayout;

    .line 1069
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->sidePanel:Landroid/widget/LinearLayout;

    const/4 v7, 0x1

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1070
    if-eqz v3, :cond_2

    .line 1071
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v0, v6, v15, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    goto :goto_3

    .line 1072
    :cond_2
    const/high16 v7, 0x3f800000    # 1.0f

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v15, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1073
    :goto_3
    if-eqz v3, :cond_3

    invoke-direct {v1, v5}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {v0, v3, v6, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    goto :goto_4

    :cond_3
    invoke-direct {v1, v5}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {v0, v6, v3, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1074
    :goto_4
    iget-object v3, v1, Lid/tvstabil/player/MainActivity;->sidePanel:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1077
    new-instance v0, Landroid/widget/HorizontalScrollView;

    invoke-direct {v0, v1}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 1078
    invoke-virtual {v0, v6}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 1079
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, v1, Lid/tvstabil/player/MainActivity;->chipsRow:Landroid/widget/LinearLayout;

    .line 1080
    iget-object v3, v1, Lid/tvstabil/player/MainActivity;->chipsRow:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1081
    iget-object v3, v1, Lid/tvstabil/player/MainActivity;->chipsRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 1082
    iget-object v3, v1, Lid/tvstabil/player/MainActivity;->sidePanel:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1084
    new-instance v0, Landroid/widget/ListView;

    invoke-direct {v0, v1}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lid/tvstabil/player/MainActivity;->listView:Landroid/widget/ListView;

    .line 1085
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->listView:Landroid/widget/ListView;

    new-instance v3, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v3, v6}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v3}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 1086
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->listView:Landroid/widget/ListView;

    const/4 v3, 0x6

    invoke-direct {v1, v3}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/ListView;->setDividerHeight(I)V

    .line 1087
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->listView:Landroid/widget/ListView;

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-direct {v1, v6, v2}, Lid/tvstabil/player/MainActivity;->selector(II)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setSelector(Landroid/graphics/drawable/Drawable;)V

    .line 1088
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->listView:Landroid/widget/ListView;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setChoiceMode(I)V

    .line 1089
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v0, v15, v6, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1090
    invoke-direct {v1, v14}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {v0, v6, v2, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1091
    iget-object v2, v1, Lid/tvstabil/player/MainActivity;->listView:Landroid/widget/ListView;

    invoke-virtual {v2, v0}, Landroid/widget/ListView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1092
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->sidePanel:Landroid/widget/LinearLayout;

    iget-object v2, v1, Lid/tvstabil/player/MainActivity;->listView:Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1093
    iget-object v0, v1, Lid/tvstabil/player/MainActivity;->sidePanel:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1094
    return-void
.end method

.method private cacheFile()Ljava/io/File;
    .locals 3

    .line 1297
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lid/tvstabil/player/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "playlist_cache.m3u"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private checkSafeMode()V
    .locals 9

    .line 771
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 772
    iget-object v2, p0, Lid/tvstabil/player/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "crash_first"

    const-wide/16 v4, 0x0

    invoke-interface {v2, v3, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    .line 773
    iget-object v6, p0, Lid/tvstabil/player/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v7, "crash_count"

    const/4 v8, 0x0

    invoke-interface {v6, v7, v8}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v6

    .line 774
    const/4 v7, 0x3

    if-lt v6, v7, :cond_0

    cmp-long v4, v2, v4

    if-lez v4, :cond_0

    sub-long/2addr v0, v2

    const-wide/32 v2, 0xea60

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    const/4 v8, 0x1

    :cond_0
    iput-boolean v8, p0, Lid/tvstabil/player/MainActivity;->safeMode:Z

    .line 775
    return-void
.end method

.method private checkStall()V
    .locals 6

    .line 287
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 288
    iget-object v2, p0, Lid/tvstabil/player/MainActivity;->player:Landroid/media/MediaPlayer;

    if-eqz v2, :cond_3

    iget-object v2, p0, Lid/tvstabil/player/MainActivity;->current:Lid/tvstabil/player/Channel;

    if-eqz v2, :cond_3

    iget-boolean v2, p0, Lid/tvstabil/player/MainActivity;->isPlaying:Z

    if-eqz v2, :cond_3

    iget-boolean v2, p0, Lid/tvstabil/player/MainActivity;->userPaused:Z

    if-eqz v2, :cond_0

    goto :goto_0

    .line 294
    :cond_0
    :try_start_0
    iget-object v2, p0, Lid/tvstabil/player/MainActivity;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v2}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 295
    iget v3, p0, Lid/tvstabil/player/MainActivity;->lastPos:I

    if-eq v2, v3, :cond_1

    .line 296
    iput v2, p0, Lid/tvstabil/player/MainActivity;->lastPos:I

    .line 297
    iput-wide v0, p0, Lid/tvstabil/player/MainActivity;->lastPosChangeMs:J

    .line 298
    return-void

    .line 300
    :cond_1
    iget-wide v2, p0, Lid/tvstabil/player/MainActivity;->lastPosChangeMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x2ee0

    cmp-long v2, v2, v4

    if-lez v2, :cond_2

    .line 302
    iput-wide v0, p0, Lid/tvstabil/player/MainActivity;->lastPosChangeMs:J

    .line 303
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "STALL "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lid/tvstabil/player/MainActivity;->current:Lid/tvstabil/player/Channel;

    iget-object v1, v1, Lid/tvstabil/player/Channel;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lid/tvstabil/player/MainActivity;->logError(Ljava/lang/String;)V

    .line 304
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Sinyal lemah \u2014 gambar "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lid/tvstabil/player/MainActivity;->current:Lid/tvstabil/player/Channel;

    iget-object v1, v1, Lid/tvstabil/player/Channel;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " macet"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lid/tvstabil/player/MainActivity;->setStatus(Ljava/lang/String;)V

    .line 305
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->showHud()V

    .line 307
    :cond_2
    return-void

    .line 294
    :catchall_0
    move-exception v0

    return-void

    .line 289
    :cond_3
    :goto_0
    const/4 v2, -0x1

    iput v2, p0, Lid/tvstabil/player/MainActivity;->lastPos:I

    .line 290
    iput-wide v0, p0, Lid/tvstabil/player/MainActivity;->lastPosChangeMs:J

    .line 291
    return-void
.end method

.method private checkUpdates()V
    .locals 3

    .line 538
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "config_url"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 539
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 540
    :cond_0
    iget-object v1, p0, Lid/tvstabil/player/MainActivity;->refreshExec:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lid/tvstabil/player/MainActivity$10;

    invoke-direct {v2, p0, v0}, Lid/tvstabil/player/MainActivity$10;-><init>(Lid/tvstabil/player/MainActivity;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 566
    return-void

    .line 539
    :cond_1
    :goto_0
    return-void
.end method

.method private cliLog(Ljava/lang/String;)V
    .locals 1

    .line 392
    const-string v0, "TVStabilCLI"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 393
    return-void
.end method

.method private describeState()Ljava/lang/String;
    .locals 5

    .line 404
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "STATE"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 405
    const-string v1, " ver="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v2, 0x7

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 406
    const-string v1, " ch="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lid/tvstabil/player/MainActivity;->current:Lid/tvstabil/player/Channel;

    if-eqz v2, :cond_0

    iget-object v2, p0, Lid/tvstabil/player/MainActivity;->current:Lid/tvstabil/player/Channel;

    iget-object v2, v2, Lid/tvstabil/player/Channel;->name:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string v2, "none"

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 407
    const-string v1, " playing="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lid/tvstabil/player/MainActivity;->isPlaying:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 408
    const-string v1, " paused="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lid/tvstabil/player/MainActivity;->userPaused:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 410
    :try_start_0
    iget-object v1, p0, Lid/tvstabil/player/MainActivity;->player:Landroid/media/MediaPlayer;

    if-eqz v1, :cond_1

    const-string v1, " pos="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lid/tvstabil/player/MainActivity;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v2}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lid/tvstabil/player/MainActivity;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v2}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 411
    :catchall_0
    move-exception v1

    :cond_1
    :goto_1
    nop

    .line 412
    const-string v1, " fs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lid/tvstabil/player/MainActivity;->fullscreen:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 413
    const-string v1, " filter="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lid/tvstabil/player/MainActivity;->currentFilter:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 414
    const-string v1, " channels="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lid/tvstabil/player/MainActivity;->allChannels:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 415
    const-string v1, " speedBps="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->measuredSpeedBps()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 416
    const-string v1, " quality="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lid/tvstabil/player/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "quality"

    const-string v4, "hemat"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 417
    const-string v1, " customUrl="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lid/tvstabil/player/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "custom_playlist_url"

    const-string v4, "-"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 418
    const-string v1, " configUrl="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lid/tvstabil/player/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "config_url"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 419
    const-string v1, " webview="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lid/tvstabil/player/MainActivity;->webView:Landroid/webkit/WebView;

    if-eqz v2, :cond_2

    iget-object v2, p0, Lid/tvstabil/player/MainActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v2}, Landroid/webkit/WebView;->getVisibility()I

    move-result v2

    if-nez v2, :cond_2

    const/4 v2, 0x1

    goto :goto_2

    :cond_2
    const/4 v2, 0x0

    :goto_2
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 420
    const-string v1, " proxyStage="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lid/tvstabil/player/MainActivity;->proxyStage:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 421
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private downloadApk(Ljava/lang/String;)Ljava/io/File;
    .locals 10

    .line 588
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;

    .line 589
    const/16 v1, 0x3a98

    invoke-virtual {p1, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 590
    const v1, 0xea60

    invoke-virtual {p1, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 591
    const-string v1, "User-Agent"

    const-string v2, "TVStabil/1.1 Android"

    invoke-virtual {p1, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 592
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    const/16 v2, 0xc8

    if-lt v1, v2, :cond_4

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    const/16 v2, 0x12c

    if-lt v1, v2, :cond_0

    goto :goto_0

    .line 593
    :cond_0
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v1

    const-wide/32 v3, 0x1400000

    cmp-long v1, v1, v3

    if-lez v1, :cond_1

    return-object v0

    .line 594
    :cond_1
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Lid/tvstabil/player/MainActivity;->getCacheDir()Ljava/io/File;

    move-result-object v2

    const-string v5, "update.apk"

    invoke-direct {v1, v2, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 595
    new-instance v2, Ljava/io/BufferedInputStream;

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p1

    invoke-direct {v2, p1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 596
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 597
    const/16 v5, 0x4000

    new-array v5, v5, [B

    const-wide/16 v6, 0x0

    .line 598
    :cond_2
    invoke-virtual {v2, v5}, Ljava/io/InputStream;->read([B)I

    move-result v8

    if-lez v8, :cond_3

    .line 599
    const/4 v9, 0x0

    invoke-virtual {p1, v5, v9, v8}, Ljava/io/FileOutputStream;->write([BII)V

    .line 600
    int-to-long v8, v8

    add-long/2addr v6, v8

    .line 601
    cmp-long v8, v6, v3

    if-lez v8, :cond_2

    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    return-object v0

    .line 603
    :cond_3
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 604
    return-object v1

    .line 592
    :cond_4
    :goto_0
    return-object v0

    .line 605
    :catchall_0
    move-exception p1

    .line 606
    return-object v0
.end method

.method private dp(I)I
    .locals 1

    .line 779
    int-to-float p1, p1

    invoke-virtual {p0}, Lid/tvstabil/player/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    float-to-int p1, p1

    return p1
.end method

.method private ensurePlayer()V
    .locals 3

    .line 1481
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->player:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    return-void

    .line 1482
    :cond_0
    new-instance v0, Ltvstabil/FakePlayer;

    invoke-direct {v0, p0}, Ltvstabil/FakePlayer;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lid/tvstabil/player/MainActivity;->player:Landroid/media/MediaPlayer;

    .line 1484
    const/4 v0, 0x1

    :try_start_0
    const-string v1, "power"

    invoke-virtual {p0, v1}, Lid/tvstabil/player/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/PowerManager;

    .line 1485
    if-eqz v1, :cond_1

    .line 1486
    const-string v2, "TVStabil:Player"

    invoke-virtual {v1, v0, v2}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v1

    iput-object v1, p0, Lid/tvstabil/player/MainActivity;->wakeLock:Landroid/os/PowerManager$WakeLock;

    .line 1487
    iget-object v1, p0, Lid/tvstabil/player/MainActivity;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v1, p0, v0}, Landroid/media/MediaPlayer;->setWakeMode(Landroid/content/Context;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 1489
    :catchall_0
    move-exception v1

    :cond_1
    :goto_0
    nop

    .line 1491
    :try_start_1
    iget-object v1, p0, Lid/tvstabil/player/MainActivity;->player:Landroid/media/MediaPlayer;

    new-instance v2, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v2}, Landroid/media/AudioAttributes$Builder;-><init>()V

    .line 1492
    invoke-virtual {v2, v0}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v0

    .line 1493
    const/4 v2, 0x3

    invoke-virtual {v0, v2}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v0

    .line 1494
    invoke-virtual {v0}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v0

    .line 1491
    invoke-virtual {v1, v0}, Landroid/media/MediaPlayer;->setAudioAttributes(Landroid/media/AudioAttributes;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    .line 1495
    :catchall_1
    move-exception v0

    :goto_1
    nop

    .line 1496
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->player:Landroid/media/MediaPlayer;

    new-instance v1, Lid/tvstabil/player/MainActivity$36;

    invoke-direct {v1, p0}, Lid/tvstabil/player/MainActivity$36;-><init>(Lid/tvstabil/player/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 1512
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->player:Landroid/media/MediaPlayer;

    new-instance v1, Lid/tvstabil/player/MainActivity$37;

    invoke-direct {v1, p0}, Lid/tvstabil/player/MainActivity$37;-><init>(Lid/tvstabil/player/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 1521
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->player:Landroid/media/MediaPlayer;

    new-instance v1, Lid/tvstabil/player/MainActivity$38;

    invoke-direct {v1, p0}, Lid/tvstabil/player/MainActivity$38;-><init>(Lid/tvstabil/player/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnInfoListener(Landroid/media/MediaPlayer$OnInfoListener;)V

    .line 1528
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->player:Landroid/media/MediaPlayer;

    new-instance v1, Lid/tvstabil/player/MainActivity$39;

    invoke-direct {v1, p0}, Lid/tvstabil/player/MainActivity$39;-><init>(Lid/tvstabil/player/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnVideoSizeChangedListener(Landroid/media/MediaPlayer$OnVideoSizeChangedListener;)V

    .line 1534
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->player:Landroid/media/MediaPlayer;

    new-instance v1, Lid/tvstabil/player/MainActivity$40;

    invoke-direct {v1, p0}, Lid/tvstabil/player/MainActivity$40;-><init>(Lid/tvstabil/player/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 1540
    return-void
.end method

.method private fetchText(Ljava/lang/String;I)Ljava/lang/String;
    .locals 6

    .line 570
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;

    .line 571
    const/16 v1, 0x2710

    invoke-virtual {p1, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 572
    const/16 v1, 0x3a98

    invoke-virtual {p1, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 573
    const-string v1, "User-Agent"

    const-string v2, "TVStabil/1.1 Android"

    invoke-virtual {p1, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 574
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    const/16 v2, 0xc8

    if-lt v1, v2, :cond_3

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    const/16 v2, 0x12c

    if-lt v1, v2, :cond_0

    goto :goto_0

    .line 575
    :cond_0
    new-instance v1, Ljava/io/BufferedInputStream;

    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 576
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 577
    const/16 v2, 0x2000

    new-array v2, v2, [B

    const/4 v3, 0x0

    move v4, v3

    .line 578
    :cond_1
    invoke-virtual {v1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-lez v5, :cond_2

    invoke-virtual {p1, v2, v3, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    add-int/2addr v4, v5

    if-le v4, p2, :cond_1

    .line 579
    :cond_2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 580
    new-instance p2, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    const-string v1, "UTF-8"

    invoke-direct {p2, p1, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p2

    .line 574
    :cond_3
    :goto_0
    return-object v0

    .line 581
    :catchall_0
    move-exception p1

    .line 582
    return-object v0
.end method

.method private findLastIndex()I
    .locals 5

    .line 1470
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "last_url"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1471
    iget-object v1, p0, Lid/tvstabil/player/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "last_id"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1472
    const/4 v2, 0x0

    :goto_0
    iget-object v3, p0, Lid/tvstabil/player/MainActivity;->allChannels:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 1473
    iget-object v3, p0, Lid/tvstabil/player/MainActivity;->allChannels:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lid/tvstabil/player/Channel;

    .line 1474
    iget-object v4, v3, Lid/tvstabil/player/Channel;->url:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_0

    iget-object v3, v3, Lid/tvstabil/player/Channel;->id:Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_1

    .line 1472
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1474
    :cond_1
    :goto_1
    return v2

    .line 1476
    :cond_2
    const/4 v0, -0x1

    return v0
.end method

.method private focusedChannel()Lid/tvstabil/player/Channel;
    .locals 2

    .line 1921
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->listView:Landroid/widget/ListView;

    if-eqz v0, :cond_1

    .line 1922
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->listView:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getSelectedItemPosition()I

    move-result v0

    .line 1923
    if-ltz v0, :cond_0

    iget-object v1, p0, Lid/tvstabil/player/MainActivity;->visibleChannels:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lid/tvstabil/player/MainActivity;->visibleChannels:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lid/tvstabil/player/Channel;

    return-object v0

    .line 1924
    :cond_0
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->listView:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getCheckedItemPosition()I

    move-result v0

    .line 1925
    if-ltz v0, :cond_1

    iget-object v1, p0, Lid/tvstabil/player/MainActivity;->visibleChannels:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lid/tvstabil/player/MainActivity;->visibleChannels:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lid/tvstabil/player/Channel;

    return-object v0

    .line 1927
    :cond_1
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->current:Lid/tvstabil/player/Channel;

    return-object v0
.end method

.method private handleCliCommand(Ljava/lang/String;)V
    .locals 6

    .line 426
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\\s+"

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    .line 427
    const/4 v1, 0x0

    aget-object v2, v0, v1

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    .line 428
    array-length v3, v0

    const/4 v4, 0x1

    if-le v3, v4, :cond_0

    aget-object v0, v0, v4

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, ""

    .line 429
    :goto_0
    const-string v3, "ping"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 430
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "PONG ver=7 channels="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->allChannels:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lid/tvstabil/player/MainActivity;->cliLog(Ljava/lang/String;)V

    goto/16 :goto_8

    .line 431
    :cond_1
    const-string v3, "status"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 432
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->describeState()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lid/tvstabil/player/MainActivity;->cliLog(Ljava/lang/String;)V

    goto/16 :goto_8

    .line 433
    :cond_2
    const-string v3, "play"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-eqz v3, :cond_7

    .line 434
    nop

    .line 436
    const/4 p1, 0x0

    :try_start_1
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 437
    if-lt v1, v4, :cond_3

    iget-object v2, p0, Lid/tvstabil/player/MainActivity;->allChannels:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-gt v1, v2, :cond_3

    iget-object v2, p0, Lid/tvstabil/player/MainActivity;->allChannels:Ljava/util/List;

    sub-int/2addr v1, v4

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lid/tvstabil/player/Channel;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object p1, v1

    goto :goto_1

    .line 438
    :catchall_0
    move-exception v1

    :cond_3
    :goto_1
    nop

    .line 439
    if-nez p1, :cond_5

    :try_start_2
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_5

    .line 440
    iget-object v1, p0, Lid/tvstabil/player/MainActivity;->allChannels:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lid/tvstabil/player/Channel;

    .line 441
    iget-object v3, v2, Lid/tvstabil/player/Channel;->name:Ljava/lang/String;

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_4

    move-object p1, v2

    goto :goto_3

    .line 442
    :cond_4
    goto :goto_2

    .line 444
    :cond_5
    :goto_3
    if-eqz p1, :cond_6

    .line 445
    invoke-direct {p0, p1, v4}, Lid/tvstabil/player/MainActivity;->playChannel(Lid/tvstabil/player/Channel;Z)V

    .line 446
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "PLAY ok -> "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p1, p1, Lid/tvstabil/player/Channel;->name:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lid/tvstabil/player/MainActivity;->cliLog(Ljava/lang/String;)V

    goto :goto_4

    .line 448
    :cond_6
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "PLAY_ERROR not found: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lid/tvstabil/player/MainActivity;->cliLog(Ljava/lang/String;)V

    .line 450
    :goto_4
    goto/16 :goto_8

    :cond_7
    const-string v3, "next"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    const-string v5, "none"

    if-eqz v3, :cond_9

    .line 451
    :try_start_3
    invoke-direct {p0, v4, v4}, Lid/tvstabil/player/MainActivity;->playRelative(IZ)V

    .line 452
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "NEXT -> "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->current:Lid/tvstabil/player/Channel;

    if-eqz v0, :cond_8

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->current:Lid/tvstabil/player/Channel;

    iget-object v5, v0, Lid/tvstabil/player/Channel;->name:Ljava/lang/String;

    :cond_8
    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lid/tvstabil/player/MainActivity;->cliLog(Ljava/lang/String;)V

    goto/16 :goto_8

    .line 453
    :cond_9
    const-string v3, "prev"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b

    .line 454
    const/4 p1, -0x1

    invoke-direct {p0, p1, v4}, Lid/tvstabil/player/MainActivity;->playRelative(IZ)V

    .line 455
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "PREV -> "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->current:Lid/tvstabil/player/Channel;

    if-eqz v0, :cond_a

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->current:Lid/tvstabil/player/Channel;

    iget-object v5, v0, Lid/tvstabil/player/Channel;->name:Ljava/lang/String;

    :cond_a
    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lid/tvstabil/player/MainActivity;->cliLog(Ljava/lang/String;)V

    goto/16 :goto_8

    .line 456
    :cond_b
    const-string v3, "reload"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c

    .line 457
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->refreshInBackground()V

    .line 458
    const-string p1, "RELOAD started"

    invoke-direct {p0, p1}, Lid/tvstabil/player/MainActivity;->cliLog(Ljava/lang/String;)V

    goto/16 :goto_8

    .line 459
    :cond_c
    const-string v3, "quality"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_d

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_d

    .line 460
    invoke-direct {p0, v0, v4}, Lid/tvstabil/player/MainActivity;->applyQuality(Ljava/lang/String;Z)V

    .line 461
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "QUALITY -> "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->qualityLabel()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lid/tvstabil/player/MainActivity;->cliLog(Ljava/lang/String;)V

    goto/16 :goto_8

    .line 462
    :cond_d
    const-string v0, "playlist"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 463
    nop

    :goto_5
    iget-object p1, p0, Lid/tvstabil/player/MainActivity;->allChannels:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-ge v1, p1, :cond_13

    .line 464
    iget-object p1, p0, Lid/tvstabil/player/MainActivity;->allChannels:Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lid/tvstabil/player/Channel;

    .line 465
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v2, "CH %02d %s | %s"

    add-int/lit8 v1, v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-object v4, p1, Lid/tvstabil/player/Channel;->name:Ljava/lang/String;

    iget-object p1, p1, Lid/tvstabil/player/Channel;->url:Ljava/lang/String;

    filled-new-array {v3, v4, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, v2, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lid/tvstabil/player/MainActivity;->cliLog(Ljava/lang/String;)V

    goto :goto_5

    .line 467
    :cond_e
    const-string v0, "errors"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 468
    iget-object p1, p0, Lid/tvstabil/player/MainActivity;->recentErrors:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_f

    .line 469
    const-string p1, "ERRORS none"

    invoke-direct {p0, p1}, Lid/tvstabil/player/MainActivity;->cliLog(Ljava/lang/String;)V

    goto/16 :goto_8

    .line 471
    :cond_f
    iget-object p1, p0, Lid/tvstabil/player/MainActivity;->recentErrors:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_6
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ERR "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lid/tvstabil/player/MainActivity;->cliLog(Ljava/lang/String;)V

    goto :goto_6

    .line 473
    :cond_10
    const-string v0, "resetplaylist"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 474
    iget-object p1, p0, Lid/tvstabil/player/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "playlist_overridden"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 475
    :try_start_4
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->cacheFile()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->delete()Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_7

    :catchall_1
    move-exception p1

    .line 476
    :goto_7
    :try_start_5
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->loadInitialPlaylist()V

    .line 477
    iget-object p1, p0, Lid/tvstabil/player/MainActivity;->currentFilter:Ljava/lang/String;

    invoke-direct {p0, p1}, Lid/tvstabil/player/MainActivity;->applyFilter(Ljava/lang/String;)V

    .line 478
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "RESETPLAYLIST ok channels="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->allChannels:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lid/tvstabil/player/MainActivity;->cliLog(Ljava/lang/String;)V

    goto :goto_8

    .line 479
    :cond_11
    const-string v0, "help"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 480
    const-string p1, "CMDS ping|status|play <n|nama>|next|prev|reload|quality <hemat|sedang|terbaik>|playlist|errors|resetplaylist"

    invoke-direct {p0, p1}, Lid/tvstabil/player/MainActivity;->cliLog(Ljava/lang/String;)V

    goto :goto_8

    .line 482
    :cond_12
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "UNKNOWN_CMD "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lid/tvstabil/player/MainActivity;->cliLog(Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 486
    :cond_13
    :goto_8
    goto :goto_9

    .line 484
    :catchall_2
    move-exception p1

    .line 485
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CMD_ERROR "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lid/tvstabil/player/MainActivity;->cliLog(Ljava/lang/String;)V

    .line 487
    :goto_9
    return-void
.end method

.method private handleConfigIntent(Landroid/content/Intent;)V
    .locals 7

    .line 490
    const-string v0, "config_url"

    if-nez p1, :cond_0

    return-void

    .line 492
    :cond_0
    :try_start_0
    const-string v1, "cmd"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 493
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_1

    invoke-direct {p0, v1}, Lid/tvstabil/player/MainActivity;->handleCliCommand(Ljava/lang/String;)V

    .line 494
    :cond_1
    const-string v1, "quality"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 495
    const/4 v2, 0x1

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_2

    invoke-direct {p0, v1, v2}, Lid/tvstabil/player/MainActivity;->applyQuality(Ljava/lang/String;Z)V

    .line 496
    :cond_2
    const-string v1, "autoplay"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 497
    const/4 v3, 0x0

    if-eqz v1, :cond_5

    .line 498
    iget-object v4, p0, Lid/tvstabil/player/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-string v5, "autoplay_enabled"

    const-string v6, "1"

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_4

    const-string v6, "true"

    invoke-virtual {v6, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_0

    :cond_3
    move v1, v3

    goto :goto_1

    :cond_4
    :goto_0
    move v1, v2

    :goto_1
    invoke-interface {v4, v5, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 500
    :cond_5
    const-string v1, "default_url"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 501
    if-eqz v1, :cond_6

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_6

    iget-object v4, p0, Lid/tvstabil/player/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-string v5, "last_url"

    invoke-interface {v4, v5, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 502
    :cond_6
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 503
    if-eqz v1, :cond_7

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_7

    .line 504
    iget-object v4, p0, Lid/tvstabil/player/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 505
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->checkUpdates()V

    .line 507
    :cond_7
    const-string v0, "playlist_url"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 508
    if-eqz v0, :cond_8

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_8

    .line 509
    iget-object v1, p0, Lid/tvstabil/player/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v4, "custom_playlist_url"

    invoke-interface {v1, v4, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 510
    const-string v0, "URL playlist kustom disimpan \u2014 menyegarkan dari sumber\u2026"

    invoke-direct {p0, v0}, Lid/tvstabil/player/MainActivity;->setStatus(Ljava/lang/String;)V

    .line 511
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->refreshInBackground()V

    .line 513
    :cond_8
    const-string v0, "playlist_b64"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 514
    if-eqz p1, :cond_a

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_a

    .line 515
    invoke-static {p1, v3}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p1

    .line 516
    new-instance v0, Ljava/io/ByteArrayInputStream;

    invoke-direct {v0, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-static {v0}, Lid/tvstabil/player/PlaylistParser;->parse(Ljava/io/InputStream;)Ljava/util/List;

    move-result-object v0

    .line 517
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v3, 0x5

    if-lt v1, v3, :cond_a

    .line 519
    :try_start_1
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Lid/tvstabil/player/MainActivity;->getFilesDir()Ljava/io/File;

    move-result-object v3

    const-string v4, "playlist_cache.tmp"

    invoke-direct {v1, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 520
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 521
    invoke-virtual {v3, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 522
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    .line 523
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->cacheFile()Ljava/io/File;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p1

    if-nez p1, :cond_9

    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    .line 524
    :catchall_0
    move-exception p1

    :cond_9
    :goto_2
    nop

    .line 525
    :try_start_2
    iput-object v0, p0, Lid/tvstabil/player/MainActivity;->allChannels:Ljava/util/List;

    .line 526
    iget-object p1, p0, Lid/tvstabil/player/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v1, "playlist_overridden"

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 527
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->rebuildWantedFromAll()V

    .line 528
    iget-object p1, p0, Lid/tvstabil/player/MainActivity;->currentFilter:Ljava/lang/String;

    invoke-direct {p0, p1}, Lid/tvstabil/player/MainActivity;->applyFilter(Ljava/lang/String;)V

    .line 529
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Playlist diperbarui dari jarak jauh \u2022 "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " channel"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lid/tvstabil/player/MainActivity;->setStatus(Ljava/lang/String;)V

    .line 530
    const-string p1, "Playlist channel diperbarui"

    invoke-direct {p0, p1}, Lid/tvstabil/player/MainActivity;->toast(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_3

    .line 533
    :catchall_1
    move-exception p1

    :cond_a
    :goto_3
    nop

    .line 534
    return-void
.end method

.method private handlePlaybackError()V
    .locals 5

    .line 1633
    const/4 v0, 0x1

    iput-boolean v0, p0, Lid/tvstabil/player/MainActivity;->playbackFailed:Z

    .line 1634
    iget-object v1, p0, Lid/tvstabil/player/MainActivity;->current:Lid/tvstabil/player/Channel;

    if-nez v1, :cond_0

    return-void

    .line 1636
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "FAIL "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lid/tvstabil/player/MainActivity;->current:Lid/tvstabil/player/Channel;

    iget-object v2, v2, Lid/tvstabil/player/Channel;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " host="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lid/tvstabil/player/MainActivity;->current:Lid/tvstabil/player/Channel;

    iget-object v2, v2, Lid/tvstabil/player/Channel;->url:Ljava/lang/String;

    invoke-direct {p0, v2}, Lid/tvstabil/player/MainActivity;->hostOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " stage="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lid/tvstabil/player/MainActivity;->proxyStage:Z

    if-eqz v2, :cond_1

    const-string v2, "proxy"

    goto :goto_0

    :cond_1
    const-string v2, "direct"

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lid/tvstabil/player/MainActivity;->logError(Ljava/lang/String;)V

    .line 1637
    iget-object v1, p0, Lid/tvstabil/player/MainActivity;->loadingBar:Landroid/widget/ProgressBar;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 1638
    const/4 v1, 0x0

    iput-boolean v1, p0, Lid/tvstabil/player/MainActivity;->isPlaying:Z

    .line 1639
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->updatePlayPauseLabel()V

    .line 1640
    iget-object v2, p0, Lid/tvstabil/player/MainActivity;->errorView:Landroid/widget/TextView;

    if-eqz v2, :cond_2

    .line 1641
    iget-object v2, p0, Lid/tvstabil/player/MainActivity;->errorView:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Channel tidak tersedia saat ini\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lid/tvstabil/player/MainActivity;->current:Lid/tvstabil/player/Channel;

    iget-object v4, v4, Lid/tvstabil/player/Channel;->name:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\nTekan Atas/Bawah untuk pindah channel"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1642
    iget-object v2, p0, Lid/tvstabil/player/MainActivity;->errorView:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1644
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Channel tidak tersedia \u2014 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lid/tvstabil/player/MainActivity;->current:Lid/tvstabil/player/Channel;

    iget-object v2, v2, Lid/tvstabil/player/Channel;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lid/tvstabil/player/MainActivity;->setStatus(Ljava/lang/String;)V

    .line 1645
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->showHud()V

    .line 1646
    :try_start_0
    const-string v1, "Channel tidak tersedia saat ini"

    invoke-static {p0, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    .line 1647
    :goto_1
    return-void
.end method

.method private hideFullscreenUi()V
    .locals 2

    .line 189
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lid/tvstabil/player/MainActivity;->hideUiRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 190
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->hudPanel:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    if-eqz v0, :cond_0

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->hudPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 191
    :cond_0
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->controlsBar:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->controlsBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 192
    :cond_1
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->overlayPanel:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->overlayPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 193
    :cond_2
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->surfaceView:Landroid/view/TextureView;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->surfaceView:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->requestFocus()Z

    .line 194
    :cond_3
    return-void
.end method

.method private hideOverlay()V
    .locals 2

    .line 229
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->overlayPanel:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->overlayPanel:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 230
    :cond_0
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lid/tvstabil/player/MainActivity;->hideOverlayRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 231
    return-void
.end method

.method private hostOf(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 153
    const-string v0, ""

    :try_start_0
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object p1

    .line 154
    if-eqz p1, :cond_0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-object v0

    .line 155
    :catchall_0
    move-exception p1

    .line 156
    return-object v0
.end method

.method private injectFix(Landroid/webkit/WebView;)V
    .locals 3

    .line 1229
    if-nez p1, :cond_0

    return-void

    .line 1232
    :cond_0
    :try_start_0
    const-string v0, "(function(){var st=document.createElement(\'style\');st.innerHTML=\'html,body{margin:0!important;padding:0!important;background:#000!important;width:100%!important;height:100%!important}video{width:100vw!important;height:100vh!important;object-fit:contain!important}\';(document.head||document.documentElement).appendChild(st);var vs=document.querySelectorAll(\'video\');for(var i=0;i<vs.length;i++){var e=vs[i];e.muted=false;e.volume=1;e.style.width=\'100%\';e.style.height=\'100%\';e.style.objectFit=\'contain\';if(e.paused){try{e.play();}catch(x){}}}var b=document.querySelector(\'.jw-volume-complete,.vjs-mute-control,[aria-label*=\"mute\" i],[aria-label*=\"volume\" i]\');if(b){try{b.click();}catch(x){}}})()"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 1233
    new-instance v0, Lid/tvstabil/player/MainActivity$31;

    invoke-direct {v0, p0, p1}, Lid/tvstabil/player/MainActivity$31;-><init>(Lid/tvstabil/player/MainActivity;Landroid/webkit/WebView;)V

    .line 1236
    const-wide/16 v1, 0x7d0

    invoke-virtual {p1, v0, v1, v2}, Landroid/webkit/WebView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1237
    const-wide/16 v1, 0x1388

    invoke-virtual {p1, v0, v1, v2}, Landroid/webkit/WebView;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 1238
    :catchall_0
    move-exception p1

    :goto_0
    nop

    .line 1239
    return-void
.end method

.method private installCrashHandler()V
    .locals 1

    .line 746
    new-instance v0, Lid/tvstabil/player/MainActivity$15;

    invoke-direct {v0, p0}, Lid/tvstabil/player/MainActivity$15;-><init>(Lid/tvstabil/player/MainActivity;)V

    invoke-static {v0}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    .line 768
    return-void
.end method

.method private isDescendant(Landroid/view/View;Landroid/view/View;)Z
    .locals 2

    .line 1769
    nop

    :goto_0
    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 1770
    if-ne p1, p2, :cond_0

    const/4 p1, 0x1

    return p1

    .line 1771
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/View;

    if-nez v1, :cond_1

    return v0

    .line 1772
    :cond_1
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    goto :goto_0

    .line 1774
    :cond_2
    return v0
.end method

.method private isOverlayVisible()Z
    .locals 1

    .line 225
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->overlayPanel:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->overlayPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private isProxyHopeless(Ljava/lang/String;)Z
    .locals 1

    .line 161
    invoke-direct {p0, p1}, Lid/tvstabil/player/MainActivity;->hostOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 162
    const-string v0, "cnbcindonesia.com"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "video.detik.com"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "poclive.rctiplus.id"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "cloudfront.net"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "medcom.id"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "bpmedialive.com"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method private loadInitialPlaylist()V
    .locals 6

    .line 1300
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1302
    :try_start_0
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->cacheFile()Ljava/io/File;

    move-result-object v1

    .line 1303
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-lez v2, :cond_0

    .line 1304
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-static {v2}, Lid/tvstabil/player/PlaylistParser;->parse(Ljava/io/InputStream;)Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 1306
    :catchall_0
    move-exception v1

    :cond_0
    :goto_0
    nop

    .line 1307
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1309
    const/4 v2, 0x5

    :try_start_1
    invoke-virtual {p0}, Lid/tvstabil/player/MainActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    const-string v4, "nasional.m3u"

    invoke-virtual {v3, v4}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3

    invoke-static {v3}, Lid/tvstabil/player/PlaylistParser;->parse(Ljava/io/InputStream;)Ljava/util/List;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 1312
    goto :goto_1

    .line 1310
    :catchall_1
    move-exception v3

    .line 1311
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v4, v2, :cond_1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Gagal memuat daftar channel: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lid/tvstabil/player/MainActivity;->setStatus(Ljava/lang/String;)V

    .line 1313
    :cond_1
    :goto_1
    iget-object v3, p0, Lid/tvstabil/player/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const/4 v4, 0x0

    if-eqz v3, :cond_2

    iget-object v3, p0, Lid/tvstabil/player/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v5, "playlist_overridden"

    invoke-interface {v3, v5, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 v4, 0x1

    .line 1314
    :cond_2
    if-eqz v4, :cond_3

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-lt v3, v2, :cond_3

    .line 1315
    iput-object v0, p0, Lid/tvstabil/player/MainActivity;->allChannels:Ljava/util/List;

    goto :goto_4

    .line 1316
    :cond_3
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-lt v3, v2, :cond_7

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-lt v3, v2, :cond_7

    .line 1318
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v2, p0, Lid/tvstabil/player/MainActivity;->allChannels:Ljava/util/List;

    .line 1319
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 1320
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lid/tvstabil/player/Channel;

    iget-object v3, v3, Lid/tvstabil/player/Channel;->url:Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 1321
    :cond_4
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lid/tvstabil/player/Channel;

    .line 1322
    iget-object v3, v1, Lid/tvstabil/player/Channel;->url:Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    iget-object v3, p0, Lid/tvstabil/player/MainActivity;->allChannels:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1323
    :cond_5
    goto :goto_3

    .line 1324
    :cond_6
    goto :goto_4

    :cond_7
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-lt v3, v2, :cond_8

    .line 1325
    iput-object v0, p0, Lid/tvstabil/player/MainActivity;->allChannels:Ljava/util/List;

    goto :goto_4

    .line 1327
    :cond_8
    iput-object v1, p0, Lid/tvstabil/player/MainActivity;->allChannels:Ljava/util/List;

    .line 1329
    :goto_4
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->rebuildWantedFromAll()V

    .line 1330
    return-void
.end method

.method private loadLogo(Ljava/lang/String;Landroid/widget/ImageView;)V
    .locals 2

    .line 1194
    const/4 v0, 0x0

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 1195
    :cond_0
    iget-object v1, p0, Lid/tvstabil/player/MainActivity;->logoCache:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    .line 1196
    if-eqz v1, :cond_1

    invoke-virtual {p2, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-void

    .line 1197
    :cond_1
    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 1198
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->logoExec:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lid/tvstabil/player/MainActivity$30;

    invoke-direct {v1, p0, p1, p2}, Lid/tvstabil/player/MainActivity$30;-><init>(Lid/tvstabil/player/MainActivity;Ljava/lang/String;Landroid/widget/ImageView;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1226
    return-void

    .line 1194
    :cond_2
    :goto_0
    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method private logError(Ljava/lang/String;)V
    .locals 3

    .line 396
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->recentErrors:Ljava/util/List;

    monitor-enter v0

    .line 397
    :try_start_0
    iget-object v1, p0, Lid/tvstabil/player/MainActivity;->recentErrors:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v2, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 398
    :goto_0
    iget-object v1, p0, Lid/tvstabil/player/MainActivity;->recentErrors:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/16 v2, 0xc

    if-le v1, v2, :cond_0

    iget-object v1, p0, Lid/tvstabil/player/MainActivity;->recentErrors:Ljava/util/List;

    iget-object v2, p0, Lid/tvstabil/player/MainActivity;->recentErrors:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-interface {v1, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_0

    .line 399
    :cond_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 400
    const-string v0, "TVStabilCLI"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 401
    return-void

    .line 399
    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method private makeButton(Ljava/lang/String;)Landroid/widget/Button;
    .locals 4

    .line 798
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 799
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 800
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 801
    const/4 p1, -0x1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTextColor(I)V

    .line 802
    const/high16 p1, 0x41700000    # 15.0f

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTextSize(F)V

    .line 803
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setFocusable(Z)V

    .line 804
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setFocusableInTouchMode(Z)V

    .line 805
    const/16 p1, 0x30

    invoke-direct {p0, p1}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setMinHeight(I)V

    .line 806
    const/16 p1, 0x38

    invoke-direct {p0, p1}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setMinWidth(I)V

    .line 807
    const/16 p1, 0xe

    invoke-direct {p0, p1}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v1

    const/16 v2, 0x8

    invoke-direct {p0, v2}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, p1}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result p1

    invoke-direct {p0, v2}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {v0, v1, v3, p1, v2}, Landroid/widget/Button;->setPadding(IIII)V

    .line 808
    const-string p1, "#0E2A1D"

    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    const-string v1, "#14532D"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-direct {p0, p1, v1}, Lid/tvstabil/player/MainActivity;->selector(II)Landroid/graphics/drawable/StateListDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 809
    return-object v0
.end method

.method private makeControlButton(Ljava/lang/String;)Landroid/widget/Button;
    .locals 5

    .line 813
    invoke-direct {p0, p1}, Lid/tvstabil/player/MainActivity;->makeButton(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object p1

    .line 814
    const/16 v0, 0x24

    invoke-direct {p0, v0}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setMinWidth(I)V

    .line 815
    const/16 v0, 0x1c

    invoke-direct {p0, v0}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setMinHeight(I)V

    .line 816
    const/high16 v0, 0x41400000    # 12.0f

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setTextSize(F)V

    .line 817
    const/4 v0, 0x6

    invoke-direct {p0, v0}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v1

    const/4 v2, 0x2

    invoke-direct {p0, v2}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v0}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v0

    invoke-direct {p0, v2}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v2

    invoke-virtual {p1, v1, v3, v0, v2}, Landroid/widget/Button;->setPadding(IIII)V

    .line 818
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 819
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 v2, 0x14

    invoke-direct {p0, v2}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 820
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 821
    const-string v4, "#14532D"

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-direct {p0, v2}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v3, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 822
    new-instance v2, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    .line 823
    const v4, 0x101009c

    filled-new-array {v4}, [I

    move-result-object v4

    invoke-virtual {v2, v4, v3}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 824
    const v4, 0x10100a1

    filled-new-array {v4}, [I

    move-result-object v4

    invoke-virtual {v2, v4, v3}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 825
    const v4, 0x10100a7

    filled-new-array {v4}, [I

    move-result-object v4

    invoke-virtual {v2, v4, v3}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 826
    new-array v1, v1, [I

    invoke-virtual {v2, v1, v0}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 827
    invoke-virtual {p1, v2}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 828
    return-object p1
.end method

.method private measuredSpeedBps()J
    .locals 10

    .line 355
    const-wide/16 v0, 0x0

    :try_start_0
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v2

    invoke-static {v2}, Landroid/net/TrafficStats;->getUidRxBytes(I)J

    move-result-wide v2

    .line 356
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 357
    cmp-long v6, v2, v0

    if-ltz v6, :cond_1

    .line 358
    nop

    .line 359
    iget-wide v6, p0, Lid/tvstabil/player/MainActivity;->lastRxBytes:J

    cmp-long v6, v6, v0

    if-ltz v6, :cond_0

    iget-wide v6, p0, Lid/tvstabil/player/MainActivity;->lastRxTimeMs:J

    cmp-long v6, v6, v0

    if-lez v6, :cond_0

    iget-wide v6, p0, Lid/tvstabil/player/MainActivity;->lastRxTimeMs:J

    cmp-long v6, v4, v6

    if-lez v6, :cond_0

    .line 360
    iget-wide v6, p0, Lid/tvstabil/player/MainActivity;->lastRxBytes:J

    sub-long v6, v2, v6

    .line 361
    cmp-long v8, v6, v0

    if-ltz v8, :cond_0

    const-wide/16 v8, 0x8

    mul-long/2addr v6, v8

    const-wide/16 v8, 0x3e8

    mul-long/2addr v6, v8

    iget-wide v8, p0, Lid/tvstabil/player/MainActivity;->lastRxTimeMs:J

    sub-long v8, v4, v8

    div-long/2addr v6, v8

    goto :goto_0

    .line 363
    :cond_0
    const-wide/16 v6, -0x1

    :goto_0
    iput-wide v2, p0, Lid/tvstabil/player/MainActivity;->lastRxBytes:J

    .line 364
    iput-wide v4, p0, Lid/tvstabil/player/MainActivity;->lastRxTimeMs:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 365
    cmp-long v2, v6, v0

    if-ltz v2, :cond_1

    return-wide v6

    .line 367
    :catchall_0
    move-exception v2

    :cond_1
    nop

    .line 368
    iget-object v2, p0, Lid/tvstabil/player/MainActivity;->proxy:Lid/tvstabil/player/LocalProxy;

    if-eqz v2, :cond_2

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->proxy:Lid/tvstabil/player/LocalProxy;

    invoke-virtual {v0}, Lid/tvstabil/player/LocalProxy;->getSpeedBps()J

    move-result-wide v0

    :cond_2
    return-wide v0
.end method

.method private mirrorHost(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 1411
    :try_start_0
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    move-exception v0

    return-object p1
.end method

.method private normalizeName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1650
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    .line 1651
    const-string v0, "\\([^)]*\\)"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1652
    const-string v0, "[^a-z0-9]"

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1653
    return-object p1
.end method

.method private playChannel(Lid/tvstabil/player/Channel;Z)V
    .locals 9

    .line 1558
    if-eqz p1, :cond_12

    iget-object v0, p1, Lid/tvstabil/player/Channel;->url:Ljava/lang/String;

    if-eqz v0, :cond_12

    iget-object v0, p1, Lid/tvstabil/player/Channel;->url:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_9

    .line 1559
    :cond_0
    iget-boolean v0, p0, Lid/tvstabil/player/MainActivity;->fullscreen:Z

    .line 1560
    iget-object v1, p0, Lid/tvstabil/player/MainActivity;->errorView:Landroid/widget/TextView;

    const/16 v2, 0x8

    if-eqz v1, :cond_1

    iget-object v1, p0, Lid/tvstabil/player/MainActivity;->errorView:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1561
    :cond_1
    iget-object v1, p0, Lid/tvstabil/player/MainActivity;->mainHandler:Landroid/os/Handler;

    iget-object v3, p0, Lid/tvstabil/player/MainActivity;->retryRunnable:Ljava/lang/Runnable;

    invoke-virtual {v1, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1562
    iget-object v1, p0, Lid/tvstabil/player/MainActivity;->mainHandler:Landroid/os/Handler;

    iget-object v3, p0, Lid/tvstabil/player/MainActivity;->nextRunnable:Ljava/lang/Runnable;

    invoke-virtual {v1, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1563
    iget-object v1, p0, Lid/tvstabil/player/MainActivity;->mainHandler:Landroid/os/Handler;

    iget-object v3, p0, Lid/tvstabil/player/MainActivity;->prepareTimeoutRunnable:Ljava/lang/Runnable;

    invoke-virtual {v1, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1564
    const/4 v1, 0x0

    if-eqz p2, :cond_2

    iput v1, p0, Lid/tvstabil/player/MainActivity;->retryCount:I

    iget-object v3, p0, Lid/tvstabil/player/MainActivity;->triedUrls:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->clear()V

    iput v1, p0, Lid/tvstabil/player/MainActivity;->stallRecoveries:I

    iget-object v3, p1, Lid/tvstabil/player/Channel;->url:Ljava/lang/String;

    invoke-direct {p0, v3}, Lid/tvstabil/player/MainActivity;->isProxyHopeless(Ljava/lang/String;)Z

    move-result v3

    iput-boolean v3, p0, Lid/tvstabil/player/MainActivity;->proxyStage:Z

    .line 1565
    :cond_2
    iput-boolean v1, p0, Lid/tvstabil/player/MainActivity;->userPaused:Z

    .line 1566
    const/4 v3, -0x1

    iput v3, p0, Lid/tvstabil/player/MainActivity;->lastPos:I

    .line 1567
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iput-wide v4, p0, Lid/tvstabil/player/MainActivity;->lastPosChangeMs:J

    .line 1568
    iput-object p1, p0, Lid/tvstabil/player/MainActivity;->current:Lid/tvstabil/player/Channel;

    .line 1569
    iget-object v4, p0, Lid/tvstabil/player/MainActivity;->triedUrls:Ljava/util/Set;

    iget-object v5, p1, Lid/tvstabil/player/Channel;->url:Ljava/lang/String;

    invoke-interface {v4, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1570
    iput-boolean v1, p0, Lid/tvstabil/player/MainActivity;->isPlaying:Z

    .line 1571
    iput-boolean v1, p0, Lid/tvstabil/player/MainActivity;->playbackFailed:Z

    .line 1572
    nop

    .line 1573
    move v4, v1

    :goto_0
    iget-object v5, p0, Lid/tvstabil/player/MainActivity;->allChannels:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_4

    .line 1574
    iget-object v5, p0, Lid/tvstabil/player/MainActivity;->allChannels:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lid/tvstabil/player/Channel;

    iget-object v5, v5, Lid/tvstabil/player/Channel;->url:Ljava/lang/String;

    iget-object v6, p1, Lid/tvstabil/player/Channel;->url:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    move v3, v4

    goto :goto_1

    .line 1573
    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 1576
    :cond_4
    :goto_1
    const/4 v4, 0x1

    if-ltz v3, :cond_5

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    add-int/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v6, "%02d \u2022 "

    invoke-static {v5, v6, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    :cond_5
    const-string v3, ""

    .line 1577
    :goto_2
    iget-object v5, p0, Lid/tvstabil/player/MainActivity;->nowView:Landroid/widget/TextView;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u25b6 "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v6, p1, Lid/tvstabil/player/Channel;->name:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, "  \u2022  "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p1}, Lid/tvstabil/player/Channel;->displayGroup()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1578
    iget-object v3, p0, Lid/tvstabil/player/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v5, "last_url"

    iget-object v6, p1, Lid/tvstabil/player/Channel;->url:Ljava/lang/String;

    invoke-interface {v3, v5, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v5, "last_id"

    iget-object v6, p1, Lid/tvstabil/player/Channel;->id:Ljava/lang/String;

    invoke-interface {v3, v5, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1579
    iget-object v3, p0, Lid/tvstabil/player/MainActivity;->adapter:Landroid/widget/ArrayAdapter;

    if-eqz v3, :cond_6

    iget-object v3, p0, Lid/tvstabil/player/MainActivity;->visibleChannels:Ljava/util/List;

    invoke-interface {v3, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 1580
    iget-object v3, p0, Lid/tvstabil/player/MainActivity;->visibleChannels:Ljava/util/List;

    invoke-interface {v3, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v3

    .line 1581
    iget-object v5, p0, Lid/tvstabil/player/MainActivity;->listView:Landroid/widget/ListView;

    invoke-virtual {v5, v3, v4}, Landroid/widget/ListView;->setItemChecked(IZ)V

    .line 1583
    :cond_6
    iget-object v3, p1, Lid/tvstabil/player/Channel;->url:Ljava/lang/String;

    if-eqz v3, :cond_b

    iget-object v3, p1, Lid/tvstabil/player/Channel;->url:Ljava/lang/String;

    const-string v5, "webview:"

    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_b

    .line 1584
    iput-boolean v4, p0, Lid/tvstabil/player/MainActivity;->proxyStage:Z

    .line 1585
    iget-object v3, p0, Lid/tvstabil/player/MainActivity;->player:Landroid/media/MediaPlayer;

    if-eqz v3, :cond_7

    :try_start_0
    iget-object v3, p0, Lid/tvstabil/player/MainActivity;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v3}, Landroid/media/MediaPlayer;->stop()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v3

    .line 1586
    :cond_7
    :goto_3
    iget-object v3, p0, Lid/tvstabil/player/MainActivity;->webView:Landroid/webkit/WebView;

    if-eqz v3, :cond_a

    .line 1587
    iget-object v3, p0, Lid/tvstabil/player/MainActivity;->surfaceView:Landroid/view/TextureView;

    invoke-virtual {v3, v2}, Landroid/view/TextureView;->setVisibility(I)V

    .line 1588
    iget-object v2, p0, Lid/tvstabil/player/MainActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v2, v1}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 1589
    iget-object v2, p0, Lid/tvstabil/player/MainActivity;->loadingBar:Landroid/widget/ProgressBar;

    invoke-virtual {v2, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 1590
    :try_start_1
    iget-object v2, p0, Lid/tvstabil/player/MainActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v2}, Landroid/webkit/WebView;->onResume()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v2

    .line 1591
    :goto_4
    iget-object v2, p0, Lid/tvstabil/player/MainActivity;->webView:Landroid/webkit/WebView;

    iget-object v3, p1, Lid/tvstabil/player/Channel;->url:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 1592
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Memutar "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object p1, p1, Lid/tvstabil/player/Channel;->name:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " (web player)\u2026"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lid/tvstabil/player/MainActivity;->setStatus(Ljava/lang/String;)V

    .line 1593
    if-eqz p2, :cond_8

    iget-boolean p1, p0, Lid/tvstabil/player/MainActivity;->fullscreen:Z

    if-nez p1, :cond_8

    invoke-direct {p0, v4}, Lid/tvstabil/player/MainActivity;->setFullscreen(Z)V

    .line 1594
    :cond_8
    if-eqz v0, :cond_9

    invoke-direct {p0, v1}, Lid/tvstabil/player/MainActivity;->showOverlay(Z)V

    .line 1595
    :cond_9
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->showHud()V

    .line 1596
    return-void

    .line 1598
    :cond_a
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->handlePlaybackError()V

    .line 1599
    return-void

    .line 1601
    :cond_b
    iget-object v3, p0, Lid/tvstabil/player/MainActivity;->webView:Landroid/webkit/WebView;

    if-eqz v3, :cond_c

    iget-object v3, p0, Lid/tvstabil/player/MainActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v3}, Landroid/webkit/WebView;->getVisibility()I

    move-result v3

    if-nez v3, :cond_c

    .line 1602
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->stopWebViewMedia()V

    .line 1603
    iget-object v3, p0, Lid/tvstabil/player/MainActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v3, v2}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 1604
    iget-object v3, p0, Lid/tvstabil/player/MainActivity;->surfaceView:Landroid/view/TextureView;

    invoke-virtual {v3, v1}, Landroid/view/TextureView;->setVisibility(I)V

    .line 1606
    :cond_c
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->ensurePlayer()V

    .line 1607
    iget-object v3, p0, Lid/tvstabil/player/MainActivity;->loadingBar:Landroid/widget/ProgressBar;

    invoke-virtual {v3, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 1608
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->updatePlayPauseLabel()V

    .line 1610
    :try_start_2
    iget-object v3, p0, Lid/tvstabil/player/MainActivity;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v3}, Landroid/media/MediaPlayer;->reset()V

    .line 1611
    iget-object v3, p1, Lid/tvstabil/player/Channel;->userAgent:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_d

    iget-object v3, p1, Lid/tvstabil/player/Channel;->userAgent:Ljava/lang/String;

    goto :goto_5

    :cond_d
    const-string v3, "Mozilla/5.0 (Linux; Android 16) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Mobile Safari/537.36"

    .line 1612
    :goto_5
    iget-boolean v5, p0, Lid/tvstabil/player/MainActivity;->proxyOk:Z

    if-eqz v5, :cond_e

    iget-boolean v5, p0, Lid/tvstabil/player/MainActivity;->proxyStage:Z

    if-eqz v5, :cond_e

    .line 1613
    iget-object v5, p0, Lid/tvstabil/player/MainActivity;->player:Landroid/media/MediaPlayer;

    iget-object v6, p0, Lid/tvstabil/player/MainActivity;->proxy:Lid/tvstabil/player/LocalProxy;

    iget-object v7, p1, Lid/tvstabil/player/Channel;->url:Ljava/lang/String;

    iget-object v8, p1, Lid/tvstabil/player/Channel;->referrer:Ljava/lang/String;

    invoke-virtual {v6, v7, v3, v8}, Lid/tvstabil/player/LocalProxy;->urlFor(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    goto :goto_6

    .line 1615
    :cond_e
    iget-object v3, p0, Lid/tvstabil/player/MainActivity;->player:Landroid/media/MediaPlayer;

    iget-object v5, p1, Lid/tvstabil/player/Channel;->url:Ljava/lang/String;

    invoke-virtual {v3, v5}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    .line 1617
    :goto_6
    iget-object v3, p0, Lid/tvstabil/player/MainActivity;->playerSurface:Landroid/view/Surface;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    if-eqz v3, :cond_f

    .line 1618
    :try_start_3
    iget-object v3, p0, Lid/tvstabil/player/MainActivity;->player:Landroid/media/MediaPlayer;

    iget-object v5, p0, Lid/tvstabil/player/MainActivity;->playerSurface:Landroid/view/Surface;

    invoke-virtual {v3, v5}, Landroid/media/MediaPlayer;->setSurface(Landroid/view/Surface;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_7

    :catchall_2
    move-exception v3

    .line 1620
    :cond_f
    :goto_7
    :try_start_4
    iget-object v3, p0, Lid/tvstabil/player/MainActivity;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v3}, Landroid/media/MediaPlayer;->prepareAsync()V

    .line 1621
    iget-object v3, p0, Lid/tvstabil/player/MainActivity;->mainHandler:Landroid/os/Handler;

    iget-object v5, p0, Lid/tvstabil/player/MainActivity;->prepareTimeoutRunnable:Ljava/lang/Runnable;

    const-wide/16 v6, 0x7530

    invoke-virtual {v3, v5, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1622
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Memuat "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object p1, p1, Lid/tvstabil/player/Channel;->name:Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, "\u2026"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lid/tvstabil/player/MainActivity;->setStatus(Ljava/lang/String;)V

    .line 1623
    if-eqz p2, :cond_10

    iget-boolean p1, p0, Lid/tvstabil/player/MainActivity;->fullscreen:Z

    if-nez p1, :cond_10

    invoke-direct {p0, v4}, Lid/tvstabil/player/MainActivity;->setFullscreen(Z)V

    .line 1624
    :cond_10
    if-eqz v0, :cond_11

    invoke-direct {p0, v1}, Lid/tvstabil/player/MainActivity;->showOverlay(Z)V

    .line 1625
    :cond_11
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->showHud()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 1629
    goto :goto_8

    .line 1626
    :catchall_3
    move-exception p1

    .line 1627
    iget-object p1, p0, Lid/tvstabil/player/MainActivity;->loadingBar:Landroid/widget/ProgressBar;

    invoke-virtual {p1, v2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 1628
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->handlePlaybackError()V

    .line 1630
    :goto_8
    return-void

    .line 1558
    :cond_12
    :goto_9
    return-void
.end method

.method private playRelative(IZ)V
    .locals 6

    .line 1657
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->visibleChannels:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 1658
    :cond_0
    nop

    .line 1659
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->current:Lid/tvstabil/player/Channel;

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    .line 1660
    move v0, v2

    :goto_0
    iget-object v3, p0, Lid/tvstabil/player/MainActivity;->visibleChannels:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v0, v3, :cond_2

    .line 1661
    iget-object v3, p0, Lid/tvstabil/player/MainActivity;->visibleChannels:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lid/tvstabil/player/Channel;

    iget-object v3, v3, Lid/tvstabil/player/Channel;->url:Ljava/lang/String;

    iget-object v4, p0, Lid/tvstabil/player/MainActivity;->current:Lid/tvstabil/player/Channel;

    iget-object v4, v4, Lid/tvstabil/player/Channel;->url:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_1

    .line 1660
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1664
    :cond_2
    move v0, v1

    :goto_1
    if-gez v0, :cond_4

    if-lez p1, :cond_3

    goto :goto_2

    :cond_3
    move v1, v2

    :goto_2
    move v0, v1

    .line 1665
    :cond_4
    nop

    .line 1666
    move v1, v2

    .line 1667
    :goto_3
    add-int/lit8 v3, v1, 0x1

    iget-object v4, p0, Lid/tvstabil/player/MainActivity;->visibleChannels:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v1, v4, :cond_8

    .line 1668
    add-int/2addr v0, p1

    .line 1669
    if-gez v0, :cond_5

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->visibleChannels:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .line 1670
    :cond_5
    iget-object v1, p0, Lid/tvstabil/player/MainActivity;->visibleChannels:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_6

    move v0, v2

    .line 1671
    :cond_6
    iget-object v1, p0, Lid/tvstabil/player/MainActivity;->visibleChannels:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lid/tvstabil/player/Channel;

    .line 1672
    iget v4, p0, Lid/tvstabil/player/MainActivity;->autoFailStreak:I

    if-lez v4, :cond_7

    iget-object v4, p0, Lid/tvstabil/player/MainActivity;->deadHosts:Ljava/util/Set;

    iget-object v5, v1, Lid/tvstabil/player/Channel;->url:Ljava/lang/String;

    invoke-direct {p0, v5}, Lid/tvstabil/player/MainActivity;->hostOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    move v1, v3

    goto :goto_3

    .line 1673
    :cond_7
    iget-object p1, p0, Lid/tvstabil/player/MainActivity;->listView:Landroid/widget/ListView;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setSelection(I)V

    .line 1674
    invoke-direct {p0, v1, p2}, Lid/tvstabil/player/MainActivity;->playChannel(Lid/tvstabil/player/Channel;Z)V

    .line 1675
    return-void

    .line 1677
    :cond_8
    iget-object p1, p0, Lid/tvstabil/player/MainActivity;->listView:Landroid/widget/ListView;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setSelection(I)V

    .line 1678
    iget-object p1, p0, Lid/tvstabil/player/MainActivity;->visibleChannels:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lid/tvstabil/player/Channel;

    invoke-direct {p0, p1, p2}, Lid/tvstabil/player/MainActivity;->playChannel(Lid/tvstabil/player/Channel;Z)V

    .line 1679
    return-void
.end method

.method private promptInstallApk(Ljava/io/File;)V
    .locals 9

    .line 612
    nop

    .line 614
    const/4 v0, 0x1

    :try_start_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_0

    invoke-virtual {p0}, Lid/tvstabil/player/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/pm/PackageManager;->canRequestPackageInstalls()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    move v1, v0

    .line 617
    :goto_0
    goto :goto_1

    .line 615
    :catchall_0
    move-exception v1

    .line 616
    move v1, v0

    .line 618
    :goto_1
    if-nez v1, :cond_1

    .line 619
    :try_start_1
    const-string p1, "Update tersedia \u2014 izinkan instalasi dari aplikasi ini\u2026"

    invoke-direct {p0, p1}, Lid/tvstabil/player/MainActivity;->setStatus(Ljava/lang/String;)V

    .line 620
    new-instance p1, Landroid/content/Intent;

    const-string v1, "android.settings.MANAGE_UNKNOWN_APP_SOURCES"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "package:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0}, Lid/tvstabil/player/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {p1, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 621
    const/high16 v1, 0x10000000

    invoke-virtual {p1, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 622
    invoke-virtual {p0, p1}, Lid/tvstabil/player/MainActivity;->startActivity(Landroid/content/Intent;)V

    .line 623
    return-void

    .line 625
    :cond_1
    invoke-virtual {p0}, Lid/tvstabil/player/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/pm/PackageManager;->getPackageInstaller()Landroid/content/pm/PackageInstaller;

    move-result-object v1

    .line 626
    new-instance v2, Landroid/content/pm/PackageInstaller$SessionParams;

    invoke-direct {v2, v0}, Landroid/content/pm/PackageInstaller$SessionParams;-><init>(I)V

    .line 627
    invoke-virtual {v1, v2}, Landroid/content/pm/PackageInstaller;->createSession(Landroid/content/pm/PackageInstaller$SessionParams;)I

    move-result v2

    .line 628
    invoke-virtual {v1, v2}, Landroid/content/pm/PackageInstaller;->openSession(I)Landroid/content/pm/PackageInstaller$Session;

    move-result-object v1

    .line 629
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 630
    const-string v4, "tvstabil.apk"

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v7

    const-wide/16 v5, 0x0

    move-object v3, v1

    invoke-virtual/range {v3 .. v8}, Landroid/content/pm/PackageInstaller$Session;->openWrite(Ljava/lang/String;JJ)Ljava/io/OutputStream;

    move-result-object p1

    .line 631
    const/16 v3, 0x4000

    new-array v3, v3, [B

    .line 632
    :goto_2
    invoke-virtual {v2, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    const/4 v5, 0x0

    if-lez v4, :cond_2

    invoke-virtual {p1, v3, v5, v4}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_2

    .line 633
    :cond_2
    invoke-virtual {v1, p1}, Landroid/content/pm/PackageInstaller$Session;->fsync(Ljava/io/OutputStream;)V

    .line 634
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 635
    new-instance p1, Landroid/content/Intent;

    const-string v2, "id.tvstabil.player.INSTALL_RESULT"

    invoke-direct {p1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 636
    invoke-virtual {p0}, Lid/tvstabil/player/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 637
    const/high16 v2, 0xa000000

    invoke-static {p0, v5, p1, v2}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    .line 639
    invoke-virtual {p1}, Landroid/app/PendingIntent;->getIntentSender()Landroid/content/IntentSender;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/content/pm/PackageInstaller$Session;->commit(Landroid/content/IntentSender;)V

    .line 640
    invoke-virtual {v1}, Landroid/content/pm/PackageInstaller$Session;->close()V

    .line 641
    const-string p1, "Update terunduh \u2014 konfirmasi pemasangan di layar\u2026"

    invoke-direct {p0, p1}, Lid/tvstabil/player/MainActivity;->setStatus(Ljava/lang/String;)V

    .line 642
    const-string p1, "Update terunduh \u2014 konfirmasi pemasangan di layar"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 647
    goto :goto_3

    .line 643
    :catchall_1
    move-exception p1

    .line 644
    const-string v1, "TVStabilUpdater"

    const-string v2, "install prompt gagal"

    invoke-static {v1, v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 645
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Gagal menyiapkan update: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lid/tvstabil/player/MainActivity;->setStatus(Ljava/lang/String;)V

    .line 646
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 648
    :goto_3
    return-void
.end method

.method private qualityLabel()Ljava/lang/String;
    .locals 3

    .line 322
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "quality"

    const-string v2, "hemat"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 323
    const-string v1, "terbaik"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v0, "Terbaik (tanpa batas)"

    return-object v0

    .line 324
    :cond_0
    const-string v1, "sedang"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "Sedang (maks 720p)"

    return-object v0

    .line 325
    :cond_1
    const-string v0, "Hemat (maks 540p)"

    return-object v0
.end method

.method private rebuildChips()V
    .locals 6

    .line 1418
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->chipsRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1419
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 1420
    const-string v1, "Semua"

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 1421
    const-string v1, "Anak"

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 1422
    const-string v1, "Favorit"

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 1423
    invoke-virtual {v0}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 1424
    invoke-direct {p0, v1}, Lid/tvstabil/player/MainActivity;->makeButton(Ljava/lang/String;)Landroid/widget/Button;

    move-result-object v2

    .line 1425
    iget-object v3, p0, Lid/tvstabil/player/MainActivity;->currentFilter:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setSelected(Z)V

    .line 1426
    iget-object v3, p0, Lid/tvstabil/player/MainActivity;->currentFilter:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, "#35E08A"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    goto :goto_1

    :cond_0
    const/4 v3, -0x1

    :goto_1
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setTextColor(I)V

    .line 1427
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1428
    const/16 v4, 0x8

    invoke-direct {p0, v4}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v3, v5, v5, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1429
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1430
    new-instance v3, Lid/tvstabil/player/MainActivity$35;

    invoke-direct {v3, p0, v1}, Lid/tvstabil/player/MainActivity$35;-><init>(Lid/tvstabil/player/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1433
    iget-object v1, p0, Lid/tvstabil/player/MainActivity;->chipsRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1434
    goto :goto_0

    .line 1435
    :cond_1
    return-void
.end method

.method private rebuildWantedFromAll()V
    .locals 4

    .line 378
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->wantedIds:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 379
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->wantedOrder:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 380
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->allChannels:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lid/tvstabil/player/Channel;

    .line 381
    iget-object v2, v1, Lid/tvstabil/player/Channel;->id:Ljava/lang/String;

    if-eqz v2, :cond_0

    iget-object v2, v1, Lid/tvstabil/player/Channel;->id:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_0

    iget-object v2, p0, Lid/tvstabil/player/MainActivity;->wantedIds:Ljava/util/Set;

    iget-object v3, v1, Lid/tvstabil/player/Channel;->id:Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 382
    iget-object v2, p0, Lid/tvstabil/player/MainActivity;->wantedIds:Ljava/util/Set;

    iget-object v3, v1, Lid/tvstabil/player/Channel;->id:Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 383
    iget-object v2, p0, Lid/tvstabil/player/MainActivity;->wantedOrder:Ljava/util/List;

    iget-object v1, v1, Lid/tvstabil/player/Channel;->id:Ljava/lang/String;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 385
    :cond_0
    goto :goto_0

    .line 386
    :cond_1
    return-void
.end method

.method private refreshInBackground()V
    .locals 2

    .line 1333
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->refreshExec:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lid/tvstabil/player/MainActivity$34;

    invoke-direct {v1, p0}, Lid/tvstabil/player/MainActivity$34;-><init>(Lid/tvstabil/player/MainActivity;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1408
    return-void
.end method

.method private selector(II)Landroid/graphics/drawable/StateListDrawable;
    .locals 3

    .line 783
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 784
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 p1, 0xa

    invoke-direct {p0, p1}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 785
    const/4 v1, 0x1

    invoke-direct {p0, v1}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result v1

    const-string v2, "#1E4D33"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 786
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 787
    invoke-virtual {v1, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-direct {p0, p1}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v1, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 788
    const/4 p1, 0x3

    invoke-direct {p0, p1}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result p1

    const-string p2, "#A7F3D0"

    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {v1, p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 789
    new-instance p1, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    .line 790
    const p2, 0x101009c

    filled-new-array {p2}, [I

    move-result-object p2

    invoke-virtual {p1, p2, v1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 791
    const p2, 0x10100a1

    filled-new-array {p2}, [I

    move-result-object p2

    invoke-virtual {p1, p2, v1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 792
    const p2, 0x10100a7

    filled-new-array {p2}, [I

    move-result-object p2

    invoke-virtual {p1, p2, v1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 793
    const/4 p2, 0x0

    new-array p2, p2, [I

    invoke-virtual {p1, p2, v0}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 794
    return-object p1
.end method

.method private setFullscreen(Z)V
    .locals 2

    .line 1280
    iput-boolean p1, p0, Lid/tvstabil/player/MainActivity;->fullscreen:Z

    .line 1281
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->applyFullscreenVisibility()V

    .line 1282
    if-nez p1, :cond_0

    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->hideOverlay()V

    .line 1283
    :cond_0
    if-eqz p1, :cond_1

    const/4 v0, 0x6

    goto :goto_0

    :cond_1
    const/4 v0, -0x1

    :goto_0
    invoke-virtual {p0, v0}, Lid/tvstabil/player/MainActivity;->setRequestedOrientation(I)V

    .line 1284
    if-eqz p1, :cond_2

    .line 1285
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lid/tvstabil/player/MainActivity$32;

    invoke-direct {v1, p0}, Lid/tvstabil/player/MainActivity$32;-><init>(Lid/tvstabil/player/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1289
    :cond_2
    if-nez p1, :cond_3

    .line 1290
    iget-object p1, p0, Lid/tvstabil/player/MainActivity;->mainHandler:Landroid/os/Handler;

    new-instance v0, Lid/tvstabil/player/MainActivity$33;

    invoke-direct {v0, p0}, Lid/tvstabil/player/MainActivity$33;-><init>(Lid/tvstabil/player/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1294
    :cond_3
    return-void
.end method

.method private setStatus(Ljava/lang/String;)V
    .locals 2

    .line 1999
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lid/tvstabil/player/MainActivity$45;

    invoke-direct {v1, p0, p1}, Lid/tvstabil/player/MainActivity$45;-><init>(Lid/tvstabil/player/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2002
    return-void
.end method

.method private setupList()V
    .locals 3

    .line 1097
    new-instance v0, Lid/tvstabil/player/MainActivity$25;

    iget-object v1, p0, Lid/tvstabil/player/MainActivity;->visibleChannels:Ljava/util/List;

    const/4 v2, 0x0

    invoke-direct {v0, p0, p0, v2, v1}, Lid/tvstabil/player/MainActivity$25;-><init>(Lid/tvstabil/player/MainActivity;Landroid/content/Context;ILjava/util/List;)V

    iput-object v0, p0, Lid/tvstabil/player/MainActivity;->adapter:Landroid/widget/ArrayAdapter;

    .line 1152
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->listView:Landroid/widget/ListView;

    iget-object v1, p0, Lid/tvstabil/player/MainActivity;->adapter:Landroid/widget/ArrayAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 1153
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->listView:Landroid/widget/ListView;

    new-instance v1, Lid/tvstabil/player/MainActivity$26;

    invoke-direct {v1, p0}, Lid/tvstabil/player/MainActivity$26;-><init>(Lid/tvstabil/player/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 1158
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->listView:Landroid/widget/ListView;

    new-instance v1, Lid/tvstabil/player/MainActivity$27;

    invoke-direct {v1, p0}, Lid/tvstabil/player/MainActivity$27;-><init>(Lid/tvstabil/player/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    .line 1165
    new-instance v0, Lid/tvstabil/player/MainActivity$28;

    iget-object v1, p0, Lid/tvstabil/player/MainActivity;->visibleChannels:Ljava/util/List;

    invoke-direct {v0, p0, p0, v2, v1}, Lid/tvstabil/player/MainActivity$28;-><init>(Lid/tvstabil/player/MainActivity;Landroid/content/Context;ILjava/util/List;)V

    iput-object v0, p0, Lid/tvstabil/player/MainActivity;->overlayAdapter:Landroid/widget/ArrayAdapter;

    .line 1184
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->overlayList:Landroid/widget/ListView;

    iget-object v1, p0, Lid/tvstabil/player/MainActivity;->overlayAdapter:Landroid/widget/ArrayAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 1185
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->overlayList:Landroid/widget/ListView;

    new-instance v1, Lid/tvstabil/player/MainActivity$29;

    invoke-direct {v1, p0}, Lid/tvstabil/player/MainActivity$29;-><init>(Lid/tvstabil/player/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 1191
    return-void
.end method

.method private showControls()V
    .locals 4

    .line 214
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->controlsBar:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    .line 215
    :cond_0
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->controlsBar:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 216
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lid/tvstabil/player/MainActivity;->hideUiRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 217
    iget-boolean v0, p0, Lid/tvstabil/player/MainActivity;->fullscreen:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lid/tvstabil/player/MainActivity;->hideUiRunnable:Ljava/lang/Runnable;

    const-wide/16 v2, 0xfa0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 218
    :cond_1
    return-void
.end method

.method private showFullscreenUi(Z)V
    .locals 5

    .line 197
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->hudPanel:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->hudPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 198
    :cond_0
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->controlsBar:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->controlsBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 199
    :cond_1
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->mainHandler:Landroid/os/Handler;

    iget-object v2, p0, Lid/tvstabil/player/MainActivity;->hideUiRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 200
    iget-boolean v0, p0, Lid/tvstabil/player/MainActivity;->fullscreen:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->mainHandler:Landroid/os/Handler;

    iget-object v2, p0, Lid/tvstabil/player/MainActivity;->hideUiRunnable:Ljava/lang/Runnable;

    const-wide/16 v3, 0xfa0

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 201
    :cond_2
    if-eqz p1, :cond_3

    invoke-direct {p0, v1}, Lid/tvstabil/player/MainActivity;->showOverlay(Z)V

    .line 202
    :cond_3
    return-void
.end method

.method private showHelpDialog()V
    .locals 3

    .line 1973
    nop

    .line 1987
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1988
    const-string v1, "Bantuan remote"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1989
    const-string v1, "Navigasi remote (Atas/Bawah, Kiri/Kanan, OK, Menu, Kembali, Volume):\n\u2022 Atas / Bawah \u2014 pindah channel yang disorot\n\u2022 OK (tengah) \u2014 putar channel / pilih tombol\n\u2022 Kiri / Kanan \u2014 pindah tombol\n\u2022 Di daftar channel, Kanan \u2014 masuk layar penuh\n\u2022 Di layar penuh: Atas/Bawah ganti channel, Tengah = jeda/putar, Kiri = kembali ke daftar, Kanan = tampilkan tombol\n\u2022 Di layar penuh, daftar channel muncul sesaat di sisi kanan setiap ganti channel, lalu tertutup sendiri\n\u2022 Kategori di atas daftar: Semua / Anak / Favorit (Kiri/Kanan untuk pindah)\n\u2022 Menu \u2014 favoritkan channel, atur kualitas stream (Hemat/Sedang/Terbaik), segarkan sumber, bantuan\n\u2022 Kualitas Hemat membatasi stream ke maks 540p agar tidak buffering di koneksi lambat. Kalau macet >12 detik, aplikasi memuat ulang sendiri.\n\u2022 Tekan lama OK pada channel \u2014 tambah/hapus favorit\n\u2022 Volume + / \u2212 \u2014 besar kecilkan suara\n\u2022 Kembali \u2014 keluar layar penuh; tekan dua kali untuk keluar aplikasi\n\nKalau sumber channel mati, aplikasi otomatis mencoba lagi, pindah server, lalu pindah channel. Daftar channel tersimpan offline dan tidak akan hilang."

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1990
    const-string v1, "Mengerti"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1991
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    .line 1992
    const/4 v1, 0x1

    iput-boolean v1, p0, Lid/tvstabil/player/MainActivity;->dialogShowing:Z

    .line 1993
    new-instance v1, Lid/tvstabil/player/MainActivity$44;

    invoke-direct {v1, p0}, Lid/tvstabil/player/MainActivity$44;-><init>(Lid/tvstabil/player/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 1996
    return-void
.end method

.method private showHud()V
    .locals 2

    .line 205
    iget-boolean v0, p0, Lid/tvstabil/player/MainActivity;->fullscreen:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 206
    invoke-direct {p0, v1}, Lid/tvstabil/player/MainActivity;->showFullscreenUi(Z)V

    goto :goto_0

    .line 207
    :cond_0
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->hudPanel:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_1

    .line 208
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->hudPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 209
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lid/tvstabil/player/MainActivity;->hideUiRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 211
    :cond_1
    :goto_0
    return-void
.end method

.method private showMenuDialog()V
    .locals 4

    .line 1931
    const/4 v0, 0x6

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "Putar ulang channel ini"

    aput-object v2, v0, v1

    const-string v1, "Favoritkan / batalkan favorit channel yang disorot"

    const/4 v2, 0x1

    aput-object v1, v0, v2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Kualitas stream: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1934
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->qualityLabel()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " \u2014 ubah"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x2

    aput-object v1, v0, v3

    const/4 v1, 0x3

    const-string v3, "Segarkan daftar channel dari sumber"

    aput-object v3, v0, v1

    const/4 v1, 0x4

    const-string v3, "Bantuan tombol remote"

    aput-object v3, v0, v1

    const/4 v1, 0x5

    const-string v3, "Hapus cache playlist"

    aput-object v3, v0, v1

    .line 1939
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1940
    const-string v3, "Menu TV Stabil"

    invoke-virtual {v1, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v3, Lid/tvstabil/player/MainActivity$42;

    invoke-direct {v3, p0}, Lid/tvstabil/player/MainActivity$42;-><init>(Lid/tvstabil/player/MainActivity;)V

    .line 1941
    invoke-virtual {v1, v0, v3}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1964
    const-string v1, "Tutup"

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1965
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    .line 1966
    iput-boolean v2, p0, Lid/tvstabil/player/MainActivity;->dialogShowing:Z

    .line 1967
    new-instance v1, Lid/tvstabil/player/MainActivity$43;

    invoke-direct {v1, p0}, Lid/tvstabil/player/MainActivity$43;-><init>(Lid/tvstabil/player/MainActivity;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 1970
    return-void
.end method

.method private showOverlay(Z)V
    .locals 4

    .line 234
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->overlayPanel:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->overlayList:Landroid/widget/ListView;

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 235
    :cond_0
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->overlayPanel:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 236
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->controlsBar:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->controlsBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->bringToFront()V

    .line 237
    :cond_1
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->overlayAdapter:Landroid/widget/ArrayAdapter;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->overlayAdapter:Landroid/widget/ArrayAdapter;

    invoke-virtual {v0}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V

    .line 238
    :cond_2
    nop

    .line 239
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->current:Lid/tvstabil/player/Channel;

    if-eqz v0, :cond_4

    .line 240
    move v0, v1

    :goto_0
    iget-object v2, p0, Lid/tvstabil/player/MainActivity;->visibleChannels:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_4

    .line 241
    iget-object v2, p0, Lid/tvstabil/player/MainActivity;->visibleChannels:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lid/tvstabil/player/Channel;

    iget-object v2, v2, Lid/tvstabil/player/Channel;->url:Ljava/lang/String;

    iget-object v3, p0, Lid/tvstabil/player/MainActivity;->current:Lid/tvstabil/player/Channel;

    iget-object v3, v3, Lid/tvstabil/player/Channel;->url:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_1

    .line 240
    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 244
    :cond_4
    const/4 v0, -0x1

    :goto_1
    if-ltz v0, :cond_5

    .line 245
    iget-object v2, p0, Lid/tvstabil/player/MainActivity;->overlayList:Landroid/widget/ListView;

    invoke-virtual {v2, v0}, Landroid/widget/ListView;->setSelection(I)V

    .line 246
    iget-object v2, p0, Lid/tvstabil/player/MainActivity;->overlayList:Landroid/widget/ListView;

    const/4 v3, 0x1

    invoke-virtual {v2, v0, v3}, Landroid/widget/ListView;->setItemChecked(IZ)V

    .line 247
    nop

    .line 248
    iget-object v2, p0, Lid/tvstabil/player/MainActivity;->overlayList:Landroid/widget/ListView;

    new-instance v3, Lid/tvstabil/player/MainActivity$4;

    invoke-direct {v3, p0, v0}, Lid/tvstabil/player/MainActivity$4;-><init>(Lid/tvstabil/player/MainActivity;I)V

    invoke-virtual {v2, v3}, Landroid/widget/ListView;->post(Ljava/lang/Runnable;)Z

    .line 255
    :cond_5
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->hudPanel:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->hudPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 256
    :cond_6
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->controlsBar:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->controlsBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 257
    :cond_7
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lid/tvstabil/player/MainActivity;->hideUiRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 258
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lid/tvstabil/player/MainActivity;->hideUiRunnable:Ljava/lang/Runnable;

    const-wide/16 v2, 0xfa0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 259
    if-eqz p1, :cond_8

    iget-object p1, p0, Lid/tvstabil/player/MainActivity;->overlayList:Landroid/widget/ListView;

    invoke-virtual {p1}, Landroid/widget/ListView;->requestFocus()Z

    .line 260
    :cond_8
    return-void

    .line 234
    :cond_9
    :goto_2
    return-void
.end method

.method private stopWebViewMedia()V
    .locals 3

    .line 1242
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->webView:Landroid/webkit/WebView;

    if-nez v0, :cond_0

    return-void

    .line 1243
    :cond_0
    :try_start_0
    nop
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 1245
    :goto_0
    :try_start_1
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->webView:Landroid/webkit/WebView;

    const-string v1, "(function(){var vs=document.querySelectorAll(\'video\');for(var i=0;i<vs.length;i++){try{vs[i].pause();vs[i].muted=true;}catch(e){}}})()"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    .line 1246
    :catchall_1
    move-exception v0

    :goto_1
    nop

    .line 1247
    :try_start_2
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->onPause()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception v0

    .line 1248
    :goto_2
    :try_start_3
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->webView:Landroid/webkit/WebView;

    const-string v1, "about:blank"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v0

    .line 1249
    :goto_3
    return-void
.end method

.method private toast(Ljava/lang/String;)V
    .locals 1

    .line 2005
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 2006
    return-void
.end method

.method private toggleControls()V
    .locals 1

    .line 1252
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->isOverlayVisible()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1253
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->hideFullscreenUi()V

    goto :goto_0

    .line 1255
    :cond_0
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lid/tvstabil/player/MainActivity;->showFullscreenUi(Z)V

    .line 1257
    :goto_0
    return-void
.end method

.method private toggleFavorite(Lid/tvstabil/player/Channel;)V
    .locals 2

    .line 1457
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->favoriteKeys:Ljava/util/Set;

    invoke-virtual {p1}, Lid/tvstabil/player/Channel;->favKey()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1458
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->favoriteKeys:Ljava/util/Set;

    invoke-virtual {p1}, Lid/tvstabil/player/Channel;->favKey()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 1459
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p1, p1, Lid/tvstabil/player/Channel;->name:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " dihapus dari favorit"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lid/tvstabil/player/MainActivity;->toast(Ljava/lang/String;)V

    goto :goto_0

    .line 1461
    :cond_0
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->favoriteKeys:Ljava/util/Set;

    invoke-virtual {p1}, Lid/tvstabil/player/Channel;->favKey()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1462
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p1, p1, Lid/tvstabil/player/Channel;->name:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " ditambahkan ke favorit"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lid/tvstabil/player/MainActivity;->toast(Ljava/lang/String;)V

    .line 1464
    :goto_0
    iget-object p1, p0, Lid/tvstabil/player/MainActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    new-instance v0, Ljava/util/HashSet;

    iget-object v1, p0, Lid/tvstabil/player/MainActivity;->favoriteKeys:Ljava/util/Set;

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    const-string v1, "favorites"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1465
    iget-object p1, p0, Lid/tvstabil/player/MainActivity;->adapter:Landroid/widget/ArrayAdapter;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lid/tvstabil/player/MainActivity;->adapter:Landroid/widget/ArrayAdapter;

    invoke-virtual {p1}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V

    .line 1466
    :cond_1
    iget-object p1, p0, Lid/tvstabil/player/MainActivity;->currentFilter:Ljava/lang/String;

    const-string v0, "Favorit"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-direct {p0, v0}, Lid/tvstabil/player/MainActivity;->applyFilter(Ljava/lang/String;)V

    .line 1467
    :cond_2
    return-void
.end method

.method private togglePlayPause()V
    .locals 4

    .line 1682
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->player:Landroid/media/MediaPlayer;

    const/4 v1, 0x1

    if-eqz v0, :cond_3

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->current:Lid/tvstabil/player/Channel;

    if-nez v0, :cond_0

    goto :goto_2

    .line 1687
    :cond_0
    :try_start_0
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 1688
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V

    .line 1689
    iput-boolean v2, p0, Lid/tvstabil/player/MainActivity;->isPlaying:Z

    .line 1690
    iput-boolean v1, p0, Lid/tvstabil/player/MainActivity;->userPaused:Z

    .line 1691
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->wakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->wakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    goto :goto_0

    .line 1693
    :cond_1
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    .line 1694
    iput-boolean v1, p0, Lid/tvstabil/player/MainActivity;->isPlaying:Z

    .line 1695
    iput-boolean v2, p0, Lid/tvstabil/player/MainActivity;->userPaused:Z

    .line 1696
    const/4 v0, -0x1

    iput v0, p0, Lid/tvstabil/player/MainActivity;->lastPos:I

    .line 1697
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lid/tvstabil/player/MainActivity;->lastPosChangeMs:J

    .line 1698
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->wakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->wakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->acquire()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1702
    :cond_2
    :goto_0
    goto :goto_1

    .line 1700
    :catchall_0
    move-exception v0

    .line 1701
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->current:Lid/tvstabil/player/Channel;

    invoke-direct {p0, v0, v1}, Lid/tvstabil/player/MainActivity;->playChannel(Lid/tvstabil/player/Channel;Z)V

    .line 1703
    :goto_1
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->updatePlayPauseLabel()V

    .line 1704
    return-void

    .line 1683
    :cond_3
    :goto_2
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->current:Lid/tvstabil/player/Channel;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->current:Lid/tvstabil/player/Channel;

    invoke-direct {p0, v0, v1}, Lid/tvstabil/player/MainActivity;->playChannel(Lid/tvstabil/player/Channel;Z)V

    .line 1684
    :cond_4
    return-void
.end method

.method private updateConnectionStatus()V
    .locals 7

    .line 651
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->connectionView:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 655
    :cond_0
    :try_start_0
    const-string v0, "connectivity"

    invoke-virtual {p0, v0}, Lid/tvstabil/player/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 656
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 657
    :goto_0
    if-nez v1, :cond_2

    .line 658
    const-string v0, "\u25cf Offline \u2022 memakai cache terakhir"

    .line 659
    const-string v1, "#FF9F43"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    goto/16 :goto_3

    .line 661
    :cond_2
    const-string v2, "Online"

    .line 662
    invoke-virtual {v0, v1}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object v0

    .line 663
    if-eqz v0, :cond_6

    .line 664
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v2, "WiFi"

    goto :goto_1

    .line 665
    :cond_3
    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v1

    if-eqz v1, :cond_4

    const-string v2, "LAN"

    goto :goto_1

    .line 666
    :cond_4
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v1

    if-eqz v1, :cond_5

    const-string v2, "Seluler"

    goto :goto_1

    .line 667
    :cond_5
    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v0

    if-eqz v0, :cond_6

    const-string v2, "VPN"

    .line 669
    :cond_6
    :goto_1
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->measuredSpeedBps()J

    move-result-wide v0

    .line 671
    const-wide/32 v3, 0xf4240

    cmp-long v3, v0, v3

    if-ltz v3, :cond_7

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    const-string v4, "%.1f Mbps"

    long-to-double v0, v0

    const-wide v5, 0x412e848000000000L    # 1000000.0

    div-double/2addr v0, v5

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v3, v4, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    .line 672
    :cond_7
    const-wide/16 v3, 0x3e8

    cmp-long v5, v0, v3

    if-ltz v5, :cond_8

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v5

    const-string v6, "%d Kbps"

    div-long/2addr v0, v3

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v5, v6, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    .line 673
    :cond_8
    const-string v0, "\u2014 Kbps"

    .line 674
    :goto_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u25cf Online \u2022 "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u2022 Unduh "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 675
    const-string v1, "#35E08A"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 680
    :goto_3
    goto :goto_4

    .line 677
    :catchall_0
    move-exception v0

    .line 678
    nop

    .line 679
    const-string v0, "#9FB3A8"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    const-string v0, "\u25cf Status koneksi tidak diketahui"

    .line 681
    :goto_4
    iget-object v2, p0, Lid/tvstabil/player/MainActivity;->connectionView:Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 682
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->connectionView:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 683
    return-void
.end method

.method private updatePlayPauseLabel()V
    .locals 2

    .line 1707
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->playPauseBtn:Landroid/widget/Button;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->playPauseBtn:Landroid/widget/Button;

    iget-boolean v1, p0, Lid/tvstabil/player/MainActivity;->isPlaying:Z

    if-eqz v1, :cond_0

    const-string v1, "Jeda"

    goto :goto_0

    :cond_0
    const-string v1, "Putar"

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 1708
    :cond_1
    return-void
.end method

.method private updateTextureTransform()V
    .locals 6

    .line 1543
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->surfaceView:Landroid/view/TextureView;

    if-eqz v0, :cond_3

    iget v0, p0, Lid/tvstabil/player/MainActivity;->videoW:I

    if-lez v0, :cond_3

    iget v0, p0, Lid/tvstabil/player/MainActivity;->videoH:I

    if-gtz v0, :cond_0

    goto :goto_1

    .line 1544
    :cond_0
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->surfaceView:Landroid/view/TextureView;

    invoke-virtual {v0}, Landroid/view/TextureView;->getWidth()I

    move-result v0

    iget-object v1, p0, Lid/tvstabil/player/MainActivity;->surfaceView:Landroid/view/TextureView;

    invoke-virtual {v1}, Landroid/view/TextureView;->getHeight()I

    move-result v1

    .line 1545
    if-eqz v0, :cond_2

    if-nez v1, :cond_1

    goto :goto_0

    .line 1548
    :cond_1
    int-to-float v0, v0

    iget v2, p0, Lid/tvstabil/player/MainActivity;->videoW:I

    int-to-float v2, v2

    div-float v2, v0, v2

    .line 1549
    int-to-float v1, v1

    iget v3, p0, Lid/tvstabil/player/MainActivity;->videoH:I

    int-to-float v3, v3

    div-float v3, v1, v3

    .line 1550
    div-float v4, v3, v2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v5, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    .line 1551
    div-float/2addr v2, v3

    invoke-static {v5, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 1552
    new-instance v3, Landroid/graphics/Matrix;

    invoke-direct {v3}, Landroid/graphics/Matrix;-><init>()V

    .line 1553
    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v0, v5

    div-float/2addr v1, v5

    invoke-virtual {v3, v4, v2, v0, v1}, Landroid/graphics/Matrix;->postScale(FFFF)Z

    .line 1554
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->surfaceView:Landroid/view/TextureView;

    invoke-virtual {v0, v3}, Landroid/view/TextureView;->setTransform(Landroid/graphics/Matrix;)V

    .line 1555
    return-void

    .line 1545
    :cond_2
    :goto_0
    return-void

    .line 1543
    :cond_3
    :goto_1
    return-void
.end method


# virtual methods
.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 13

    .line 1803
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_18

    .line 1804
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    .line 1805
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lid/tvstabil/player/MainActivity;->lastActivityMs:J

    .line 1806
    const/4 v1, 0x4

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v1, :cond_1

    iget-object v4, p0, Lid/tvstabil/player/MainActivity;->webView:Landroid/webkit/WebView;

    if-eqz v4, :cond_1

    iget-object v4, p0, Lid/tvstabil/player/MainActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v4}, Landroid/webkit/WebView;->getVisibility()I

    move-result v4

    if-nez v4, :cond_1

    .line 1807
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->stopWebViewMedia()V

    .line 1808
    iget-object p1, p0, Lid/tvstabil/player/MainActivity;->webView:Landroid/webkit/WebView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 1809
    iget-object p1, p0, Lid/tvstabil/player/MainActivity;->surfaceView:Landroid/view/TextureView;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lid/tvstabil/player/MainActivity;->surfaceView:Landroid/view/TextureView;

    invoke-virtual {p1, v2}, Landroid/view/TextureView;->setVisibility(I)V

    .line 1810
    :cond_0
    return v3

    .line 1812
    :cond_1
    iget-boolean v4, p0, Lid/tvstabil/player/MainActivity;->fullscreen:Z

    const/16 v5, 0x14

    const/16 v6, 0x13

    if-eqz v4, :cond_3

    if-eq v0, v1, :cond_3

    .line 1813
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->showHud()V

    .line 1814
    if-eq v0, v6, :cond_2

    if-ne v0, v5, :cond_3

    .line 1815
    :cond_2
    invoke-direct {p0, v2}, Lid/tvstabil/player/MainActivity;->showOverlay(Z)V

    .line 1818
    :cond_3
    const/16 v1, 0x52

    if-eq v0, v1, :cond_15

    const/16 v1, 0xac

    if-ne v0, v1, :cond_4

    goto/16 :goto_3

    .line 1832
    :cond_4
    iget-object v1, p0, Lid/tvstabil/player/MainActivity;->webView:Landroid/webkit/WebView;

    const/16 v4, 0x15

    const/16 v7, 0x42

    const/16 v8, 0x17

    const/16 v9, 0x16

    if-eqz v1, :cond_6

    iget-object v1, p0, Lid/tvstabil/player/MainActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v1}, Landroid/webkit/WebView;->getVisibility()I

    move-result v1

    if-nez v1, :cond_6

    if-eq v0, v8, :cond_5

    if-eq v0, v7, :cond_5

    if-eq v0, v4, :cond_5

    if-ne v0, v9, :cond_6

    .line 1835
    :cond_5
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->requestFocus()Z

    .line 1836
    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1

    .line 1838
    :cond_6
    invoke-virtual {p0}, Lid/tvstabil/player/MainActivity;->getCurrentFocus()Landroid/view/View;

    move-result-object v1

    .line 1839
    if-eqz v1, :cond_7

    iget-object v10, p0, Lid/tvstabil/player/MainActivity;->controlsBar:Landroid/widget/LinearLayout;

    if-eqz v10, :cond_7

    iget-object v10, p0, Lid/tvstabil/player/MainActivity;->controlsBar:Landroid/widget/LinearLayout;

    invoke-direct {p0, v1, v10}, Lid/tvstabil/player/MainActivity;->isDescendant(Landroid/view/View;Landroid/view/View;)Z

    move-result v10

    if-eqz v10, :cond_7

    move v10, v3

    goto :goto_0

    :cond_7
    move v10, v2

    .line 1840
    :goto_0
    iget-boolean v11, p0, Lid/tvstabil/player/MainActivity;->fullscreen:Z

    const/4 v12, -0x1

    if-eqz v11, :cond_11

    .line 1841
    if-ne v0, v6, :cond_8

    invoke-direct {p0, v12, v3}, Lid/tvstabil/player/MainActivity;->playRelative(IZ)V

    return v3

    .line 1842
    :cond_8
    if-ne v0, v5, :cond_9

    invoke-direct {p0, v3, v3}, Lid/tvstabil/player/MainActivity;->playRelative(IZ)V

    return v3

    .line 1843
    :cond_9
    if-nez v10, :cond_18

    .line 1844
    if-eq v0, v8, :cond_a

    if-ne v0, v7, :cond_c

    :cond_a
    iget-object v5, p0, Lid/tvstabil/player/MainActivity;->webView:Landroid/webkit/WebView;

    if-eqz v5, :cond_b

    iget-object v5, p0, Lid/tvstabil/player/MainActivity;->webView:Landroid/webkit/WebView;

    .line 1845
    invoke-virtual {v5}, Landroid/webkit/WebView;->getVisibility()I

    move-result v5

    if-eqz v5, :cond_c

    .line 1846
    :cond_b
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->isOverlayVisible()Z

    move-result v5

    if-eqz v5, :cond_10

    if-eqz v1, :cond_10

    iget-object v5, p0, Lid/tvstabil/player/MainActivity;->overlayList:Landroid/widget/ListView;

    if-eqz v5, :cond_10

    iget-object v5, p0, Lid/tvstabil/player/MainActivity;->overlayList:Landroid/widget/ListView;

    invoke-direct {p0, v1, v5}, Lid/tvstabil/player/MainActivity;->isDescendant(Landroid/view/View;Landroid/view/View;)Z

    move-result v1

    if-nez v1, :cond_c

    goto :goto_1

    .line 1847
    :cond_c
    if-ne v0, v9, :cond_e

    iget-object v1, p0, Lid/tvstabil/player/MainActivity;->webView:Landroid/webkit/WebView;

    if-eqz v1, :cond_d

    iget-object v1, p0, Lid/tvstabil/player/MainActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v1}, Landroid/webkit/WebView;->getVisibility()I

    move-result v1

    if-eqz v1, :cond_e

    .line 1848
    :cond_d
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->showControls()V

    .line 1849
    iget-object p1, p0, Lid/tvstabil/player/MainActivity;->playPauseBtn:Landroid/widget/Button;

    invoke-virtual {p1}, Landroid/widget/Button;->requestFocus()Z

    .line 1850
    return v3

    .line 1852
    :cond_e
    if-ne v0, v4, :cond_18

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->webView:Landroid/webkit/WebView;

    if-eqz v0, :cond_f

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_18

    :cond_f
    invoke-direct {p0, v2}, Lid/tvstabil/player/MainActivity;->setFullscreen(Z)V

    return v3

    .line 1846
    :cond_10
    :goto_1
    invoke-direct {p0, v2}, Lid/tvstabil/player/MainActivity;->showOverlay(Z)V

    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->togglePlayPause()V

    return v3

    .line 1855
    :cond_11
    if-eqz v10, :cond_14

    if-eq v0, v6, :cond_12

    if-ne v0, v5, :cond_14

    .line 1856
    :cond_12
    if-ne v0, v6, :cond_13

    goto :goto_2

    :cond_13
    move v12, v3

    :goto_2
    invoke-direct {p0, v12, v3}, Lid/tvstabil/player/MainActivity;->playRelative(IZ)V

    .line 1857
    return v3

    .line 1859
    :cond_14
    if-nez v10, :cond_18

    if-eqz v1, :cond_18

    iget-object v2, p0, Lid/tvstabil/player/MainActivity;->listView:Landroid/widget/ListView;

    if-eqz v2, :cond_18

    iget-object v2, p0, Lid/tvstabil/player/MainActivity;->listView:Landroid/widget/ListView;

    invoke-direct {p0, v1, v2}, Lid/tvstabil/player/MainActivity;->isDescendant(Landroid/view/View;Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_18

    if-ne v0, v9, :cond_18

    .line 1860
    invoke-direct {p0, v3}, Lid/tvstabil/player/MainActivity;->setFullscreen(Z)V

    .line 1861
    return v3

    .line 1819
    :cond_15
    :goto_3
    iget-boolean p1, p0, Lid/tvstabil/player/MainActivity;->fullscreen:Z

    if-eqz p1, :cond_17

    .line 1820
    invoke-virtual {p0}, Lid/tvstabil/player/MainActivity;->getCurrentFocus()Landroid/view/View;

    move-result-object p1

    .line 1821
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->isOverlayVisible()Z

    move-result v0

    if-eqz v0, :cond_16

    if-eqz p1, :cond_16

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->overlayList:Landroid/widget/ListView;

    if-eqz v0, :cond_16

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->overlayList:Landroid/widget/ListView;

    invoke-direct {p0, p1, v0}, Lid/tvstabil/player/MainActivity;->isDescendant(Landroid/view/View;Landroid/view/View;)Z

    move-result p1

    if-eqz p1, :cond_16

    .line 1822
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->hideFullscreenUi()V

    .line 1823
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->showMenuDialog()V

    goto :goto_4

    .line 1825
    :cond_16
    invoke-direct {p0, v3}, Lid/tvstabil/player/MainActivity;->showOverlay(Z)V

    .line 1827
    :goto_4
    goto :goto_5

    .line 1828
    :cond_17
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->showMenuDialog()V

    .line 1830
    :goto_5
    return v3

    .line 1865
    :cond_18
    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 1792
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    .line 1793
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lid/tvstabil/player/MainActivity;->lastActivityMs:J

    .line 1794
    iget-boolean v0, p0, Lid/tvstabil/player/MainActivity;->fullscreen:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->webView:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 1795
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lid/tvstabil/player/MainActivity;->showFullscreenUi(Z)V

    .line 1798
    :cond_0
    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public onBackPressed()V
    .locals 6

    .line 1895
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->webView:Landroid/webkit/WebView;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    .line 1896
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->stopWebViewMedia()V

    .line 1897
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->webView:Landroid/webkit/WebView;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->setVisibility(I)V

    .line 1898
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->surfaceView:Landroid/view/TextureView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->surfaceView:Landroid/view/TextureView;

    invoke-virtual {v0, v1}, Landroid/view/TextureView;->setVisibility(I)V

    .line 1899
    :cond_0
    return-void

    .line 1901
    :cond_1
    iget-boolean v0, p0, Lid/tvstabil/player/MainActivity;->fullscreen:Z

    if-eqz v0, :cond_4

    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->isOverlayVisible()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->controlsBar:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->controlsBar:Landroid/widget/LinearLayout;

    .line 1902
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_3

    :cond_2
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->hudPanel:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->hudPanel:Landroid/widget/LinearLayout;

    .line 1903
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_4

    .line 1904
    :cond_3
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->hideFullscreenUi()V

    .line 1905
    return-void

    .line 1907
    :cond_4
    iget-boolean v0, p0, Lid/tvstabil/player/MainActivity;->fullscreen:Z

    if-eqz v0, :cond_5

    .line 1908
    invoke-direct {p0, v1}, Lid/tvstabil/player/MainActivity;->setFullscreen(Z)V

    .line 1909
    return-void

    .line 1911
    :cond_5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 1912
    iget-wide v2, p0, Lid/tvstabil/player/MainActivity;->lastBackMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x7d0

    cmp-long v2, v2, v4

    if-gez v2, :cond_6

    .line 1913
    invoke-virtual {p0}, Lid/tvstabil/player/MainActivity;->finishAffinity()V

    goto :goto_0

    .line 1915
    :cond_6
    iput-wide v0, p0, Lid/tvstabil/player/MainActivity;->lastBackMs:J

    .line 1916
    const-string v0, "Tekan Back sekali lagi untuk keluar"

    invoke-direct {p0, v0}, Lid/tvstabil/player/MainActivity;->toast(Ljava/lang/String;)V

    .line 1918
    :goto_0
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 5

    .line 1743
    invoke-super {p0, p1}, Landroid/app/Activity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 1744
    iget p1, p1, Landroid/content/res/Configuration;->orientation:I

    .line 1745
    iget v0, p0, Lid/tvstabil/player/MainActivity;->lastOrientation:I

    if-ne p1, v0, :cond_0

    return-void

    .line 1746
    :cond_0
    iput p1, p0, Lid/tvstabil/player/MainActivity;->lastOrientation:I

    .line 1747
    const/4 v0, 0x2

    const/4 v1, 0x0

    if-ne p1, v0, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    move p1, v1

    .line 1749
    :goto_0
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->bodyLayout:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->bodyLayout:Landroid/widget/LinearLayout;

    xor-int/lit8 v2, p1, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1750
    :cond_2
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->playerBox:Landroid/widget/FrameLayout;

    const/4 v2, -0x1

    if-eqz v0, :cond_4

    .line 1751
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->playerBox:Landroid/widget/FrameLayout;

    if-eqz p1, :cond_3

    .line 1752
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3fc00000    # 1.5f

    invoke-direct {v3, v1, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    goto :goto_1

    .line 1753
    :cond_3
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const v4, 0x3f99999a    # 1.2f

    invoke-direct {v3, v2, v1, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1751
    :goto_1
    invoke-virtual {v0, v3}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1755
    :cond_4
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->sidePanel:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_7

    .line 1756
    const/high16 v0, 0x3f800000    # 1.0f

    if-eqz p1, :cond_5

    .line 1757
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v1, v2, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    goto :goto_2

    .line 1758
    :cond_5
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v2, v1, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1759
    :goto_2
    const/16 v0, 0xa

    if-eqz p1, :cond_6

    invoke-direct {p0, v0}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result p1

    invoke-virtual {v3, p1, v1, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    goto :goto_3

    :cond_6
    invoke-direct {p0, v0}, Lid/tvstabil/player/MainActivity;->dp(I)I

    move-result p1

    invoke-virtual {v3, v1, p1, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1760
    :goto_3
    iget-object p1, p0, Lid/tvstabil/player/MainActivity;->sidePanel:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1762
    :cond_7
    iget-object p1, p0, Lid/tvstabil/player/MainActivity;->mainHandler:Landroid/os/Handler;

    new-instance v0, Lid/tvstabil/player/MainActivity$41;

    invoke-direct {v0, p0}, Lid/tvstabil/player/MainActivity$41;-><init>(Lid/tvstabil/player/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1765
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 687
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 688
    const-string p1, "tvstabil"

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lid/tvstabil/player/MainActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lid/tvstabil/player/MainActivity;->prefs:Landroid/content/SharedPreferences;

    .line 689
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->installCrashHandler()V

    .line 690
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->checkSafeMode()V

    .line 691
    invoke-virtual {p0}, Lid/tvstabil/player/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v1, 0x80

    invoke-virtual {p1, v1, v1}, Landroid/view/Window;->setFlags(II)V

    .line 692
    const/4 p1, 0x3

    invoke-virtual {p0, p1}, Lid/tvstabil/player/MainActivity;->setVolumeControlStream(I)V

    .line 693
    new-instance p1, Lid/tvstabil/player/LocalProxy;

    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Lid/tvstabil/player/MainActivity;->getCacheDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "segments"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p1, v1}, Lid/tvstabil/player/LocalProxy;-><init>(Ljava/io/File;)V

    iput-object p1, p0, Lid/tvstabil/player/MainActivity;->proxy:Lid/tvstabil/player/LocalProxy;

    .line 694
    iget-object p1, p0, Lid/tvstabil/player/MainActivity;->proxy:Lid/tvstabil/player/LocalProxy;

    invoke-virtual {p1}, Lid/tvstabil/player/LocalProxy;->start()Z

    move-result p1

    iput-boolean p1, p0, Lid/tvstabil/player/MainActivity;->proxyOk:Z

    .line 695
    iget-object p1, p0, Lid/tvstabil/player/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "quality"

    const-string v2, "hemat"

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v0}, Lid/tvstabil/player/MainActivity;->applyQuality(Ljava/lang/String;Z)V

    .line 696
    new-instance p1, Ljava/util/HashSet;

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->prefs:Landroid/content/SharedPreferences;

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    const-string v2, "favorites"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object p1, p0, Lid/tvstabil/player/MainActivity;->favoriteKeys:Ljava/util/Set;

    .line 698
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->buildUi()V

    .line 699
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->setupList()V

    .line 700
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->loadInitialPlaylist()V

    .line 701
    const-string p1, "Semua"

    invoke-direct {p0, p1}, Lid/tvstabil/player/MainActivity;->applyFilter(Ljava/lang/String;)V

    .line 703
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->findLastIndex()I

    move-result p1

    .line 704
    if-ltz p1, :cond_1

    .line 705
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->listView:Landroid/widget/ListView;

    invoke-virtual {v0, p1}, Landroid/widget/ListView;->setSelection(I)V

    .line 706
    nop

    .line 707
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lid/tvstabil/player/MainActivity$11;

    invoke-direct {v1, p0, p1}, Lid/tvstabil/player/MainActivity$11;-><init>(Lid/tvstabil/player/MainActivity;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 710
    iget-boolean v0, p0, Lid/tvstabil/player/MainActivity;->safeMode:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "autoplay_enabled"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 711
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->allChannels:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lid/tvstabil/player/Channel;

    .line 712
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lid/tvstabil/player/MainActivity$12;

    invoke-direct {v1, p0, p1}, Lid/tvstabil/player/MainActivity$12;-><init>(Lid/tvstabil/player/MainActivity;Lid/tvstabil/player/Channel;)V

    const-wide/16 v2, 0x384

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 716
    :cond_0
    goto :goto_0

    .line 717
    :cond_1
    iget-object p1, p0, Lid/tvstabil/player/MainActivity;->mainHandler:Landroid/os/Handler;

    new-instance v0, Lid/tvstabil/player/MainActivity$13;

    invoke-direct {v0, p0}, Lid/tvstabil/player/MainActivity$13;-><init>(Lid/tvstabil/player/MainActivity;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 721
    :goto_0
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->refreshInBackground()V

    .line 722
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->checkUpdates()V

    .line 724
    :try_start_0
    const-string p1, "connectivity"

    invoke-virtual {p0, p1}, Lid/tvstabil/player/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/ConnectivityManager;

    .line 725
    if-eqz p1, :cond_2

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->networkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    invoke-virtual {p1, v0}, Landroid/net/ConnectivityManager;->registerDefaultNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 726
    :catchall_0
    move-exception p1

    :cond_2
    :goto_1
    nop

    .line 728
    :try_start_1
    new-instance p1, Landroid/content/IntentFilter;

    const-string v0, "id.tvstabil.player.CONFIG"

    invoke-direct {p1, v0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 729
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_3

    .line 730
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->configReceiver:Landroid/content/BroadcastReceiver;

    const/4 v1, 0x2

    invoke-virtual {p0, v0, p1, v1}, Lid/tvstabil/player/MainActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    goto :goto_2

    .line 732
    :cond_3
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->configReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0, p1}, Lid/tvstabil/player/MainActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    .line 734
    :catchall_1
    move-exception p1

    :goto_2
    nop

    .line 735
    iget-object p1, p0, Lid/tvstabil/player/MainActivity;->mainHandler:Landroid/os/Handler;

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->stallRunnable:Ljava/lang/Runnable;

    const-wide/16 v1, 0xbb8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 737
    iget-object p1, p0, Lid/tvstabil/player/MainActivity;->mainHandler:Landroid/os/Handler;

    new-instance v0, Lid/tvstabil/player/MainActivity$14;

    invoke-direct {v0, p0}, Lid/tvstabil/player/MainActivity$14;-><init>(Lid/tvstabil/player/MainActivity;)V

    const-wide/16 v1, 0x7530

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 742
    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 2025
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lid/tvstabil/player/MainActivity;->retryRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 2026
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lid/tvstabil/player/MainActivity;->nextRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 2028
    :try_start_0
    const-string v0, "connectivity"

    invoke-virtual {p0, v0}, Lid/tvstabil/player/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 2029
    if-eqz v0, :cond_0

    iget-object v1, p0, Lid/tvstabil/player/MainActivity;->networkCallback:Landroid/net/ConnectivityManager$NetworkCallback;

    invoke-virtual {v0, v1}, Landroid/net/ConnectivityManager;->unregisterNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 2030
    :catchall_0
    move-exception v0

    :cond_0
    :goto_0
    nop

    .line 2031
    :try_start_1
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->configReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lid/tvstabil/player/MainActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    .line 2032
    :goto_1
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->player:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_1

    .line 2033
    :try_start_2
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception v0

    .line 2034
    :goto_2
    const/4 v0, 0x0

    iput-object v0, p0, Lid/tvstabil/player/MainActivity;->player:Landroid/media/MediaPlayer;

    .line 2036
    :cond_1
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->wakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->wakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 2037
    :cond_2
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->proxy:Lid/tvstabil/player/LocalProxy;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->proxy:Lid/tvstabil/player/LocalProxy;

    invoke-virtual {v0}, Lid/tvstabil/player/LocalProxy;->stop()V

    .line 2038
    :cond_3
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->webView:Landroid/webkit/WebView;

    if-eqz v0, :cond_4

    :try_start_3
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v0

    .line 2039
    :cond_4
    :goto_3
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->refreshExec:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 2040
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->logoExec:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 2041
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 2042
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 3

    .line 1870
    const/16 v0, 0xa6

    const/4 v1, -0x1

    const/4 v2, 0x1

    if-ne p1, v0, :cond_0

    invoke-direct {p0, v1, v2}, Lid/tvstabil/player/MainActivity;->playRelative(IZ)V

    return v2

    .line 1871
    :cond_0
    const/16 v0, 0xa7

    if-ne p1, v0, :cond_1

    invoke-direct {p0, v2, v2}, Lid/tvstabil/player/MainActivity;->playRelative(IZ)V

    return v2

    .line 1872
    :cond_1
    const/16 v0, 0x52

    if-eq p1, v0, :cond_b

    const/16 v0, 0xac

    if-ne p1, v0, :cond_2

    goto :goto_3

    .line 1873
    :cond_2
    iget-boolean v0, p0, Lid/tvstabil/player/MainActivity;->fullscreen:Z

    if-eqz v0, :cond_a

    .line 1874
    const/16 v0, 0x13

    if-ne p1, v0, :cond_3

    invoke-direct {p0, v1, v2}, Lid/tvstabil/player/MainActivity;->playRelative(IZ)V

    return v2

    .line 1875
    :cond_3
    const/16 v0, 0x14

    if-ne p1, v0, :cond_4

    invoke-direct {p0, v2, v2}, Lid/tvstabil/player/MainActivity;->playRelative(IZ)V

    return v2

    .line 1876
    :cond_4
    const/16 v0, 0x15

    if-eq p1, v0, :cond_7

    const/16 v1, 0x16

    if-ne p1, v1, :cond_5

    goto :goto_0

    .line 1885
    :cond_5
    const/16 v0, 0x17

    if-eq p1, v0, :cond_6

    const/16 v0, 0x42

    if-ne p1, v0, :cond_a

    .line 1886
    :cond_6
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->togglePlayPause()V

    .line 1887
    return v2

    .line 1878
    :cond_7
    :goto_0
    :try_start_0
    iget-object p2, p0, Lid/tvstabil/player/MainActivity;->player:Landroid/media/MediaPlayer;

    if-eqz p2, :cond_9

    .line 1879
    if-ne p1, v0, :cond_8

    const/16 p1, -0x2710

    goto :goto_1

    :cond_8
    const/16 p1, 0x2710

    .line 1880
    :goto_1
    iget-object p2, p0, Lid/tvstabil/player/MainActivity;->player:Landroid/media/MediaPlayer;

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->player:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v0

    add-int/2addr v0, p1

    const/4 p1, 0x0

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {p2, p1}, Landroid/media/MediaPlayer;->seekTo(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    .line 1882
    :catchall_0
    move-exception p1

    :cond_9
    :goto_2
    nop

    .line 1883
    return v2

    .line 1890
    :cond_a
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1

    .line 1872
    :cond_b
    :goto_3
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->showMenuDialog()V

    return v2
.end method

.method protected onPause()V
    .locals 1

    .line 2010
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 2011
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->webView:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    .line 2012
    :try_start_0
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->onPause()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 2014
    :cond_0
    :goto_0
    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 2018
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 2019
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->webView:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 2020
    :try_start_0
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->onResume()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 2022
    :cond_0
    :goto_0
    return-void
.end method

.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .locals 0

    .line 1712
    const/4 p2, 0x1

    iput-boolean p2, p0, Lid/tvstabil/player/MainActivity;->surfaceReady:Z

    .line 1713
    new-instance p2, Landroid/view/Surface;

    invoke-direct {p2, p1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iput-object p2, p0, Lid/tvstabil/player/MainActivity;->playerSurface:Landroid/view/Surface;

    .line 1714
    iget-object p1, p0, Lid/tvstabil/player/MainActivity;->player:Landroid/media/MediaPlayer;

    if-eqz p1, :cond_0

    .line 1715
    :try_start_0
    iget-object p1, p0, Lid/tvstabil/player/MainActivity;->player:Landroid/media/MediaPlayer;

    iget-object p2, p0, Lid/tvstabil/player/MainActivity;->playerSurface:Landroid/view/Surface;

    invoke-virtual {p1, p2}, Landroid/media/MediaPlayer;->setSurface(Landroid/view/Surface;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 1717
    :cond_0
    :goto_0
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->updateTextureTransform()V

    .line 1718
    iget-object p1, p0, Lid/tvstabil/player/MainActivity;->current:Lid/tvstabil/player/Channel;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lid/tvstabil/player/MainActivity;->current:Lid/tvstabil/player/Channel;

    iget-object p1, p1, Lid/tvstabil/player/Channel;->url:Ljava/lang/String;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lid/tvstabil/player/MainActivity;->current:Lid/tvstabil/player/Channel;

    iget-object p1, p1, Lid/tvstabil/player/Channel;->url:Ljava/lang/String;

    const-string p2, "webview:"

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1

    iget-boolean p1, p0, Lid/tvstabil/player/MainActivity;->isPlaying:Z

    if-nez p1, :cond_1

    iget-boolean p1, p0, Lid/tvstabil/player/MainActivity;->playbackFailed:Z

    if-nez p1, :cond_1

    .line 1719
    iget-object p1, p0, Lid/tvstabil/player/MainActivity;->current:Lid/tvstabil/player/Channel;

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2}, Lid/tvstabil/player/MainActivity;->playChannel(Lid/tvstabil/player/Channel;Z)V

    .line 1721
    :cond_1
    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .locals 2

    .line 1728
    const/4 p1, 0x0

    iput-boolean p1, p0, Lid/tvstabil/player/MainActivity;->surfaceReady:Z

    .line 1729
    iget-object p1, p0, Lid/tvstabil/player/MainActivity;->player:Landroid/media/MediaPlayer;

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 1730
    :try_start_0
    iget-object p1, p0, Lid/tvstabil/player/MainActivity;->player:Landroid/media/MediaPlayer;

    move-object v1, v0

    check-cast v1, Landroid/view/Surface;

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->setSurface(Landroid/view/Surface;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 1732
    :cond_0
    :goto_0
    iget-object p1, p0, Lid/tvstabil/player/MainActivity;->playerSurface:Landroid/view/Surface;

    if-eqz p1, :cond_1

    .line 1733
    :try_start_1
    iget-object p1, p0, Lid/tvstabil/player/MainActivity;->playerSurface:Landroid/view/Surface;

    invoke-virtual {p1}, Landroid/view/Surface;->release()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    .line 1734
    :goto_1
    iput-object v0, p0, Lid/tvstabil/player/MainActivity;->playerSurface:Landroid/view/Surface;

    .line 1736
    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .locals 0

    .line 1724
    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->updateTextureTransform()V

    .line 1725
    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .locals 0

    .line 1739
    return-void
.end method

.method public onUserInteraction()V
    .locals 4

    .line 1780
    invoke-super {p0}, Landroid/app/Activity;->onUserInteraction()V

    .line 1781
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lid/tvstabil/player/MainActivity;->lastActivityMs:J

    .line 1782
    iget-boolean v0, p0, Lid/tvstabil/player/MainActivity;->fullscreen:Z

    if-eqz v0, :cond_2

    invoke-direct {p0}, Lid/tvstabil/player/MainActivity;->isOverlayVisible()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->controlsBar:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->controlsBar:Landroid/widget/LinearLayout;

    .line 1783
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->hudPanel:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->hudPanel:Landroid/widget/LinearLayout;

    .line 1784
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_2

    .line 1785
    :cond_1
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lid/tvstabil/player/MainActivity;->hideUiRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1786
    iget-object v0, p0, Lid/tvstabil/player/MainActivity;->mainHandler:Landroid/os/Handler;

    iget-object v1, p0, Lid/tvstabil/player/MainActivity;->hideUiRunnable:Ljava/lang/Runnable;

    const-wide/16 v2, 0xfa0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1788
    :cond_2
    return-void
.end method
