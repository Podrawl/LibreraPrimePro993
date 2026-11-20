.class public Lorg/ebookdroid/core/PageTreeNode;
.super Ljava/lang/Object;
.source "PageTreeNode.java"

# interfaces
.implements Lorg/ebookdroid/core/DecodeService$DecodeCallback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/ebookdroid/core/PageTreeNode$BitmapHolder;
    }
.end annotation


# instance fields
.field bitmapZoom:F

.field croppedBounds:Landroid/graphics/RectF;

.field final decodingNow:Ljava/util/concurrent/atomic/AtomicBoolean;

.field final fullId:Ljava/lang/String;

.field final holder:Lorg/ebookdroid/core/PageTreeNode$BitmapHolder;

.field final id:I

.field final level:Lorg/ebookdroid/core/PageTreeLevel;

.field final page:Lorg/ebookdroid/core/Page;

.field final pageSliceBounds:Landroid/graphics/RectF;

.field final parent:Lorg/ebookdroid/core/PageTreeNode;

.field final shortId:Ljava/lang/String;


# direct methods
.method constructor <init>(Lorg/ebookdroid/core/Page;)V
    .locals 4

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lorg/ebookdroid/core/PageTreeNode;->decodingNow:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 36
    new-instance v0, Lorg/ebookdroid/core/PageTreeNode$BitmapHolder;

    invoke-direct {v0, p0}, Lorg/ebookdroid/core/PageTreeNode$BitmapHolder;-><init>(Lorg/ebookdroid/core/PageTreeNode;)V

    iput-object v0, p0, Lorg/ebookdroid/core/PageTreeNode;->holder:Lorg/ebookdroid/core/PageTreeNode$BitmapHolder;

    const/high16 v0, 0x3f800000    # 1.0f

    .line 40
    iput v0, p0, Lorg/ebookdroid/core/PageTreeNode;->bitmapZoom:F

    const/4 v0, 0x0

    .line 41
    iput-object v0, p0, Lorg/ebookdroid/core/PageTreeNode;->croppedBounds:Landroid/graphics/RectF;

    .line 44
    iput-object p1, p0, Lorg/ebookdroid/core/PageTreeNode;->page:Lorg/ebookdroid/core/Page;

    .line 45
    iput-object v0, p0, Lorg/ebookdroid/core/PageTreeNode;->parent:Lorg/ebookdroid/core/PageTreeNode;

    const/4 v1, 0x0

    .line 46
    iput v1, p0, Lorg/ebookdroid/core/PageTreeNode;->id:I

    .line 47
    sget-object v1, Lorg/ebookdroid/core/PageTreeLevel;->ROOT:Lorg/ebookdroid/core/PageTreeLevel;

    iput-object v1, p0, Lorg/ebookdroid/core/PageTreeNode;->level:Lorg/ebookdroid/core/PageTreeLevel;

    .line 48
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p1, Lorg/ebookdroid/core/Page;->index:Lorg/ebookdroid/core/PageIndex;

    iget v2, v2, Lorg/ebookdroid/core/PageIndex;->viewIndex:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":0"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lorg/ebookdroid/core/PageTreeNode;->shortId:Ljava/lang/String;

    .line 49
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p1, Lorg/ebookdroid/core/Page;->index:Lorg/ebookdroid/core/PageIndex;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lorg/ebookdroid/core/PageTreeNode;->fullId:Ljava/lang/String;

    .line 50
    iget-object p1, p1, Lorg/ebookdroid/core/Page;->type:Lorg/ebookdroid/common/settings/types/PageType;

    invoke-virtual {p1}, Lorg/ebookdroid/common/settings/types/PageType;->getInitialRect()Landroid/graphics/RectF;

    move-result-object p1

    iput-object p1, p0, Lorg/ebookdroid/core/PageTreeNode;->pageSliceBounds:Landroid/graphics/RectF;

    .line 51
    iput-object v0, p0, Lorg/ebookdroid/core/PageTreeNode;->croppedBounds:Landroid/graphics/RectF;

    return-void
.end method

.method constructor <init>(Lorg/ebookdroid/core/Page;Lorg/ebookdroid/core/PageTreeNode;ILandroid/graphics/RectF;)V
    .locals 2

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lorg/ebookdroid/core/PageTreeNode;->decodingNow:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 36
    new-instance v0, Lorg/ebookdroid/core/PageTreeNode$BitmapHolder;

    invoke-direct {v0, p0}, Lorg/ebookdroid/core/PageTreeNode$BitmapHolder;-><init>(Lorg/ebookdroid/core/PageTreeNode;)V

    iput-object v0, p0, Lorg/ebookdroid/core/PageTreeNode;->holder:Lorg/ebookdroid/core/PageTreeNode$BitmapHolder;

    const/high16 v0, 0x3f800000    # 1.0f

    .line 40
    iput v0, p0, Lorg/ebookdroid/core/PageTreeNode;->bitmapZoom:F

    const/4 v0, 0x0

    .line 41
    iput-object v0, p0, Lorg/ebookdroid/core/PageTreeNode;->croppedBounds:Landroid/graphics/RectF;

    .line 55
    iput-object p1, p0, Lorg/ebookdroid/core/PageTreeNode;->page:Lorg/ebookdroid/core/Page;

    .line 56
    iput-object p2, p0, Lorg/ebookdroid/core/PageTreeNode;->parent:Lorg/ebookdroid/core/PageTreeNode;

    .line 57
    iput p3, p0, Lorg/ebookdroid/core/PageTreeNode;->id:I

    .line 58
    iget-object v0, p2, Lorg/ebookdroid/core/PageTreeNode;->level:Lorg/ebookdroid/core/PageTreeLevel;

    iget-object v0, v0, Lorg/ebookdroid/core/PageTreeLevel;->next:Lorg/ebookdroid/core/PageTreeLevel;

    iput-object v0, p0, Lorg/ebookdroid/core/PageTreeNode;->level:Lorg/ebookdroid/core/PageTreeLevel;

    .line 59
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p1, Lorg/ebookdroid/core/Page;->index:Lorg/ebookdroid/core/PageIndex;

    iget v1, v1, Lorg/ebookdroid/core/PageIndex;->viewIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/ebookdroid/core/PageTreeNode;->shortId:Ljava/lang/String;

    .line 60
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p1, p1, Lorg/ebookdroid/core/Page;->index:Lorg/ebookdroid/core/PageIndex;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/ebookdroid/core/PageTreeNode;->fullId:Ljava/lang/String;

    .line 61
    invoke-static {p4, p2}, Lorg/ebookdroid/core/PageTreeNode;->evaluatePageSliceBounds(Landroid/graphics/RectF;Lorg/ebookdroid/core/PageTreeNode;)Landroid/graphics/RectF;

    move-result-object p1

    iput-object p1, p0, Lorg/ebookdroid/core/PageTreeNode;->pageSliceBounds:Landroid/graphics/RectF;

    .line 62
    invoke-static {p4, p2}, Lorg/ebookdroid/core/PageTreeNode;->evaluateCroppedPageSliceBounds(Landroid/graphics/RectF;Lorg/ebookdroid/core/PageTreeNode;)Landroid/graphics/RectF;

    move-result-object p1

    iput-object p1, p0, Lorg/ebookdroid/core/PageTreeNode;->croppedBounds:Landroid/graphics/RectF;

    return-void
.end method

.method public static evaluateCroppedPageSliceBounds(Landroid/graphics/RectF;Lorg/ebookdroid/core/PageTreeNode;)Landroid/graphics/RectF;
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 163
    :cond_0
    iget-object v1, p1, Lorg/ebookdroid/core/PageTreeNode;->croppedBounds:Landroid/graphics/RectF;

    if-nez v1, :cond_1

    .line 164
    iget-object v1, p1, Lorg/ebookdroid/core/PageTreeNode;->pageSliceBounds:Landroid/graphics/RectF;

    iget-object v2, p1, Lorg/ebookdroid/core/PageTreeNode;->parent:Lorg/ebookdroid/core/PageTreeNode;

    invoke-static {v1, v2}, Lorg/ebookdroid/core/PageTreeNode;->evaluateCroppedPageSliceBounds(Landroid/graphics/RectF;Lorg/ebookdroid/core/PageTreeNode;)Landroid/graphics/RectF;

    move-result-object v1

    iput-object v1, p1, Lorg/ebookdroid/core/PageTreeNode;->croppedBounds:Landroid/graphics/RectF;

    if-nez v1, :cond_1

    return-object v0

    .line 170
    :cond_1
    invoke-static {}, Lorg/emdev/utils/MatrixUtils;->get()Landroid/graphics/Matrix;

    move-result-object v0

    .line 172
    iget-object v1, p1, Lorg/ebookdroid/core/PageTreeNode;->croppedBounds:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    iget-object v2, p1, Lorg/ebookdroid/core/PageTreeNode;->croppedBounds:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 173
    iget-object v1, p1, Lorg/ebookdroid/core/PageTreeNode;->croppedBounds:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    iget-object p1, p1, Lorg/ebookdroid/core/PageTreeNode;->croppedBounds:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->top:F

    invoke-virtual {v0, v1, p1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 174
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    .line 175
    invoke-virtual {v0, p1, p0}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    return-object p1
.end method

.method public static evaluatePageSliceBounds(Landroid/graphics/RectF;Lorg/ebookdroid/core/PageTreeNode;)Landroid/graphics/RectF;
    .locals 3

    .line 150
    invoke-static {}, Lorg/emdev/utils/MatrixUtils;->get()Landroid/graphics/Matrix;

    move-result-object v0

    .line 152
    iget-object v1, p1, Lorg/ebookdroid/core/PageTreeNode;->pageSliceBounds:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    iget-object v2, p1, Lorg/ebookdroid/core/PageTreeNode;->pageSliceBounds:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 153
    iget-object v1, p1, Lorg/ebookdroid/core/PageTreeNode;->pageSliceBounds:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    iget-object p1, p1, Lorg/ebookdroid/core/PageTreeNode;->pageSliceBounds:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->top:F

    invoke-virtual {v0, v1, p1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 154
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    .line 155
    invoke-virtual {v0, p1, p0}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    return-object p1
.end method


# virtual methods
.method public decodeComplete(Lorg/ebookdroid/core/codec/CodecPage;Lorg/ebookdroid/common/bitmaps/BitmapRef;Landroid/graphics/Rect;Landroid/graphics/RectF;)V
    .locals 0

    if-eqz p2, :cond_1

    if-nez p3, :cond_0

    goto :goto_0

    .line 109
    :cond_0
    :try_start_0
    iget-object p1, p0, Lorg/ebookdroid/core/PageTreeNode;->holder:Lorg/ebookdroid/core/PageTreeNode$BitmapHolder;

    iget-object p4, p0, Lorg/ebookdroid/core/PageTreeNode;->fullId:Ljava/lang/String;

    invoke-virtual {p1, p4, p2, p3}, Lorg/ebookdroid/core/PageTreeNode$BitmapHolder;->reuse(Ljava/lang/String;Lorg/ebookdroid/common/bitmaps/BitmapRef;Landroid/graphics/Rect;)Lorg/ebookdroid/common/bitmaps/Bitmaps;

    move-result-object p1

    .line 111
    new-instance p4, Lorg/ebookdroid/core/PageTreeNode$2;

    invoke-direct {p4, p0, p1, p3}, Lorg/ebookdroid/core/PageTreeNode$2;-><init>(Lorg/ebookdroid/core/PageTreeNode;Lorg/ebookdroid/common/bitmaps/Bitmaps;Landroid/graphics/Rect;)V

    .line 129
    iget-object p1, p0, Lorg/ebookdroid/core/PageTreeNode;->page:Lorg/ebookdroid/core/Page;

    iget-object p1, p1, Lorg/ebookdroid/core/Page;->base:Lorg/ebookdroid/ui/viewer/IActivityController;

    invoke-interface {p1}, Lorg/ebookdroid/ui/viewer/IActivityController;->getActivity()Landroid/app/Activity;

    move-result-object p1

    invoke-virtual {p1, p4}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 141
    invoke-static {p2}, Lorg/ebookdroid/common/bitmaps/BitmapManager;->release(Lorg/ebookdroid/common/bitmaps/BitmapRef;)V

    return-void

    .line 99
    :cond_1
    :goto_0
    :try_start_1
    iget-object p1, p0, Lorg/ebookdroid/core/PageTreeNode;->page:Lorg/ebookdroid/core/Page;

    iget-object p1, p1, Lorg/ebookdroid/core/Page;->base:Lorg/ebookdroid/ui/viewer/IActivityController;

    invoke-interface {p1}, Lorg/ebookdroid/ui/viewer/IActivityController;->getActivity()Landroid/app/Activity;

    move-result-object p1

    new-instance p3, Lorg/ebookdroid/core/PageTreeNode$1;

    invoke-direct {p3, p0}, Lorg/ebookdroid/core/PageTreeNode$1;-><init>(Lorg/ebookdroid/core/PageTreeNode;)V

    invoke-virtual {p1, p3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_1
    .catch Ljava/lang/OutOfMemoryError; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 141
    invoke-static {p2}, Lorg/ebookdroid/common/bitmaps/BitmapManager;->release(Lorg/ebookdroid/common/bitmaps/BitmapRef;)V

    return-void

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception p1

    .line 131
    :try_start_2
    invoke-virtual {p1}, Ljava/lang/OutOfMemoryError;->printStackTrace()V

    .line 133
    iget-object p1, p0, Lorg/ebookdroid/core/PageTreeNode;->page:Lorg/ebookdroid/core/Page;

    iget-object p1, p1, Lorg/ebookdroid/core/Page;->base:Lorg/ebookdroid/ui/viewer/IActivityController;

    invoke-interface {p1}, Lorg/ebookdroid/ui/viewer/IActivityController;->getActivity()Landroid/app/Activity;

    move-result-object p1

    new-instance p3, Lorg/ebookdroid/core/PageTreeNode$3;

    invoke-direct {p3, p0}, Lorg/ebookdroid/core/PageTreeNode$3;-><init>(Lorg/ebookdroid/core/PageTreeNode;)V

    invoke-virtual {p1, p3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 141
    invoke-static {p2}, Lorg/ebookdroid/common/bitmaps/BitmapManager;->release(Lorg/ebookdroid/common/bitmaps/BitmapRef;)V

    return-void

    :goto_1
    invoke-static {p2}, Lorg/ebookdroid/common/bitmaps/BitmapManager;->release(Lorg/ebookdroid/common/bitmaps/BitmapRef;)V

    .line 142
    throw p1
.end method

.method protected decodePageTreeNode(Ljava/util/List;Lorg/ebookdroid/core/ViewState;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/PageTreeNode;",
            ">;",
            "Lorg/ebookdroid/core/ViewState;",
            ")V"
        }
    .end annotation

    .line 76
    iget-object v0, p0, Lorg/ebookdroid/core/PageTreeNode;->decodingNow:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 77
    iget p2, p2, Lorg/ebookdroid/core/ViewState;->zoom:F

    iput p2, p0, Lorg/ebookdroid/core/PageTreeNode;->bitmapZoom:F

    .line 78
    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 191
    :cond_0
    instance-of v1, p1, Lorg/ebookdroid/core/PageTreeNode;

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    .line 192
    check-cast p1, Lorg/ebookdroid/core/PageTreeNode;

    .line 193
    iget-object v1, p0, Lorg/ebookdroid/core/PageTreeNode;->page:Lorg/ebookdroid/core/Page;

    if-nez v1, :cond_2

    .line 194
    iget-object p1, p1, Lorg/ebookdroid/core/PageTreeNode;->page:Lorg/ebookdroid/core/Page;

    if-nez p1, :cond_1

    return v0

    :cond_1
    return v2

    .line 196
    :cond_2
    iget-object v1, v1, Lorg/ebookdroid/core/Page;->index:Lorg/ebookdroid/core/PageIndex;

    iget v1, v1, Lorg/ebookdroid/core/PageIndex;->viewIndex:I

    iget-object v3, p1, Lorg/ebookdroid/core/PageTreeNode;->page:Lorg/ebookdroid/core/Page;

    iget-object v3, v3, Lorg/ebookdroid/core/Page;->index:Lorg/ebookdroid/core/PageIndex;

    iget v3, v3, Lorg/ebookdroid/core/PageIndex;->viewIndex:I

    if-ne v1, v3, :cond_3

    iget-object v1, p0, Lorg/ebookdroid/core/PageTreeNode;->pageSliceBounds:Landroid/graphics/RectF;

    iget-object p1, p1, Lorg/ebookdroid/core/PageTreeNode;->pageSliceBounds:Landroid/graphics/RectF;

    .line 197
    invoke-virtual {v1, p1}, Landroid/graphics/RectF;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    return v0

    :cond_3
    return v2
.end method

.method protected finalize()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 67
    iget-object v0, p0, Lorg/ebookdroid/core/PageTreeNode;->holder:Lorg/ebookdroid/core/PageTreeNode$BitmapHolder;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/ebookdroid/core/PageTreeNode$BitmapHolder;->recycle(Ljava/util/List;)Z

    return-void
.end method

.method public getTargetRect(Landroid/graphics/RectF;)Landroid/graphics/RectF;
    .locals 2

    .line 146
    iget-object v0, p0, Lorg/ebookdroid/core/PageTreeNode;->page:Lorg/ebookdroid/core/Page;

    iget-object v0, v0, Lorg/ebookdroid/core/Page;->type:Lorg/ebookdroid/common/settings/types/PageType;

    iget-object v1, p0, Lorg/ebookdroid/core/PageTreeNode;->pageSliceBounds:Landroid/graphics/RectF;

    invoke-static {v0, p1, v1}, Lorg/ebookdroid/core/Page;->getTargetRect(Lorg/ebookdroid/common/settings/types/PageType;Landroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object p1

    return-object p1
.end method

.method public hashCode()I
    .locals 1

    .line 182
    iget-object v0, p0, Lorg/ebookdroid/core/PageTreeNode;->page:Lorg/ebookdroid/core/Page;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    iget-object v0, v0, Lorg/ebookdroid/core/Page;->index:Lorg/ebookdroid/core/PageIndex;

    iget v0, v0, Lorg/ebookdroid/core/PageIndex;->viewIndex:I

    return v0
.end method

.method public recycle(Ljava/util/List;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/ebookdroid/common/bitmaps/Bitmaps;",
            ">;)Z"
        }
    .end annotation

    .line 71
    const-string v0, "node recycling"

    invoke-virtual {p0, v0}, Lorg/ebookdroid/core/PageTreeNode;->stopDecodingThisNode(Ljava/lang/String;)V

    .line 72
    iget-object v0, p0, Lorg/ebookdroid/core/PageTreeNode;->holder:Lorg/ebookdroid/core/PageTreeNode$BitmapHolder;

    invoke-virtual {v0, p1}, Lorg/ebookdroid/core/PageTreeNode$BitmapHolder;->recycle(Ljava/util/List;)Z

    move-result p1

    return p1
.end method

.method stopDecodingThisNode(Ljava/lang/String;)V
    .locals 3

    .line 83
    iget-object v0, p0, Lorg/ebookdroid/core/PageTreeNode;->decodingNow:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_0

    if-eqz p1, :cond_0

    .line 85
    iget-object v0, p0, Lorg/ebookdroid/core/PageTreeNode;->page:Lorg/ebookdroid/core/Page;

    iget-object v0, v0, Lorg/ebookdroid/core/Page;->base:Lorg/ebookdroid/ui/viewer/IActivityController;

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IActivityController;->getDecodeService()Lorg/ebookdroid/core/DecodeService;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 87
    invoke-interface {v0, p0, p1}, Lorg/ebookdroid/core/DecodeService;->stopDecoding(Lorg/ebookdroid/core/PageTreeNode;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 205
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "PageTreeNode[id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 208
    iget-object v1, p0, Lorg/ebookdroid/core/PageTreeNode;->page:Lorg/ebookdroid/core/Page;

    iget-object v1, v1, Lorg/ebookdroid/core/Page;->index:Lorg/ebookdroid/core/PageIndex;

    iget v1, v1, Lorg/ebookdroid/core/PageIndex;->viewIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lorg/ebookdroid/core/PageTreeNode;->id:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 209
    const-string v1, ", rect="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 210
    iget-object v1, p0, Lorg/ebookdroid/core/PageTreeNode;->pageSliceBounds:Landroid/graphics/RectF;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 211
    const-string v1, ", hasBitmap="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 212
    iget-object v1, p0, Lorg/ebookdroid/core/PageTreeNode;->holder:Lorg/ebookdroid/core/PageTreeNode$BitmapHolder;

    invoke-virtual {v1}, Lorg/ebookdroid/core/PageTreeNode$BitmapHolder;->hasBitmaps()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 214
    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 215
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
