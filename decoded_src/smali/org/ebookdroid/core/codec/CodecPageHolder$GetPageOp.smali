.class Lorg/ebookdroid/core/codec/CodecPageHolder$GetPageOp;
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
    name = "GetPageOp"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Lorg/ebookdroid/core/codec/CodecPage;",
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

    .line 91
    iput-object p1, p0, Lorg/ebookdroid/core/codec/CodecPageHolder$GetPageOp;->this$0:Lorg/ebookdroid/core/codec/CodecPageHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/ebookdroid/core/codec/CodecPageHolder;Lorg/ebookdroid/core/codec/CodecPageHolder-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/ebookdroid/core/codec/CodecPageHolder$GetPageOp;-><init>(Lorg/ebookdroid/core/codec/CodecPageHolder;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic call()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 91
    invoke-virtual {p0}, Lorg/ebookdroid/core/codec/CodecPageHolder$GetPageOp;->call()Lorg/ebookdroid/core/codec/CodecPage;

    move-result-object v0

    return-object v0
.end method

.method public call()Lorg/ebookdroid/core/codec/CodecPage;
    .locals 3

    .line 95
    iget-object v0, p0, Lorg/ebookdroid/core/codec/CodecPageHolder$GetPageOp;->this$0:Lorg/ebookdroid/core/codec/CodecPageHolder;

    invoke-static {v0}, Lorg/ebookdroid/core/codec/CodecPageHolder;->-$$Nest$fgetref(Lorg/ebookdroid/core/codec/CodecPageHolder;)Ljava/lang/ref/SoftReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/SoftReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/ebookdroid/core/codec/CodecPage;

    if-eqz v0, :cond_0

    .line 96
    invoke-interface {v0}, Lorg/ebookdroid/core/codec/CodecPage;->isRecycled()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 98
    :cond_0
    iget-object v0, p0, Lorg/ebookdroid/core/codec/CodecPageHolder$GetPageOp;->this$0:Lorg/ebookdroid/core/codec/CodecPageHolder;

    invoke-static {v0}, Lorg/ebookdroid/core/codec/CodecPageHolder;->-$$Nest$fgetdocument(Lorg/ebookdroid/core/codec/CodecPageHolder;)Lorg/ebookdroid/core/codec/CodecDocument;

    move-result-object v0

    iget-object v1, p0, Lorg/ebookdroid/core/codec/CodecPageHolder$GetPageOp;->this$0:Lorg/ebookdroid/core/codec/CodecPageHolder;

    invoke-static {v1}, Lorg/ebookdroid/core/codec/CodecPageHolder;->-$$Nest$fgetpageIndex(Lorg/ebookdroid/core/codec/CodecPageHolder;)I

    move-result v1

    invoke-interface {v0, v1}, Lorg/ebookdroid/core/codec/CodecDocument;->getPage(I)Lorg/ebookdroid/core/codec/CodecPage;

    move-result-object v0

    .line 99
    iget-object v1, p0, Lorg/ebookdroid/core/codec/CodecPageHolder$GetPageOp;->this$0:Lorg/ebookdroid/core/codec/CodecPageHolder;

    new-instance v2, Ljava/lang/ref/SoftReference;

    invoke-direct {v2, v0}, Ljava/lang/ref/SoftReference;-><init>(Ljava/lang/Object;)V

    invoke-static {v1, v2}, Lorg/ebookdroid/core/codec/CodecPageHolder;->-$$Nest$fputref(Lorg/ebookdroid/core/codec/CodecPageHolder;Ljava/lang/ref/SoftReference;)V

    .line 101
    :cond_1
    iget-object v1, p0, Lorg/ebookdroid/core/codec/CodecPageHolder$GetPageOp;->this$0:Lorg/ebookdroid/core/codec/CodecPageHolder;

    invoke-virtual {v1}, Lorg/ebookdroid/core/codec/CodecPageHolder;->lock()Z

    return-object v0
.end method
