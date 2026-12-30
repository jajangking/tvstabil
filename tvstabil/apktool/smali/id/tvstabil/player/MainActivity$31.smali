.class Lid/tvstabil/player/MainActivity$31;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/tvstabil/player/MainActivity;->injectFix(Landroid/webkit/WebView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/tvstabil/player/MainActivity;

.field final synthetic val$v:Landroid/webkit/WebView;


# direct methods
.method constructor <init>(Lid/tvstabil/player/MainActivity;Landroid/webkit/WebView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1233
    iput-object p1, p0, Lid/tvstabil/player/MainActivity$31;->this$0:Lid/tvstabil/player/MainActivity;

    iput-object p2, p0, Lid/tvstabil/player/MainActivity$31;->val$v:Landroid/webkit/WebView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1234
    :try_start_0
    iget-object v0, p0, Lid/tvstabil/player/MainActivity$31;->val$v:Landroid/webkit/WebView;

    const-string v1, "(function(){var st=document.createElement(\'style\');st.innerHTML=\'html,body{margin:0!important;padding:0!important;background:#000!important;width:100%!important;height:100%!important}video{width:100vw!important;height:100vh!important;object-fit:contain!important}\';(document.head||document.documentElement).appendChild(st);var vs=document.querySelectorAll(\'video\');for(var i=0;i<vs.length;i++){var e=vs[i];e.muted=false;e.volume=1;e.style.width=\'100%\';e.style.height=\'100%\';e.style.objectFit=\'contain\';if(e.paused){try{e.play();}catch(x){}}}var b=document.querySelector(\'.jw-volume-complete,.vjs-mute-control,[aria-label*=\"mute\" i],[aria-label*=\"volume\" i]\');if(b){try{b.click();}catch(x){}}})()"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :goto_0
    return-void
.end method
