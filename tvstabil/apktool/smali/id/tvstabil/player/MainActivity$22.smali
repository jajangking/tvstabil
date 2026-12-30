.class Lid/tvstabil/player/MainActivity$22;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/tvstabil/player/MainActivity;->buildUi()V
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

    .line 1020
    iput-object p1, p0, Lid/tvstabil/player/MainActivity$22;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 1021
    iget-object p1, p0, Lid/tvstabil/player/MainActivity$22;->this$0:Lid/tvstabil/player/MainActivity;

    iget-object v0, p0, Lid/tvstabil/player/MainActivity$22;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {v0}, Lid/tvstabil/player/MainActivity;->access$300(Lid/tvstabil/player/MainActivity;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {p1, v0}, Lid/tvstabil/player/MainActivity;->access$3400(Lid/tvstabil/player/MainActivity;Z)V

    return-void
.end method
