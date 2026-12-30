.class Lid/tvstabil/player/LocalProxy$2;
.super Ljava/lang/Object;
.source "LocalProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/tvstabil/player/LocalProxy;->start()Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/tvstabil/player/LocalProxy;


# direct methods
.method constructor <init>(Lid/tvstabil/player/LocalProxy;)V
    .locals 0

    .line 150
    iput-object p1, p0, Lid/tvstabil/player/LocalProxy$2;->this$0:Lid/tvstabil/player/LocalProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 152
    nop

    :goto_0
    iget-object v0, p0, Lid/tvstabil/player/LocalProxy$2;->this$0:Lid/tvstabil/player/LocalProxy;

    invoke-static {v0}, Lid/tvstabil/player/LocalProxy;->access$000(Lid/tvstabil/player/LocalProxy;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 154
    :try_start_0
    iget-object v0, p0, Lid/tvstabil/player/LocalProxy$2;->this$0:Lid/tvstabil/player/LocalProxy;

    invoke-static {v0}, Lid/tvstabil/player/LocalProxy;->access$100(Lid/tvstabil/player/LocalProxy;)Ljava/net/ServerSocket;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/ServerSocket;->accept()Ljava/net/Socket;

    move-result-object v0

    .line 155
    iget-object v1, p0, Lid/tvstabil/player/LocalProxy$2;->this$0:Lid/tvstabil/player/LocalProxy;

    invoke-static {v1}, Lid/tvstabil/player/LocalProxy;->access$300(Lid/tvstabil/player/LocalProxy;)Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    new-instance v2, Lid/tvstabil/player/LocalProxy$2$1;

    invoke-direct {v2, p0, v0}, Lid/tvstabil/player/LocalProxy$2$1;-><init>(Lid/tvstabil/player/LocalProxy$2;Ljava/net/Socket;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 161
    goto :goto_0

    .line 158
    :catchall_0
    move-exception v0

    .line 159
    iget-object v0, p0, Lid/tvstabil/player/LocalProxy$2;->this$0:Lid/tvstabil/player/LocalProxy;

    invoke-static {v0}, Lid/tvstabil/player/LocalProxy;->access$000(Lid/tvstabil/player/LocalProxy;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 160
    :cond_0
    nop

    .line 163
    :cond_1
    return-void
.end method
