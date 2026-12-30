.class Lid/tvstabil/player/MainActivity$10$2;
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

.field final synthetic val$apkFile:Ljava/io/File;


# direct methods
.method constructor <init>(Lid/tvstabil/player/MainActivity$10;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 558
    iput-object p1, p0, Lid/tvstabil/player/MainActivity$10$2;->this$1:Lid/tvstabil/player/MainActivity$10;

    iput-object p2, p0, Lid/tvstabil/player/MainActivity$10$2;->val$apkFile:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 559
    iget-object v0, p0, Lid/tvstabil/player/MainActivity$10$2;->this$1:Lid/tvstabil/player/MainActivity$10;

    iget-object v0, v0, Lid/tvstabil/player/MainActivity$10;->this$0:Lid/tvstabil/player/MainActivity;

    iget-object v1, p0, Lid/tvstabil/player/MainActivity$10$2;->val$apkFile:Ljava/io/File;

    invoke-static {v0, v1}, Lid/tvstabil/player/MainActivity;->access$2500(Lid/tvstabil/player/MainActivity;Ljava/io/File;)V

    return-void
.end method
