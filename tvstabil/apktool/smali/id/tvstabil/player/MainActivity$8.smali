.class Lid/tvstabil/player/MainActivity$8;
.super Landroid/net/ConnectivityManager$NetworkCallback;
.source "MainActivity.java"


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

    .line 328
    iput-object p1, p0, Lid/tvstabil/player/MainActivity$8;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onAvailable(Landroid/net/Network;)V
    .locals 1

    .line 330
    iget-object p1, p0, Lid/tvstabil/player/MainActivity$8;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {p1}, Lid/tvstabil/player/MainActivity;->access$500(Lid/tvstabil/player/MainActivity;)Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Lid/tvstabil/player/MainActivity$8$1;

    invoke-direct {v0, p0}, Lid/tvstabil/player/MainActivity$8$1;-><init>(Lid/tvstabil/player/MainActivity$8;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 340
    return-void
.end method

.method public onCapabilitiesChanged(Landroid/net/Network;Landroid/net/NetworkCapabilities;)V
    .locals 0

    .line 347
    iget-object p1, p0, Lid/tvstabil/player/MainActivity$8;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {p1}, Lid/tvstabil/player/MainActivity;->access$500(Lid/tvstabil/player/MainActivity;)Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lid/tvstabil/player/MainActivity$8$3;

    invoke-direct {p2, p0}, Lid/tvstabil/player/MainActivity$8$3;-><init>(Lid/tvstabil/player/MainActivity$8;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 350
    return-void
.end method

.method public onLost(Landroid/net/Network;)V
    .locals 1

    .line 342
    iget-object p1, p0, Lid/tvstabil/player/MainActivity$8;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {p1}, Lid/tvstabil/player/MainActivity;->access$500(Lid/tvstabil/player/MainActivity;)Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Lid/tvstabil/player/MainActivity$8$2;

    invoke-direct {v0, p0}, Lid/tvstabil/player/MainActivity$8$2;-><init>(Lid/tvstabil/player/MainActivity$8;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 345
    return-void
.end method
