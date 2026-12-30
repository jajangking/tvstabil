.class Lid/tvstabil/player/LocalProxy$2$1;
.super Ljava/lang/Object;
.source "LocalProxy.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/tvstabil/player/LocalProxy$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lid/tvstabil/player/LocalProxy$2;

.field final synthetic val$s:Ljava/net/Socket;


# direct methods
.method constructor <init>(Lid/tvstabil/player/LocalProxy$2;Ljava/net/Socket;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 155
    iput-object p1, p0, Lid/tvstabil/player/LocalProxy$2$1;->this$1:Lid/tvstabil/player/LocalProxy$2;

    iput-object p2, p0, Lid/tvstabil/player/LocalProxy$2$1;->val$s:Ljava/net/Socket;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 156
    iget-object v0, p0, Lid/tvstabil/player/LocalProxy$2$1;->this$1:Lid/tvstabil/player/LocalProxy$2;

    iget-object v0, v0, Lid/tvstabil/player/LocalProxy$2;->this$0:Lid/tvstabil/player/LocalProxy;

    iget-object v1, p0, Lid/tvstabil/player/LocalProxy$2$1;->val$s:Ljava/net/Socket;

    invoke-static {v0, v1}, Lid/tvstabil/player/LocalProxy;->access$200(Lid/tvstabil/player/LocalProxy;Ljava/net/Socket;)V

    return-void
.end method
