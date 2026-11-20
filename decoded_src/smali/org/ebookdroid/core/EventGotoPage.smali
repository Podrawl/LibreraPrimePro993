.class public Lorg/ebookdroid/core/EventGotoPage;
.super Ljava/lang/Object;
.source "EventGotoPage.java"

# interfaces
.implements Lorg/ebookdroid/core/IEvent;


# instance fields
.field private animte:Z

.field protected final centerPage:Z

.field protected ctrl:Lorg/ebookdroid/core/AbstractViewController;

.field protected model:Lorg/ebookdroid/core/models/DocumentModel;

.field protected final offsetX:F

.field protected final offsetY:F

.field protected toPageIndex:I

.field protected viewState:Lorg/ebookdroid/core/ViewState;


# direct methods
.method public constructor <init>(Lorg/ebookdroid/core/AbstractViewController;IFF)V
    .locals 2

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 22
    iput-boolean v0, p0, Lorg/ebookdroid/core/EventGotoPage;->animte:Z

    .line 48
    new-instance v1, Lorg/ebookdroid/core/ViewState;

    invoke-direct {v1, p1}, Lorg/ebookdroid/core/ViewState;-><init>(Lorg/ebookdroid/ui/viewer/IViewController;)V

    iput-object v1, p0, Lorg/ebookdroid/core/EventGotoPage;->viewState:Lorg/ebookdroid/core/ViewState;

    .line 49
    iput-object p1, p0, Lorg/ebookdroid/core/EventGotoPage;->ctrl:Lorg/ebookdroid/core/AbstractViewController;

    .line 50
    iget-object p1, v1, Lorg/ebookdroid/core/ViewState;->model:Lorg/ebookdroid/core/models/DocumentModel;

    iput-object p1, p0, Lorg/ebookdroid/core/EventGotoPage;->model:Lorg/ebookdroid/core/models/DocumentModel;

    .line 51
    iput-boolean v0, p0, Lorg/ebookdroid/core/EventGotoPage;->centerPage:Z

    .line 52
    iput p2, p0, Lorg/ebookdroid/core/EventGotoPage;->toPageIndex:I

    .line 53
    iput p3, p0, Lorg/ebookdroid/core/EventGotoPage;->offsetX:F

    .line 54
    iput p4, p0, Lorg/ebookdroid/core/EventGotoPage;->offsetY:F

    return-void
.end method

.method public constructor <init>(Lorg/ebookdroid/core/AbstractViewController;IZ)V
    .locals 2

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 22
    iput-boolean v0, p0, Lorg/ebookdroid/core/EventGotoPage;->animte:Z

    .line 25
    new-instance v1, Lorg/ebookdroid/core/ViewState;

    invoke-direct {v1, p1}, Lorg/ebookdroid/core/ViewState;-><init>(Lorg/ebookdroid/ui/viewer/IViewController;)V

    iput-object v1, p0, Lorg/ebookdroid/core/EventGotoPage;->viewState:Lorg/ebookdroid/core/ViewState;

    .line 26
    iput-object p1, p0, Lorg/ebookdroid/core/EventGotoPage;->ctrl:Lorg/ebookdroid/core/AbstractViewController;

    .line 27
    iget-object p1, v1, Lorg/ebookdroid/core/ViewState;->model:Lorg/ebookdroid/core/models/DocumentModel;

    iput-object p1, p0, Lorg/ebookdroid/core/EventGotoPage;->model:Lorg/ebookdroid/core/models/DocumentModel;

    .line 28
    iput-boolean v0, p0, Lorg/ebookdroid/core/EventGotoPage;->centerPage:Z

    .line 29
    iput p2, p0, Lorg/ebookdroid/core/EventGotoPage;->toPageIndex:I

    const/4 p1, 0x0

    .line 30
    iput p1, p0, Lorg/ebookdroid/core/EventGotoPage;->offsetX:F

    .line 31
    iput p1, p0, Lorg/ebookdroid/core/EventGotoPage;->offsetY:F

    .line 32
    iput-boolean p3, p0, Lorg/ebookdroid/core/EventGotoPage;->animte:Z

    return-void
.end method

.method public constructor <init>(Lorg/ebookdroid/core/AbstractViewController;IZZ)V
    .locals 1

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 22
    iput-boolean v0, p0, Lorg/ebookdroid/core/EventGotoPage;->animte:Z

    .line 36
    new-instance v0, Lorg/ebookdroid/core/ViewState;

    invoke-direct {v0, p1}, Lorg/ebookdroid/core/ViewState;-><init>(Lorg/ebookdroid/ui/viewer/IViewController;)V

    iput-object v0, p0, Lorg/ebookdroid/core/EventGotoPage;->viewState:Lorg/ebookdroid/core/ViewState;

    .line 37
    iput-object p1, p0, Lorg/ebookdroid/core/EventGotoPage;->ctrl:Lorg/ebookdroid/core/AbstractViewController;

    .line 38
    iget-object p1, v0, Lorg/ebookdroid/core/ViewState;->model:Lorg/ebookdroid/core/models/DocumentModel;

    iput-object p1, p0, Lorg/ebookdroid/core/EventGotoPage;->model:Lorg/ebookdroid/core/models/DocumentModel;

    .line 39
    iput-boolean p4, p0, Lorg/ebookdroid/core/EventGotoPage;->centerPage:Z

    .line 40
    iput p2, p0, Lorg/ebookdroid/core/EventGotoPage;->toPageIndex:I

    const/4 p1, 0x0

    .line 41
    iput p1, p0, Lorg/ebookdroid/core/EventGotoPage;->offsetX:F

    .line 42
    iput p1, p0, Lorg/ebookdroid/core/EventGotoPage;->offsetY:F

    .line 43
    iput-boolean p3, p0, Lorg/ebookdroid/core/EventGotoPage;->animte:Z

    return-void
.end method


# virtual methods
.method protected calculateScroll(Lorg/ebookdroid/core/Page;II)Landroid/graphics/PointF;
    .locals 4

    .line 102
    iget-object p3, p0, Lorg/ebookdroid/core/EventGotoPage;->ctrl:Lorg/ebookdroid/core/AbstractViewController;

    invoke-virtual {p3}, Lorg/ebookdroid/core/AbstractViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object p3

    invoke-interface {p3}, Lorg/ebookdroid/ui/viewer/IView;->getViewRect()Landroid/graphics/RectF;

    move-result-object p3

    .line 103
    iget-object v0, p0, Lorg/ebookdroid/core/EventGotoPage;->viewState:Lorg/ebookdroid/core/ViewState;

    iget v0, v0, Lorg/ebookdroid/core/ViewState;->zoom:F

    invoke-virtual {p1, v0}, Lorg/ebookdroid/core/Page;->getBounds(F)Landroid/graphics/RectF;

    move-result-object p1

    .line 104
    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result v0

    .line 105
    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result v1

    .line 107
    iget-boolean v2, p0, Lorg/ebookdroid/core/EventGotoPage;->centerPage:Z

    if-eqz v2, :cond_0

    .line 108
    new-instance p2, Landroid/graphics/PointF;

    iget v2, p0, Lorg/ebookdroid/core/EventGotoPage;->offsetX:F

    mul-float/2addr v2, v0

    iget p1, p1, Landroid/graphics/RectF;->top:F

    invoke-virtual {p3}, Landroid/graphics/RectF;->height()F

    move-result p3

    sub-float/2addr p3, v1

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p3, v0

    sub-float/2addr p1, p3

    invoke-direct {p2, v2, p1}, Landroid/graphics/PointF;-><init>(FF)V

    return-object p2

    .line 110
    :cond_0
    iget p3, p1, Landroid/graphics/RectF;->left:F

    invoke-static {p3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p3

    iget v2, p0, Lorg/ebookdroid/core/EventGotoPage;->offsetX:F

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {p3, v2, v3}, [Ljava/lang/Object;

    move-result-object p3

    const-string v2, "calculateScroll"

    invoke-static {v2, p3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 111
    iget p3, p1, Landroid/graphics/RectF;->left:F

    const/4 v2, 0x0

    cmpl-float p3, p3, v2

    if-nez p3, :cond_1

    iget p3, p0, Lorg/ebookdroid/core/EventGotoPage;->offsetX:F

    cmpl-float p3, p3, v2

    if-nez p3, :cond_1

    .line 112
    new-instance p3, Landroid/graphics/PointF;

    int-to-float p2, p2

    iget p1, p1, Landroid/graphics/RectF;->top:F

    iget v0, p0, Lorg/ebookdroid/core/EventGotoPage;->offsetY:F

    mul-float/2addr v0, v1

    add-float/2addr p1, v0

    invoke-direct {p3, p2, p1}, Landroid/graphics/PointF;-><init>(FF)V

    return-object p3

    .line 114
    :cond_1
    new-instance p2, Landroid/graphics/PointF;

    iget p3, p1, Landroid/graphics/RectF;->left:F

    iget v2, p0, Lorg/ebookdroid/core/EventGotoPage;->offsetX:F

    mul-float/2addr v2, v0

    add-float/2addr p3, v2

    iget p1, p1, Landroid/graphics/RectF;->top:F

    iget v0, p0, Lorg/ebookdroid/core/EventGotoPage;->offsetY:F

    mul-float/2addr v0, v1

    add-float/2addr p1, v0

    invoke-direct {p2, p3, p1}, Landroid/graphics/PointF;-><init>(FF)V

    return-object p2
.end method

.method protected isScrollRequired(IIII)Z
    .locals 3

    .line 120
    sget-object v0, Lorg/ebookdroid/core/EventGotoPage$1;->$SwitchMap$org$ebookdroid$common$settings$types$DocumentViewMode:[I

    iget-object v1, p0, Lorg/ebookdroid/core/EventGotoPage;->ctrl:Lorg/ebookdroid/core/AbstractViewController;

    iget-object v1, v1, Lorg/ebookdroid/core/AbstractViewController;->mode:Lorg/ebookdroid/common/settings/types/DocumentViewMode;

    invoke-virtual {v1}, Lorg/ebookdroid/common/settings/types/DocumentViewMode;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_2

    const/4 p1, 0x2

    if-eq v0, p1, :cond_0

    return v2

    :cond_0
    if-eq p2, p4, :cond_1

    return v2

    :cond_1
    return v1

    :cond_2
    if-eq p1, p3, :cond_3

    return v2

    :cond_3
    return v1
.end method

.method public process()Lorg/ebookdroid/core/ViewState;
    .locals 6

    .line 59
    iget-object v0, p0, Lorg/ebookdroid/core/EventGotoPage;->model:Lorg/ebookdroid/core/models/DocumentModel;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 63
    :cond_0
    invoke-virtual {v0}, Lorg/ebookdroid/core/models/DocumentModel;->getPageCount()I

    move-result v0

    .line 64
    iget v1, p0, Lorg/ebookdroid/core/EventGotoPage;->toPageIndex:I

    if-gez v1, :cond_1

    if-lt v1, v0, :cond_1

    .line 65
    iget-object v0, p0, Lorg/ebookdroid/core/EventGotoPage;->viewState:Lorg/ebookdroid/core/ViewState;

    return-object v0

    .line 68
    :cond_1
    iget-object v0, p0, Lorg/ebookdroid/core/EventGotoPage;->model:Lorg/ebookdroid/core/models/DocumentModel;

    invoke-virtual {v0, v1}, Lorg/ebookdroid/core/models/DocumentModel;->getPageObject(I)Lorg/ebookdroid/core/Page;

    move-result-object v0

    if-nez v0, :cond_2

    .line 70
    iget-object v0, p0, Lorg/ebookdroid/core/EventGotoPage;->viewState:Lorg/ebookdroid/core/ViewState;

    return-object v0

    .line 74
    :cond_2
    iget-object v1, p0, Lorg/ebookdroid/core/EventGotoPage;->ctrl:Lorg/ebookdroid/core/AbstractViewController;

    invoke-virtual {v1}, Lorg/ebookdroid/core/AbstractViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object v1

    .line 76
    invoke-interface {v1}, Lorg/ebookdroid/ui/viewer/IView;->getScrollX()I

    move-result v2

    .line 77
    invoke-interface {v1}, Lorg/ebookdroid/ui/viewer/IView;->getScrollY()I

    move-result v3

    .line 79
    invoke-virtual {p0, v0, v2, v3}, Lorg/ebookdroid/core/EventGotoPage;->calculateScroll(Lorg/ebookdroid/core/Page;II)Landroid/graphics/PointF;

    move-result-object v0

    .line 81
    iget-boolean v4, p0, Lorg/ebookdroid/core/EventGotoPage;->centerPage:Z

    if-nez v4, :cond_3

    .line 82
    iget v4, v0, Landroid/graphics/PointF;->y:F

    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v5

    iget v5, v5, Lcom/foobnix/sys/TempHolder;->documentTitleBarHeight:I

    int-to-float v5, v5

    sub-float/2addr v4, v5

    iput v4, v0, Landroid/graphics/PointF;->y:F

    .line 83
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v4

    iget v4, v4, Lcom/foobnix/sys/TempHolder;->documentTitleBarHeight:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v5, "documentTitleBarHeight"

    invoke-static {v5, v4}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 86
    :cond_3
    iget v4, v0, Landroid/graphics/PointF;->x:F

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 87
    iget v0, v0, Landroid/graphics/PointF;->y:F

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 89
    invoke-virtual {p0, v4, v0, v2, v3}, Lorg/ebookdroid/core/EventGotoPage;->isScrollRequired(IIII)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 90
    iget-boolean v2, p0, Lorg/ebookdroid/core/EventGotoPage;->animte:Z

    if-eqz v2, :cond_4

    const/4 v2, 0x0

    sub-int/2addr v0, v3

    .line 91
    invoke-interface {v1, v2, v0}, Lorg/ebookdroid/ui/viewer/IView;->startPageScroll(II)V

    goto :goto_0

    .line 93
    :cond_4
    invoke-interface {v1, v4, v0}, Lorg/ebookdroid/ui/viewer/IView;->scrollTo(II)V

    .line 95
    :goto_0
    new-instance v0, Lorg/ebookdroid/core/ViewState;

    iget-object v1, p0, Lorg/ebookdroid/core/EventGotoPage;->ctrl:Lorg/ebookdroid/core/AbstractViewController;

    invoke-direct {v0, v1}, Lorg/ebookdroid/core/ViewState;-><init>(Lorg/ebookdroid/ui/viewer/IViewController;)V

    return-object v0

    .line 98
    :cond_5
    iget-object v0, p0, Lorg/ebookdroid/core/EventGotoPage;->ctrl:Lorg/ebookdroid/core/AbstractViewController;

    iget v1, p0, Lorg/ebookdroid/core/EventGotoPage;->toPageIndex:I

    invoke-static {v0, v1}, Lorg/ebookdroid/core/EventPool;->newEventScrollTo(Lorg/ebookdroid/core/AbstractViewController;I)Lorg/ebookdroid/core/EventScrollTo;

    move-result-object v0

    invoke-virtual {v0}, Lorg/ebookdroid/core/EventScrollTo;->process()Lorg/ebookdroid/core/ViewState;

    move-result-object v0

    return-object v0
.end method

.method public process(Lorg/ebookdroid/core/Page;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public process(Lorg/ebookdroid/core/PageTree;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public process(Lorg/ebookdroid/core/PageTree;Lorg/ebookdroid/core/PageTreeLevel;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public process(Lorg/ebookdroid/core/PageTreeNode;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method
