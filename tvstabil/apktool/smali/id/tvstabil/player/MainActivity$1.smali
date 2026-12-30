.class Lid/tvstabil/player/MainActivity$1;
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

    .line 171
    iput-object p1, p0, Lid/tvstabil/player/MainActivity$1;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 173
    iget-object v0, p0, Lid/tvstabil/player/MainActivity$1;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v0}, Lid/tvstabil/player/MainActivity;->access$000(Lid/tvstabil/player/MainActivity;)Lid/tvstabil/player/Channel;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lid/tvstabil/player/MainActivity$1;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v0}, Lid/tvstabil/player/MainActivity;->access$100(Lid/tvstabil/player/MainActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lid/tvstabil/player/MainActivity$1;->this$0:Lid/tvstabil/player/MainActivity;

    iget-object v1, p0, Lid/tvstabil/player/MainActivity$1;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v1}, Lid/tvstabil/player/MainActivity;->access$000(Lid/tvstabil/player/MainActivity;)Lid/tvstabil/player/Channel;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lid/tvstabil/player/MainActivity;->access$200(Lid/tvstabil/player/MainActivity;Lid/tvstabil/player/Channel;Z)V

    .line 174
    :cond_0
    return-void
.end method
