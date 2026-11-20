.class public final Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;
.super Landroid/view/View;
.source "PdfSurfaceView.java"

# interfaces
.implements Lorg/ebookdroid/ui/viewer/IView;


# instance fields
.field protected align:Lorg/ebookdroid/common/settings/types/PageAlign;

.field protected final base:Lorg/ebookdroid/ui/viewer/IActivityController;

.field protected final scroller:Landroid/widget/Scroller;

.field viewState:Lorg/ebookdroid/core/ViewState;


# direct methods
.method public constructor <init>(Lorg/ebookdroid/ui/viewer/IActivityController;)V
    .locals 1

    .line 34
    invoke-interface {p1}, Lorg/ebookdroid/ui/viewer/IActivityController;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 35
    iput-object p1, p0, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->base:Lorg/ebookdroid/ui/viewer/IActivityController;

    .line 36
    new-instance p1, Landroid/widget/Scroller;

    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->scroller:Landroid/widget/Scroller;

    return-void
.end method

.method static synthetic access$001(Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;II)V
    .locals 0

    .line 24
    invoke-super {p0, p1, p2}, Landroid/view/View;->scrollTo(II)V

    return-void
.end method


# virtual methods
.method public continueScroll()V
    .locals 2

    .line 132
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->computeScrollOffset()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 133
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->getCurrX()I

    move-result v0

    iget-object v1, p0, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v1}, Landroid/widget/Scroller;->getCurrY()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->scrollTo(II)V

    :cond_0
    return-void
.end method

.method public forceFinishScroll()V
    .locals 2

    .line 144
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v0

    if-nez v0, :cond_0

    .line 145
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->scroller:Landroid/widget/Scroller;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Scroller;->forceFinished(Z)V

    :cond_0
    return-void
.end method

.method public getBase(Landroid/graphics/RectF;)Landroid/graphics/PointF;
    .locals 2

    .line 314
    new-instance v0, Landroid/graphics/PointF;

    iget v1, p1, Landroid/graphics/RectF;->left:F

    iget p1, p1, Landroid/graphics/RectF;->top:F

    invoke-direct {v0, v1, p1}, Landroid/graphics/PointF;-><init>(FF)V

    return-object v0
.end method

.method public final getBase()Lorg/ebookdroid/ui/viewer/IActivityController;
    .locals 1

    .line 57
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->base:Lorg/ebookdroid/ui/viewer/IActivityController;

    return-object v0
.end method

.method public getScrollScaleRatio()F
    .locals 3

    .line 240
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->base:Lorg/ebookdroid/ui/viewer/IActivityController;

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IActivityController;->getDocumentModel()Lorg/ebookdroid/core/models/DocumentModel;

    move-result-object v0

    invoke-virtual {v0}, Lorg/ebookdroid/core/models/DocumentModel;->getCurrentPageObject()Lorg/ebookdroid/core/Page;

    move-result-object v0

    .line 241
    iget-object v1, p0, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->base:Lorg/ebookdroid/ui/viewer/IActivityController;

    invoke-interface {v1}, Lorg/ebookdroid/ui/viewer/IActivityController;->getZoomModel()Lorg/ebookdroid/core/models/ZoomModel;

    move-result-object v1

    invoke-virtual {v1}, Lorg/ebookdroid/core/models/ZoomModel;->getZoom()F

    move-result v1

    if-eqz v0, :cond_1

    .line 243
    invoke-virtual {v0, v1}, Lorg/ebookdroid/core/Page;->getBounds(F)Landroid/graphics/RectF;

    move-result-object v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 246
    :cond_0
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v1

    invoke-virtual {v0, v1}, Lorg/ebookdroid/core/Page;->getBounds(F)Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    div-float/2addr v2, v0

    return v2

    :cond_1
    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method public final getScroller()Landroid/widget/Scroller;
    .locals 1

    .line 67
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->scroller:Landroid/widget/Scroller;

    return-object v0
.end method

.method public final getView()Landroid/view/View;
    .locals 0

    return-object p0
.end method

.method public final getViewRect()Landroid/graphics/RectF;
    .locals 6

    .line 205
    new-instance v0, Landroid/graphics/RectF;

    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->getScrollX()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->getScrollY()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->getScrollX()I

    move-result v3

    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->getWidth()I

    move-result v4

    add-int/2addr v3, v4

    int-to-float v3, v3

    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->getScrollY()I

    move-result v4

    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->getHeight()I

    move-result v5

    add-int/2addr v4, v5

    int-to-float v4, v4

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v0
.end method

.method public final invalidateScroll()V
    .locals 3

    .line 77
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->stopScroller()V

    .line 79
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->getScrollScaleRatio()F

    move-result v0

    .line 80
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->getScrollX()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v0

    float-to-int v1, v1

    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->getScrollY()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v0

    float-to-int v0, v2

    invoke-virtual {p0, v1, v0}, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->scrollTo(II)V

    return-void
.end method

.method public final invalidateScroll(FF)V
    .locals 2

    .line 90
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->stopScroller()V

    div-float/2addr p1, p2

    .line 93
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->getWidth()I

    move-result p2

    int-to-float p2, p2

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p2, v0

    .line 94
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v0

    .line 96
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->getScrollX()I

    move-result v0

    int-to-float v0, v0

    add-float/2addr v0, p2

    mul-float/2addr v0, p1

    sub-float/2addr v0, p2

    float-to-int p2, v0

    .line 97
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->getScrollY()I

    move-result v0

    int-to-float v0, v0

    add-float/2addr v0, v1

    mul-float/2addr v0, p1

    sub-float/2addr v0, v1

    float-to-int p1, v0

    .line 100
    invoke-virtual {p0, p2, p1}, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->scrollTo(II)V

    return-void
.end method

.method public onDestroy()V
    .locals 0

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 3

    .line 289
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->viewState:Lorg/ebookdroid/core/ViewState;

    if-eqz v0, :cond_0

    .line 291
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getMatrix()Landroid/graphics/Matrix;

    move-result-object v0

    .line 292
    invoke-virtual {v0}, Landroid/graphics/Matrix;->reset()V

    .line 293
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->setMatrix(Landroid/graphics/Matrix;)V

    .line 295
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    .line 296
    iget-object v1, p0, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->viewState:Lorg/ebookdroid/core/ViewState;

    const/4 v2, 0x0

    invoke-static {v1, p1, v2}, Lorg/ebookdroid/core/EventPool;->newEventDraw(Lorg/ebookdroid/core/ViewState;Landroid/graphics/Canvas;Lorg/ebookdroid/ui/viewer/IActivityController;)Lorg/ebookdroid/core/EventDraw;

    move-result-object v1

    invoke-virtual {v1}, Lorg/ebookdroid/core/EventDraw;->process()Lorg/ebookdroid/core/ViewState;

    .line 297
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 301
    :cond_0
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method protected final onLayout(ZIIII)V
    .locals 0

    .line 218
    invoke-super/range {p0 .. p5}, Landroid/view/View;->onLayout(ZIIII)V

    move p2, p1

    move-object p1, p0

    .line 219
    iget-object p3, p1, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->base:Lorg/ebookdroid/ui/viewer/IActivityController;

    invoke-interface {p3}, Lorg/ebookdroid/ui/viewer/IActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object p3

    invoke-interface {p3, p2}, Lorg/ebookdroid/ui/viewer/IViewController;->onLayoutChanged(Z)Z

    return-void
.end method

.method protected final onScrollChanged(IIII)V
    .locals 1

    .line 156
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onScrollChanged(IIII)V

    .line 157
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->base:Lorg/ebookdroid/ui/viewer/IActivityController;

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object v0

    sub-int/2addr p1, p3

    sub-int/2addr p2, p4

    invoke-interface {v0, p1, p2}, Lorg/ebookdroid/ui/viewer/IViewController;->onScrollChanged(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 168
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->base:Lorg/ebookdroid/ui/viewer/IActivityController;

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object v0

    invoke-interface {v0, p1}, Lorg/ebookdroid/ui/viewer/IViewController;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    return p1

    .line 171
    :cond_0
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public final redrawView()V
    .locals 3

    .line 268
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;

    sget v2, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;->TYPE_HIDE:I

    invoke-direct {v1, v2}, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;-><init>(I)V

    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 269
    new-instance v0, Lorg/ebookdroid/core/ViewState;

    iget-object v1, p0, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->base:Lorg/ebookdroid/ui/viewer/IActivityController;

    invoke-interface {v1}, Lorg/ebookdroid/ui/viewer/IActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/ebookdroid/core/ViewState;-><init>(Lorg/ebookdroid/ui/viewer/IViewController;)V

    invoke-virtual {p0, v0}, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->redrawView(Lorg/ebookdroid/core/ViewState;)V

    return-void
.end method

.method public final redrawView(Lorg/ebookdroid/core/ViewState;)V
    .locals 1

    .line 277
    iput-object p1, p0, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->viewState:Lorg/ebookdroid/core/ViewState;

    if-eqz p1, :cond_1

    .line 279
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->base:Lorg/ebookdroid/ui/viewer/IActivityController;

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IActivityController;->getDecodeService()Lorg/ebookdroid/core/DecodeService;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 280
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->base:Lorg/ebookdroid/ui/viewer/IActivityController;

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IActivityController;->getDecodeService()Lorg/ebookdroid/core/DecodeService;

    move-result-object v0

    invoke-interface {v0, p1}, Lorg/ebookdroid/core/DecodeService;->updateViewState(Lorg/ebookdroid/core/ViewState;)V

    .line 282
    :cond_0
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->postInvalidate()V

    :cond_1
    return-void
.end method

.method public final scrollTo(II)V
    .locals 1

    .line 182
    new-instance v0, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView$1;

    invoke-direct {v0, p0, p1, p2}, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView$1;-><init>(Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;II)V

    .line 195
    iget-object p1, p0, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->base:Lorg/ebookdroid/ui/viewer/IActivityController;

    invoke-interface {p1}, Lorg/ebookdroid/ui/viewer/IActivityController;->getActivity()Landroid/app/Activity;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public startFling(FFLandroid/graphics/Rect;)V
    .locals 9

    .line 122
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->scroller:Landroid/widget/Scroller;

    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->getScrollX()I

    move-result v1

    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->getScrollY()I

    move-result v2

    float-to-int p1, p1

    neg-int v3, p1

    float-to-int p1, p2

    neg-int v4, p1

    iget v5, p3, Landroid/graphics/Rect;->left:I

    iget v6, p3, Landroid/graphics/Rect;->right:I

    iget v7, p3, Landroid/graphics/Rect;->top:I

    iget v8, p3, Landroid/graphics/Rect;->bottom:I

    invoke-virtual/range {v0 .. v8}, Landroid/widget/Scroller;->fling(IIIIIIII)V

    return-void
.end method

.method public startPageScroll(II)V
    .locals 3

    .line 110
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->scroller:Landroid/widget/Scroller;

    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->getScrollX()I

    move-result v1

    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->getScrollY()I

    move-result v2

    invoke-virtual {v0, v1, v2, p1, p2}, Landroid/widget/Scroller;->startScroll(IIII)V

    .line 111
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->redrawView()V

    return-void
.end method

.method public stopScroller()V
    .locals 1

    .line 256
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v0

    if-nez v0, :cond_0

    .line 257
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->abortAnimation()V

    :cond_0
    return-void
.end method
