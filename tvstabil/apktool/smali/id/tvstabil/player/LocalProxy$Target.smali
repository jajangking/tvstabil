.class Lid/tvstabil/player/LocalProxy$Target;
.super Ljava/lang/Object;
.source "LocalProxy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lid/tvstabil/player/LocalProxy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Target"
.end annotation


# instance fields
.field referrer:Ljava/lang/String;

.field ua:Ljava/lang/String;

.field url:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 189
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lid/tvstabil/player/LocalProxy$1;)V
    .locals 0

    .line 189
    invoke-direct {p0}, Lid/tvstabil/player/LocalProxy$Target;-><init>()V

    return-void
.end method
