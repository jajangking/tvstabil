.class Lid/tvstabil/player/MainActivity$30$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/tvstabil/player/MainActivity$30;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lid/tvstabil/player/MainActivity$30;

.field final synthetic val$bmp:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lid/tvstabil/player/MainActivity$30;Landroid/graphics/Bitmap;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1217
    iput-object p1, p0, Lid/tvstabil/player/MainActivity$30$1;->this$1:Lid/tvstabil/player/MainActivity$30;

    iput-object p2, p0, Lid/tvstabil/player/MainActivity$30$1;->val$bmp:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1219
    iget-object v0, p0, Lid/tvstabil/player/MainActivity$30$1;->this$1:Lid/tvstabil/player/MainActivity$30;

    iget-object v0, v0, Lid/tvstabil/player/MainActivity$30;->val$url:Ljava/lang/String;

    iget-object v1, p0, Lid/tvstabil/player/MainActivity$30$1;->this$1:Lid/tvstabil/player/MainActivity$30;

    iget-object v1, v1, Lid/tvstabil/player/MainActivity$30;->val$img:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lid/tvstabil/player/MainActivity$30$1;->this$1:Lid/tvstabil/player/MainActivity$30;

    iget-object v0, v0, Lid/tvstabil/player/MainActivity$30;->val$img:Landroid/widget/ImageView;

    iget-object v1, p0, Lid/tvstabil/player/MainActivity$30$1;->val$bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 1220
    :cond_0
    return-void
.end method
