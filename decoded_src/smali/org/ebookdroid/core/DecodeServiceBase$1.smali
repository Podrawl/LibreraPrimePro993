.class Lorg/ebookdroid/core/DecodeServiceBase$1;
.super Ljava/util/LinkedHashMap;
.source "DecodeServiceBase.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/ebookdroid/core/DecodeServiceBase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/LinkedHashMap<",
        "Ljava/lang/Integer;",
        "Lorg/ebookdroid/core/codec/CodecPageHolder;",
        ">;"
    }
.end annotation


# static fields
.field private static final serialVersionUID:J = -0x7ac0322839a94022L


# instance fields
.field final synthetic this$0:Lorg/ebookdroid/core/DecodeServiceBase;


# direct methods
.method constructor <init>(Lorg/ebookdroid/core/DecodeServiceBase;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 63
    iput-object p1, p0, Lorg/ebookdroid/core/DecodeServiceBase$1;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    invoke-direct {p0}, Ljava/util/LinkedHashMap;-><init>()V

    return-void
.end method


# virtual methods
.method protected removeEldestEntry(Ljava/util/Map$Entry;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/Integer;",
            "Lorg/ebookdroid/core/codec/CodecPageHolder;",
            ">;)Z"
        }
    .end annotation

    .line 69
    invoke-virtual {p0}, Lorg/ebookdroid/core/DecodeServiceBase$1;->size()I

    move-result v0

    iget-object v1, p0, Lorg/ebookdroid/core/DecodeServiceBase$1;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    invoke-virtual {v1}, Lorg/ebookdroid/core/DecodeServiceBase;->getCacheSize()I

    move-result v1

    const/4 v2, 0x0

    if-le v0, v1, :cond_2

    if-eqz p1, :cond_0

    .line 70
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/ebookdroid/core/codec/CodecPageHolder;

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_2

    const-wide/16 v0, -0x1

    .line 72
    invoke-virtual {p1, v0, v1}, Lorg/ebookdroid/core/codec/CodecPageHolder;->isInvalid(J)Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 p1, 0x1

    return p1

    .line 75
    :cond_1
    invoke-virtual {p1, v0, v1, v2}, Lorg/ebookdroid/core/codec/CodecPageHolder;->recycle(JZ)Z

    move-result p1

    return p1

    :cond_2
    return v2
.end method
