.class Lid/tvstabil/player/MainActivity$36;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnPreparedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/tvstabil/player/MainActivity;->ensurePlayer()V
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

    .line 1496
    iput-object p1, p0, Lid/tvstabil/player/MainActivity$36;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPrepared(Landroid/media/MediaPlayer;)V
    .locals 4

    .line 1498
    iget-object v0, p0, Lid/tvstabil/player/MainActivity$36;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v0}, Lid/tvstabil/player/MainActivity;->access$500(Lid/tvstabil/player/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lid/tvstabil/player/MainActivity$36;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v1}, Lid/tvstabil/player/MainActivity;->access$5400(Lid/tvstabil/player/MainActivity;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1499
    iget-object v0, p0, Lid/tvstabil/player/MainActivity$36;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v0}, Lid/tvstabil/player/MainActivity;->access$600(Lid/tvstabil/player/MainActivity;)Landroid/widget/ProgressBar;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 1500
    iget-object v0, p0, Lid/tvstabil/player/MainActivity$36;->this$0:Lid/tvstabil/player/MainActivity;

    const/4 v2, 0x1

    invoke-static {v0, v2}, Lid/tvstabil/player/MainActivity;->access$102(Lid/tvstabil/player/MainActivity;Z)Z

    .line 1501
    iget-object v0, p0, Lid/tvstabil/player/MainActivity$36;->this$0:Lid/tvstabil/player/MainActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "PREPARED "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lid/tvstabil/player/MainActivity$36;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v3}, Lid/tvstabil/player/MainActivity;->access$000(Lid/tvstabil/player/MainActivity;)Lid/tvstabil/player/Channel;

    move-result-object v3

    if-eqz v3, :cond_0

    iget-object v3, p0, Lid/tvstabil/player/MainActivity$36;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v3}, Lid/tvstabil/player/MainActivity;->access$000(Lid/tvstabil/player/MainActivity;)Lid/tvstabil/player/Channel;

    move-result-object v3

    iget-object v3, v3, Lid/tvstabil/player/Channel;->name:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string v3, "none"

    :goto_0
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lid/tvstabil/player/MainActivity;->access$5500(Lid/tvstabil/player/MainActivity;Ljava/lang/String;)V

    .line 1502
    iget-object v0, p0, Lid/tvstabil/player/MainActivity$36;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v0}, Lid/tvstabil/player/MainActivity;->access$2800(Lid/tvstabil/player/MainActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lid/tvstabil/player/MainActivity$36;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v0}, Lid/tvstabil/player/MainActivity;->access$2800(Lid/tvstabil/player/MainActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1503
    :cond_1
    iget-object v0, p0, Lid/tvstabil/player/MainActivity$36;->this$0:Lid/tvstabil/player/MainActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lid/tvstabil/player/MainActivity;->access$1802(Lid/tvstabil/player/MainActivity;Z)Z

    .line 1504
    iget-object v0, p0, Lid/tvstabil/player/MainActivity$36;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v0, v1}, Lid/tvstabil/player/MainActivity;->access$5602(Lid/tvstabil/player/MainActivity;I)I

    .line 1505
    iget-object v0, p0, Lid/tvstabil/player/MainActivity$36;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v0}, Lid/tvstabil/player/MainActivity;->access$5700(Lid/tvstabil/player/MainActivity;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lid/tvstabil/player/MainActivity$36;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v0}, Lid/tvstabil/player/MainActivity;->access$5700(Lid/tvstabil/player/MainActivity;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lid/tvstabil/player/MainActivity$36;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v0}, Lid/tvstabil/player/MainActivity;->access$5700(Lid/tvstabil/player/MainActivity;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->acquire()V

    .line 1506
    :cond_2
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V

    .line 1507
    iget-object p1, p0, Lid/tvstabil/player/MainActivity$36;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {p1}, Lid/tvstabil/player/MainActivity;->access$5800(Lid/tvstabil/player/MainActivity;)V

    .line 1508
    iget-object p1, p0, Lid/tvstabil/player/MainActivity$36;->this$0:Lid/tvstabil/player/MainActivity;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Memutar \u2022 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lid/tvstabil/player/MainActivity$36;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v1}, Lid/tvstabil/player/MainActivity;->access$4100(Lid/tvstabil/player/MainActivity;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " channel tersedia"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lid/tvstabil/player/MainActivity;->access$1300(Lid/tvstabil/player/MainActivity;Ljava/lang/String;)V

    .line 1509
    iget-object p1, p0, Lid/tvstabil/player/MainActivity$36;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {p1}, Lid/tvstabil/player/MainActivity;->access$5900(Lid/tvstabil/player/MainActivity;)Landroid/widget/ArrayAdapter;

    move-result-object p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lid/tvstabil/player/MainActivity$36;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {p1}, Lid/tvstabil/player/MainActivity;->access$5900(Lid/tvstabil/player/MainActivity;)Landroid/widget/ArrayAdapter;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V

    .line 1510
    :cond_3
    return-void
.end method
