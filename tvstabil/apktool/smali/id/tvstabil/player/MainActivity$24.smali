.class Lid/tvstabil/player/MainActivity$24;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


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

    .line 1061
    iput-object p1, p0, Lid/tvstabil/player/MainActivity$24;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 1063
    iget-object p1, p0, Lid/tvstabil/player/MainActivity$24;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {p1}, Lid/tvstabil/player/MainActivity;->access$3600(Lid/tvstabil/player/MainActivity;)I

    move-result p1

    if-lez p1, :cond_0

    iget-object p1, p0, Lid/tvstabil/player/MainActivity$24;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {p1}, Lid/tvstabil/player/MainActivity;->access$3700(Lid/tvstabil/player/MainActivity;)I

    move-result p1

    if-lez p1, :cond_0

    iget-object p1, p0, Lid/tvstabil/player/MainActivity$24;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-static {p1}, Lid/tvstabil/player/MainActivity;->access$3800(Lid/tvstabil/player/MainActivity;)V

    .line 1064
    :cond_0
    return-void
.end method
