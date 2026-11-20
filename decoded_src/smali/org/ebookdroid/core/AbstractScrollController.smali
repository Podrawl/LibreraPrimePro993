.class public abstract Lorg/ebookdroid/core/AbstractScrollController;
.super Lorg/ebookdroid/core/AbstractViewController;
.source "AbstractScrollController.java"


# direct methods
.method protected constructor <init>(Lorg/ebookdroid/ui/viewer/IActivityController;Lorg/ebookdroid/common/settings/types/DocumentViewMode;)V
    .locals 0

    .line 16
    invoke-direct {p0, p1, p2}, Lorg/ebookdroid/core/AbstractViewController;-><init>(Lorg/ebookdroid/ui/viewer/IActivityController;Lorg/ebookdroid/common/settings/types/DocumentViewMode;)V

    return-void
.end method


# virtual methods
.method public final drawView(Lorg/ebookdroid/core/EventDraw;)V
    .locals 2

    .line 57
    iget-object v0, p1, Lorg/ebookdroid/core/EventDraw;->viewState:Lorg/ebookdroid/core/ViewState;

    .line 58
    iget-object v1, v0, Lorg/ebookdroid/core/ViewState;->model:Lorg/ebookdroid/core/models/DocumentModel;

    if-nez v1, :cond_0

    return-void

    .line 62
    :cond_0
    iget-object v0, v0, Lorg/ebookdroid/core/ViewState;->pages:Lorg/ebookdroid/core/ViewState$Pages;

    invoke-virtual {v0}, Lorg/ebookdroid/core/ViewState$Pages;->getVisiblePages()Ljava/lang/Iterable;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/ebookdroid/core/Page;

    if-eqz v1, :cond_1

    .line 64
    invoke-virtual {p1, v1}, Lorg/ebookdroid/core/EventDraw;->process(Lorg/ebookdroid/core/Page;)Z

    goto :goto_0

    .line 68
    :cond_2
    invoke-virtual {p0}, Lorg/ebookdroid/core/AbstractScrollController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object p1

    invoke-interface {p1}, Lorg/ebookdroid/ui/viewer/IView;->continueScroll()V

    return-void
.end method

.method public final goToPage(I)Lorg/ebookdroid/core/ViewState;
    .locals 2

    .line 26
    new-instance v0, Lorg/ebookdroid/core/EventGotoPage;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lorg/ebookdroid/core/EventGotoPage;-><init>(Lorg/ebookdroid/core/AbstractViewController;IZ)V

    invoke-virtual {v0}, Lorg/ebookdroid/core/EventGotoPage;->process()Lorg/ebookdroid/core/ViewState;

    move-result-object p1

    return-object p1
.end method

.method public final goToPage(IFF)Lorg/ebookdroid/core/ViewState;
    .locals 1

    .line 47
    new-instance v0, Lorg/ebookdroid/core/EventGotoPage;

    invoke-direct {v0, p0, p1, p2, p3}, Lorg/ebookdroid/core/EventGotoPage;-><init>(Lorg/ebookdroid/core/AbstractViewController;IFF)V

    invoke-virtual {v0}, Lorg/ebookdroid/core/EventGotoPage;->process()Lorg/ebookdroid/core/ViewState;

    move-result-object p1

    return-object p1
.end method

.method public final goToPage(IZ)Lorg/ebookdroid/core/ViewState;
    .locals 1

    .line 37
    new-instance v0, Lorg/ebookdroid/core/EventGotoPage;

    invoke-direct {v0, p0, p1, p2}, Lorg/ebookdroid/core/EventGotoPage;-><init>(Lorg/ebookdroid/core/AbstractViewController;IZ)V

    invoke-virtual {v0}, Lorg/ebookdroid/core/EventGotoPage;->process()Lorg/ebookdroid/core/ViewState;

    move-result-object p1

    return-object p1
.end method

.method public goToPageAndCenter(I)Lorg/ebookdroid/core/ViewState;
    .locals 3

    .line 31
    new-instance v0, Lorg/ebookdroid/core/EventGotoPage;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {v0, p0, p1, v1, v2}, Lorg/ebookdroid/core/EventGotoPage;-><init>(Lorg/ebookdroid/core/AbstractViewController;IZZ)V

    invoke-virtual {v0}, Lorg/ebookdroid/core/EventGotoPage;->process()Lorg/ebookdroid/core/ViewState;

    move-result-object p1

    return-object p1
.end method

.method public final isPageVisible(Lorg/ebookdroid/core/Page;Lorg/ebookdroid/core/ViewState;)Z
    .locals 1

    .line 116
    iget-object v0, p2, Lorg/ebookdroid/core/ViewState;->viewRect:Landroid/graphics/RectF;

    invoke-virtual {p2, p1}, Lorg/ebookdroid/core/ViewState;->getBounds(Lorg/ebookdroid/core/Page;)Landroid/graphics/RectF;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/graphics/RectF;->intersects(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    move-result p1

    return p1
.end method

.method public final onLayoutChanged(Z)Z
    .locals 6

    const/4 v0, 0x0

    .line 79
    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "onLayoutChanged"

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 80
    invoke-static {}, Lorg/ebookdroid/common/settings/SettingsManager;->getBookSettings()Lcom/foobnix/model/AppBook;

    move-result-object v1

    .line 81
    iget-object v2, p0, Lorg/ebookdroid/core/AbstractScrollController;->model:Lorg/ebookdroid/core/models/DocumentModel;

    const/4 v3, -0x1

    if-eqz v2, :cond_0

    iget-object v2, p0, Lorg/ebookdroid/core/AbstractScrollController;->model:Lorg/ebookdroid/core/models/DocumentModel;

    invoke-virtual {v2}, Lorg/ebookdroid/core/models/DocumentModel;->getCurrentViewPageIndex()I

    move-result v2

    goto :goto_0

    :cond_0
    move v2, v3

    :goto_0
    const/4 v4, 0x0

    if-eqz v1, :cond_1

    .line 82
    iget v5, v1, Lcom/foobnix/model/AppBook;->x:F

    goto :goto_1

    :cond_1
    move v5, v4

    :goto_1
    if-eqz v1, :cond_2

    .line 83
    iget v4, v1, Lcom/foobnix/model/AppBook;->y:F

    .line 85
    :cond_2
    invoke-super {p0, p1}, Lorg/ebookdroid/core/AbstractViewController;->onLayoutChanged(Z)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 86
    iget-boolean v0, p0, Lorg/ebookdroid/core/AbstractScrollController;->isShown:Z

    if-eqz v0, :cond_3

    if-eqz p1, :cond_3

    if-eq v2, v3, :cond_3

    .line 87
    invoke-virtual {p0, v2, v5, v4}, Lorg/ebookdroid/core/AbstractScrollController;->goToPage(IFF)Lorg/ebookdroid/core/ViewState;

    :cond_3
    const/4 p1, 0x1

    return p1

    :cond_4
    return v0
.end method

.method public final onScrollChanged(II)V
    .locals 2

    .line 101
    iget-object v0, p0, Lorg/ebookdroid/core/AbstractScrollController;->inZoom:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 105
    :cond_0
    iget-object v0, p0, Lorg/ebookdroid/core/AbstractScrollController;->mode:Lorg/ebookdroid/common/settings/types/DocumentViewMode;

    sget-object v1, Lorg/ebookdroid/common/settings/types/DocumentViewMode;->VERTICALL_SCROLL:Lorg/ebookdroid/common/settings/types/DocumentViewMode;

    if-ne v0, v1, :cond_1

    move p1, p2

    :cond_1
    invoke-static {p0, p1}, Lorg/ebookdroid/core/EventPool;->newEventScroll(Lorg/ebookdroid/core/AbstractViewController;I)Lorg/ebookdroid/core/AbstractEventScroll;

    move-result-object p1

    invoke-virtual {p1}, Lorg/ebookdroid/core/AbstractEventScroll;->process()Lorg/ebookdroid/core/ViewState;

    return-void
.end method

.method public pageUpdated(Lorg/ebookdroid/core/ViewState;Lorg/ebookdroid/core/Page;)V
    .locals 0

    return-void
.end method

.method public updateAnimationType()V
    .locals 0

    return-void
.end method
