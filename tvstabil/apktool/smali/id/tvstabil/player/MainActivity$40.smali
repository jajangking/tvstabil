.class Lid/tvstabil/player/MainActivity$40;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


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

    .line 1534
    iput-object p1, p0, Lid/tvstabil/player/MainActivity$40;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 1

    .line 1536
    iget-object p1, p0, Lid/tvstabil/player/MainActivity$40;->this$0:Lid/tvstabil/player/MainActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lid/tvstabil/player/MainActivity;->access$102(Lid/tvstabil/player/MainActivity;Z)Z

    .line 1537
    iget-object p1, p0, Lid/tvstabil/player/MainActivity$40;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {p1}, Lid/tvstabil/player/MainActivity;->access$1500(Lid/tvstabil/player/MainActivity;)V

    .line 1538
    return-void
.end method
