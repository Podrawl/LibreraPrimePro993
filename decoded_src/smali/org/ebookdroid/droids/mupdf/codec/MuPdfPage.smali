.class public Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;
.super Lorg/ebookdroid/core/codec/AbstractCodecPage;
.source "MuPdfPage.java"


# instance fields
.field final actualHeight:I

.field final actualWidth:I

.field private final docHandle:J

.field muPdfDocument:Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;

.field final pageBounds:Landroid/graphics/RectF;

.field volatile pageHandle:J

.field pageNumber:I


# direct methods
.method private constructor <init>(JLorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;I)V
    .locals 1

    .line 49
    invoke-virtual {p3}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lorg/ebookdroid/core/codec/AbstractCodecPage;-><init>(Ljava/lang/String;)V

    .line 50
    iput-wide p1, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageHandle:J

    .line 51
    iput-object p3, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->muPdfDocument:Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;

    .line 52
    invoke-virtual {p3}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->getDocumentHandle()J

    move-result-wide p1

    iput-wide p1, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->docHandle:J

    .line 53
    iput p4, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageNumber:I

    .line 55
    invoke-direct {p0}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->getBounds()Landroid/graphics/RectF;

    move-result-object p1

    iput-object p1, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageBounds:Landroid/graphics/RectF;

    .line 56
    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result p2

    float-to-int p2, p2

    iput p2, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->actualWidth:I

    .line 57
    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->actualHeight:I

    return-void
.end method

.method private native addInkAnnotationInternal(JJ[F[[Landroid/graphics/PointF;IF)V
.end method

.method private native addMarkupAnnotationInternal(JJ[Landroid/graphics/PointF;I[F)V
.end method

.method private calculateFz(IILandroid/graphics/RectF;)[F
    .locals 10

    .line 138
    invoke-static {}, Lorg/emdev/utils/MatrixUtils;->get()Landroid/graphics/Matrix;

    move-result-object v0

    int-to-float p1, p1

    iget-object v1, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageBounds:Landroid/graphics/RectF;

    iget v2, v1, Landroid/graphics/RectF;->left:F

    neg-float v2, v2

    iget v1, v1, Landroid/graphics/RectF;->top:F

    neg-float v1, v1

    invoke-virtual {v0, v2, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 139
    iget-object v1, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageBounds:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    div-float v1, p1, v1

    int-to-float p2, p2

    iget-object v2, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageBounds:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    div-float v2, p2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 140
    iget v1, p3, Landroid/graphics/RectF;->left:F

    neg-float v1, v1

    mul-float/2addr v1, p1

    iget p1, p3, Landroid/graphics/RectF;->top:F

    neg-float p1, p1

    mul-float/2addr p1, p2

    invoke-virtual {v0, v1, p1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 141
    invoke-virtual {p3}, Landroid/graphics/RectF;->width()F

    move-result p1

    const/high16 p2, 0x3f800000    # 1.0f

    div-float p1, p2, p1

    invoke-virtual {p3}, Landroid/graphics/RectF;->height()F

    move-result p3

    div-float/2addr p2, p3

    invoke-virtual {v0, p1, p2}, Landroid/graphics/Matrix;->postScale(FF)Z

    const/16 p1, 0x9

    .line 143
    new-array p1, p1, [F

    .line 144
    invoke-virtual {v0, p1}, Landroid/graphics/Matrix;->getValues([F)V

    const/4 p2, 0x0

    .line 148
    aget p3, p1, p2

    const/4 v0, 0x3

    .line 149
    aget v1, p1, v0

    const/4 v2, 0x1

    .line 150
    aget v3, p1, v2

    const/4 v4, 0x4

    .line 151
    aget v5, p1, v4

    const/4 v6, 0x2

    .line 152
    aget v7, p1, v6

    const/4 v8, 0x5

    .line 153
    aget p1, p1, v8

    const/4 v9, 0x6

    new-array v9, v9, [F

    aput p3, v9, p2

    aput v1, v9, v2

    aput v3, v9, v6

    aput v5, v9, v0

    aput v7, v9, v4

    aput p1, v9, v8

    return-object v9
.end method

.method static createPage(Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;I)Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;
    .locals 4

    .line 61
    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 63
    :try_start_0
    invoke-virtual {p0}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->isRecycled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 64
    const-string p0, "MUPDF! +create page isRecycled"

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Object;

    invoke-static {p0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 71
    sget-object p0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    const/4 p0, 0x0

    return-object p0

    .line 67
    :cond_0
    :try_start_1
    const-string v0, "MUPDF! +create page"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->getDocumentHandle()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 68
    invoke-virtual {p0}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->getDocumentHandle()J

    move-result-wide v0

    invoke-static {v0, v1, p1}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->open(JI)J

    move-result-wide v0

    .line 69
    new-instance v2, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;

    invoke-direct {v2, v0, v1, p0, p1}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;-><init>(JLorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 71
    sget-object p0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-object v2

    :catchall_0
    move-exception p0

    sget-object p1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 72
    throw p0
.end method

.method private static native free(JJ)V
.end method

.method private native getAnnotationsInternal(JJ)[Lorg/ebookdroid/core/codec/Annotation;
.end method

.method private getBounds()Landroid/graphics/RectF;
    .locals 6

    const/4 v0, 0x4

    .line 189
    new-array v0, v0, [F

    .line 190
    sget-object v1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 192
    :try_start_0
    iget-wide v1, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->docHandle:J

    iget-wide v3, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageHandle:J

    invoke-static {v1, v2, v3, v4, v0}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->getBounds(JJ[F)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 194
    sget-object v1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 197
    new-instance v1, Landroid/graphics/RectF;

    const/4 v2, 0x0

    aget v2, v0, v2

    const/4 v3, 0x1

    aget v3, v0, v3

    const/4 v4, 0x2

    aget v4, v0, v4

    const/4 v5, 0x3

    aget v0, v0, v5

    invoke-direct {v1, v2, v3, v4, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-static {p0, v1}, Lorg/ebookdroid/droids/mupdf/codec/NoGaps;->crop(Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;Landroid/graphics/RectF;)V

    return-object v1

    :catchall_0
    move-exception v0

    .line 194
    sget-object v1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 195
    throw v0
.end method

.method private static native getBounds(JJ[F)V
.end method

.method private static native getCharCount(JJ)I
.end method

.method private native getPageAsHtml(JJI)[B
.end method

.method private static native open(JI)J
.end method

.method private static native renderPage(JJ[I[F[IIII)V
.end method

.method static renderPageSafe(Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;J[I[F[IIII)V
    .locals 11

    if-eqz p0, :cond_0

    .line 84
    invoke-virtual {p0}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->getDocumentHandle()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 85
    invoke-virtual {p0}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->getDocumentHandle()J

    move-result-wide v1

    move-wide v3, p1

    move-object v5, p3

    move-object v6, p4

    move-object/from16 v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    move/from16 v10, p8

    invoke-static/range {v1 .. v10}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->renderPage(JJ[I[F[IIII)V

    :cond_0
    return-void
.end method

.method private static native text(JJ)[[[[Lorg/ebookdroid/droids/mupdf/codec/TextChar;
.end method

.method private static native text116(JJ)Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJ)",
            "Ljava/util/ArrayList<",
            "Lorg/ebookdroid/droids/mupdf/codec/TextChar;",
            ">;"
        }
    .end annotation
.end method

.method private udpateSearchResult(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/PageTextBox;",
            ">;)V"
        }
    .end annotation

    .line 598
    invoke-static {p1}, Lorg/emdev/utils/LengthUtils;->isNotEmpty(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 599
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 600
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    .line 601
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 602
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/ebookdroid/core/codec/PageTextBox;

    .line 603
    invoke-virtual {v1}, Lorg/ebookdroid/core/codec/PageTextBox;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 604
    iget v2, v1, Lorg/ebookdroid/core/codec/PageTextBox;->left:F

    iget-object v3, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageBounds:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    sub-float/2addr v2, v3

    iget-object v3, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageBounds:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    div-float/2addr v2, v3

    iput v2, v1, Lorg/ebookdroid/core/codec/PageTextBox;->left:F

    .line 605
    iget v2, v1, Lorg/ebookdroid/core/codec/PageTextBox;->top:F

    iget-object v3, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageBounds:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    sub-float/2addr v2, v3

    iget-object v3, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageBounds:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    div-float/2addr v2, v3

    iput v2, v1, Lorg/ebookdroid/core/codec/PageTextBox;->top:F

    .line 606
    iget v2, v1, Lorg/ebookdroid/core/codec/PageTextBox;->right:F

    iget-object v3, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageBounds:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    sub-float/2addr v2, v3

    iget-object v3, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageBounds:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    div-float/2addr v2, v3

    iput v2, v1, Lorg/ebookdroid/core/codec/PageTextBox;->right:F

    .line 607
    iget v2, v1, Lorg/ebookdroid/core/codec/PageTextBox;->bottom:F

    iget-object v3, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageBounds:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    sub-float/2addr v2, v3

    iget-object v3, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageBounds:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    div-float/2addr v2, v3

    iput v2, v1, Lorg/ebookdroid/core/codec/PageTextBox;->bottom:F

    goto :goto_0

    .line 609
    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public addAnnotation([F[[Landroid/graphics/PointF;FF)V
    .locals 10

    const/4 v0, 0x0

    .line 421
    aget v0, p1, v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    const/4 v1, 0x1

    aget v1, p1, v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const/4 v2, 0x2

    aget v2, p1, v2

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "addInkAnnotationInternal"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 422
    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 424
    :try_start_0
    iget-wide v2, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->docHandle:J

    iget-wide v4, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageHandle:J

    float-to-int v8, p3

    move-object v1, p0

    move-object v6, p1

    move-object v7, p2

    move v9, p4

    invoke-direct/range {v1 .. v9}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->addInkAnnotationInternal(JJ[F[[Landroid/graphics/PointF;IF)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 426
    sget-object p1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void

    :catchall_0
    move-exception v0

    move-object p1, v0

    sget-object p2, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 427
    throw p1
.end method

.method public addMarkupAnnotation([Landroid/graphics/PointF;Lcom/foobnix/pdf/info/model/AnnotationType;[F)V
    .locals 9

    .line 381
    array-length v0, p1

    const-string v1, "addMarkupAnnotation"

    if-gtz v0, :cond_0

    .line 382
    const-string p1, "skip"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 385
    :cond_0
    array-length v0, p1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v2, 0x0

    aget v2, p3, v2

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    const/4 v3, 0x1

    aget v3, p3, v3

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    const/4 v4, 0x2

    aget v4, p3, v4

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    filled-new-array {v0, p2, v2, v3, v4}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 386
    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 388
    :try_start_0
    iget-wide v2, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->docHandle:J

    iget-wide v4, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageHandle:J

    invoke-virtual {p2}, Lcom/foobnix/pdf/info/model/AnnotationType;->ordinal()I

    move-result v7

    move-object v1, p0

    move-object v6, p1

    move-object v8, p3

    invoke-direct/range {v1 .. v8}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->addMarkupAnnotationInternal(JJ[Landroid/graphics/PointF;I[F)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 390
    sget-object p1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void

    :catchall_0
    move-exception v0

    move-object p1, v0

    sget-object p2, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {p2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 391
    throw p1
.end method

.method protected finalize()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 163
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    return-void
.end method

.method public getAnnotationsImpl()Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/Annotation;",
            ">;"
        }
    .end annotation

    .line 397
    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 398
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 400
    :try_start_0
    iget-wide v1, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->docHandle:J

    iget-wide v3, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageHandle:J

    invoke-direct {p0, v1, v2, v3, v4}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->getAnnotationsInternal(JJ)[Lorg/ebookdroid/core/codec/Annotation;

    move-result-object v1

    if-eqz v1, :cond_0

    const/4 v2, 0x0

    .line 403
    :goto_0
    array-length v3, v1

    if-ge v2, v3, :cond_0

    .line 404
    aget-object v3, v1, v2

    .line 405
    invoke-virtual {p0, v3}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->update(Landroid/graphics/RectF;)V

    .line 406
    invoke-virtual {v3, v2}, Lorg/ebookdroid/core/codec/Annotation;->setIndex(I)V

    .line 407
    iget v4, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageNumber:I

    invoke-virtual {v3, v4}, Lorg/ebookdroid/core/codec/Annotation;->setPage(I)V

    .line 408
    iget-wide v4, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageHandle:J

    invoke-virtual {v3, v4, v5}, Lorg/ebookdroid/core/codec/Annotation;->setPageHandler(J)V

    .line 409
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 410
    const-string v3, "getAnnotation1s"

    iget v4, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageNumber:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const-string v6, "h"

    iget-wide v7, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageHandle:J

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    filled-new-array {v4, v5, v6, v7}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 414
    :cond_0
    sget-object v1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-object v0

    :catchall_0
    move-exception v0

    sget-object v1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 415
    throw v0
.end method

.method public getCharCount()I
    .locals 4

    .line 326
    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 328
    :try_start_0
    iget-wide v0, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->docHandle:J

    iget-wide v2, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageHandle:J

    invoke-static {v0, v1, v2, v3}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->getCharCount(JJ)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 330
    sget-object v1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return v0

    :catchall_0
    move-exception v0

    sget-object v1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 331
    throw v0
.end method

.method public getHeight()I
    .locals 1

    .line 108
    iget v0, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->actualHeight:I

    return v0
.end method

.method public getPageHTML()Ljava/lang/String;
    .locals 9

    const/4 v1, 0x0

    .line 344
    new-array v0, v1, [Ljava/lang/Object;

    const-string v2, "getPageAsHtml"

    invoke-static {v2, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 345
    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 347
    :try_start_0
    iget-wide v4, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->docHandle:J

    iget-wide v6, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageHandle:J

    const/4 v8, -0x1

    move-object v3, p0

    invoke-direct/range {v3 .. v8}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->getPageAsHtml(JJI)[B

    move-result-object v0

    .line 348
    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v0}, Ljava/lang/String;-><init>([B)V

    .line 349
    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 355
    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-object v3

    :catchall_0
    move-exception v0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 352
    :try_start_1
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 353
    const-string v0, ""
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 355
    sget-object v1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-object v0

    :goto_0
    sget-object v1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 356
    throw v0
.end method

.method public getPageHTMLWithImages()Ljava/lang/String;
    .locals 8

    const/4 v1, 0x0

    .line 361
    new-array v0, v1, [Ljava/lang/Object;

    const-string v2, "getPageAsHtml"

    invoke-static {v2, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 362
    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 367
    :try_start_0
    iget-wide v3, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->docHandle:J

    iget-wide v5, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageHandle:J

    const/4 v7, 0x4

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->getPageAsHtml(JJI)[B

    move-result-object v0

    .line 368
    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v0}, Ljava/lang/String;-><init>([B)V

    .line 369
    const-string v0, "getPageAsHtml WithImages"

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 375
    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-object v2

    :catchall_0
    move-exception v0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 372
    :try_start_1
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 373
    const-string v0, ""
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 375
    sget-object v1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-object v0

    :goto_0
    sget-object v1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 376
    throw v0
.end method

.method public getPageHandle()J
    .locals 2

    .line 98
    iget-wide v0, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageHandle:J

    return-wide v0
.end method

.method public getPageLinks()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/PageLink;",
            ">;"
        }
    .end annotation

    .line 316
    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 318
    :try_start_0
    iget-wide v0, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->docHandle:J

    iget-wide v2, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageHandle:J

    iget-object v4, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageBounds:Landroid/graphics/RectF;

    invoke-static {v0, v1, v2, v3, v4}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfLinks;->getPageLinks(JJLandroid/graphics/RectF;)Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 320
    sget-object v1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-object v0

    :catchall_0
    move-exception v0

    sget-object v1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 321
    throw v0
.end method

.method public getTextImpl()[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;
    .locals 5

    .line 446
    invoke-virtual {p0}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->isRecycled()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    .line 447
    const-string v0, "skip isRecycled"

    new-array v4, v3, [Ljava/lang/Object;

    invoke-static {v0, v4}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 448
    new-array v0, v2, [I

    aput v3, v0, v1

    aput v3, v0, v3

    const-class v1, Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    return-object v0

    .line 457
    :cond_0
    sget-object v0, Lcom/foobnix/pdf/info/AppsConfig;->MUPDF_FZ_VERSION:Ljava/lang/String;

    sget-object v4, Lcom/foobnix/pdf/info/AppsConfig;->MUPDF_1_11:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 458
    invoke-virtual {p0}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->getText_111()[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    move-result-object v0

    return-object v0

    .line 461
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->getText_116()[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 463
    new-array v4, v3, [Ljava/lang/Object;

    invoke-static {v0, v4}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 464
    invoke-static {}, Ljava/lang/System;->gc()V

    .line 468
    new-array v0, v2, [I

    aput v3, v0, v1

    aput v3, v0, v3

    const-class v1, Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    return-object v0
.end method

.method public getText_111()[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;
    .locals 19

    .line 530
    invoke-virtual/range {p0 .. p0}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->text()[[[[Lorg/ebookdroid/droids/mupdf/codec/TextChar;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const/4 v0, 0x2

    .line 532
    new-array v0, v0, [I

    const/4 v2, 0x1

    aput v1, v0, v2

    aput v1, v0, v1

    const-class v1, Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    return-object v0

    .line 535
    :cond_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 537
    array-length v3, v0

    move v4, v1

    :goto_0
    if-ge v4, v3, :cond_c

    aget-object v5, v0, v4

    if-nez v5, :cond_2

    :cond_1
    move-object/from16 v16, v0

    move/from16 v18, v3

    goto/16 :goto_5

    .line 541
    :cond_2
    array-length v6, v5

    move v7, v1

    :goto_1
    if-ge v7, v6, :cond_1

    aget-object v8, v5, v7

    .line 542
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 543
    new-instance v10, Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    invoke-direct {v10}, Lorg/ebookdroid/droids/mupdf/codec/TextWord;-><init>()V

    .line 545
    array-length v11, v8

    move v12, v1

    :goto_2
    if-ge v12, v11, :cond_9

    aget-object v13, v8, v12

    .line 546
    array-length v14, v13

    move v15, v1

    :goto_3
    if-ge v15, v14, :cond_8

    aget-object v1, v13, v15

    move-object/from16 v16, v0

    .line 547
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->selectingByLetters:Z

    move/from16 v17, v0

    if-eqz v17, :cond_4

    .line 548
    iget v0, v1, Lorg/ebookdroid/droids/mupdf/codec/TextChar;->c:I

    move/from16 v18, v3

    sget-char v3, Lcom/foobnix/android/utils/TxtUtils;->NON_BREAKE_SPACE_CHAR:C

    if-ne v0, v3, :cond_3

    const/16 v0, 0x20

    .line 549
    iput v0, v1, Lorg/ebookdroid/droids/mupdf/codec/TextChar;->c:I

    .line 551
    :cond_3
    new-instance v0, Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    invoke-direct {v0, v1}, Lorg/ebookdroid/droids/mupdf/codec/TextWord;-><init>(Lorg/ebookdroid/droids/mupdf/codec/TextChar;)V

    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_4
    move/from16 v18, v3

    const/16 v0, 0x20

    .line 554
    iget v3, v1, Lorg/ebookdroid/droids/mupdf/codec/TextChar;->c:I

    if-ne v3, v0, :cond_5

    .line 555
    new-instance v3, Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    invoke-direct {v3, v1}, Lorg/ebookdroid/droids/mupdf/codec/TextWord;-><init>(Lorg/ebookdroid/droids/mupdf/codec/TextChar;)V

    invoke-virtual {v9, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 557
    :cond_5
    iget v3, v1, Lorg/ebookdroid/droids/mupdf/codec/TextChar;->c:I

    if-eq v3, v0, :cond_6

    .line 558
    invoke-virtual {v10, v1}, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->Add(Lorg/ebookdroid/droids/mupdf/codec/TextChar;)V

    goto :goto_4

    .line 559
    :cond_6
    iget-object v0, v10, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->w:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_7

    .line 560
    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 561
    new-instance v10, Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    invoke-direct {v10}, Lorg/ebookdroid/droids/mupdf/codec/TextWord;-><init>()V

    :cond_7
    :goto_4
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v0, v16

    move/from16 v3, v18

    const/4 v1, 0x0

    goto :goto_3

    :cond_8
    move-object/from16 v16, v0

    move/from16 v18, v3

    add-int/lit8 v12, v12, 0x1

    const/4 v1, 0x0

    goto :goto_2

    :cond_9
    move-object/from16 v16, v0

    move/from16 v18, v3

    .line 566
    iget-object v0, v10, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->w:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_a

    .line 567
    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 569
    :cond_a
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_b

    .line 570
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_b
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v0, v16

    move/from16 v3, v18

    const/4 v1, 0x0

    goto/16 :goto_1

    :goto_5
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v0, v16

    move/from16 v3, v18

    const/4 v1, 0x0

    goto/16 :goto_0

    .line 574
    :cond_c
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [[Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    .line 575
    array-length v1, v0

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v1, :cond_e

    aget-object v3, v0, v2

    .line 576
    array-length v4, v3

    const/4 v5, 0x0

    :goto_7
    if-ge v5, v4, :cond_d

    aget-object v6, v3, v5

    move-object/from16 v7, p0

    .line 577
    invoke-virtual {v7, v6}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->update(Lorg/ebookdroid/droids/mupdf/codec/TextWord;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_7

    :cond_d
    move-object/from16 v7, p0

    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_e
    move-object/from16 v7, p0

    return-object v0
.end method

.method public getText_116()[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;
    .locals 9

    .line 474
    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 476
    :try_start_0
    iget-wide v0, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->docHandle:J

    iget-wide v2, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageHandle:J

    invoke-static {v0, v1, v2, v3}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->text116(JJ)Ljava/util/ArrayList;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 478
    sget-object v1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 481
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "text116 size"

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 483
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isListEmpty(Ljava/util/List;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    const/4 v0, 0x2

    .line 484
    new-array v0, v0, [I

    const/4 v1, 0x1

    aput v2, v0, v1

    aput v2, v0, v2

    const-class v1, Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    return-object v0

    .line 487
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 489
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 490
    new-instance v4, Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    invoke-direct {v4}, Lorg/ebookdroid/droids/mupdf/codec/TextWord;-><init>()V

    .line 491
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/ebookdroid/droids/mupdf/codec/TextChar;

    .line 492
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v6

    iget-boolean v6, v6, Lcom/foobnix/model/AppState;->selectingByLetters:Z

    const/16 v7, 0x20

    if-eqz v6, :cond_2

    .line 493
    iget v6, v5, Lorg/ebookdroid/droids/mupdf/codec/TextChar;->c:I

    sget-char v8, Lcom/foobnix/android/utils/TxtUtils;->NON_BREAKE_SPACE_CHAR:C

    if-ne v6, v8, :cond_1

    .line 494
    iput v7, v5, Lorg/ebookdroid/droids/mupdf/codec/TextChar;->c:I

    .line 496
    :cond_1
    new-instance v6, Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    invoke-direct {v6, v5}, Lorg/ebookdroid/droids/mupdf/codec/TextWord;-><init>(Lorg/ebookdroid/droids/mupdf/codec/TextChar;)V

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 500
    :cond_2
    iget v6, v5, Lorg/ebookdroid/droids/mupdf/codec/TextChar;->c:I

    if-ne v6, v7, :cond_4

    .line 501
    iget-object v6, v4, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->w:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_3

    .line 502
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 503
    new-instance v4, Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    invoke-direct {v4}, Lorg/ebookdroid/droids/mupdf/codec/TextWord;-><init>()V

    .line 505
    :cond_3
    new-instance v6, Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    invoke-direct {v6, v5}, Lorg/ebookdroid/droids/mupdf/codec/TextWord;-><init>(Lorg/ebookdroid/droids/mupdf/codec/TextChar;)V

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 507
    :cond_4
    invoke-virtual {v4, v5}, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->Add(Lorg/ebookdroid/droids/mupdf/codec/TextChar;)V

    goto :goto_0

    .line 510
    :cond_5
    iget-object v0, v4, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->w:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_6

    .line 511
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 515
    :cond_6
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_7

    .line 516
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 518
    :cond_7
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [[Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    .line 520
    array-length v1, v0

    move v3, v2

    :goto_1
    if-ge v3, v1, :cond_9

    aget-object v4, v0, v3

    .line 521
    array-length v5, v4

    move v6, v2

    :goto_2
    if-ge v6, v5, :cond_8

    aget-object v7, v4, v6

    .line 522
    invoke-virtual {p0, v7}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->update(Lorg/ebookdroid/droids/mupdf/codec/TextWord;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_8
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_9
    return-object v0

    :catchall_0
    move-exception v0

    .line 478
    sget-object v1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 479
    throw v0
.end method

.method public getWidth()I
    .locals 1

    .line 103
    iget v0, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->actualWidth:I

    return v0
.end method

.method public isRecycled()Z
    .locals 4

    .line 185
    iget-wide v0, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageHandle:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    iget-wide v0, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->docHandle:J

    cmp-long v0, v0, v2

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->muPdfDocument:Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;

    invoke-virtual {v0}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->isRecycled()Z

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

.method public recycle()V
    .locals 6

    const-wide/16 v0, 0x0

    .line 170
    :try_start_0
    sget-object v2, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 171
    iget-wide v2, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageHandle:J

    cmp-long v2, v2, v0

    if-eqz v2, :cond_0

    iget-object v2, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->muPdfDocument:Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->getDocumentHandle()J

    move-result-wide v2

    cmp-long v2, v2, v0

    if-eqz v2, :cond_0

    iget-object v2, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->muPdfDocument:Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;

    invoke-virtual {v2}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->isRecycled()Z

    move-result v2

    if-nez v2, :cond_0

    .line 172
    const-string v2, "MUPDF! -recycle page"

    iget-wide v3, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->docHandle:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    iget v4, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageNumber:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 173
    iget-wide v2, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->docHandle:J

    iget-wide v4, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageHandle:J

    invoke-static {v2, v3, v4, v5}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->free(JJ)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 178
    :cond_0
    :goto_0
    iput-wide v0, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageHandle:J

    .line 179
    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void

    :catchall_0
    move-exception v2

    goto :goto_1

    :catch_0
    move-exception v2

    const/4 v3, 0x0

    .line 176
    :try_start_1
    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v2, v3}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 178
    :goto_1
    iput-wide v0, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageHandle:J

    .line 179
    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 180
    throw v2
.end method

.method public render(Landroid/graphics/Rect;[FZ)Lorg/ebookdroid/common/bitmaps/BitmapRef;
    .locals 18

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const-string v2, "The page has been recycled before: "

    .line 230
    sget-object v3, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v3}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 234
    :try_start_0
    invoke-virtual {v1}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->isRecycled()Z

    move-result v3

    if-nez v3, :cond_7

    .line 238
    iget v2, v0, Landroid/graphics/Rect;->left:I

    .line 239
    iget v3, v0, Landroid/graphics/Rect;->top:I

    .line 240
    iget v4, v0, Landroid/graphics/Rect;->right:I

    .line 241
    iget v5, v0, Landroid/graphics/Rect;->bottom:I

    filled-new-array {v2, v3, v4, v5}, [I

    move-result-object v9

    .line 243
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v5

    .line 244
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    mul-int v2, v5, v0

    .line 246
    new-array v11, v2, [I

    .line 248
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v2

    invoke-virtual {v2}, Lcom/foobnix/pdf/info/model/BookCSS;->isTextFormat()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 249
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->getBgColor()I

    move-result v2

    .line 250
    invoke-static {v2}, Landroid/graphics/Color;->red(I)I

    move-result v12

    .line 251
    invoke-static {v2}, Landroid/graphics/Color;->green(I)I

    move-result v13

    .line 252
    invoke-static {v2}, Landroid/graphics/Color;->blue(I)I

    move-result v14

    .line 253
    iget-object v6, v1, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->muPdfDocument:Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;

    iget-wide v7, v1, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageHandle:J

    move-object/from16 v10, p2

    invoke-static/range {v6 .. v14}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->renderPageSafe(Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;J[I[F[IIII)V

    .line 255
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/model/AppState;->isReplaceWhite:Z

    if-eqz v2, :cond_4

    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->isNeedMagicSimple()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 256
    invoke-static {v11}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->udpateColorsMagicSimple([I)V

    goto :goto_0

    .line 259
    :cond_0
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->isNeedMagic()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 261
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/model/AppState;->isCustomizeBgAndColors:Z

    if-eqz v2, :cond_1

    .line 262
    iget-object v6, v1, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->muPdfDocument:Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;

    iget-wide v7, v1, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageHandle:J

    const/4 v13, -0x1

    const/4 v14, -0x1

    const/4 v12, -0x1

    move-object/from16 v10, p2

    invoke-static/range {v6 .. v14}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->renderPageSafe(Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;J[I[F[IIII)V

    .line 263
    invoke-static {v11}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->udpateColorsMagic([I)V

    goto :goto_0

    .line 265
    :cond_1
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->getBgColor()I

    move-result v2

    .line 266
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->isDayNotInvert:Z

    if-nez v3, :cond_2

    not-int v2, v2

    .line 269
    :cond_2
    invoke-static {v2}, Landroid/graphics/Color;->red(I)I

    move-result v12

    .line 270
    invoke-static {v2}, Landroid/graphics/Color;->green(I)I

    move-result v13

    .line 271
    invoke-static {v2}, Landroid/graphics/Color;->blue(I)I

    move-result v14

    .line 272
    iget-object v6, v1, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->muPdfDocument:Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;

    iget-wide v7, v1, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageHandle:J

    move-object/from16 v10, p2

    invoke-static/range {v6 .. v14}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->renderPageSafe(Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;J[I[F[IIII)V

    goto :goto_0

    .line 276
    :cond_3
    iget-object v6, v1, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->muPdfDocument:Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;

    iget-wide v7, v1, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageHandle:J

    const/4 v13, -0x1

    const/4 v14, -0x1

    const/4 v12, -0x1

    move-object/from16 v10, p2

    invoke-static/range {v6 .. v14}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->renderPageSafe(Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;J[I[F[IIII)V

    .line 279
    :cond_4
    :goto_0
    sget-boolean v2, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->isNeedBC:Z

    if-eqz v2, :cond_5

    .line 280
    invoke-static {v11, v5, v0}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->applyQuickContrastAndBrightness([III)V

    .line 288
    :cond_5
    new-instance v9, Lorg/ebookdroid/common/bitmaps/BitmapRef;

    sget-object v2, Lcom/foobnix/pdf/info/AppsConfig;->CURRENT_BITMAP_ARGB:Landroid/graphics/Bitmap$Config;

    invoke-static {v5, v0, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    const-wide/16 v3, 0x0

    invoke-direct {v9, v2, v3, v4}, Lorg/ebookdroid/common/bitmaps/BitmapRef;-><init>(Landroid/graphics/Bitmap;J)V

    .line 290
    invoke-virtual {v9}, Lorg/ebookdroid/common/bitmaps/BitmapRef;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v10

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/4 v12, 0x0

    move/from16 v16, v5

    move/from16 v17, v0

    move v13, v5

    invoke-virtual/range {v10 .. v17}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 291
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isMirrorImage:Z

    if-eqz v0, :cond_6

    .line 292
    new-instance v7, Landroid/graphics/Matrix;

    invoke-direct {v7}, Landroid/graphics/Matrix;-><init>()V

    const/high16 v0, -0x40800000    # -1.0f

    const/high16 v2, 0x3f800000    # 1.0f

    .line 293
    invoke-virtual {v7, v0, v2}, Landroid/graphics/Matrix;->preScale(FF)Z

    .line 294
    invoke-virtual {v9}, Lorg/ebookdroid/common/bitmaps/BitmapRef;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v2

    const/4 v4, 0x0

    const/4 v8, 0x0

    const/4 v3, 0x0

    move v5, v13

    move/from16 v6, v17

    invoke-static/range {v2 .. v8}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 295
    invoke-virtual {v9}, Lorg/ebookdroid/common/bitmaps/BitmapRef;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 296
    invoke-virtual {v9, v0}, Lorg/ebookdroid/common/bitmaps/BitmapRef;->setBitmap(Landroid/graphics/Bitmap;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 301
    :cond_6
    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-object v9

    .line 235
    :cond_7
    :try_start_1
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception v0

    .line 301
    sget-object v2, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 302
    throw v0
.end method

.method public renderBitmap(IILandroid/graphics/RectF;Z)Lorg/ebookdroid/common/bitmaps/BitmapRef;
    .locals 2

    .line 113
    invoke-direct {p0, p1, p2, p3}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->calculateFz(IILandroid/graphics/RectF;)[F

    move-result-object p3

    .line 114
    new-instance v0, Landroid/graphics/Rect;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1, p1, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {p0, v0, p3, p4}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->render(Landroid/graphics/Rect;[FZ)Lorg/ebookdroid/common/bitmaps/BitmapRef;

    move-result-object p1

    return-object p1
.end method

.method public renderBitmapSimple(IILandroid/graphics/RectF;)Lorg/ebookdroid/common/bitmaps/BitmapRef;
    .locals 2

    .line 119
    invoke-direct {p0, p1, p2, p3}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->calculateFz(IILandroid/graphics/RectF;)[F

    move-result-object p3

    .line 120
    new-instance v0, Landroid/graphics/Rect;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1, p1, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {p0, v0, p3}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->renderSimple(Landroid/graphics/Rect;[F)Lorg/ebookdroid/common/bitmaps/BitmapRef;

    move-result-object p1

    return-object p1
.end method

.method public renderSimple(Landroid/graphics/Rect;[F)Lorg/ebookdroid/common/bitmaps/BitmapRef;
    .locals 18

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const-string v2, "The page has been recycled before: "

    .line 201
    sget-object v3, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v3}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 205
    :try_start_0
    invoke-virtual {v1}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->isRecycled()Z

    move-result v3

    if-nez v3, :cond_0

    .line 209
    iget v2, v0, Landroid/graphics/Rect;->left:I

    .line 210
    iget v3, v0, Landroid/graphics/Rect;->top:I

    .line 211
    iget v4, v0, Landroid/graphics/Rect;->right:I

    .line 212
    iget v5, v0, Landroid/graphics/Rect;->bottom:I

    filled-new-array {v2, v3, v4, v5}, [I

    move-result-object v9

    .line 214
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v2

    .line 215
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    mul-int v3, v2, v0

    .line 217
    new-array v11, v3, [I

    .line 219
    iget-object v6, v1, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->muPdfDocument:Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;

    iget-wide v7, v1, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageHandle:J

    const/4 v13, -0x1

    const/4 v14, -0x1

    const/4 v12, -0x1

    move-object/from16 v10, p2

    invoke-static/range {v6 .. v14}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->renderPageSafe(Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;J[I[F[IIII)V

    .line 221
    const-string v3, "PDF page"

    sget-object v4, Lcom/foobnix/pdf/info/AppsConfig;->CURRENT_BITMAP_ARGB:Landroid/graphics/Bitmap$Config;

    invoke-static {v3, v2, v0, v4}, Lorg/ebookdroid/common/bitmaps/BitmapManager;->getBitmap(Ljava/lang/String;IILandroid/graphics/Bitmap$Config;)Lorg/ebookdroid/common/bitmaps/BitmapRef;

    move-result-object v3

    .line 222
    invoke-virtual {v3}, Lorg/ebookdroid/common/bitmaps/BitmapRef;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v10

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/4 v12, 0x0

    move/from16 v16, v2

    move/from16 v17, v0

    move v13, v2

    invoke-virtual/range {v10 .. v17}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 225
    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-object v3

    .line 206
    :cond_0
    :try_start_1
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception v0

    .line 225
    sget-object v2, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 226
    throw v0
.end method

.method public renderThumbnail(I)Landroid/graphics/Bitmap;
    .locals 2

    .line 125
    invoke-virtual {p0}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->getHeight()I

    move-result v1

    invoke-virtual {p0, p1, v0, v1}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->renderThumbnail(III)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method public renderThumbnail(III)Landroid/graphics/Bitmap;
    .locals 3

    .line 130
    new-instance v0, Landroid/graphics/RectF;

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v1, v2, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    int-to-float p3, p3

    int-to-float p2, p2

    div-float/2addr p3, p2

    .line 132
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "Render w"

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->getWidth()I

    move-result v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, " H "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p0}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->getHeight()I

    move-result v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, " "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    int-to-float v1, p1

    mul-float/2addr v1, p3

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    const-string p3, "TEST"

    invoke-static {p3, p2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    float-to-int p2, v1

    const/4 p3, 0x0

    .line 133
    invoke-virtual {p0, p1, p2, v0, p3}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->renderBitmap(IILandroid/graphics/RectF;Z)Lorg/ebookdroid/common/bitmaps/BitmapRef;

    move-result-object p1

    .line 134
    invoke-virtual {p1}, Lorg/ebookdroid/common/bitmaps/BitmapRef;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method public text()[[[[Lorg/ebookdroid/droids/mupdf/codec/TextChar;
    .locals 4

    .line 431
    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 433
    :try_start_0
    iget-wide v0, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->docHandle:J

    iget-wide v2, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageHandle:J

    invoke-static {v0, v1, v2, v3}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->text(JJ)[[[[Lorg/ebookdroid/droids/mupdf/codec/TextChar;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 438
    sget-object v1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-object v0

    :catchall_0
    move-exception v0

    const/4 v1, 0x0

    .line 435
    :try_start_1
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 438
    sget-object v0, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    const/4 v0, 0x0

    return-object v0

    :catchall_1
    move-exception v0

    sget-object v1, Lcom/foobnix/sys/TempHolder;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 439
    throw v0
.end method

.method public update(Landroid/graphics/RectF;)V
    .locals 2

    .line 591
    iget v0, p1, Landroid/graphics/RectF;->left:F

    iget-object v1, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageBounds:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    sub-float/2addr v0, v1

    iget-object v1, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageBounds:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    div-float/2addr v0, v1

    iput v0, p1, Landroid/graphics/RectF;->left:F

    .line 592
    iget v0, p1, Landroid/graphics/RectF;->top:F

    iget-object v1, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageBounds:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    sub-float/2addr v0, v1

    iget-object v1, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageBounds:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    div-float/2addr v0, v1

    iput v0, p1, Landroid/graphics/RectF;->top:F

    .line 593
    iget v0, p1, Landroid/graphics/RectF;->right:F

    iget-object v1, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageBounds:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    sub-float/2addr v0, v1

    iget-object v1, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageBounds:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    div-float/2addr v0, v1

    iput v0, p1, Landroid/graphics/RectF;->right:F

    .line 594
    iget v0, p1, Landroid/graphics/RectF;->bottom:F

    iget-object v1, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageBounds:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    sub-float/2addr v0, v1

    iget-object v1, p0, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->pageBounds:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    div-float/2addr v0, v1

    iput v0, p1, Landroid/graphics/RectF;->bottom:F

    return-void
.end method

.method public update(Lorg/ebookdroid/droids/mupdf/codec/TextWord;)V
    .locals 0

    .line 586
    invoke-virtual {p1, p1}, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->setOriginal(Landroid/graphics/RectF;)V

    .line 587
    invoke-virtual {p0, p1}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfPage;->update(Landroid/graphics/RectF;)V

    return-void
.end method
