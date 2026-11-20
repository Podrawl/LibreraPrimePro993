.class public Lorg/ebookdroid/droids/djvu/codec/DjvuPage;
.super Lorg/ebookdroid/core/codec/AbstractCodecPage;
.source "DjvuPage.java"


# instance fields
.field private final contextHandle:J

.field private final docHandle:J

.field private filename:Ljava/lang/String;

.field private h:I

.field private pageHandle:J

.field private final pageNo:I

.field private w:I


# direct methods
.method constructor <init>(JJJILjava/lang/String;)V
    .locals 1

    .line 42
    invoke-direct {p0, p8}, Lorg/ebookdroid/core/codec/AbstractCodecPage;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 35
    iput v0, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->w:I

    .line 36
    iput v0, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->h:I

    .line 43
    iput-wide p1, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->contextHandle:J

    .line 44
    iput-wide p3, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->docHandle:J

    .line 45
    iput-wide p5, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->pageHandle:J

    .line 46
    iput p7, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->pageNo:I

    .line 47
    iput-object p8, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->filename:Ljava/lang/String;

    .line 48
    invoke-static {p5, p6}, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->getWidth(J)I

    move-result p1

    iput p1, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->w:I

    .line 49
    invoke-static {p5, p6}, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->getHeight(J)I

    move-result p1

    iput p1, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->h:I

    .line 52
    :goto_0
    iget p1, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->w:I

    if-eqz p1, :cond_0

    iget p1, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->h:I

    if-nez p1, :cond_1

    :cond_0
    const/4 p1, 0x5

    if-ge v0, p1, :cond_1

    add-int/lit8 v0, v0, 0x1

    const-wide/16 p1, 0x32

    .line 55
    :try_start_0
    invoke-static {p1, p2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 58
    :catch_0
    invoke-static {p5, p6}, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->getWidth(J)I

    move-result p1

    iput p1, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->w:I

    .line 59
    invoke-static {p5, p6}, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->getHeight(J)I

    move-result p1

    iput p1, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->h:I

    .line 60
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget p2, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->w:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    iget p3, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->h:I

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    filled-new-array {p1, p2, p3}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "DjvuPage-create"

    invoke-static {p2, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private static native free(J)V
.end method

.method private static synchronized native getHeight(J)I
.end method

.method private static native getPageLinks(JI)Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JI)",
            "Ljava/util/ArrayList<",
            "Lorg/ebookdroid/core/codec/PageLink;",
            ">;"
        }
    .end annotation
.end method

.method static native getPageText(JIJLjava/lang/String;)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JIJ",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/PageTextBox;",
            ">;"
        }
    .end annotation
.end method

.method public static getPageTextSync(JIJLjava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JIJ",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/PageTextBox;",
            ">;"
        }
    .end annotation

    .line 98
    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 100
    :try_start_0
    invoke-static/range {p0 .. p5}, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->getPageText(JIJLjava/lang/String;)Ljava/util/List;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 102
    sget-object p1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-object p0

    :catchall_0
    move-exception v0

    move-object p0, v0

    sget-object p1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 103
    throw p0
.end method

.method private static synchronized native getWidth(J)I
.end method

.method static normalize(Landroid/graphics/RectF;FF)V
    .locals 1

    .line 66
    iget v0, p0, Landroid/graphics/RectF;->left:F

    div-float/2addr v0, p1

    iput v0, p0, Landroid/graphics/RectF;->left:F

    .line 67
    iget v0, p0, Landroid/graphics/RectF;->right:F

    div-float/2addr v0, p1

    iput v0, p0, Landroid/graphics/RectF;->right:F

    .line 68
    iget p1, p0, Landroid/graphics/RectF;->top:F

    div-float/2addr p1, p2

    iput p1, p0, Landroid/graphics/RectF;->top:F

    .line 69
    iget p1, p0, Landroid/graphics/RectF;->bottom:F

    div-float/2addr p1, p2

    iput p1, p0, Landroid/graphics/RectF;->bottom:F

    return-void
.end method

.method static normalizeTextBox(Lorg/ebookdroid/core/codec/PageTextBox;FF)V
    .locals 4

    .line 73
    iget v0, p0, Lorg/ebookdroid/core/codec/PageTextBox;->left:F

    div-float/2addr v0, p1

    .line 74
    iget v1, p0, Lorg/ebookdroid/core/codec/PageTextBox;->right:F

    div-float/2addr v1, p1

    .line 75
    iget p1, p0, Lorg/ebookdroid/core/codec/PageTextBox;->top:F

    div-float/2addr p1, p2

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float p1, v2, p1

    .line 76
    iget v3, p0, Lorg/ebookdroid/core/codec/PageTextBox;->bottom:F

    div-float/2addr v3, p2

    sub-float/2addr v2, v3

    .line 77
    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result p2

    iput p2, p0, Lorg/ebookdroid/core/codec/PageTextBox;->left:F

    .line 78
    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result p2

    iput p2, p0, Lorg/ebookdroid/core/codec/PageTextBox;->right:F

    .line 79
    invoke-static {p1, v2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    iput p2, p0, Lorg/ebookdroid/core/codec/PageTextBox;->top:F

    .line 80
    invoke-static {p1, v2}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lorg/ebookdroid/core/codec/PageTextBox;->bottom:F

    return-void
.end method

.method private static native renderPage(JJIIFFFF[II)Z
.end method

.method private static native renderPageBitmap(JJIIFFFFLandroid/graphics/Bitmap;I)Z
.end method

.method private renderPageBitmapWrapper(JJIIFFFFLandroid/graphics/Bitmap;I)Z
    .locals 1

    .line 308
    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 310
    :try_start_0
    invoke-static/range {p1 .. p12}, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->renderPageBitmap(JJIIFFFFLandroid/graphics/Bitmap;I)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 312
    sget-object p2, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return p1

    :catchall_0
    move-exception v0

    move-object p1, v0

    sget-object p2, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 313
    throw p1
.end method

.method private renderPageWrapper(JJIIFFFF[II)Z
    .locals 0

    .line 303
    invoke-static/range {p1 .. p12}, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->renderPage(JJIIFFFF[II)Z

    move-result p1

    return p1
.end method


# virtual methods
.method public addAnnotation([F[[Landroid/graphics/PointF;FF)V
    .locals 0

    return-void
.end method

.method public addMarkupAnnotation([Landroid/graphics/PointF;Lcom/foobnix/pdf/info/model/AnnotationType;[F)V
    .locals 0

    return-void
.end method

.method protected finalize()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 224
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    return-void
.end method

.method public getAnnotationsImpl()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/Annotation;",
            ">;"
        }
    .end annotation

    .line 108
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0
.end method

.method public getCharCount()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getHeight()I
    .locals 1

    .line 123
    iget v0, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->h:I

    return v0
.end method

.method public getPageHTML()Ljava/lang/String;
    .locals 3

    .line 128
    invoke-virtual {p0}, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->getPageText1()Ljava/util/List;

    move-result-object v0

    .line 129
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isListEmpty(Ljava/util/List;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 130
    const-string v0, ""

    return-object v0

    .line 132
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 133
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/ebookdroid/core/codec/PageTextBox;

    .line 134
    iget-object v2, v2, Lorg/ebookdroid/core/codec/PageTextBox;->text:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 135
    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 138
    :cond_1
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPageHTMLWithImages()Ljava/lang/String;
    .locals 1

    .line 143
    const-string v0, ""

    return-object v0
.end method

.method public getPageHandle()J
    .locals 2

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getPageLinks()Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/PageLink;",
            ">;"
        }
    .end annotation

    .line 255
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isAllowTextSelection:Z

    if-nez v0, :cond_0

    .line 256
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 258
    :cond_0
    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 260
    :try_start_0
    iget-wide v0, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->docHandle:J

    iget v2, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->pageNo:I

    invoke-static {v0, v1, v2}, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->getPageLinks(JI)Ljava/util/ArrayList;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 262
    invoke-virtual {p0}, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->getWidth()I

    move-result v1

    int-to-float v1, v1

    .line 263
    invoke-virtual {p0}, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->getHeight()I

    move-result v2

    int-to-float v2, v2

    .line 264
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/ebookdroid/core/codec/PageLink;

    .line 265
    iget-object v5, v4, Lorg/ebookdroid/core/codec/PageLink;->sourceRect:Landroid/graphics/RectF;

    invoke-static {v5, v1, v2}, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->normalize(Landroid/graphics/RectF;FF)V

    .line 267
    iget-object v5, v4, Lorg/ebookdroid/core/codec/PageLink;->url:Ljava/lang/String;

    if-eqz v5, :cond_1

    iget-object v5, v4, Lorg/ebookdroid/core/codec/PageLink;->url:Ljava/lang/String;

    const-string v6, "#"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v5, :cond_1

    .line 269
    :try_start_1
    iget-object v5, v4, Lorg/ebookdroid/core/codec/PageLink;->url:Ljava/lang/String;

    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    sub-int/2addr v5, v6

    iput v5, v4, Lorg/ebookdroid/core/codec/PageLink;->targetPage:I

    const/4 v5, 0x0

    .line 270
    iput-object v5, v4, Lorg/ebookdroid/core/codec/PageLink;->url:Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v4

    .line 272
    :try_start_2
    invoke-virtual {v4}, Ljava/lang/NumberFormatException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 280
    :cond_2
    sget-object v1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-object v0

    :cond_3
    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 282
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    :catchall_0
    move-exception v0

    .line 280
    sget-object v1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 281
    throw v0
.end method

.method public getPageLinks2()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/PageLink;",
            ">;"
        }
    .end annotation

    .line 250
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getPageText1()Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/PageTextBox;",
            ">;"
        }
    .end annotation

    .line 289
    iget-wide v0, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->docHandle:J

    iget v2, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->pageNo:I

    iget-wide v3, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->contextHandle:J

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->getPageTextSync(JIJLjava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 292
    invoke-static {v0}, Lorg/emdev/utils/LengthUtils;->isNotEmpty(Ljava/util/Collection;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 293
    invoke-virtual {p0}, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->getWidth()I

    move-result v1

    int-to-float v1, v1

    .line 294
    invoke-virtual {p0}, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->getHeight()I

    move-result v2

    int-to-float v2, v2

    .line 295
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/ebookdroid/core/codec/PageTextBox;

    .line 296
    invoke-static {v4, v1, v2}, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->normalizeTextBox(Lorg/ebookdroid/core/codec/PageTextBox;FF)V

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public getTextImpl()[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;
    .locals 8

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 319
    :try_start_0
    invoke-virtual {p0}, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->getPageText1()Ljava/util/List;

    move-result-object v2

    .line 320
    invoke-static {v2}, Lcom/foobnix/android/utils/TxtUtils;->isListEmpty(Ljava/util/List;)Z

    move-result v3

    if-eqz v3, :cond_0

    return-object v0

    .line 324
    :cond_0
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    new-array v3, v3, [Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    move v4, v1

    .line 326
    :goto_0
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_1

    .line 327
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/ebookdroid/core/codec/PageTextBox;

    .line 328
    new-instance v6, Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    iget-object v7, v5, Lorg/ebookdroid/core/codec/PageTextBox;->text:Ljava/lang/String;

    invoke-direct {v6, v7, v5}, Lorg/ebookdroid/droids/mupdf/codec/TextWord;-><init>(Ljava/lang/String;Landroid/graphics/RectF;)V

    .line 329
    invoke-virtual {v6, v5}, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->setOriginal(Landroid/graphics/RectF;)V

    .line 330
    aput-object v6, v3, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, 0x1

    .line 332
    new-array v2, v2, [[Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    .line 333
    aput-object v3, v2, v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    :catch_0
    move-exception v2

    .line 337
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-object v0
.end method

.method public getWidth()I
    .locals 1

    .line 113
    iget v0, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->w:I

    return v0
.end method

.method public declared-synchronized isRecycled()Z
    .locals 4

    monitor-enter p0

    .line 246
    :try_start_0
    iget-wide v0, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->pageHandle:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public recycle()V
    .locals 6

    .line 229
    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 231
    :try_start_0
    iget-wide v0, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->pageHandle:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    .line 240
    :goto_0
    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void

    .line 235
    :cond_0
    :try_start_1
    const-string v0, "MUPDF! recycle page"

    iget-wide v4, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->docHandle:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    iget-wide v4, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->pageHandle:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    filled-new-array {v1, v4}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 236
    iget-wide v0, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->pageHandle:J

    .line 237
    iput-wide v2, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->pageHandle:J

    .line 238
    invoke-static {v0, v1}, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->free(J)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 240
    sget-object v1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 241
    throw v0
.end method

.method public renderBitmap(IILandroid/graphics/RectF;Z)Lorg/ebookdroid/common/bitmaps/BitmapRef;
    .locals 14

    move/from16 v6, p2

    move-object/from16 v0, p3

    .line 166
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, v2, v0}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Render DJVU Page"

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 167
    invoke-static {}, Lorg/ebookdroid/common/settings/CoreSettings;->getInstance()Lorg/ebookdroid/common/settings/CoreSettings;

    move-result-object v1

    iget v12, v1, Lorg/ebookdroid/common/settings/CoreSettings;->djvuRenderingMode:I

    .line 169
    const-string v1, "Djvu page"

    if-lez p1, :cond_1

    if-lez v6, :cond_1

    .line 170
    sget-object v2, Lcom/foobnix/pdf/info/AppsConfig;->CURRENT_BITMAP_ARGB:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, p1, v6, v2}, Lorg/ebookdroid/common/bitmaps/BitmapManager;->getBitmap(Ljava/lang/String;IILandroid/graphics/Bitmap$Config;)Lorg/ebookdroid/common/bitmaps/BitmapRef;

    move-result-object v13

    mul-int v1, p1, v6

    .line 171
    new-array v11, v1, [I

    .line 172
    iget-wide v1, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->pageHandle:J

    iget-wide v3, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->contextHandle:J

    iget v7, v0, Landroid/graphics/RectF;->left:F

    iget v8, v0, Landroid/graphics/RectF;->top:F

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v9

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v10

    move-object v0, p0

    move v5, p1

    invoke-direct/range {v0 .. v12}, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->renderPageWrapper(JJIIFFFF[II)Z

    .line 174
    sget-boolean v0, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->isNeedBC:Z

    if-eqz v0, :cond_0

    .line 175
    invoke-static {v11, p1, v6}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->applyQuickContrastAndBrightness([III)V

    .line 179
    :cond_0
    invoke-static {v11}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->udpateColorsMagic([I)V

    .line 181
    invoke-virtual {v13}, Lorg/ebookdroid/common/bitmaps/BitmapRef;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    move v6, p1

    move v3, p1

    move/from16 v7, p2

    move-object v1, v11

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    return-object v13

    :cond_1
    const/16 p1, 0x3e8

    .line 185
    sget-object v0, Lcom/foobnix/pdf/info/AppsConfig;->CURRENT_BITMAP_ARGB:Landroid/graphics/Bitmap$Config;

    const/16 v2, 0x64

    invoke-static {v1, v2, p1, v0}, Lorg/ebookdroid/common/bitmaps/BitmapManager;->getBitmap(Ljava/lang/String;IILandroid/graphics/Bitmap$Config;)Lorg/ebookdroid/common/bitmaps/BitmapRef;

    move-result-object p1

    return-object p1
.end method

.method public renderBitmapSimple(IILandroid/graphics/RectF;)Lorg/ebookdroid/common/bitmaps/BitmapRef;
    .locals 14

    move/from16 v6, p2

    move-object/from16 v0, p3

    .line 148
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, v2, v0}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Render DJVU Page"

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 149
    invoke-static {}, Lorg/ebookdroid/common/settings/CoreSettings;->getInstance()Lorg/ebookdroid/common/settings/CoreSettings;

    move-result-object v1

    iget v12, v1, Lorg/ebookdroid/common/settings/CoreSettings;->djvuRenderingMode:I

    .line 151
    const-string v1, "Djvu page"

    if-lez p1, :cond_0

    if-lez v6, :cond_0

    .line 152
    sget-object v2, Lcom/foobnix/pdf/info/AppsConfig;->CURRENT_BITMAP_ARGB:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, p1, v6, v2}, Lorg/ebookdroid/common/bitmaps/BitmapManager;->getBitmap(Ljava/lang/String;IILandroid/graphics/Bitmap$Config;)Lorg/ebookdroid/common/bitmaps/BitmapRef;

    move-result-object v13

    mul-int v1, p1, v6

    .line 153
    new-array v1, v1, [I

    move-object v11, v1

    .line 154
    iget-wide v1, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->pageHandle:J

    iget-wide v3, p0, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->contextHandle:J

    iget v7, v0, Landroid/graphics/RectF;->left:F

    iget v8, v0, Landroid/graphics/RectF;->top:F

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v9

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v10

    move-object v0, p0

    move v5, p1

    invoke-direct/range {v0 .. v12}, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->renderPageWrapper(JJIIFFFF[II)Z

    .line 155
    invoke-virtual {v13}, Lorg/ebookdroid/common/bitmaps/BitmapRef;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    move v6, p1

    move v3, p1

    move/from16 v7, p2

    move-object v1, v11

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    return-object v13

    .line 159
    :cond_0
    sget-object p1, Lcom/foobnix/pdf/info/AppsConfig;->CURRENT_BITMAP_ARGB:Landroid/graphics/Bitmap$Config;

    const/16 v0, 0x64

    invoke-static {v1, v0, v0, p1}, Lorg/ebookdroid/common/bitmaps/BitmapManager;->getBitmap(Ljava/lang/String;IILandroid/graphics/Bitmap$Config;)Lorg/ebookdroid/common/bitmaps/BitmapRef;

    move-result-object p1

    return-object p1
.end method

.method public renderThumbnail(I)Landroid/graphics/Bitmap;
    .locals 2

    .line 196
    invoke-virtual {p0}, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->getHeight()I

    move-result v1

    invoke-virtual {p0, p1, v0, v1}, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->renderThumbnail(III)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method public renderThumbnail(III)Landroid/graphics/Bitmap;
    .locals 4

    if-ltz p2, :cond_0

    if-gtz p3, :cond_1

    :cond_0
    int-to-double p2, p1

    const-wide v0, 0x3ff4cccccccccccdL    # 1.3

    mul-double/2addr p2, v0

    double-to-int p3, p2

    move p2, p1

    .line 212
    :cond_1
    new-instance v0, Landroid/graphics/RectF;

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v1, v2, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    int-to-float v1, p3

    int-to-float v2, p2

    div-float/2addr v1, v2

    .line 214
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Render! w"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v2, " H "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    int-to-float p3, p1

    mul-float/2addr p3, v1

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    const-string v1, "TEST"

    invoke-static {v1, p2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    float-to-int p2, p3

    const/4 p3, 0x0

    .line 215
    invoke-virtual {p0, p1, p2, v0, p3}, Lorg/ebookdroid/droids/djvu/codec/DjvuPage;->renderBitmap(IILandroid/graphics/RectF;Z)Lorg/ebookdroid/common/bitmaps/BitmapRef;

    move-result-object p1

    .line 216
    invoke-virtual {p1}, Lorg/ebookdroid/common/bitmaps/BitmapRef;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method
