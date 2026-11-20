.class public abstract Lorg/ebookdroid/core/codec/AbstractCodecDocument;
.super Ljava/lang/Object;
.source "AbstractCodecDocument.java"

# interfaces
.implements Lorg/ebookdroid/core/codec/CodecDocument;


# instance fields
.field public cacheFilename:Ljava/lang/String;

.field protected context:Lorg/ebookdroid/core/codec/CodecContext;

.field protected final documentHandle:J

.field pageCache:Lorg/ebookdroid/core/codec/CodecPage;

.field pageNuberCache:I


# direct methods
.method protected constructor <init>(Lorg/ebookdroid/core/codec/CodecContext;J)V
    .locals 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 31
    iput v0, p0, Lorg/ebookdroid/core/codec/AbstractCodecDocument;->pageNuberCache:I

    .line 22
    iput-object p1, p0, Lorg/ebookdroid/core/codec/AbstractCodecDocument;->context:Lorg/ebookdroid/core/codec/CodecContext;

    .line 23
    iput-wide p2, p0, Lorg/ebookdroid/core/codec/AbstractCodecDocument;->documentHandle:J

    return-void
.end method


# virtual methods
.method protected final finalize()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 48
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    return-void
.end method

.method protected freeDocument()V
    .locals 0

    return-void
.end method

.method public getBookAuthor()Ljava/lang/String;
    .locals 1

    .line 91
    const-string v0, ""

    return-object v0
.end method

.method public getBookTitle()Ljava/lang/String;
    .locals 1

    .line 95
    const-string v0, ""

    return-object v0
.end method

.method public getDocumentHandle()J
    .locals 2

    .line 27
    iget-wide v0, p0, Lorg/ebookdroid/core/codec/AbstractCodecDocument;->documentHandle:J

    return-wide v0
.end method

.method public getEmbeddedThumbnail()Landroid/graphics/Bitmap;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getFootNotes()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public getMetaKeys()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 99
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0
.end method

.method public getOutline()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/OutlineLink;",
            ">;"
        }
    .end annotation

    .line 52
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getPage(I)Lorg/ebookdroid/core/codec/CodecPage;
    .locals 2

    .line 34
    iget v0, p0, Lorg/ebookdroid/core/codec/AbstractCodecDocument;->pageNuberCache:I

    if-ne p1, v0, :cond_0

    .line 35
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "getPage-cache"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 36
    iget-object v0, p0, Lorg/ebookdroid/core/codec/AbstractCodecDocument;->pageCache:Lorg/ebookdroid/core/codec/CodecPage;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lorg/ebookdroid/core/codec/CodecPage;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 37
    iget-object p1, p0, Lorg/ebookdroid/core/codec/AbstractCodecDocument;->pageCache:Lorg/ebookdroid/core/codec/CodecPage;

    return-object p1

    .line 41
    :cond_0
    iput p1, p0, Lorg/ebookdroid/core/codec/AbstractCodecDocument;->pageNuberCache:I

    .line 42
    invoke-virtual {p0, p1}, Lorg/ebookdroid/core/codec/AbstractCodecDocument;->getPageInner(I)Lorg/ebookdroid/core/codec/CodecPage;

    move-result-object p1

    iput-object p1, p0, Lorg/ebookdroid/core/codec/AbstractCodecDocument;->pageCache:Lorg/ebookdroid/core/codec/CodecPage;

    return-object p1
.end method

.method public getPageInfo(I)Lorg/ebookdroid/core/codec/CodecPageInfo;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public getUnifiedPageInfo()Lorg/ebookdroid/core/codec/CodecPageInfo;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public final isRecycled()Z
    .locals 1

    .line 79
    iget-object v0, p0, Lorg/ebookdroid/core/codec/AbstractCodecDocument;->context:Lorg/ebookdroid/core/codec/CodecContext;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lorg/ebookdroid/core/codec/CodecContext;->isRecycled()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public final recycle()V
    .locals 3

    .line 69
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v0

    iget-wide v1, p0, Lorg/ebookdroid/core/codec/AbstractCodecDocument;->documentHandle:J

    iput-wide v1, v0, Lcom/foobnix/sys/TempHolder;->lastRecycledDocument:J

    .line 70
    invoke-virtual {p0}, Lorg/ebookdroid/core/codec/AbstractCodecDocument;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 71
    iget-object v0, p0, Lorg/ebookdroid/core/codec/AbstractCodecDocument;->context:Lorg/ebookdroid/core/codec/CodecContext;

    invoke-interface {v0}, Lorg/ebookdroid/core/codec/CodecContext;->recycle()V

    const/4 v0, 0x0

    .line 72
    iput-object v0, p0, Lorg/ebookdroid/core/codec/AbstractCodecDocument;->context:Lorg/ebookdroid/core/codec/CodecContext;

    .line 73
    invoke-virtual {p0}, Lorg/ebookdroid/core/codec/AbstractCodecDocument;->freeDocument()V

    :cond_0
    return-void
.end method
