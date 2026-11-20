.class public abstract Lorg/ebookdroid/core/AbstractViewController;
.super Lorg/emdev/ui/actions/AbstractComponentController;
.source "AbstractViewController.java"

# interfaces
.implements Lorg/ebookdroid/ui/viewer/IViewController;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/ebookdroid/core/AbstractViewController$GestureListener;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/emdev/ui/actions/AbstractComponentController<",
        "Lorg/ebookdroid/ui/viewer/IView;",
        ">;",
        "Lorg/ebookdroid/ui/viewer/IViewController;"
    }
.end annotation


# instance fields
.field public final base:Lorg/ebookdroid/ui/viewer/IActivityController;

.field private detectors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/ebookdroid/common/touch/IGestureDetector;",
            ">;"
        }
    .end annotation
.end field

.field protected firstVisiblePage:I

.field protected final inQuickZoom:Ljava/util/concurrent/atomic/AtomicBoolean;

.field protected final inZoom:Ljava/util/concurrent/atomic/AtomicBoolean;

.field protected volatile isInitialized:Z

.field protected isShown:Z

.field protected lastVisiblePage:I

.field protected layoutLocked:Z

.field public final mode:Lorg/ebookdroid/common/settings/types/DocumentViewMode;

.field public final model:Lorg/ebookdroid/core/models/DocumentModel;

.field xLong:F

.field yLong:F


# direct methods
.method public constructor <init>(Lorg/ebookdroid/ui/viewer/IActivityController;Lorg/ebookdroid/common/settings/types/DocumentViewMode;)V
    .locals 1

    .line 70
    invoke-interface {p1}, Lorg/ebookdroid/ui/viewer/IActivityController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lorg/emdev/ui/actions/AbstractComponentController;-><init>(Lorg/emdev/ui/actions/IActionController;Ljava/lang/Object;)V

    .line 54
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lorg/ebookdroid/core/AbstractViewController;->inZoom:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 55
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lorg/ebookdroid/core/AbstractViewController;->inQuickZoom:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    .line 56
    iput-boolean v0, p0, Lorg/ebookdroid/core/AbstractViewController;->isInitialized:Z

    .line 57
    iput-boolean v0, p0, Lorg/ebookdroid/core/AbstractViewController;->isShown:Z

    .line 72
    iput-object p1, p0, Lorg/ebookdroid/core/AbstractViewController;->base:Lorg/ebookdroid/ui/viewer/IActivityController;

    .line 73
    iput-object p2, p0, Lorg/ebookdroid/core/AbstractViewController;->mode:Lorg/ebookdroid/common/settings/types/DocumentViewMode;

    .line 74
    invoke-interface {p1}, Lorg/ebookdroid/ui/viewer/IActivityController;->getDocumentModel()Lorg/ebookdroid/core/models/DocumentModel;

    move-result-object p1

    iput-object p1, p0, Lorg/ebookdroid/core/AbstractViewController;->model:Lorg/ebookdroid/core/models/DocumentModel;

    const/4 p1, -0x1

    .line 76
    iput p1, p0, Lorg/ebookdroid/core/AbstractViewController;->firstVisiblePage:I

    .line 77
    iput p1, p0, Lorg/ebookdroid/core/AbstractViewController;->lastVisiblePage:I

    return-void
.end method


# virtual methods
.method public clearSelectedText()V
    .locals 4

    .line 358
    iget-object v0, p0, Lorg/ebookdroid/core/AbstractViewController;->model:Lorg/ebookdroid/core/models/DocumentModel;

    invoke-virtual {v0}, Lorg/ebookdroid/core/models/DocumentModel;->getPages()[Lorg/ebookdroid/core/Page;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 359
    iget-object v3, v3, Lorg/ebookdroid/core/Page;->selectedText:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->clear()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 361
    :cond_0
    invoke-virtual {p0}, Lorg/ebookdroid/core/AbstractViewController;->redrawView()V

    return-void
.end method

.method public final getBase()Lorg/ebookdroid/ui/viewer/IActivityController;
    .locals 1

    .line 118
    iget-object v0, p0, Lorg/ebookdroid/core/AbstractViewController;->base:Lorg/ebookdroid/ui/viewer/IActivityController;

    return-object v0
.end method

.method public final getFirstVisiblePage()I
    .locals 1

    .line 323
    iget v0, p0, Lorg/ebookdroid/core/AbstractViewController;->firstVisiblePage:I

    return v0
.end method

.method protected getGestureDetectors()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/ebookdroid/common/touch/IGestureDetector;",
            ">;"
        }
    .end annotation

    .line 87
    iget-object v0, p0, Lorg/ebookdroid/core/AbstractViewController;->detectors:Ljava/util/List;

    if-nez v0, :cond_0

    .line 88
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0, v0}, Lorg/ebookdroid/core/AbstractViewController;->initGestureDetectors(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lorg/ebookdroid/core/AbstractViewController;->detectors:Ljava/util/List;

    .line 90
    :cond_0
    iget-object v0, p0, Lorg/ebookdroid/core/AbstractViewController;->detectors:Ljava/util/List;

    return-object v0
.end method

.method public final getHeight()I
    .locals 1

    .line 238
    invoke-virtual {p0}, Lorg/ebookdroid/core/AbstractViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object v0

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IView;->getHeight()I

    move-result v0

    return v0
.end method

.method public final getLastVisiblePage()I
    .locals 1

    .line 333
    iget v0, p0, Lorg/ebookdroid/core/AbstractViewController;->lastVisiblePage:I

    return v0
.end method

.method public getLinkPage(FF)I
    .locals 5

    .line 613
    iget-object v0, p0, Lorg/ebookdroid/core/AbstractViewController;->base:Lorg/ebookdroid/ui/viewer/IActivityController;

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IActivityController;->getZoomModel()Lorg/ebookdroid/core/models/ZoomModel;

    move-result-object v0

    invoke-virtual {v0}, Lorg/ebookdroid/core/models/ZoomModel;->getZoom()F

    move-result v0

    .line 614
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1, p1, p2, p1, p2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 615
    invoke-virtual {p0}, Lorg/ebookdroid/core/AbstractViewController;->getScrollX()I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {p0}, Lorg/ebookdroid/core/AbstractViewController;->getScrollY()I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {v1, p1, p2}, Landroid/graphics/RectF;->offset(FF)V

    .line 617
    iget-object p1, p0, Lorg/ebookdroid/core/AbstractViewController;->model:Lorg/ebookdroid/core/models/DocumentModel;

    iget p2, p0, Lorg/ebookdroid/core/AbstractViewController;->firstVisiblePage:I

    iget v2, p0, Lorg/ebookdroid/core/AbstractViewController;->lastVisiblePage:I

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {p1, p2, v2}, Lorg/ebookdroid/core/models/DocumentModel;->getPages(II)Ljava/lang/Iterable;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    const/4 v2, -0x1

    if-eqz p2, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/ebookdroid/core/Page;

    .line 618
    invoke-virtual {p2, v0}, Lorg/ebookdroid/core/Page;->getBounds(F)Landroid/graphics/RectF;

    move-result-object v3

    .line 619
    invoke-static {v3, v1}, Landroid/graphics/RectF;->intersects(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 620
    iget-object p1, p2, Lorg/ebookdroid/core/Page;->links:Ljava/util/List;

    invoke-static {p1}, Lorg/emdev/utils/LengthUtils;->isNotEmpty(Ljava/util/Collection;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 621
    iget-object p1, p2, Lorg/ebookdroid/core/Page;->links:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/ebookdroid/core/codec/PageLink;

    .line 622
    invoke-virtual {p2, v3, v0}, Lorg/ebookdroid/core/Page;->getLinkSourceRect(Landroid/graphics/RectF;Lorg/ebookdroid/core/codec/PageLink;)Landroid/graphics/RectF;

    move-result-object v4

    if-eqz v4, :cond_3

    .line 624
    invoke-static {v4, v1}, Landroid/graphics/RectF;->intersects(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    move-result v4

    if-nez v4, :cond_2

    goto :goto_0

    :cond_2
    if-eqz v0, :cond_1

    .line 635
    iget p1, v0, Lorg/ebookdroid/core/codec/PageLink;->targetPage:I

    return p1

    :cond_3
    :goto_0
    return v2
.end method

.method public final getScrollX()I
    .locals 1

    .line 226
    invoke-virtual {p0}, Lorg/ebookdroid/core/AbstractViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object v0

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IView;->getScrollX()I

    move-result v0

    return v0
.end method

.method public final getScrollY()I
    .locals 1

    .line 234
    invoke-virtual {p0}, Lorg/ebookdroid/core/AbstractViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object v0

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IView;->getScrollY()I

    move-result v0

    return v0
.end method

.method public final getView()Lorg/ebookdroid/ui/viewer/IView;
    .locals 1

    .line 108
    iget-object v0, p0, Lorg/ebookdroid/core/AbstractViewController;->base:Lorg/ebookdroid/ui/viewer/IActivityController;

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IActivityController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object v0

    return-object v0
.end method

.method public final getWidth()I
    .locals 1

    .line 230
    invoke-virtual {p0}, Lorg/ebookdroid/core/AbstractViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object v0

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IView;->getWidth()I

    move-result v0

    return v0
.end method

.method public goToLink(ILandroid/graphics/RectF;Z)Lorg/ebookdroid/core/ViewState;
    .locals 4

    const/4 v0, 0x0

    if-ltz p1, :cond_3

    .line 670
    iget-object v1, p0, Lorg/ebookdroid/core/AbstractViewController;->model:Lorg/ebookdroid/core/models/DocumentModel;

    invoke-virtual {v1, p1}, Lorg/ebookdroid/core/models/DocumentModel;->getPageByDocIndex(I)Lorg/ebookdroid/core/Page;

    move-result-object p1

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    if-eqz p2, :cond_1

    .line 677
    iget v1, p2, Landroid/graphics/RectF;->left:F

    .line 678
    iget p2, p2, Landroid/graphics/RectF;->top:F

    .line 679
    iget-object v2, p1, Lorg/ebookdroid/core/Page;->type:Lorg/ebookdroid/common/settings/types/PageType;

    sget-object v3, Lorg/ebookdroid/common/settings/types/PageType;->LEFT_PAGE:Lorg/ebookdroid/common/settings/types/PageType;

    if-ne v2, v3, :cond_2

    const/high16 v2, 0x3f000000    # 0.5f

    cmpl-float v3, v1, v2

    if-ltz v3, :cond_2

    .line 680
    iget-object v3, p0, Lorg/ebookdroid/core/AbstractViewController;->model:Lorg/ebookdroid/core/models/DocumentModel;

    iget-object p1, p1, Lorg/ebookdroid/core/Page;->index:Lorg/ebookdroid/core/PageIndex;

    iget p1, p1, Lorg/ebookdroid/core/PageIndex;->viewIndex:I

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {v3, p1}, Lorg/ebookdroid/core/models/DocumentModel;->getPageObject(I)Lorg/ebookdroid/core/Page;

    move-result-object p1

    sub-float/2addr v1, v2

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    move p2, v1

    :cond_2
    :goto_0
    if-eqz p1, :cond_3

    .line 685
    iget-object v0, p0, Lorg/ebookdroid/core/AbstractViewController;->base:Lorg/ebookdroid/ui/viewer/IActivityController;

    iget-object p1, p1, Lorg/ebookdroid/core/Page;->index:Lorg/ebookdroid/core/PageIndex;

    iget p1, p1, Lorg/ebookdroid/core/PageIndex;->viewIndex:I

    invoke-interface {v0, p1, v1, p2, p3}, Lorg/ebookdroid/ui/viewer/IActivityController;->jumpToPage(IFFZ)Lorg/ebookdroid/core/ViewState;

    move-result-object p1

    return-object p1

    :cond_3
    return-object v0
.end method

.method public final init(Lorg/emdev/ui/progress/IProgressIndicator;)V
    .locals 3

    .line 123
    iget-boolean v0, p0, Lorg/ebookdroid/core/AbstractViewController;->isInitialized:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 125
    :try_start_0
    iget-object v1, p0, Lorg/ebookdroid/core/AbstractViewController;->model:Lorg/ebookdroid/core/models/DocumentModel;

    iget-object v2, p0, Lorg/ebookdroid/core/AbstractViewController;->base:Lorg/ebookdroid/ui/viewer/IActivityController;

    invoke-virtual {v1, v2, p1}, Lorg/ebookdroid/core/models/DocumentModel;->initPages(Lorg/ebookdroid/ui/viewer/IActivityController;Lorg/emdev/ui/progress/IProgressIndicator;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 127
    iput-boolean v0, p0, Lorg/ebookdroid/core/AbstractViewController;->isInitialized:Z

    return-void

    :catchall_0
    move-exception p1

    iput-boolean v0, p0, Lorg/ebookdroid/core/AbstractViewController;->isInitialized:Z

    .line 128
    throw p1

    :cond_0
    return-void
.end method

.method protected initGestureDetectors(Ljava/util/List;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/ebookdroid/common/touch/IGestureDetector;",
            ">;)",
            "Ljava/util/List<",
            "Lorg/ebookdroid/common/touch/IGestureDetector;",
            ">;"
        }
    .end annotation

    .line 94
    new-instance v0, Lcom/foobnix/sys/AdvGuestureDetector;

    iget-object v1, p0, Lorg/ebookdroid/core/AbstractViewController;->base:Lorg/ebookdroid/ui/viewer/IActivityController;

    invoke-interface {v1}, Lorg/ebookdroid/ui/viewer/IActivityController;->getListener()Lcom/foobnix/sys/VerticalModeController;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/foobnix/sys/AdvGuestureDetector;-><init>(Lorg/ebookdroid/core/AbstractViewController;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V

    .line 95
    iget-object v1, v0, Lcom/foobnix/sys/AdvGuestureDetector;->innerDetector:Lorg/ebookdroid/common/touch/IGestureDetector;

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 96
    new-instance v1, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;

    invoke-direct {v1, v0}, Lorg/ebookdroid/common/touch/MultiTouchGestureDetector;-><init>(Lorg/ebookdroid/common/touch/IMultiTouchListener;)V

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 97
    new-instance v1, Lorg/ebookdroid/common/touch/DefaultGestureDetector;

    iget-object v2, p0, Lorg/ebookdroid/core/AbstractViewController;->base:Lorg/ebookdroid/ui/viewer/IActivityController;

    invoke-interface {v2}, Lorg/ebookdroid/ui/viewer/IActivityController;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lorg/ebookdroid/common/touch/DefaultGestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p1
.end method

.method public final invalidateScroll()V
    .locals 1

    .line 291
    iget-boolean v0, p0, Lorg/ebookdroid/core/AbstractViewController;->isShown:Z

    if-nez v0, :cond_0

    return-void

    .line 294
    :cond_0
    invoke-virtual {p0}, Lorg/ebookdroid/core/AbstractViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object v0

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IView;->invalidateScroll()V

    return-void
.end method

.method public final isAnnotationTap(FF)Lorg/ebookdroid/core/codec/Annotation;
    .locals 8

    .line 563
    iget-object v0, p0, Lorg/ebookdroid/core/AbstractViewController;->base:Lorg/ebookdroid/ui/viewer/IActivityController;

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IActivityController;->getZoomModel()Lorg/ebookdroid/core/models/ZoomModel;

    move-result-object v0

    invoke-virtual {v0}, Lorg/ebookdroid/core/models/ZoomModel;->getZoom()F

    move-result v0

    .line 564
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1, p1, p2, p1, p2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 565
    invoke-virtual {p0}, Lorg/ebookdroid/core/AbstractViewController;->getScrollX()I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {p0}, Lorg/ebookdroid/core/AbstractViewController;->getScrollY()I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {v1, p1, p2}, Landroid/graphics/RectF;->offset(FF)V

    .line 567
    iget-object p1, p0, Lorg/ebookdroid/core/AbstractViewController;->model:Lorg/ebookdroid/core/models/DocumentModel;

    iget p2, p0, Lorg/ebookdroid/core/AbstractViewController;->firstVisiblePage:I

    iget v2, p0, Lorg/ebookdroid/core/AbstractViewController;->lastVisiblePage:I

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {p1, p2, v2}, Lorg/ebookdroid/core/models/DocumentModel;->getPages(II)Ljava/lang/Iterable;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/ebookdroid/core/Page;

    .line 568
    invoke-virtual {p2, v0}, Lorg/ebookdroid/core/Page;->getBounds(F)Landroid/graphics/RectF;

    move-result-object v2

    .line 569
    invoke-static {v2, v1}, Landroid/graphics/RectF;->intersects(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 570
    iget-object v3, p2, Lorg/ebookdroid/core/Page;->annotations:Ljava/util/List;

    if-nez v3, :cond_1

    goto :goto_0

    .line 573
    :cond_1
    iget-object v3, p2, Lorg/ebookdroid/core/Page;->annotations:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/ebookdroid/core/codec/Annotation;

    .line 574
    invoke-virtual {p2, v2, v4}, Lorg/ebookdroid/core/Page;->getPageRegion(Landroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object v5

    if-nez v5, :cond_3

    goto :goto_1

    .line 578
    :cond_3
    invoke-static {v5, v1}, Landroid/graphics/RectF;->intersects(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    move-result v6

    .line 579
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    filled-new-array {v5, v1, v7}, [Ljava/lang/Object;

    move-result-object v5

    const-string v7, "Annotation"

    invoke-static {v7, v5}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    if-eqz v6, :cond_2

    .line 581
    const-string p1, "Intersects with Annotation"

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-object v4

    :cond_4
    const/4 p1, 0x0

    return-object p1
.end method

.method public isInitialized()Z
    .locals 1

    .line 134
    iget-boolean v0, p0, Lorg/ebookdroid/core/AbstractViewController;->isInitialized:Z

    return v0
.end method

.method protected final isShown()Z
    .locals 1

    .line 313
    iget-boolean v0, p0, Lorg/ebookdroid/core/AbstractViewController;->isShown:Z

    return v0
.end method

.method public final onDestroy()V
    .locals 0

    return-void
.end method

.method public onLayoutChanged(Z)Z
    .locals 1

    if-eqz p1, :cond_0

    .line 266
    iget-boolean p1, p0, Lorg/ebookdroid/core/AbstractViewController;->isShown:Z

    if-eqz p1, :cond_0

    .line 267
    sget-object p1, Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;->LAYOUT:Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Lorg/ebookdroid/core/EventPool;->newEventReset(Lorg/ebookdroid/core/AbstractViewController;Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;Z)Lorg/ebookdroid/core/EventReset;

    move-result-object p1

    invoke-virtual {p1}, Lorg/ebookdroid/core/EventReset;->process()Lorg/ebookdroid/core/ViewState;

    return v0

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 248
    invoke-virtual {p0}, Lorg/ebookdroid/core/AbstractViewController;->getGestureDetectors()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/ebookdroid/common/touch/IGestureDetector;

    .line 249
    invoke-interface {v1}, Lorg/ebookdroid/common/touch/IGestureDetector;->enabled()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1, p1}, Lorg/ebookdroid/common/touch/IGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method protected processActionTap(Lorg/ebookdroid/common/touch/TouchManager$Touch;FF)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method protected final processLinkTap(FF)Z
    .locals 6

    .line 592
    iget-object v0, p0, Lorg/ebookdroid/core/AbstractViewController;->base:Lorg/ebookdroid/ui/viewer/IActivityController;

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IActivityController;->getZoomModel()Lorg/ebookdroid/core/models/ZoomModel;

    move-result-object v0

    invoke-virtual {v0}, Lorg/ebookdroid/core/models/ZoomModel;->getZoom()F

    move-result v0

    .line 593
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1, p1, p2, p1, p2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 594
    invoke-virtual {p0}, Lorg/ebookdroid/core/AbstractViewController;->getScrollX()I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {p0}, Lorg/ebookdroid/core/AbstractViewController;->getScrollY()I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {v1, p1, p2}, Landroid/graphics/RectF;->offset(FF)V

    .line 596
    iget-object p1, p0, Lorg/ebookdroid/core/AbstractViewController;->model:Lorg/ebookdroid/core/models/DocumentModel;

    iget p2, p0, Lorg/ebookdroid/core/AbstractViewController;->firstVisiblePage:I

    iget v2, p0, Lorg/ebookdroid/core/AbstractViewController;->lastVisiblePage:I

    const/4 v3, 0x1

    add-int/2addr v2, v3

    invoke-virtual {p1, p2, v2}, Lorg/ebookdroid/core/models/DocumentModel;->getPages(II)Ljava/lang/Iterable;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    const/4 v2, 0x0

    if-eqz p2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/ebookdroid/core/Page;

    .line 597
    invoke-virtual {p2, v0}, Lorg/ebookdroid/core/Page;->getBounds(F)Landroid/graphics/RectF;

    move-result-object v4

    .line 598
    invoke-static {v4, v1}, Landroid/graphics/RectF;->intersects(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 599
    iget-object p1, p2, Lorg/ebookdroid/core/Page;->links:Ljava/util/List;

    invoke-static {p1}, Lorg/emdev/utils/LengthUtils;->isNotEmpty(Ljava/util/Collection;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 600
    iget-object p1, p2, Lorg/ebookdroid/core/Page;->links:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/ebookdroid/core/codec/PageLink;

    .line 601
    invoke-virtual {p0, p2, v0, v4, v1}, Lorg/ebookdroid/core/AbstractViewController;->processLinkTap(Lorg/ebookdroid/core/Page;Lorg/ebookdroid/core/codec/PageLink;Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    move-result v0

    if-eqz v0, :cond_1

    return v3

    :cond_2
    return v2
.end method

.method protected final processLinkTap(Lorg/ebookdroid/core/Page;Lorg/ebookdroid/core/codec/PageLink;Landroid/graphics/RectF;Landroid/graphics/RectF;)Z
    .locals 2

    .line 648
    const-string v0, "processLinkTap"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "TEST"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 650
    invoke-virtual {p1, p3, p2}, Lorg/ebookdroid/core/Page;->getLinkSourceRect(Landroid/graphics/RectF;Lorg/ebookdroid/core/codec/PageLink;)Landroid/graphics/RectF;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 652
    invoke-static {p1, p4}, Landroid/graphics/RectF;->intersects(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    if-eqz p2, :cond_1

    .line 656
    iget-object p3, p2, Lorg/ebookdroid/core/codec/PageLink;->url:Ljava/lang/String;

    if-eqz p3, :cond_1

    .line 657
    iget-object p3, p0, Lorg/ebookdroid/core/AbstractViewController;->base:Lorg/ebookdroid/ui/viewer/IActivityController;

    invoke-interface {p3}, Lorg/ebookdroid/ui/viewer/IActivityController;->getActivity()Landroid/app/Activity;

    move-result-object p3

    iget-object p2, p2, Lorg/ebookdroid/core/codec/PageLink;->url:Ljava/lang/String;

    invoke-static {p3, p2}, Lcom/foobnix/pdf/info/view/AlertDialogs;->openUrl(Landroid/app/Activity;Ljava/lang/String;)V

    return p1

    :cond_1
    if-eqz p2, :cond_2

    .line 662
    iget p3, p2, Lorg/ebookdroid/core/codec/PageLink;->targetPage:I

    iget-object p2, p2, Lorg/ebookdroid/core/codec/PageLink;->targetRect:Landroid/graphics/RectF;

    invoke-virtual {p0, p3, p2, p1}, Lorg/ebookdroid/core/AbstractViewController;->goToLink(ILandroid/graphics/RectF;Z)Lorg/ebookdroid/core/ViewState;

    :cond_2
    return p1

    :cond_3
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public final processLongTap(ZLandroid/view/MotionEvent;Landroid/view/MotionEvent;Z)Ljava/lang/String;
    .locals 24

    move-object/from16 v1, p0

    if-eqz p2, :cond_0

    .line 366
    invoke-virtual/range {p2 .. p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, v1, Lorg/ebookdroid/core/AbstractViewController;->xLong:F

    .line 367
    invoke-virtual/range {p2 .. p2}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, v1, Lorg/ebookdroid/core/AbstractViewController;->yLong:F

    .line 370
    :cond_0
    invoke-virtual/range {p3 .. p3}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    .line 371
    invoke-virtual/range {p3 .. p3}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    .line 373
    iget-object v3, v1, Lorg/ebookdroid/core/AbstractViewController;->base:Lorg/ebookdroid/ui/viewer/IActivityController;

    invoke-interface {v3}, Lorg/ebookdroid/ui/viewer/IActivityController;->getZoomModel()Lorg/ebookdroid/core/models/ZoomModel;

    move-result-object v3

    invoke-virtual {v3}, Lorg/ebookdroid/core/models/ZoomModel;->getZoom()F

    move-result v3

    .line 375
    new-instance v4, Landroid/graphics/RectF;

    iget v5, v1, Lorg/ebookdroid/core/AbstractViewController;->xLong:F

    iget v6, v1, Lorg/ebookdroid/core/AbstractViewController;->yLong:F

    invoke-direct {v4, v5, v6, v0, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 376
    iget v0, v1, Lorg/ebookdroid/core/AbstractViewController;->yLong:F

    cmpl-float v0, v0, v2

    if-lez v0, :cond_1

    .line 377
    invoke-virtual {v4}, Landroid/graphics/RectF;->sort()V

    .line 379
    :cond_1
    invoke-virtual {v1}, Lorg/ebookdroid/core/AbstractViewController;->getScrollX()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v1}, Lorg/ebookdroid/core/AbstractViewController;->getScrollY()I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v4, v0, v5}, Landroid/graphics/RectF;->offset(FF)V

    .line 381
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 385
    iget v5, v1, Lorg/ebookdroid/core/AbstractViewController;->firstVisiblePage:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget v6, v1, Lorg/ebookdroid/core/AbstractViewController;->lastVisiblePage:I

    const/4 v7, 0x1

    add-int/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const-string v8, "----"

    filled-new-array {v8, v5, v6}, [Ljava/lang/Object;

    move-result-object v5

    const-string v6, "Add Word page"

    invoke-static {v6, v5}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 386
    iget-object v5, v1, Lorg/ebookdroid/core/AbstractViewController;->model:Lorg/ebookdroid/core/models/DocumentModel;

    iget v8, v1, Lorg/ebookdroid/core/AbstractViewController;->firstVisiblePage:I

    iget v9, v1, Lorg/ebookdroid/core/AbstractViewController;->lastVisiblePage:I

    add-int/2addr v9, v7

    invoke-virtual {v5, v8, v9}, Lorg/ebookdroid/core/models/DocumentModel;->getPages(II)Ljava/lang/Iterable;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const/4 v9, 0x0

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    const/4 v11, 0x0

    if-eqz v10, :cond_1f

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lorg/ebookdroid/core/Page;

    if-eqz p4, :cond_2

    .line 388
    iget-object v12, v10, Lorg/ebookdroid/core/Page;->selectedText:Ljava/util/List;

    invoke-interface {v12}, Ljava/util/List;->clear()V

    .line 389
    :cond_2
    invoke-virtual {v10}, Ljava/lang/Object;->hashCode()I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    filled-new-array {v12}, [Ljava/lang/Object;

    move-result-object v12

    invoke-static {v6, v12}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 390
    invoke-virtual {v10, v3}, Lorg/ebookdroid/core/Page;->getBounds(F)Landroid/graphics/RectF;

    move-result-object v12

    .line 392
    invoke-static {v12, v4}, Landroid/graphics/RectF;->intersects(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    move-result v13

    if-eqz v13, :cond_1e

    .line 393
    iget-object v13, v10, Lorg/ebookdroid/core/Page;->texts:[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    invoke-static {v13}, Lorg/emdev/utils/LengthUtils;->isNotEmpty([Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_1e

    .line 395
    iget-object v13, v10, Lorg/ebookdroid/core/Page;->texts:[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    array-length v14, v13

    const/4 v15, 0x0

    :goto_1
    if-ge v15, v14, :cond_1e

    const/16 p2, 0x0

    aget-object v8, v13, v15

    move/from16 p3, v7

    .line 397
    array-length v7, v8

    move/from16 v16, v2

    move/from16 v17, v3

    move/from16 v2, p2

    :goto_2
    const-string v3, "-"

    move-object/from16 v18, v5

    const-string v5, " "

    if-ge v2, v7, :cond_1c

    move/from16 v19, v2

    aget-object v2, v8, v19

    .line 398
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v20

    invoke-virtual/range {v20 .. v20}, Lcom/foobnix/pdf/info/model/BookCSS;->isTextFormat()Z

    move-result v20

    if-nez v20, :cond_3

    move-object/from16 v20, v6

    iget v6, v2, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->left:F

    const/16 v21, 0x0

    cmpg-float v6, v6, v21

    if-ltz v6, :cond_5

    iget v6, v2, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->top:F

    cmpg-float v6, v6, v21

    if-gez v6, :cond_4

    goto :goto_3

    :cond_3
    move-object/from16 v20, v6

    .line 401
    :cond_4
    invoke-virtual {v10, v12, v2}, Lorg/ebookdroid/core/Page;->getPageRegion(Landroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object v6

    if-nez v6, :cond_6

    :cond_5
    :goto_3
    move-object/from16 v22, v4

    move/from16 v21, v7

    goto/16 :goto_b

    :cond_6
    move/from16 v21, v7

    .line 406
    const-string v7, "Add Word"

    if-nez v9, :cond_11

    if-eqz p1, :cond_7

    invoke-static {v6, v4}, Landroid/graphics/RectF;->intersects(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    move-result v22

    if-eqz v22, :cond_7

    goto/16 :goto_6

    :cond_7
    if-nez p1, :cond_10

    .line 447
    iget v3, v1, Lorg/ebookdroid/core/AbstractViewController;->yLong:F

    cmpl-float v3, v16, v3

    if-lez v3, :cond_d

    .line 448
    iget v3, v6, Landroid/graphics/RectF;->top:F

    iget v5, v4, Landroid/graphics/RectF;->top:F

    cmpg-float v3, v3, v5

    if-gez v3, :cond_9

    iget v3, v6, Landroid/graphics/RectF;->bottom:F

    iget v5, v4, Landroid/graphics/RectF;->top:F

    cmpl-float v3, v3, v5

    if-lez v3, :cond_9

    iget v3, v6, Landroid/graphics/RectF;->right:F

    iget v5, v4, Landroid/graphics/RectF;->left:F

    cmpl-float v3, v3, v5

    if-lez v3, :cond_9

    if-eqz p4, :cond_8

    .line 450
    iget-object v3, v10, Lorg/ebookdroid/core/Page;->selectedText:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 451
    :cond_8
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, v2, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->w:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/foobnix/android/utils/TxtUtils;->space()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 453
    iget-object v3, v2, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->w:Ljava/lang/String;

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v7, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    goto/16 :goto_5

    .line 454
    :cond_9
    iget v3, v6, Landroid/graphics/RectF;->top:F

    iget v5, v4, Landroid/graphics/RectF;->bottom:F

    cmpg-float v3, v3, v5

    if-gez v3, :cond_b

    iget v3, v6, Landroid/graphics/RectF;->bottom:F

    iget v5, v4, Landroid/graphics/RectF;->bottom:F

    cmpl-float v3, v3, v5

    if-lez v3, :cond_b

    iget v3, v6, Landroid/graphics/RectF;->left:F

    iget v5, v4, Landroid/graphics/RectF;->right:F

    cmpg-float v3, v3, v5

    if-gez v3, :cond_b

    if-eqz p4, :cond_a

    .line 456
    iget-object v3, v10, Lorg/ebookdroid/core/Page;->selectedText:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 457
    :cond_a
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, v2, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->w:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/foobnix/android/utils/TxtUtils;->space()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 459
    iget-object v3, v2, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->w:Ljava/lang/String;

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v7, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    goto/16 :goto_5

    .line 460
    :cond_b
    iget v3, v6, Landroid/graphics/RectF;->top:F

    iget v5, v4, Landroid/graphics/RectF;->top:F

    cmpl-float v3, v3, v5

    if-lez v3, :cond_10

    iget v3, v6, Landroid/graphics/RectF;->bottom:F

    iget v5, v4, Landroid/graphics/RectF;->bottom:F

    cmpg-float v3, v3, v5

    if-gez v3, :cond_10

    if-eqz p4, :cond_c

    .line 462
    iget-object v3, v10, Lorg/ebookdroid/core/Page;->selectedText:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 463
    :cond_c
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, v2, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->w:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/foobnix/android/utils/TxtUtils;->space()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 465
    iget-object v3, v2, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->w:Ljava/lang/String;

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v7, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    goto :goto_5

    .line 468
    :cond_d
    invoke-static {v6, v4}, Landroid/graphics/RectF;->intersects(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    move-result v3

    if-eqz v3, :cond_10

    if-eqz p4, :cond_e

    .line 470
    iget-object v3, v10, Lorg/ebookdroid/core/Page;->selectedText:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 471
    :cond_e
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->selectingByLetters:Z

    if-eqz v3, :cond_f

    .line 472
    iget-object v3, v2, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->w:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4

    .line 474
    :cond_f
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, v2, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->w:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 477
    :goto_4
    iget-object v3, v2, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->w:Ljava/lang/String;

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v7, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    :cond_10
    :goto_5
    move-object/from16 v22, v4

    goto/16 :goto_a

    :cond_11
    :goto_6
    move-object/from16 v22, v4

    if-eqz v11, :cond_12

    .line 407
    iget-object v4, v11, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->w:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_12

    if-nez v9, :cond_12

    .line 408
    iget-object v4, v11, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->w:Ljava/lang/String;

    move/from16 v23, v9

    const-string v9, ""

    invoke-virtual {v4, v3, v9}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p4, :cond_13

    .line 410
    iget-object v4, v10, Lorg/ebookdroid/core/Page;->selectedText:Ljava/util/List;

    invoke-interface {v4, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_7

    :cond_12
    move/from16 v23, v9

    .line 413
    :cond_13
    :goto_7
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v9, v2, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->w:Ljava/lang/String;

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez v23, :cond_14

    if-eqz p4, :cond_14

    .line 417
    iget-object v4, v10, Lorg/ebookdroid/core/Page;->selectedText:Ljava/util/List;

    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 420
    :cond_14
    iget-object v4, v2, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->w:Ljava/lang/String;

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v7, v4}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    if-eqz v23, :cond_16

    .line 422
    iget-object v4, v2, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->w:Ljava/lang/String;

    invoke-static {v4}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_16

    if-eqz p4, :cond_15

    .line 424
    iget-object v4, v10, Lorg/ebookdroid/core/Page;->selectedText:Ljava/util/List;

    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_15
    move/from16 v9, p2

    goto :goto_8

    :cond_16
    move/from16 v9, v23

    .line 428
    :goto_8
    iget-object v4, v2, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->w:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_17

    move/from16 v9, p3

    .line 433
    :cond_17
    iget-object v3, v10, Lorg/ebookdroid/core/Page;->links:Ljava/util/List;

    invoke-static {v3}, Lorg/emdev/utils/LengthUtils;->isNotEmpty(Ljava/util/Collection;)Z

    move-result v3

    if-eqz v3, :cond_1a

    .line 434
    iget-object v3, v10, Lorg/ebookdroid/core/Page;->links:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_18
    :goto_9
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/ebookdroid/core/codec/PageLink;

    .line 435
    invoke-virtual {v10, v12, v4}, Lorg/ebookdroid/core/Page;->getLinkSourceRect(Landroid/graphics/RectF;Lorg/ebookdroid/core/codec/PageLink;)Landroid/graphics/RectF;

    move-result-object v5

    if-nez v5, :cond_19

    goto :goto_9

    .line 440
    :cond_19
    invoke-static {v5, v6}, Landroid/graphics/RectF;->intersects(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    move-result v5

    if-eqz v5, :cond_18

    .line 441
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v5

    iget v4, v4, Lorg/ebookdroid/core/codec/PageLink;->targetPage:I

    iput v4, v5, Lcom/foobnix/sys/TempHolder;->linkPage:I

    goto :goto_9

    .line 480
    :cond_1a
    :goto_a
    iget-object v3, v2, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->w:Ljava/lang/String;

    invoke-static {v3}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1b

    move-object v11, v2

    :cond_1b
    :goto_b
    add-int/lit8 v2, v19, 0x1

    move-object/from16 v5, v18

    move-object/from16 v6, v20

    move/from16 v7, v21

    move-object/from16 v4, v22

    goto/16 :goto_2

    :cond_1c
    move-object/from16 v22, v4

    move-object/from16 v20, v6

    move/from16 v23, v9

    .line 485
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/model/AppState;->selectingByLetters:Z

    if-eqz v2, :cond_1d

    array-length v2, v8

    const/4 v4, 0x2

    if-lt v2, v4, :cond_1d

    array-length v2, v8

    add-int/lit8 v2, v2, -0x1

    aget-object v2, v8, v2

    invoke-virtual {v2}, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->getWord()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1d

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1d

    .line 486
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1d
    add-int/lit8 v15, v15, 0x1

    move/from16 v7, p3

    move/from16 v2, v16

    move/from16 v3, v17

    move-object/from16 v5, v18

    move-object/from16 v6, v20

    move-object/from16 v4, v22

    move/from16 v9, v23

    goto/16 :goto_1

    :cond_1e
    move/from16 v16, v2

    move/from16 v17, v3

    move-object/from16 v22, v4

    move-object/from16 v18, v5

    move-object/from16 v20, v6

    move/from16 p3, v7

    const/16 p2, 0x0

    move/from16 v7, p3

    move/from16 v2, v16

    move/from16 v3, v17

    move-object/from16 v5, v18

    move-object/from16 v6, v20

    move-object/from16 v4, v22

    goto/16 :goto_0

    :cond_1f
    move/from16 p3, v7

    const/16 p2, 0x0

    .line 495
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_22

    .line 496
    invoke-virtual {v1}, Lorg/ebookdroid/core/AbstractViewController;->redrawView()V

    .line 498
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 500
    :try_start_0
    const-string v0, "- "

    invoke-virtual {v2, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 501
    iget-object v0, v1, Lorg/ebookdroid/core/AbstractViewController;->model:Lorg/ebookdroid/core/models/DocumentModel;

    iget v3, v1, Lorg/ebookdroid/core/AbstractViewController;->firstVisiblePage:I

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v0, v3}, Lorg/ebookdroid/core/models/DocumentModel;->getPageByDocIndex(I)Lorg/ebookdroid/core/Page;

    move-result-object v0

    iget-object v0, v0, Lorg/ebookdroid/core/Page;->texts:[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    .line 502
    aget-object v3, v0, p2

    array-length v3, v3

    move/from16 v4, p3

    if-le v3, v4, :cond_20

    .line 503
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget-object v0, v0, p2

    aget-object v0, v0, v4

    iget-object v0, v0, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->w:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    .line 505
    :cond_20
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget-object v0, v0, p2

    aget-object v0, v0, p2

    iget-object v0, v0, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->w:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_c
    move-object v2, v0

    :cond_21
    move/from16 v3, p2

    goto :goto_d

    :catch_0
    move-exception v0

    move/from16 v3, p2

    .line 509
    new-array v4, v3, [Ljava/lang/Object;

    invoke-static {v0, v4}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 512
    :goto_d
    invoke-static {v2}, Lcom/foobnix/android/utils/TxtUtils;->filterString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 513
    const-string v2, "Add Word SELECT-TEXT"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 514
    const-string v2, "Add Word SELECT-TEXT-ACTION"

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v2, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-object v0

    :cond_22
    return-object v11
.end method

.method public final processTap(Lorg/ebookdroid/common/touch/TouchManager$Touch;Landroid/view/MotionEvent;)Z
    .locals 2

    .line 524
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    .line 525
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    .line 527
    sget-object v1, Lorg/ebookdroid/common/touch/TouchManager$Touch;->SingleTap:Lorg/ebookdroid/common/touch/TouchManager$Touch;

    if-ne p1, v1, :cond_0

    .line 528
    invoke-virtual {p0, v0, p2}, Lorg/ebookdroid/core/AbstractViewController;->processLinkTap(FF)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 p1, 0x1

    return p1

    .line 533
    :cond_0
    invoke-virtual {p0, p1, v0, p2}, Lorg/ebookdroid/core/AbstractViewController;->processActionTap(Lorg/ebookdroid/common/touch/TouchManager$Touch;FF)Z

    move-result p1

    return p1
.end method

.method public final quickZoom(Lorg/emdev/ui/actions/ActionEx;)V
    .locals 2

    .line 203
    iget-object p1, p0, Lorg/ebookdroid/core/AbstractViewController;->inZoom:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 207
    :cond_0
    iget-object p1, p0, Lorg/ebookdroid/core/AbstractViewController;->inQuickZoom:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p1, v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result p1

    if-eqz p1, :cond_1

    const/high16 p1, 0x3f000000    # 0.5f

    goto :goto_0

    .line 210
    :cond_1
    iget-object p1, p0, Lorg/ebookdroid/core/AbstractViewController;->inQuickZoom:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    const/high16 p1, 0x40000000    # 2.0f

    .line 212
    :goto_0
    iget-object v0, p0, Lorg/ebookdroid/core/AbstractViewController;->base:Lorg/ebookdroid/ui/viewer/IActivityController;

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IActivityController;->getZoomModel()Lorg/ebookdroid/core/models/ZoomModel;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/ebookdroid/core/models/ZoomModel;->scaleAndCommitZoom(F)V

    return-void
.end method

.method public final redrawView()V
    .locals 2

    .line 343
    invoke-virtual {p0}, Lorg/ebookdroid/core/AbstractViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object v0

    new-instance v1, Lorg/ebookdroid/core/ViewState;

    invoke-direct {v1, p0}, Lorg/ebookdroid/core/ViewState;-><init>(Lorg/ebookdroid/ui/viewer/IViewController;)V

    invoke-interface {v0, v1}, Lorg/ebookdroid/ui/viewer/IView;->redrawView(Lorg/ebookdroid/core/ViewState;)V

    return-void
.end method

.method public final redrawView(Lorg/ebookdroid/core/ViewState;)V
    .locals 1

    .line 353
    invoke-virtual {p0}, Lorg/ebookdroid/core/AbstractViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object v0

    invoke-interface {v0, p1}, Lorg/ebookdroid/ui/viewer/IView;->redrawView(Lorg/ebookdroid/core/ViewState;)V

    return-void
.end method

.method public selectAnnotation(Lorg/ebookdroid/core/codec/Annotation;)V
    .locals 2

    if-nez p1, :cond_1

    .line 550
    iget-object p1, p0, Lorg/ebookdroid/core/AbstractViewController;->model:Lorg/ebookdroid/core/models/DocumentModel;

    iget v0, p0, Lorg/ebookdroid/core/AbstractViewController;->firstVisiblePage:I

    iget v1, p0, Lorg/ebookdroid/core/AbstractViewController;->lastVisiblePage:I

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p1, v0, v1}, Lorg/ebookdroid/core/models/DocumentModel;->getPages(II)Ljava/lang/Iterable;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/ebookdroid/core/Page;

    const/4 v1, 0x0

    .line 551
    iput-object v1, v0, Lorg/ebookdroid/core/Page;->selectionAnnotion:Landroid/graphics/RectF;

    goto :goto_0

    .line 553
    :cond_0
    iget-object p1, p0, Lorg/ebookdroid/core/AbstractViewController;->base:Lorg/ebookdroid/ui/viewer/IActivityController;

    invoke-interface {p1}, Lorg/ebookdroid/ui/viewer/IActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object p1

    invoke-interface {p1}, Lorg/ebookdroid/ui/viewer/IViewController;->redrawView()V

    return-void

    .line 556
    :cond_1
    iget-object v0, p0, Lorg/ebookdroid/core/AbstractViewController;->base:Lorg/ebookdroid/ui/viewer/IActivityController;

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IActivityController;->getDocumentModel()Lorg/ebookdroid/core/models/DocumentModel;

    move-result-object v0

    invoke-virtual {p1}, Lorg/ebookdroid/core/codec/Annotation;->getPage()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Lorg/ebookdroid/core/models/DocumentModel;->getPageByDocIndex(I)Lorg/ebookdroid/core/Page;

    move-result-object v0

    .line 557
    iput-object p1, v0, Lorg/ebookdroid/core/Page;->selectionAnnotion:Landroid/graphics/RectF;

    .line 558
    iget-object p1, p0, Lorg/ebookdroid/core/AbstractViewController;->base:Lorg/ebookdroid/ui/viewer/IActivityController;

    invoke-interface {p1}, Lorg/ebookdroid/ui/viewer/IActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object p1

    invoke-interface {p1}, Lorg/ebookdroid/ui/viewer/IViewController;->redrawView()V

    return-void
.end method

.method public final setAlign(Lorg/ebookdroid/common/settings/types/PageAlign;)V
    .locals 1

    .line 304
    sget-object p1, Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;->PAGE_ALIGN:Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lorg/ebookdroid/core/EventPool;->newEventReset(Lorg/ebookdroid/core/AbstractViewController;Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;Z)Lorg/ebookdroid/core/EventReset;

    move-result-object p1

    invoke-virtual {p1}, Lorg/ebookdroid/core/EventReset;->process()Lorg/ebookdroid/core/ViewState;

    return-void
.end method

.method public final show()V
    .locals 4

    .line 152
    iget-boolean v0, p0, Lorg/ebookdroid/core/AbstractViewController;->isInitialized:Z

    if-nez v0, :cond_0

    goto :goto_2

    .line 155
    :cond_0
    iget-boolean v0, p0, Lorg/ebookdroid/core/AbstractViewController;->isShown:Z

    if-nez v0, :cond_3

    const/4 v0, 0x1

    .line 156
    iput-boolean v0, p0, Lorg/ebookdroid/core/AbstractViewController;->isShown:Z

    .line 158
    sget-object v0, Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;->INIT:Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lorg/ebookdroid/core/AbstractViewController;->invalidatePageSizes(Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;Lorg/ebookdroid/core/Page;)V

    .line 160
    invoke-static {}, Lorg/ebookdroid/common/settings/SettingsManager;->getBookSettings()Lcom/foobnix/model/AppBook;

    move-result-object v0

    .line 162
    invoke-virtual {p0}, Lorg/ebookdroid/core/AbstractViewController;->getBase()Lorg/ebookdroid/ui/viewer/IActivityController;

    move-result-object v1

    invoke-interface {v1}, Lorg/ebookdroid/ui/viewer/IActivityController;->getDocumentModel()Lorg/ebookdroid/core/models/DocumentModel;

    move-result-object v1

    invoke-virtual {v1}, Lorg/ebookdroid/core/models/DocumentModel;->getPageCount()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/foobnix/model/AppBook;->getCurrentPage(I)Lorg/ebookdroid/core/PageIndex;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 163
    iget v1, v1, Lorg/ebookdroid/core/PageIndex;->docIndex:I

    goto :goto_0

    :cond_1
    move v1, v2

    .line 165
    :goto_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->isAlwaysOpenOnPage1:Z

    if-eqz v3, :cond_2

    goto :goto_1

    :cond_2
    move v2, v1

    .line 170
    :goto_1
    iget v1, v0, Lcom/foobnix/model/AppBook;->x:F

    iget v0, v0, Lcom/foobnix/model/AppBook;->y:F

    invoke-virtual {p0, v2, v1, v0}, Lorg/ebookdroid/core/AbstractViewController;->goToPage(IFF)Lorg/ebookdroid/core/ViewState;

    :cond_3
    :goto_2
    return-void
.end method

.method public final toggleRenderingEffects()V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 281
    invoke-static {p0, v0, v1}, Lorg/ebookdroid/core/EventPool;->newEventReset(Lorg/ebookdroid/core/AbstractViewController;Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;Z)Lorg/ebookdroid/core/EventReset;

    move-result-object v0

    invoke-virtual {v0}, Lorg/ebookdroid/core/EventReset;->process()Lorg/ebookdroid/core/ViewState;

    return-void
.end method

.method public final updateMemorySettings()V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 222
    invoke-static {p0, v0, v1}, Lorg/ebookdroid/core/EventPool;->newEventReset(Lorg/ebookdroid/core/AbstractViewController;Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;Z)Lorg/ebookdroid/core/EventReset;

    move-result-object v0

    invoke-virtual {v0}, Lorg/ebookdroid/core/EventReset;->process()Lorg/ebookdroid/core/ViewState;

    return-void
.end method

.method protected final updatePosition(Lorg/ebookdroid/core/Page;Lorg/ebookdroid/core/ViewState;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 177
    invoke-virtual {p2, p1}, Lorg/ebookdroid/core/ViewState;->getPositionOnPage(Lorg/ebookdroid/core/Page;)Landroid/graphics/PointF;

    move-result-object p1

    .line 178
    iget p2, p1, Landroid/graphics/PointF;->x:F

    iget p1, p1, Landroid/graphics/PointF;->y:F

    invoke-static {p2, p1}, Lorg/ebookdroid/common/settings/SettingsManager;->positionChanged(FF)V

    :cond_0
    return-void
.end method

.method public final zoomChanged(FFZ)V
    .locals 2

    .line 190
    iget-boolean v0, p0, Lorg/ebookdroid/core/AbstractViewController;->isShown:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 194
    :cond_0
    iget-object v0, p0, Lorg/ebookdroid/core/AbstractViewController;->inZoom:Ljava/util/concurrent/atomic/AtomicBoolean;

    xor-int/lit8 v1, p3, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 195
    invoke-static {p0, p1, p2, p3}, Lorg/ebookdroid/core/EventPool;->newEventZoom(Lorg/ebookdroid/core/AbstractViewController;FFZ)Lorg/ebookdroid/core/AbstractEventZoom;

    move-result-object p1

    invoke-virtual {p1}, Lorg/ebookdroid/core/AbstractEventZoom;->process()Lorg/ebookdroid/core/ViewState;

    if-nez p3, :cond_1

    .line 198
    iget-object p1, p0, Lorg/ebookdroid/core/AbstractViewController;->inQuickZoom:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :cond_1
    :goto_0
    return-void
.end method
