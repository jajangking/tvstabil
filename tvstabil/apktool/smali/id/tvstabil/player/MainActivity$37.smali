.class Lid/tvstabil/player/MainActivity$37;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnErrorListener;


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

    .line 1512
    iput-object p1, p0, Lid/tvstabil/player/MainActivity$37;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Landroid/media/MediaPlayer;II)Z
    .locals 0

    .line 1514
    iget-object p1, p0, Lid/tvstabil/player/MainActivity$37;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {p1}, Lid/tvstabil/player/MainActivity;->access$600(Lid/tvstabil/player/MainActivity;)Landroid/widget/ProgressBar;

    move-result-object p1

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 1515
    iget-object p1, p0, Lid/tvstabil/player/MainActivity$37;->this$0:Lid/tvstabil/player/MainActivity;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lid/tvstabil/player/MainActivity;->access$102(Lid/tvstabil/player/MainActivity;Z)Z

    .line 1516
    iget-object p1, p0, Lid/tvstabil/player/MainActivity$37;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {p1}, Lid/tvstabil/player/MainActivity;->access$5800(Lid/tvstabil/player/MainActivity;)V

    .line 1517
    iget-object p1, p0, Lid/tvstabil/player/MainActivity$37;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {p1}, Lid/tvstabil/player/MainActivity;->access$1500(Lid/tvstabil/player/MainActivity;)V

    .line 1518
    const/4 p1, 0x1

    return p1
.end method
