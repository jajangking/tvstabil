.class Lid/tvstabil/player/MainActivity$34$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lid/tvstabil/player/MainActivity$34;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lid/tvstabil/player/Channel;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lid/tvstabil/player/MainActivity$34;

.field final synthetic val$order:Ljava/util/List;


# direct methods
.method constructor <init>(Lid/tvstabil/player/MainActivity$34;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1371
    iput-object p1, p0, Lid/tvstabil/player/MainActivity$34$1;->this$1:Lid/tvstabil/player/MainActivity$34;

    iput-object p2, p0, Lid/tvstabil/player/MainActivity$34$1;->val$order:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lid/tvstabil/player/Channel;Lid/tvstabil/player/Channel;)I
    .locals 1

    .line 1373
    iget-object v0, p0, Lid/tvstabil/player/MainActivity$34$1;->val$order:Ljava/util/List;

    iget-object p1, p1, Lid/tvstabil/player/Channel;->id:Ljava/lang/String;

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    .line 1374
    iget-object v0, p0, Lid/tvstabil/player/MainActivity$34$1;->val$order:Ljava/util/List;

    iget-object p2, p2, Lid/tvstabil/player/Channel;->id:Ljava/lang/String;

    invoke-interface {v0, p2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p2

    .line 1375
    const/16 v0, 0x3e7

    if-gez p1, :cond_0

    move p1, v0

    .line 1376
    :cond_0
    if-gez p2, :cond_1

    move p2, v0

    .line 1377
    :cond_1
    sub-int/2addr p1, p2

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 1371
    check-cast p1, Lid/tvstabil/player/Channel;

    check-cast p2, Lid/tvstabil/player/Channel;

    invoke-virtual {p0, p1, p2}, Lid/tvstabil/player/MainActivity$34$1;->compare(Lid/tvstabil/player/Channel;Lid/tvstabil/player/Channel;)I

    move-result p1

    return p1
.end method
