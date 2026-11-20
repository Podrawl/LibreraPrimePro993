.class public Lorg/ebookdroid/droids/mupdf/codec/MuPdfLinks;
.super Ljava/lang/Object;
.source "MuPdfLinks.java"


# static fields
.field private static final temp:[F


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x4

    .line 23
    new-array v0, v0, [F

    sput-object v0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfLinks;->temp:[F

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static native dropLink(JJ)V
.end method

.method private static native fillPageLinkSourceRect(J[F)Z
.end method

.method private static native fillPageLinkTargetPoint(J[F)I
.end method

.method private static native getFirstPageLink(JJ)J
.end method

.method public static native getLinkPage(JLjava/lang/String;)I
.end method

.method public static getLinkPageWrapper(JLjava/lang/String;)I
    .locals 2

    .line 86
    invoke-static {p2}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, -0x1

    return p0

    .line 89
    :cond_0
    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 91
    :try_start_0
    const-string v0, "getLinkPage"

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 92
    invoke-static {p0, p1, p2}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfLinks;->getLinkPage(JLjava/lang/String;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 94
    sget-object p1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return p0

    :catchall_0
    move-exception p0

    sget-object p1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 95
    throw p0
.end method

.method private static native getNextPageLink(J)J
.end method

.method private static native getPageLinkTargetPage(JJ)I
.end method

.method private static native getPageLinkType(JJ)I
.end method

.method private static native getPageLinkUrl(J)Ljava/lang/String;
.end method

.method static getPageLinks(JJLandroid/graphics/RectF;)Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJ",
            "Landroid/graphics/RectF;",
            ")",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/PageLink;",
            ">;"
        }
    .end annotation

    .line 26
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 28
    invoke-static {p0, p1, p2, p3}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfLinks;->getFirstPageLink(JJ)J

    move-result-wide p2

    :goto_0
    const-wide/16 v1, 0x0

    cmp-long v1, p2, v1

    if-eqz v1, :cond_4

    .line 30
    new-instance v1, Lorg/ebookdroid/core/codec/PageLink;

    invoke-direct {v1}, Lorg/ebookdroid/core/codec/PageLink;-><init>()V

    .line 31
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "LINK GET"

    invoke-static {v3, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 32
    invoke-static {p0, p1, p2, p3}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfLinks;->getPageLinkType(JJ)I

    move-result v2

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-ne v2, v6, :cond_1

    .line 34
    invoke-static {p2, p3}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfLinks;->getPageLinkUrl(J)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lorg/ebookdroid/core/codec/PageLink;->url:Ljava/lang/String;

    .line 35
    sget-object v2, Lorg/ebookdroid/droids/mupdf/codec/MuPdfLinks;->temp:[F

    invoke-static {p2, p3, v2}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfLinks;->fillPageLinkSourceRect(J[F)Z

    move-result v7

    if-eqz v7, :cond_0

    .line 36
    new-instance v7, Landroid/graphics/RectF;

    invoke-direct {v7}, Landroid/graphics/RectF;-><init>()V

    iput-object v7, v1, Lorg/ebookdroid/core/codec/PageLink;->sourceRect:Landroid/graphics/RectF;

    .line 37
    iget-object v7, v1, Lorg/ebookdroid/core/codec/PageLink;->sourceRect:Landroid/graphics/RectF;

    aget v5, v2, v5

    iget v8, p4, Landroid/graphics/RectF;->left:F

    sub-float/2addr v5, v8

    invoke-virtual {p4}, Landroid/graphics/RectF;->width()F

    move-result v8

    div-float/2addr v5, v8

    iput v5, v7, Landroid/graphics/RectF;->left:F

    .line 38
    iget-object v5, v1, Lorg/ebookdroid/core/codec/PageLink;->sourceRect:Landroid/graphics/RectF;

    aget v6, v2, v6

    iget v7, p4, Landroid/graphics/RectF;->top:F

    sub-float/2addr v6, v7

    invoke-virtual {p4}, Landroid/graphics/RectF;->height()F

    move-result v7

    div-float/2addr v6, v7

    iput v6, v5, Landroid/graphics/RectF;->top:F

    .line 39
    iget-object v5, v1, Lorg/ebookdroid/core/codec/PageLink;->sourceRect:Landroid/graphics/RectF;

    aget v4, v2, v4

    iget v6, p4, Landroid/graphics/RectF;->left:F

    sub-float/2addr v4, v6

    invoke-virtual {p4}, Landroid/graphics/RectF;->width()F

    move-result v6

    div-float/2addr v4, v6

    iput v4, v5, Landroid/graphics/RectF;->right:F

    .line 40
    iget-object v4, v1, Lorg/ebookdroid/core/codec/PageLink;->sourceRect:Landroid/graphics/RectF;

    aget v2, v2, v3

    iget v3, p4, Landroid/graphics/RectF;->top:F

    sub-float/2addr v2, v3

    invoke-virtual {p4}, Landroid/graphics/RectF;->height()F

    move-result v3

    div-float/2addr v2, v3

    iput v2, v4, Landroid/graphics/RectF;->bottom:F

    .line 42
    :cond_0
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_1
    if-nez v2, :cond_3

    .line 44
    sget-object v2, Lorg/ebookdroid/droids/mupdf/codec/MuPdfLinks;->temp:[F

    invoke-static {p2, p3, v2}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfLinks;->fillPageLinkSourceRect(J[F)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 45
    new-instance v7, Landroid/graphics/RectF;

    invoke-direct {v7}, Landroid/graphics/RectF;-><init>()V

    iput-object v7, v1, Lorg/ebookdroid/core/codec/PageLink;->sourceRect:Landroid/graphics/RectF;

    .line 46
    iget-object v7, v1, Lorg/ebookdroid/core/codec/PageLink;->sourceRect:Landroid/graphics/RectF;

    aget v5, v2, v5

    iget v8, p4, Landroid/graphics/RectF;->left:F

    sub-float/2addr v5, v8

    invoke-virtual {p4}, Landroid/graphics/RectF;->width()F

    move-result v8

    div-float/2addr v5, v8

    iput v5, v7, Landroid/graphics/RectF;->left:F

    .line 47
    iget-object v5, v1, Lorg/ebookdroid/core/codec/PageLink;->sourceRect:Landroid/graphics/RectF;

    aget v6, v2, v6

    iget v7, p4, Landroid/graphics/RectF;->top:F

    sub-float/2addr v6, v7

    invoke-virtual {p4}, Landroid/graphics/RectF;->height()F

    move-result v7

    div-float/2addr v6, v7

    iput v6, v5, Landroid/graphics/RectF;->top:F

    .line 48
    iget-object v5, v1, Lorg/ebookdroid/core/codec/PageLink;->sourceRect:Landroid/graphics/RectF;

    aget v4, v2, v4

    iget v6, p4, Landroid/graphics/RectF;->left:F

    sub-float/2addr v4, v6

    invoke-virtual {p4}, Landroid/graphics/RectF;->width()F

    move-result v6

    div-float/2addr v4, v6

    iput v4, v5, Landroid/graphics/RectF;->right:F

    .line 49
    iget-object v4, v1, Lorg/ebookdroid/core/codec/PageLink;->sourceRect:Landroid/graphics/RectF;

    aget v2, v2, v3

    iget v3, p4, Landroid/graphics/RectF;->top:F

    sub-float/2addr v2, v3

    invoke-virtual {p4}, Landroid/graphics/RectF;->height()F

    move-result v3

    div-float/2addr v2, v3

    iput v2, v4, Landroid/graphics/RectF;->bottom:F

    .line 53
    :cond_2
    :try_start_0
    invoke-static {p0, p1, p2, p3}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfLinks;->getPageLinkTargetPage(JJ)I

    move-result v2

    iput v2, v1, Lorg/ebookdroid/core/codec/PageLink;->targetPage:I

    .line 54
    const-string v2, "getPageLinkTargetPage"

    iget v3, v1, Lorg/ebookdroid/core/codec/PageLink;->targetPage:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    const/4 v2, -0x1

    .line 57
    iput v2, v1, Lorg/ebookdroid/core/codec/PageLink;->targetPage:I

    .line 60
    :goto_1
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 63
    :cond_3
    :goto_2
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "LINK DROP"

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 28
    invoke-static {p2, p3}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfLinks;->getNextPageLink(J)J

    move-result-wide p2

    goto/16 :goto_0

    :cond_4
    return-object v0
.end method
