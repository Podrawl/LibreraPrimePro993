.class Lorg/ebookdroid/core/codec/CodecPageHolder$IsInvalidOp;
.super Ljava/lang/Object;
.source "CodecPageHolder.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/ebookdroid/core/codec/CodecPageHolder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "IsInvalidOp"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/ebookdroid/core/codec/CodecPageHolder;


# direct methods
.method private constructor <init>(Lorg/ebookdroid/core/codec/CodecPageHolder;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 106
    iput-object p1, p0, Lorg/ebookdroid/core/codec/CodecPageHolder$IsInvalidOp;->this$0:Lorg/ebookdroid/core/codec/CodecPageHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/ebookdroid/core/codec/CodecPageHolder;Lorg/ebookdroid/core/codec/CodecPageHolder-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/ebookdroid/core/codec/CodecPageHolder$IsInvalidOp;-><init>(Lorg/ebookdroid/core/codec/CodecPageHolder;)V

    return-void
.end method


# virtual methods
.method public call()Ljava/lang/Boolean;
    .locals 1

    .line 110
    iget-object v0, p0, Lorg/ebookdroid/core/codec/CodecPageHolder$IsInvalidOp;->this$0:Lorg/ebookdroid/core/codec/CodecPageHolder;

    invoke-static {v0}, Lorg/ebookdroid/core/codec/CodecPageHolder;->-$$Nest$fgetref(Lorg/ebookdroid/core/codec/CodecPageHolder;)Ljava/lang/ref/SoftReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/SoftReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/ebookdroid/core/codec/CodecPage;

    if-eqz v0, :cond_1

    .line 111
    invoke-interface {v0}, Lorg/ebookdroid/core/codec/CodecPage;->isRecycled()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic call()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 106
    invoke-virtual {p0}, Lorg/ebookdroid/core/codec/CodecPageHolder$IsInvalidOp;->call()Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method
