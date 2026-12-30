.class Lid/tvstabil/player/MainActivity$6;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lid/tvstabil/player/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/tvstabil/player/MainActivity;


# direct methods
.method constructor <init>(Lid/tvstabil/player/MainActivity;)V
    .locals 0

    .line 268
    iput-object p1, p0, Lid/tvstabil/player/MainActivity$6;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 270
    iget-object v0, p0, Lid/tvstabil/player/MainActivity$6;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v0}, Lid/tvstabil/player/MainActivity;->access$000(Lid/tvstabil/player/MainActivity;)Lid/tvstabil/player/Channel;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lid/tvstabil/player/MainActivity$6;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v0}, Lid/tvstabil/player/MainActivity;->access$100(Lid/tvstabil/player/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lid/tvstabil/player/MainActivity$6;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v0}, Lid/tvstabil/player/MainActivity;->access$1200(Lid/tvstabil/player/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 271
    iget-object v0, p0, Lid/tvstabil/player/MainActivity$6;->this$0:Lid/tvstabil/player/MainActivity;

    const-string v1, "Memuat terlalu lama \u2014 mencoba lagi\u2026"

    invoke-static {v0, v1}, Lid/tvstabil/player/MainActivity;->access$1300(Lid/tvstabil/player/MainActivity;Ljava/lang/String;)V

    .line 272
    :try_start_0
    iget-object v0, p0, Lid/tvstabil/player/MainActivity$6;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v0}, Lid/tvstabil/player/MainActivity;->access$1400(Lid/tvstabil/player/MainActivity;)Landroid/media/MediaPlayer;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lid/tvstabil/player/MainActivity$6;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v0}, Lid/tvstabil/player/MainActivity;->access$1400(Lid/tvstabil/player/MainActivity;)Landroid/media/MediaPlayer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 273
    :cond_0
    :goto_0
    iget-object v0, p0, Lid/tvstabil/player/MainActivity$6;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v0}, Lid/tvstabil/player/MainActivity;->access$1500(Lid/tvstabil/player/MainActivity;)V

    .line 275
    :cond_1
    return-void
.end method
