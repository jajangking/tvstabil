.class Lid/tvstabil/player/MainActivity$10$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/tvstabil/player/MainActivity$10;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lid/tvstabil/player/MainActivity$10;


# direct methods
.method constructor <init>(Lid/tvstabil/player/MainActivity$10;)V
    .locals 0

    .line 551
    iput-object p1, p0, Lid/tvstabil/player/MainActivity$10$1;->this$1:Lid/tvstabil/player/MainActivity$10;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 552
    iget-object v0, p0, Lid/tvstabil/player/MainActivity$10$1;->this$1:Lid/tvstabil/player/MainActivity$10;

    iget-object v0, v0, Lid/tvstabil/player/MainActivity$10;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v0}, Lid/tvstabil/player/MainActivity;->access$2300(Lid/tvstabil/player/MainActivity;)V

    return-void
.end method
