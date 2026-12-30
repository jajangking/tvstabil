.class Lid/tvstabil/player/MainActivity$45;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/tvstabil/player/MainActivity;->setStatus(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lid/tvstabil/player/MainActivity;

.field final synthetic val$s:Ljava/lang/String;


# direct methods
.method constructor <init>(Lid/tvstabil/player/MainActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1999
    iput-object p1, p0, Lid/tvstabil/player/MainActivity$45;->this$0:Lid/tvstabil/player/MainActivity;

    iput-object p2, p0, Lid/tvstabil/player/MainActivity$45;->val$s:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 2000
    iget-object v0, p0, Lid/tvstabil/player/MainActivity$45;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v0}, Lid/tvstabil/player/MainActivity;->access$6600(Lid/tvstabil/player/MainActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lid/tvstabil/player/MainActivity$45;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v0}, Lid/tvstabil/player/MainActivity;->access$6600(Lid/tvstabil/player/MainActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lid/tvstabil/player/MainActivity$45;->val$s:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method
