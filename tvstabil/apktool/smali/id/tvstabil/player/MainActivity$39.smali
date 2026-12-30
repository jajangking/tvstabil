.class Lid/tvstabil/player/MainActivity$39;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnVideoSizeChangedListener;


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

    .line 1528
    iput-object p1, p0, Lid/tvstabil/player/MainActivity$39;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onVideoSizeChanged(Landroid/media/MediaPlayer;II)V
    .locals 0

    .line 1530
    iget-object p1, p0, Lid/tvstabil/player/MainActivity$39;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {p1, p2}, Lid/tvstabil/player/MainActivity;->access$3602(Lid/tvstabil/player/MainActivity;I)I

    iget-object p1, p0, Lid/tvstabil/player/MainActivity$39;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {p1, p3}, Lid/tvstabil/player/MainActivity;->access$3702(Lid/tvstabil/player/MainActivity;I)I

    .line 1531
    iget-object p1, p0, Lid/tvstabil/player/MainActivity$39;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {p1}, Lid/tvstabil/player/MainActivity;->access$3800(Lid/tvstabil/player/MainActivity;)V

    .line 1532
    return-void
.end method
