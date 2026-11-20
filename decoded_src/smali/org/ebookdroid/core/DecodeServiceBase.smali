.class public Lorg/ebookdroid/core/DecodeServiceBase;
.super Ljava/lang/Object;
.source "DecodeServiceBase.java"

# interfaces
.implements Lorg/ebookdroid/core/DecodeService;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;,
        Lorg/ebookdroid/core/DecodeServiceBase$Task;,
        Lorg/ebookdroid/core/DecodeServiceBase$AddAnnotationTask;,
        Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;,
        Lorg/ebookdroid/core/DecodeServiceBase$ShutdownTask;,
        Lorg/ebookdroid/core/DecodeServiceBase$TaskComparator;
    }
.end annotation


# static fields
.field static final TASK_ID_SEQ:Ljava/util/concurrent/atomic/AtomicLong;


# instance fields
.field final codecContext:Lorg/ebookdroid/core/codec/CodecContext;

.field private codecDocument:Lorg/ebookdroid/core/codec/CodecDocument;

.field final decodingTasks:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lorg/ebookdroid/core/PageTreeNode;",
            "Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;",
            ">;"
        }
    .end annotation
.end field

.field executor:Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;

.field final isRecycled:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private pages:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lorg/ebookdroid/core/codec/CodecPageHolder;",
            ">;"
        }
    .end annotation
.end field

.field final tasks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/DecodeServiceBase$Task;",
            ">;"
        }
    .end annotation
.end field

.field private view:Lorg/ebookdroid/ui/viewer/IView;

.field final viewState:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Lorg/ebookdroid/core/ViewState;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$fgetcodecDocument(Lorg/ebookdroid/core/DecodeServiceBase;)Lorg/ebookdroid/core/codec/CodecDocument;
    .locals 0

    iget-object p0, p0, Lorg/ebookdroid/core/DecodeServiceBase;->codecDocument:Lorg/ebookdroid/core/codec/CodecDocument;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetpages(Lorg/ebookdroid/core/DecodeServiceBase;)Ljava/util/Map;
    .locals 0

    iget-object p0, p0, Lorg/ebookdroid/core/DecodeServiceBase;->pages:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputcodecDocument(Lorg/ebookdroid/core/DecodeServiceBase;Lorg/ebookdroid/core/codec/CodecDocument;)V
    .locals 0

    iput-object p1, p0, Lorg/ebookdroid/core/DecodeServiceBase;->codecDocument:Lorg/ebookdroid/core/codec/CodecDocument;

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 54
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lorg/ebookdroid/core/DecodeServiceBase;->TASK_ID_SEQ:Ljava/util/concurrent/atomic/AtomicLong;

    return-void
.end method

.method public constructor <init>(Lorg/ebookdroid/core/codec/CodecContext;Lorg/ebookdroid/ui/viewer/IView;)V
    .locals 1

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase;->isRecycled:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 58
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    iput-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase;->viewState:Ljava/util/concurrent/atomic/AtomicReference;

    .line 59
    new-instance v0, Ljava/util/IdentityHashMap;

    invoke-direct {v0}, Ljava/util/IdentityHashMap;-><init>()V

    iput-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase;->decodingTasks:Ljava/util/Map;

    .line 60
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase;->tasks:Ljava/util/List;

    .line 61
    new-instance v0, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;

    invoke-direct {v0, p0}, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;-><init>(Lorg/ebookdroid/core/DecodeServiceBase;)V

    iput-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase;->executor:Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;

    .line 63
    new-instance v0, Lorg/ebookdroid/core/DecodeServiceBase$1;

    invoke-direct {v0, p0}, Lorg/ebookdroid/core/DecodeServiceBase$1;-><init>(Lorg/ebookdroid/core/DecodeServiceBase;)V

    iput-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase;->pages:Ljava/util/Map;

    .line 87
    iput-object p1, p0, Lorg/ebookdroid/core/DecodeServiceBase;->codecContext:Lorg/ebookdroid/core/codec/CodecContext;

    .line 88
    iput-object p2, p0, Lorg/ebookdroid/core/DecodeServiceBase;->view:Lorg/ebookdroid/ui/viewer/IView;

    return-void
.end method

.method private declared-synchronized getPageHolder(JI)Lorg/ebookdroid/core/codec/CodecPageHolder;
    .locals 2

    monitor-enter p0

    .line 449
    :try_start_0
    invoke-virtual {p0}, Lorg/ebookdroid/core/DecodeServiceBase;->getPages()Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 450
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Map$Entry;

    .line 451
    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 452
    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/ebookdroid/core/codec/CodecPageHolder;

    const-wide/16 v0, -0x1

    .line 453
    invoke-virtual {p2, v0, v1}, Lorg/ebookdroid/core/codec/CodecPageHolder;->isInvalid(J)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 454
    invoke-interface {p1}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    .line 458
    :cond_1
    invoke-virtual {p0}, Lorg/ebookdroid/core/DecodeServiceBase;->getPages()Ljava/util/Map;

    move-result-object p1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/ebookdroid/core/codec/CodecPageHolder;

    if-nez p1, :cond_2

    .line 460
    new-instance p1, Lorg/ebookdroid/core/codec/CodecPageHolder;

    iget-object p2, p0, Lorg/ebookdroid/core/DecodeServiceBase;->codecDocument:Lorg/ebookdroid/core/codec/CodecDocument;

    invoke-direct {p1, p2, p3}, Lorg/ebookdroid/core/codec/CodecPageHolder;-><init>(Lorg/ebookdroid/core/codec/CodecDocument;I)V

    .line 461
    invoke-virtual {p0}, Lorg/ebookdroid/core/DecodeServiceBase;->getPages()Ljava/util/Map;

    move-result-object p2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-interface {p2, p3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 465
    :cond_2
    iget-object p2, p0, Lorg/ebookdroid/core/DecodeServiceBase;->codecContext:Lorg/ebookdroid/core/codec/CodecContext;

    invoke-interface {p2}, Lorg/ebookdroid/core/codec/CodecContext;->isParallelPageAccessAvailable()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 469
    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method


# virtual methods
.method abortDecoding(Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;Lorg/ebookdroid/core/codec/CodecPage;Lorg/ebookdroid/common/bitmaps/BitmapRef;)V
    .locals 8

    .line 440
    iget-object v0, p1, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->node:Lorg/ebookdroid/core/PageTreeNode;

    const-string v1, "failed"

    invoke-virtual {p0, v0, v1}, Lorg/ebookdroid/core/DecodeServiceBase;->stopDecoding(Lorg/ebookdroid/core/PageTreeNode;Ljava/lang/String;)V

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    .line 441
    invoke-virtual/range {v2 .. v7}, Lorg/ebookdroid/core/DecodeServiceBase;->updateImage(Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;Lorg/ebookdroid/core/codec/CodecPage;Lorg/ebookdroid/common/bitmaps/BitmapRef;Landroid/graphics/Rect;Landroid/graphics/RectF;)V

    return-void
.end method

.method public addAnnotation(Ljava/util/Map;IFFLcom/foobnix/android/utils/ResultResponse;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Landroid/graphics/PointF;",
            ">;>;IFF",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/Annotation;",
            ">;>;>;)V"
        }
    .end annotation

    .line 158
    new-instance v0, Lorg/ebookdroid/core/DecodeServiceBase$AddAnnotationTask;

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Lorg/ebookdroid/core/DecodeServiceBase$AddAnnotationTask;-><init>(Lorg/ebookdroid/core/DecodeServiceBase;Ljava/util/Map;IFFLcom/foobnix/android/utils/ResultResponse;)V

    .line 159
    iget-object p1, v1, Lorg/ebookdroid/core/DecodeServiceBase;->executor:Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;

    invoke-virtual {p1, v0}, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->addAny(Lorg/ebookdroid/core/DecodeServiceBase$Task;)V

    return-void
.end method

.method checkCropping(Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;Lorg/ebookdroid/core/codec/CodecPage;)Landroid/graphics/RectF;
    .locals 7

    .line 373
    iget-object v0, p1, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->viewState:Lorg/ebookdroid/core/ViewState;

    iget-object v0, v0, Lorg/ebookdroid/core/ViewState;->book:Lcom/foobnix/model/AppBook;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    iget-object v0, p1, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->viewState:Lorg/ebookdroid/core/ViewState;

    iget-object v0, v0, Lorg/ebookdroid/core/ViewState;->book:Lcom/foobnix/model/AppBook;

    iget-boolean v0, v0, Lcom/foobnix/model/AppBook;->cp:Z

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 377
    :cond_0
    iget-object v0, p1, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->node:Lorg/ebookdroid/core/PageTreeNode;

    iget-object v0, v0, Lorg/ebookdroid/core/PageTreeNode;->croppedBounds:Landroid/graphics/RectF;

    if-eqz v0, :cond_1

    return-object v1

    .line 385
    :cond_1
    iget-object v0, p1, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->node:Lorg/ebookdroid/core/PageTreeNode;

    iget-object v0, v0, Lorg/ebookdroid/core/PageTreeNode;->page:Lorg/ebookdroid/core/Page;

    iget-object v0, v0, Lorg/ebookdroid/core/Page;->nodes:Lorg/ebookdroid/core/PageTree;

    iget-object v0, v0, Lorg/ebookdroid/core/PageTree;->root:Lorg/ebookdroid/core/PageTreeNode;

    .line 386
    iget-object v2, v0, Lorg/ebookdroid/core/PageTreeNode;->croppedBounds:Landroid/graphics/RectF;

    if-nez v2, :cond_2

    .line 387
    new-instance v1, Landroid/graphics/Rect;

    sget v2, Lorg/ebookdroid/core/crop/PageCropper;->MAX_WIDTH:I

    invoke-interface {p2}, Lorg/ebookdroid/core/codec/CodecPage;->getWidth()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    sget v3, Lorg/ebookdroid/core/crop/PageCropper;->MAX_HEIGHT:I

    invoke-interface {p2}, Lorg/ebookdroid/core/codec/CodecPage;->getHeight()I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/4 v4, 0x0

    invoke-direct {v1, v4, v4, v2, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 391
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "DJVU1-1"

    invoke-static {v3, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 392
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v2

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v3

    new-instance v4, Landroid/graphics/RectF;

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v4, v5, v5, v6, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-interface {p2, v2, v3, v4}, Lorg/ebookdroid/core/codec/CodecPage;->renderBitmapSimple(IILandroid/graphics/RectF;)Lorg/ebookdroid/common/bitmaps/BitmapRef;

    move-result-object v2

    .line 395
    invoke-interface {p2}, Lorg/ebookdroid/core/codec/CodecPage;->getWidth()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {p2}, Lorg/ebookdroid/core/codec/CodecPage;->getHeight()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "DJVU1-1a"

    invoke-static {v4, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 396
    invoke-virtual {v2}, Lorg/ebookdroid/common/bitmaps/BitmapRef;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2}, Lorg/ebookdroid/common/bitmaps/BitmapRef;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "DJVU1-1b"

    invoke-static {v4, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 398
    invoke-virtual {v2}, Lorg/ebookdroid/common/bitmaps/BitmapRef;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v3

    new-instance v4, Landroid/graphics/RectF;

    invoke-direct {v4, v5, v5, v6, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-static {v3, v1, v4}, Lorg/ebookdroid/core/crop/PageCropper;->getCropBounds(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object v1

    iput-object v1, v0, Lorg/ebookdroid/core/PageTreeNode;->croppedBounds:Landroid/graphics/RectF;

    .line 399
    iget-object v1, v0, Lorg/ebookdroid/core/PageTreeNode;->croppedBounds:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    iget-object v3, v0, Lorg/ebookdroid/core/PageTreeNode;->croppedBounds:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    filled-new-array {v1, v3}, [Ljava/lang/Object;

    move-result-object v1

    const-string v3, "DJVU1-2"

    invoke-static {v3, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 401
    invoke-static {v2}, Lorg/ebookdroid/common/bitmaps/BitmapManager;->release(Lorg/ebookdroid/common/bitmaps/BitmapRef;)V

    .line 403
    iget-object v1, p1, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->viewState:Lorg/ebookdroid/core/ViewState;

    .line 404
    invoke-interface {p2}, Lorg/ebookdroid/core/codec/CodecPage;->getWidth()I

    move-result v2

    int-to-float v2, v2

    iget-object v3, v0, Lorg/ebookdroid/core/PageTreeNode;->croppedBounds:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    mul-float/2addr v2, v3

    .line 405
    invoke-interface {p2}, Lorg/ebookdroid/core/codec/CodecPage;->getHeight()I

    move-result p2

    int-to-float p2, p2

    iget-object v3, v0, Lorg/ebookdroid/core/PageTreeNode;->croppedBounds:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    mul-float/2addr p2, v3

    .line 407
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "DJVU1-3"

    invoke-static {v4, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 409
    iget-object v3, v1, Lorg/ebookdroid/core/ViewState;->book:Lcom/foobnix/model/AppBook;

    iget-object v4, p0, Lorg/ebookdroid/core/DecodeServiceBase;->codecDocument:Lorg/ebookdroid/core/codec/CodecDocument;

    invoke-interface {v4}, Lorg/ebookdroid/core/codec/CodecDocument;->getPageCount()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/foobnix/model/AppBook;->getCurrentPage(I)Lorg/ebookdroid/core/PageIndex;

    .line 410
    iget-object v3, v1, Lorg/ebookdroid/core/ViewState;->book:Lcom/foobnix/model/AppBook;

    iget v3, v3, Lcom/foobnix/model/AppBook;->x:F

    .line 411
    iget-object v3, v1, Lorg/ebookdroid/core/ViewState;->book:Lcom/foobnix/model/AppBook;

    iget v3, v3, Lcom/foobnix/model/AppBook;->y:F

    .line 413
    iget-object v3, v0, Lorg/ebookdroid/core/PageTreeNode;->page:Lorg/ebookdroid/core/Page;

    invoke-virtual {v3, v2, p2}, Lorg/ebookdroid/core/Page;->setAspectRatio(FF)Z

    .line 414
    iget-object p2, v1, Lorg/ebookdroid/core/ViewState;->ctrl:Lorg/ebookdroid/ui/viewer/IViewController;

    sget-object v1, Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;->PAGE_LOADED:Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;

    iget-object v2, p1, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->node:Lorg/ebookdroid/core/PageTreeNode;

    iget-object v2, v2, Lorg/ebookdroid/core/PageTreeNode;->page:Lorg/ebookdroid/core/Page;

    invoke-interface {p2, v1, v2}, Lorg/ebookdroid/ui/viewer/IViewController;->invalidatePageSizes(Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;Lorg/ebookdroid/core/Page;)V

    .line 416
    iget-object p2, v0, Lorg/ebookdroid/core/PageTreeNode;->page:Lorg/ebookdroid/core/Page;

    iget-object v1, p1, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->viewState:Lorg/ebookdroid/core/ViewState;

    iget v1, v1, Lorg/ebookdroid/core/ViewState;->zoom:F

    invoke-virtual {p2, v1}, Lorg/ebookdroid/core/Page;->getBounds(F)Landroid/graphics/RectF;

    move-result-object v1

    .line 421
    :cond_2
    iget-object p2, p1, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->node:Lorg/ebookdroid/core/PageTreeNode;

    if-eq p2, v0, :cond_3

    .line 422
    iget-object p2, p1, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->node:Lorg/ebookdroid/core/PageTreeNode;

    iget-object v0, p1, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->node:Lorg/ebookdroid/core/PageTreeNode;

    iget-object v0, v0, Lorg/ebookdroid/core/PageTreeNode;->pageSliceBounds:Landroid/graphics/RectF;

    iget-object p1, p1, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->node:Lorg/ebookdroid/core/PageTreeNode;

    iget-object p1, p1, Lorg/ebookdroid/core/PageTreeNode;->parent:Lorg/ebookdroid/core/PageTreeNode;

    invoke-static {v0, p1}, Lorg/ebookdroid/core/PageTreeNode;->evaluateCroppedPageSliceBounds(Landroid/graphics/RectF;Lorg/ebookdroid/core/PageTreeNode;)Landroid/graphics/RectF;

    move-result-object p1

    iput-object p1, p2, Lorg/ebookdroid/core/PageTreeNode;->croppedBounds:Landroid/graphics/RectF;

    :cond_3
    :goto_0
    return-object v1
.end method

.method public decodePage(Lorg/ebookdroid/core/ViewState;Lorg/ebookdroid/core/PageTreeNode;)V
    .locals 1

    .line 164
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase;->isRecycled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 168
    :cond_0
    new-instance v0, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;

    invoke-direct {v0, p0, p1, p2}, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;-><init>(Lorg/ebookdroid/core/DecodeServiceBase;Lorg/ebookdroid/core/ViewState;Lorg/ebookdroid/core/PageTreeNode;)V

    .line 169
    invoke-virtual {p0, p1}, Lorg/ebookdroid/core/DecodeServiceBase;->updateViewState(Lorg/ebookdroid/core/ViewState;)V

    .line 170
    iget-object p1, p0, Lorg/ebookdroid/core/DecodeServiceBase;->executor:Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;

    invoke-virtual {p1, v0}, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->add(Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;)V

    return-void
.end method

.method public deleteAnnotation(JIILcom/foobnix/android/utils/ResultResponse;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JII",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/Annotation;",
            ">;>;)V"
        }
    .end annotation

    .line 188
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase;->executor:Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;

    new-instance v1, Lorg/ebookdroid/core/DecodeServiceBase$3;

    const/4 v3, 0x0

    move-object v2, p0

    move-wide v4, p1

    move v8, p3

    move v6, p4

    move-object v7, p5

    invoke-direct/range {v1 .. v8}, Lorg/ebookdroid/core/DecodeServiceBase$3;-><init>(Lorg/ebookdroid/core/DecodeServiceBase;IJILcom/foobnix/android/utils/ResultResponse;I)V

    invoke-virtual {v0, v1}, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->addAny(Lorg/ebookdroid/core/DecodeServiceBase$Task;)V

    return-void
.end method

.method finishDecoding(Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;Lorg/ebookdroid/core/codec/CodecPage;Lorg/ebookdroid/common/bitmaps/BitmapRef;Landroid/graphics/Rect;Landroid/graphics/RectF;)V
    .locals 2

    .line 435
    iget-object v0, p1, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->node:Lorg/ebookdroid/core/PageTreeNode;

    const-string v1, "complete"

    invoke-virtual {p0, v0, v1}, Lorg/ebookdroid/core/DecodeServiceBase;->stopDecoding(Lorg/ebookdroid/core/PageTreeNode;Ljava/lang/String;)V

    .line 436
    invoke-virtual/range {p0 .. p5}, Lorg/ebookdroid/core/DecodeServiceBase;->updateImage(Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;Lorg/ebookdroid/core/codec/CodecPage;Lorg/ebookdroid/common/bitmaps/BitmapRef;Landroid/graphics/Rect;Landroid/graphics/RectF;)V

    return-void
.end method

.method public getAttachemnts()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 596
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase;->codecDocument:Lorg/ebookdroid/core/codec/CodecDocument;

    invoke-interface {v0}, Lorg/ebookdroid/core/codec/CodecDocument;->getMediaAttachments()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getBitmapConfig()Landroid/graphics/Bitmap$Config;
    .locals 1

    .line 130
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase;->codecContext:Lorg/ebookdroid/core/codec/CodecContext;

    invoke-interface {v0}, Lorg/ebookdroid/core/codec/CodecContext;->getBitmapConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v0

    return-object v0
.end method

.method protected getCacheSize()I
    .locals 3

    .line 521
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase;->viewState:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/ebookdroid/core/ViewState;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 524
    iget-object v2, v0, Lorg/ebookdroid/core/ViewState;->pages:Lorg/ebookdroid/core/ViewState$Pages;

    iget v2, v2, Lorg/ebookdroid/core/ViewState$Pages;->lastVisible:I

    iget-object v0, v0, Lorg/ebookdroid/core/ViewState;->pages:Lorg/ebookdroid/core/ViewState$Pages;

    iget v0, v0, Lorg/ebookdroid/core/ViewState$Pages;->firstVisible:I

    sub-int/2addr v2, v0

    add-int/2addr v2, v1

    goto :goto_0

    :cond_0
    move v2, v1

    .line 526
    :goto_0
    invoke-static {}, Lorg/ebookdroid/common/settings/CoreSettings;->getInstance()Lorg/ebookdroid/common/settings/CoreSettings;

    move-result-object v0

    iget v0, v0, Lorg/ebookdroid/common/settings/CoreSettings;->pagesInMemory:I

    if-nez v0, :cond_1

    return v1

    .line 527
    :cond_1
    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method public getCodecDocument()Lorg/ebookdroid/core/codec/CodecDocument;
    .locals 1

    .line 601
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase;->codecDocument:Lorg/ebookdroid/core/codec/CodecDocument;

    return-object v0
.end method

.method public getFooterNote(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 588
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase;->codecDocument:Lorg/ebookdroid/core/codec/CodecDocument;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lorg/ebookdroid/core/codec/CodecDocument;->getFootNotes()Ljava/util/Map;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 591
    :cond_0
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase;->codecDocument:Lorg/ebookdroid/core/codec/CodecDocument;

    invoke-interface {v0}, Lorg/ebookdroid/core/codec/CodecDocument;->getFootNotes()Ljava/util/Map;

    move-result-object v0

    invoke-static {p1, p2, v0}, Lcom/foobnix/android/utils/TxtUtils;->getFooterNote(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 589
    :cond_1
    :goto_0
    const-string p1, ""

    return-object p1
.end method

.method public getLinksForPage(I)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/PageLink;",
            ">;"
        }
    .end annotation

    .line 556
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase;->codecDocument:Lorg/ebookdroid/core/codec/CodecDocument;

    if-eqz v0, :cond_1

    invoke-interface {v0, p1}, Lorg/ebookdroid/core/codec/CodecDocument;->getPage(I)Lorg/ebookdroid/core/codec/CodecPage;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 559
    :cond_0
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase;->codecDocument:Lorg/ebookdroid/core/codec/CodecDocument;

    invoke-interface {v0, p1}, Lorg/ebookdroid/core/codec/CodecDocument;->getPage(I)Lorg/ebookdroid/core/codec/CodecPage;

    move-result-object p1

    invoke-interface {p1}, Lorg/ebookdroid/core/codec/CodecPage;->getPageLinks()Ljava/util/List;

    move-result-object p1

    return-object p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getOutline(Lcom/foobnix/android/utils/ResultResponse;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/OutlineLink;",
            ">;>;)V"
        }
    .end annotation

    .line 498
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase;->executor:Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;

    new-instance v1, Lorg/ebookdroid/core/DecodeServiceBase$6;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2, p1}, Lorg/ebookdroid/core/DecodeServiceBase$6;-><init>(Lorg/ebookdroid/core/DecodeServiceBase;ILcom/foobnix/android/utils/ResultResponse;)V

    invoke-virtual {v0, v1}, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->addAny(Lorg/ebookdroid/core/DecodeServiceBase$Task;)V

    return-void
.end method

.method getPage(I)Lorg/ebookdroid/core/codec/CodecPage;
    .locals 2

    const-wide/16 v0, -0x2

    .line 445
    invoke-direct {p0, v0, v1, p1}, Lorg/ebookdroid/core/DecodeServiceBase;->getPageHolder(JI)Lorg/ebookdroid/core/codec/CodecPageHolder;

    move-result-object p1

    invoke-virtual {p1, v0, v1}, Lorg/ebookdroid/core/codec/CodecPageHolder;->getPage(J)Lorg/ebookdroid/core/codec/CodecPage;

    move-result-object p1

    return-object p1
.end method

.method public getPageCount()I
    .locals 4

    .line 478
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase;->codecDocument:Lorg/ebookdroid/core/codec/CodecDocument;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lorg/ebookdroid/core/DecodeServiceBase;->view:Lorg/ebookdroid/ui/viewer/IView;

    invoke-interface {v1}, Lorg/ebookdroid/ui/viewer/IView;->getWidth()I

    move-result v1

    iget-object v2, p0, Lorg/ebookdroid/core/DecodeServiceBase;->view:Lorg/ebookdroid/ui/viewer/IView;

    invoke-interface {v2}, Lorg/ebookdroid/ui/viewer/IView;->getHeight()I

    move-result v2

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v3

    iget v3, v3, Lcom/foobnix/pdf/info/model/BookCSS;->fontSizeSp:I

    invoke-interface {v0, v1, v2, v3}, Lorg/ebookdroid/core/codec/CodecDocument;->getPageCount(III)I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getPageHTML(I)Ljava/lang/String;
    .locals 2

    .line 576
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase;->codecDocument:Lorg/ebookdroid/core/codec/CodecDocument;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 579
    :cond_0
    invoke-interface {v0, p1}, Lorg/ebookdroid/core/codec/CodecDocument;->getPage(I)Lorg/ebookdroid/core/codec/CodecPage;

    move-result-object p1

    if-nez p1, :cond_1

    return-object v1

    .line 583
    :cond_1
    invoke-interface {p1}, Lorg/ebookdroid/core/codec/CodecPage;->getPageHTML()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getPageInfo(I)Lorg/ebookdroid/core/codec/CodecPageInfo;
    .locals 1

    .line 148
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase;->codecDocument:Lorg/ebookdroid/core/codec/CodecDocument;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lorg/ebookdroid/core/codec/CodecDocument;->getPageInfo(I)Lorg/ebookdroid/core/codec/CodecPageInfo;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getPages()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lorg/ebookdroid/core/codec/CodecPageHolder;",
            ">;"
        }
    .end annotation

    .line 537
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase;->pages:Ljava/util/Map;

    return-object v0
.end method

.method public getPixelFormat()I
    .locals 3

    .line 93
    invoke-virtual {p0}, Lorg/ebookdroid/core/DecodeServiceBase;->getBitmapConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v0

    .line 94
    sget-object v1, Lorg/ebookdroid/core/DecodeServiceBase$7;->$SwitchMap$android$graphics$Bitmap$Config:[I

    invoke-virtual {v0}, Landroid/graphics/Bitmap$Config;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v2, 0x2

    if-eq v0, v2, :cond_0

    const/4 v0, 0x4

    return v0

    :cond_0
    return v1

    :cond_1
    const/16 v0, 0x8

    return v0
.end method

.method getScaledSize(Lorg/ebookdroid/core/PageTreeNode;FLandroid/graphics/RectF;Lorg/ebookdroid/core/codec/CodecPage;)Landroid/graphics/Rect;
    .locals 0

    if-eqz p3, :cond_0

    goto :goto_0

    .line 429
    :cond_0
    iget-object p3, p1, Lorg/ebookdroid/core/PageTreeNode;->page:Lorg/ebookdroid/core/Page;

    iget-object p3, p3, Lorg/ebookdroid/core/Page;->bounds:Landroid/graphics/RectF;

    :goto_0
    invoke-static {p3, p2}, Lorg/emdev/utils/MathUtils;->zoom(Landroid/graphics/RectF;F)Landroid/graphics/RectF;

    move-result-object p2

    .line 430
    iget-object p3, p1, Lorg/ebookdroid/core/PageTreeNode;->page:Lorg/ebookdroid/core/Page;

    iget-object p3, p3, Lorg/ebookdroid/core/Page;->type:Lorg/ebookdroid/common/settings/types/PageType;

    iget-object p1, p1, Lorg/ebookdroid/core/PageTreeNode;->pageSliceBounds:Landroid/graphics/RectF;

    invoke-static {p3, p2, p1}, Lorg/ebookdroid/core/Page;->getTargetRect(Lorg/ebookdroid/common/settings/types/PageType;Landroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object p1

    .line 431
    new-instance p2, Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result p3

    float-to-int p3, p3

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result p1

    float-to-int p1, p1

    const/4 p4, 0x0

    invoke-direct {p2, p4, p4, p3, p1}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object p2
.end method

.method public getTextForPage(I)[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;
    .locals 2

    .line 564
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase;->codecDocument:Lorg/ebookdroid/core/codec/CodecDocument;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 567
    :cond_0
    invoke-interface {v0, p1}, Lorg/ebookdroid/core/codec/CodecDocument;->getPage(I)Lorg/ebookdroid/core/codec/CodecPage;

    move-result-object p1

    if-nez p1, :cond_1

    return-object v1

    .line 571
    :cond_1
    invoke-interface {p1}, Lorg/ebookdroid/core/codec/CodecPage;->getText()[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    move-result-object p1

    return-object p1
.end method

.method public getUnifiedPageInfo()Lorg/ebookdroid/core/codec/CodecPageInfo;
    .locals 1

    .line 143
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase;->codecDocument:Lorg/ebookdroid/core/codec/CodecDocument;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lorg/ebookdroid/core/codec/CodecDocument;->getUnifiedPageInfo()Lorg/ebookdroid/core/codec/CodecPageInfo;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public declared-synchronized hasAnnotationChanges()Z
    .locals 1

    monitor-enter p0

    .line 106
    :try_start_0
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase;->codecDocument:Lorg/ebookdroid/core/codec/CodecDocument;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lorg/ebookdroid/core/codec/CodecDocument;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase;->codecDocument:Lorg/ebookdroid/core/codec/CodecDocument;

    invoke-interface {v0}, Lorg/ebookdroid/core/codec/CodecDocument;->hasChanges()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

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

.method public isPageSizeCacheable()Z
    .locals 1

    .line 532
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase;->codecContext:Lorg/ebookdroid/core/codec/CodecContext;

    invoke-interface {v0}, Lorg/ebookdroid/core/codec/CodecContext;->isPageSizeCacheable()Z

    move-result v0

    return v0
.end method

.method public open(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 135
    invoke-static {}, Lcom/foobnix/sys/ImageExtractor;->clearCodeDocument()V

    .line 136
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase;->codecContext:Lorg/ebookdroid/core/codec/CodecContext;

    invoke-interface {v0, p1, p2}, Lorg/ebookdroid/core/codec/CodecContext;->openDocument(Ljava/lang/String;Ljava/lang/String;)Lorg/ebookdroid/core/codec/CodecDocument;

    move-result-object p2

    iput-object p2, p0, Lorg/ebookdroid/core/DecodeServiceBase;->codecDocument:Lorg/ebookdroid/core/codec/CodecDocument;

    .line 137
    invoke-static {p2, p1}, Lcom/foobnix/sys/ImageExtractor;->init(Lorg/ebookdroid/core/codec/CodecDocument;Ljava/lang/String;)V

    return-void
.end method

.method performDecode(Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;)V
    .locals 11

    .line 292
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase;->executor:Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;

    invoke-virtual {v0, p1}, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->isTaskDead(Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    move-object v5, p0

    goto/16 :goto_5

    :cond_1
    const/4 v1, 0x0

    .line 303
    :try_start_0
    iget-wide v2, p1, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->id:J

    iget v0, p1, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->pageNumber:I

    invoke-direct {p0, v2, v3, v0}, Lorg/ebookdroid/core/DecodeServiceBase;->getPageHolder(JI)Lorg/ebookdroid/core/codec/CodecPageHolder;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 304
    :try_start_1
    iget-wide v3, p1, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->id:J

    invoke-virtual {v2, v3, v4}, Lorg/ebookdroid/core/codec/CodecPageHolder;->getPage(J)Lorg/ebookdroid/core/codec/CodecPage;

    move-result-object v7
    :try_end_1
    .catch Ljava/lang/OutOfMemoryError; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 305
    :try_start_2
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase;->executor:Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;

    invoke-virtual {v0, p1}, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->isTaskDead(Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;)Z

    move-result v0
    :try_end_2
    .catch Ljava/lang/OutOfMemoryError; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v0, :cond_2

    if-eqz v2, :cond_0

    .line 365
    invoke-virtual {v2}, Lorg/ebookdroid/core/codec/CodecPageHolder;->unlock()Z

    return-void

    .line 309
    :cond_2
    :try_start_3
    invoke-virtual {p0, p1, v7}, Lorg/ebookdroid/core/DecodeServiceBase;->checkCropping(Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;Lorg/ebookdroid/core/codec/CodecPage;)Landroid/graphics/RectF;

    move-result-object v10

    .line 310
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase;->executor:Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;

    invoke-virtual {v0, p1}, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->isTaskDead(Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;)Z

    move-result v0
    :try_end_3
    .catch Ljava/lang/OutOfMemoryError; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz v0, :cond_3

    if-eqz v2, :cond_0

    .line 365
    invoke-virtual {v2}, Lorg/ebookdroid/core/codec/CodecPageHolder;->unlock()Z

    return-void

    .line 314
    :cond_3
    :try_start_4
    iget-object v0, p1, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->node:Lorg/ebookdroid/core/PageTreeNode;

    iget-object v3, p1, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->viewState:Lorg/ebookdroid/core/ViewState;

    iget v3, v3, Lorg/ebookdroid/core/ViewState;->zoom:F

    invoke-virtual {p0, v0, v3, v10, v7}, Lorg/ebookdroid/core/DecodeServiceBase;->getScaledSize(Lorg/ebookdroid/core/PageTreeNode;FLandroid/graphics/RectF;Lorg/ebookdroid/core/codec/CodecPage;)Landroid/graphics/Rect;

    move-result-object v9

    .line 316
    iget-object v0, p1, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->node:Lorg/ebookdroid/core/PageTreeNode;

    iget-object v0, v0, Lorg/ebookdroid/core/PageTreeNode;->croppedBounds:Landroid/graphics/RectF;

    if-eqz v0, :cond_4

    iget-object v0, p1, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->node:Lorg/ebookdroid/core/PageTreeNode;

    iget-object v0, v0, Lorg/ebookdroid/core/PageTreeNode;->croppedBounds:Landroid/graphics/RectF;

    goto :goto_0

    :cond_4
    iget-object v0, p1, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->node:Lorg/ebookdroid/core/PageTreeNode;

    iget-object v0, v0, Lorg/ebookdroid/core/PageTreeNode;->pageSliceBounds:Landroid/graphics/RectF;

    .line 319
    :goto_0
    invoke-virtual {v9}, Landroid/graphics/Rect;->width()I

    move-result v3

    invoke-virtual {v9}, Landroid/graphics/Rect;->height()I

    move-result v4

    const/4 v5, 0x1

    invoke-interface {v7, v3, v4, v0, v5}, Lorg/ebookdroid/core/codec/CodecPage;->renderBitmap(IILandroid/graphics/RectF;Z)Lorg/ebookdroid/common/bitmaps/BitmapRef;

    move-result-object v8

    .line 322
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase;->executor:Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;

    invoke-virtual {v0, p1}, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->isTaskDead(Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 323
    invoke-static {v8}, Lorg/ebookdroid/common/bitmaps/BitmapManager;->release(Lorg/ebookdroid/common/bitmaps/BitmapRef;)V
    :try_end_4
    .catch Ljava/lang/OutOfMemoryError; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    if-eqz v2, :cond_0

    .line 365
    invoke-virtual {v2}, Lorg/ebookdroid/core/codec/CodecPageHolder;->unlock()Z

    return-void

    .line 327
    :cond_5
    :try_start_5
    iget-object v0, p1, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->node:Lorg/ebookdroid/core/PageTreeNode;

    iget-object v0, v0, Lorg/ebookdroid/core/PageTreeNode;->page:Lorg/ebookdroid/core/Page;

    iget-object v0, v0, Lorg/ebookdroid/core/Page;->links:Ljava/util/List;

    if-nez v0, :cond_6

    .line 328
    iget-object v0, p1, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->node:Lorg/ebookdroid/core/PageTreeNode;

    iget-object v0, v0, Lorg/ebookdroid/core/PageTreeNode;->page:Lorg/ebookdroid/core/Page;

    invoke-interface {v7}, Lorg/ebookdroid/core/codec/CodecPage;->getPageLinks()Ljava/util/List;

    move-result-object v3

    iput-object v3, v0, Lorg/ebookdroid/core/Page;->links:Ljava/util/List;

    .line 329
    iget-object v0, p1, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->node:Lorg/ebookdroid/core/PageTreeNode;

    iget-object v0, v0, Lorg/ebookdroid/core/PageTreeNode;->page:Lorg/ebookdroid/core/Page;

    iget-object v0, v0, Lorg/ebookdroid/core/Page;->links:Ljava/util/List;

    invoke-static {v0}, Lorg/emdev/utils/LengthUtils;->isNotEmpty(Ljava/util/Collection;)Z

    .line 334
    :cond_6
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase;->codecDocument:Lorg/ebookdroid/core/codec/CodecDocument;

    invoke-interface {v0}, Lorg/ebookdroid/core/codec/CodecDocument;->getBookType()Lorg/ebookdroid/BookType;

    move-result-object v0

    sget-object v3, Lorg/ebookdroid/BookType;->PDF:Lorg/ebookdroid/BookType;

    if-ne v0, v3, :cond_7

    iget-object v0, p1, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->node:Lorg/ebookdroid/core/PageTreeNode;

    iget-object v0, v0, Lorg/ebookdroid/core/PageTreeNode;->page:Lorg/ebookdroid/core/Page;

    iget-object v0, v0, Lorg/ebookdroid/core/Page;->annotations:Ljava/util/List;

    if-nez v0, :cond_7

    .line 335
    iget-object v0, p1, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->node:Lorg/ebookdroid/core/PageTreeNode;

    iget-object v0, v0, Lorg/ebookdroid/core/PageTreeNode;->page:Lorg/ebookdroid/core/Page;

    invoke-interface {v7}, Lorg/ebookdroid/core/codec/CodecPage;->getAnnotations()Ljava/util/List;

    move-result-object v3

    iput-object v3, v0, Lorg/ebookdroid/core/Page;->annotations:Ljava/util/List;

    .line 338
    :cond_7
    iget-object v0, p1, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->node:Lorg/ebookdroid/core/PageTreeNode;

    iget-object v0, v0, Lorg/ebookdroid/core/PageTreeNode;->page:Lorg/ebookdroid/core/Page;

    iget-object v0, v0, Lorg/ebookdroid/core/Page;->texts:[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    if-nez v0, :cond_8

    .line 339
    iget-object v0, p1, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->node:Lorg/ebookdroid/core/PageTreeNode;

    iget-object v0, v0, Lorg/ebookdroid/core/PageTreeNode;->page:Lorg/ebookdroid/core/Page;

    invoke-interface {v7}, Lorg/ebookdroid/core/codec/CodecPage;->getText()[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    move-result-object v3

    iput-object v3, v0, Lorg/ebookdroid/core/Page;->texts:[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;
    :try_end_5
    .catch Ljava/lang/OutOfMemoryError; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :cond_8
    move-object v5, p0

    move-object v6, p1

    .line 343
    :try_start_6
    invoke-virtual/range {v5 .. v10}, Lorg/ebookdroid/core/DecodeServiceBase;->finishDecoding(Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;Lorg/ebookdroid/core/codec/CodecPage;Lorg/ebookdroid/common/bitmaps/BitmapRef;Landroid/graphics/Rect;Landroid/graphics/RectF;)V
    :try_end_6
    .catch Ljava/lang/OutOfMemoryError; {:try_start_6 .. :try_end_6} :catch_3
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    if-eqz v2, :cond_b

    .line 365
    invoke-virtual {v2}, Lorg/ebookdroid/core/codec/CodecPageHolder;->unlock()Z

    return-void

    :catchall_0
    move-exception v0

    goto :goto_1

    :catchall_1
    move-exception v0

    move-object v5, p0

    move-object v6, p1

    goto :goto_1

    :catch_0
    move-object v5, p0

    move-object v6, p1

    goto :goto_3

    :catchall_2
    move-exception v0

    move-object v5, p0

    move-object v6, p1

    move-object v7, v1

    goto :goto_1

    :catch_1
    move-object v5, p0

    move-object v6, p1

    move-object v7, v1

    goto :goto_3

    :catchall_3
    move-exception v0

    move-object v5, p0

    move-object v6, p1

    move-object v2, v1

    move-object v7, v2

    .line 360
    :goto_1
    :try_start_7
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 361
    invoke-virtual {p0, v6, v7, v1}, Lorg/ebookdroid/core/DecodeServiceBase;->abortDecoding(Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;Lorg/ebookdroid/core/codec/CodecPage;Lorg/ebookdroid/common/bitmaps/BitmapRef;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    if-eqz v2, :cond_b

    .line 365
    :goto_2
    invoke-virtual {v2}, Lorg/ebookdroid/core/codec/CodecPageHolder;->unlock()Z

    goto :goto_5

    :catchall_4
    move-exception v0

    move-object p1, v0

    goto :goto_6

    :catch_2
    move-object v5, p0

    move-object v6, p1

    move-object v2, v1

    move-object v7, v2

    :catch_3
    :goto_3
    const/4 p1, 0x0

    .line 348
    :goto_4
    :try_start_8
    invoke-static {}, Lorg/ebookdroid/common/settings/CoreSettings;->getInstance()Lorg/ebookdroid/common/settings/CoreSettings;

    move-result-object v0

    iget v0, v0, Lorg/ebookdroid/common/settings/CoreSettings;->pagesInMemory:I

    if-gt p1, v0, :cond_9

    .line 349
    invoke-virtual {p0}, Lorg/ebookdroid/core/DecodeServiceBase;->getPages()Ljava/util/Map;

    move-result-object v0

    const v3, 0x7fffffff

    sub-int/2addr v3, p1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 p1, p1, 0x1

    goto :goto_4

    .line 351
    :cond_9
    invoke-virtual {p0}, Lorg/ebookdroid/core/DecodeServiceBase;->getPages()Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    if-eqz v7, :cond_a

    .line 353
    invoke-interface {v7}, Lorg/ebookdroid/core/codec/CodecPage;->recycle()V

    .line 358
    :cond_a
    invoke-virtual {p0, v6, v1, v1}, Lorg/ebookdroid/core/DecodeServiceBase;->abortDecoding(Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;Lorg/ebookdroid/core/codec/CodecPage;Lorg/ebookdroid/common/bitmaps/BitmapRef;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    if-eqz v2, :cond_b

    goto :goto_2

    :cond_b
    :goto_5
    return-void

    :goto_6
    if-eqz v2, :cond_c

    .line 365
    invoke-virtual {v2}, Lorg/ebookdroid/core/codec/CodecPageHolder;->unlock()Z

    .line 368
    :cond_c
    throw p1
.end method

.method public processTextForPages([Lorg/ebookdroid/core/Page;)V
    .locals 5

    .line 542
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    aget-object v2, p1, v1

    .line 543
    iget-object v3, p0, Lorg/ebookdroid/core/DecodeServiceBase;->isRecycled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_1

    .line 546
    :cond_0
    iget-object v3, v2, Lorg/ebookdroid/core/Page;->texts:[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    if-nez v3, :cond_1

    .line 547
    iget-object v3, p0, Lorg/ebookdroid/core/DecodeServiceBase;->codecDocument:Lorg/ebookdroid/core/codec/CodecDocument;

    iget-object v4, v2, Lorg/ebookdroid/core/Page;->index:Lorg/ebookdroid/core/PageIndex;

    iget v4, v4, Lorg/ebookdroid/core/PageIndex;->docIndex:I

    invoke-interface {v3, v4}, Lorg/ebookdroid/core/codec/CodecDocument;->getPage(I)Lorg/ebookdroid/core/codec/CodecPage;

    move-result-object v3

    .line 548
    invoke-interface {v3}, Lorg/ebookdroid/core/codec/CodecPage;->getText()[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    move-result-object v4

    iput-object v4, v2, Lorg/ebookdroid/core/Page;->texts:[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    .line 549
    invoke-interface {v3}, Lorg/ebookdroid/core/codec/CodecPage;->recycle()V

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method public recycle()V
    .locals 3

    .line 515
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase;->isRecycled:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 516
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase;->executor:Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;

    invoke-virtual {v0}, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->recycle()V

    :cond_0
    return-void
.end method

.method public restore()V
    .locals 2

    .line 619
    :try_start_0
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase;->executor:Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;

    iget-object v0, v0, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->run:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 622
    iput-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase;->executor:Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;

    .line 623
    new-instance v0, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;

    invoke-direct {v0, p0}, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;-><init>(Lorg/ebookdroid/core/DecodeServiceBase;)V

    iput-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase;->executor:Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;

    .line 624
    iget-object v0, v0, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->run:Ljava/util/concurrent/atomic/AtomicBoolean;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 625
    :try_start_1
    iget-object v1, p0, Lorg/ebookdroid/core/DecodeServiceBase;->executor:Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;

    iget-object v1, v1, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->run:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 626
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 628
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public saveAnnotations(Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 3

    .line 112
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase;->executor:Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;

    new-instance v1, Lorg/ebookdroid/core/DecodeServiceBase$2;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2, p1, p2}, Lorg/ebookdroid/core/DecodeServiceBase$2;-><init>(Lorg/ebookdroid/core/DecodeServiceBase;ILjava/lang/String;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->addAny(Lorg/ebookdroid/core/DecodeServiceBase$Task;)V

    return-void
.end method

.method public searchText(Ljava/lang/String;[Lorg/ebookdroid/core/Page;Lcom/foobnix/android/utils/ResultResponse;Ljava/lang/Runnable;II)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Lorg/ebookdroid/core/Page;",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/lang/Runnable;",
            "II)V"
        }
    .end annotation

    .line 202
    new-instance v0, Lorg/ebookdroid/core/DecodeServiceBase$4;

    const-string v2, "@T searchText"

    move-object v1, p0

    move-object v3, p1

    move-object v5, p2

    move-object v4, p3

    move-object v6, p4

    move v7, p5

    move v8, p6

    invoke-direct/range {v0 .. v8}, Lorg/ebookdroid/core/DecodeServiceBase$4;-><init>(Lorg/ebookdroid/core/DecodeServiceBase;Ljava/lang/String;Ljava/lang/String;Lcom/foobnix/android/utils/ResultResponse;[Lorg/ebookdroid/core/Page;Ljava/lang/Runnable;II)V

    .line 274
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public shutdown()V
    .locals 3

    const/4 v0, 0x0

    .line 607
    :try_start_0
    iget-object v1, p0, Lorg/ebookdroid/core/DecodeServiceBase;->executor:Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;

    iget-object v1, v1, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->run:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 608
    iget-object v1, p0, Lorg/ebookdroid/core/DecodeServiceBase;->executor:Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;

    iget-object v1, v1, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->run:Ljava/util/concurrent/atomic/AtomicBoolean;

    monitor-enter v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 609
    :try_start_1
    iget-object v2, p0, Lorg/ebookdroid/core/DecodeServiceBase;->executor:Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;

    iget-object v2, v2, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->run:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2}, Ljava/lang/Object;->notifyAll()V

    .line 610
    monitor-exit v1

    return-void

    :catchall_0
    move-exception v2

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v2
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    move-exception v1

    .line 612
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public stopDecoding(Lorg/ebookdroid/core/PageTreeNode;Ljava/lang/String;)V
    .locals 2

    .line 175
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase;->executor:Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1, p2}, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->stopDecoding(Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;Lorg/ebookdroid/core/PageTreeNode;Ljava/lang/String;)V

    return-void
.end method

.method public underlineText(I[Landroid/graphics/PointF;ILcom/foobnix/pdf/info/model/AnnotationType;Lcom/foobnix/android/utils/ResultResponse;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[",
            "Landroid/graphics/PointF;",
            "I",
            "Lcom/foobnix/pdf/info/model/AnnotationType;",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/Annotation;",
            ">;>;)V"
        }
    .end annotation

    .line 279
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase;->executor:Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;

    new-instance v1, Lorg/ebookdroid/core/DecodeServiceBase$5;

    const/4 v3, 0x0

    move-object v2, p0

    move v4, p1

    move-object v5, p2

    move v7, p3

    move-object v6, p4

    move-object v8, p5

    invoke-direct/range {v1 .. v8}, Lorg/ebookdroid/core/DecodeServiceBase$5;-><init>(Lorg/ebookdroid/core/DecodeServiceBase;II[Landroid/graphics/PointF;Lcom/foobnix/pdf/info/model/AnnotationType;ILcom/foobnix/android/utils/ResultResponse;)V

    invoke-virtual {v0, v1}, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->addAny(Lorg/ebookdroid/core/DecodeServiceBase$Task;)V

    return-void
.end method

.method public updateAnnotation(I[F[[Landroid/graphics/PointF;FF)V
    .locals 0

    if-eqz p3, :cond_0

    .line 181
    invoke-virtual {p0, p1}, Lorg/ebookdroid/core/DecodeServiceBase;->getPage(I)Lorg/ebookdroid/core/codec/CodecPage;

    move-result-object p1

    invoke-interface {p1, p2, p3, p4, p5}, Lorg/ebookdroid/core/codec/CodecPage;->addAnnotation([F[[Landroid/graphics/PointF;FF)V

    :cond_0
    return-void
.end method

.method updateImage(Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;Lorg/ebookdroid/core/codec/CodecPage;Lorg/ebookdroid/common/bitmaps/BitmapRef;Landroid/graphics/Rect;Landroid/graphics/RectF;)V
    .locals 0

    .line 473
    iget-object p1, p1, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->node:Lorg/ebookdroid/core/PageTreeNode;

    invoke-virtual {p1, p2, p3, p4, p5}, Lorg/ebookdroid/core/PageTreeNode;->decodeComplete(Lorg/ebookdroid/core/codec/CodecPage;Lorg/ebookdroid/common/bitmaps/BitmapRef;Landroid/graphics/Rect;Landroid/graphics/RectF;)V

    return-void
.end method

.method public updateViewState(Lorg/ebookdroid/core/ViewState;)V
    .locals 1

    .line 153
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase;->viewState:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    return-void
.end method
