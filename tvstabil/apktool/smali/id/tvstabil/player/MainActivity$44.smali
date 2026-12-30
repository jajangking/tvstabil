.class Lid/tvstabil/player/MainActivity$44;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/tvstabil/player/MainActivity;->showHelpDialog()V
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

    .line 1993
    iput-object p1, p0, Lid/tvstabil/player/MainActivity$44;->this$0:Lid/tvstabil/player/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 1

    .line 1994
    iget-object p1, p0, Lid/tvstabil/player/MainActivity$44;->this$0:Lid/tvstabil/player/MainActivity;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lid/tvstabil/player/MainActivity;->access$402(Lid/tvstabil/player/MainActivity;Z)Z

    return-void
.end method
