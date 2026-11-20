.class public Lorg/ebookdroid/core/VScrollController;
.super Lorg/ebookdroid/core/AbstractScrollController;
.source "VScrollController.java"


# direct methods
.method public constructor <init>(Lorg/ebookdroid/ui/viewer/IActivityController;)V
    .locals 1

    .line 16
    sget-object v0, Lorg/ebookdroid/common/settings/types/DocumentViewMode;->VERTICALL_SCROLL:Lorg/ebookdroid/common/settings/types/DocumentViewMode;

    invoke-direct {p0, p1, v0}, Lorg/ebookdroid/core/AbstractScrollController;-><init>(Lorg/ebookdroid/ui/viewer/IActivityController;Lorg/ebookdroid/common/settings/types/DocumentViewMode;)V

    return-void
.end method


# virtual methods
.method public calcPageBounds(Lorg/ebookdroid/common/settings/types/PageAlign;FII)Landroid/graphics/RectF;
    .locals 0

    .line 135
    new-instance p1, Landroid/graphics/RectF;

    int-to-float p3, p3

    div-float p2, p3, p2

    const/4 p4, 0x0

    invoke-direct {p1, p4, p4, p3, p2}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object p1
.end method

.method public final calculateCurrentPage(Lorg/ebookdroid/core/ViewState;II)I
    .locals 7

    .line 29
    iget-object v0, p1, Lorg/ebookdroid/core/ViewState;->viewRect:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-eq p2, v1, :cond_0

    .line 31
    iget-object v1, p1, Lorg/ebookdroid/core/ViewState;->model:Lorg/ebookdroid/core/models/DocumentModel;

    add-int/lit8 p3, p3, 0x1

    invoke-virtual {v1, p2, p3}, Lorg/ebookdroid/core/models/DocumentModel;->getPages(II)Ljava/lang/Iterable;

    move-result-object p2

    goto :goto_0

    :cond_0
    iget-object p2, p1, Lorg/ebookdroid/core/ViewState;->model:Lorg/ebookdroid/core/models/DocumentModel;

    invoke-virtual {p2, v2}, Lorg/ebookdroid/core/models/DocumentModel;->getPages(I)Ljava/lang/Iterable;

    move-result-object p2

    .line 33
    :goto_0
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const-wide v3, 0x7fffffffffffffffL

    :cond_1
    :goto_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lorg/ebookdroid/core/Page;

    .line 34
    invoke-virtual {p1, p3}, Lorg/ebookdroid/core/ViewState;->getBounds(Lorg/ebookdroid/core/Page;)Landroid/graphics/RectF;

    move-result-object v1

    .line 35
    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    sub-int/2addr v1, v0

    .line 36
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    int-to-long v5, v1

    cmp-long v1, v5, v3

    if-gez v1, :cond_1

    .line 39
    iget-object p3, p3, Lorg/ebookdroid/core/Page;->index:Lorg/ebookdroid/core/PageIndex;

    iget p3, p3, Lorg/ebookdroid/core/PageIndex;->viewIndex:I

    move v2, p3

    move-wide v3, v5

    goto :goto_1

    :cond_2
    return v2
.end method

.method public final getBottomScrollLimit()I
    .locals 3

    .line 72
    invoke-virtual {p0}, Lorg/ebookdroid/core/VScrollController;->getHeight()I

    .line 74
    iget-object v0, p0, Lorg/ebookdroid/core/VScrollController;->model:Lorg/ebookdroid/core/models/DocumentModel;

    invoke-virtual {v0}, Lorg/ebookdroid/core/models/DocumentModel;->getLastPageObject()Lorg/ebookdroid/core/Page;

    move-result-object v0

    if-nez v0, :cond_0

    .line 76
    iget-object v0, p0, Lorg/ebookdroid/core/VScrollController;->model:Lorg/ebookdroid/core/models/DocumentModel;

    invoke-virtual {v0}, Lorg/ebookdroid/core/models/DocumentModel;->getCurrentPageObject()Lorg/ebookdroid/core/Page;

    move-result-object v0

    .line 79
    :cond_0
    invoke-virtual {p0}, Lorg/ebookdroid/core/VScrollController;->getBase()Lorg/ebookdroid/ui/viewer/IActivityController;

    move-result-object v1

    invoke-interface {v1}, Lorg/ebookdroid/ui/viewer/IActivityController;->getZoomModel()Lorg/ebookdroid/core/models/ZoomModel;

    move-result-object v1

    invoke-virtual {v1}, Lorg/ebookdroid/core/models/ZoomModel;->getZoom()F

    move-result v1

    .line 81
    invoke-virtual {v0, v1}, Lorg/ebookdroid/core/Page;->getBounds(F)Landroid/graphics/RectF;

    move-result-object v1

    if-eqz v0, :cond_1

    .line 82
    iget v0, v1, Landroid/graphics/RectF;->top:F

    iget v2, v1, Landroid/graphics/RectF;->bottom:F

    iget v1, v1, Landroid/graphics/RectF;->top:F

    sub-float/2addr v2, v1

    sub-float/2addr v0, v2

    float-to-int v0, v0

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method public final getScrollLimits()Landroid/graphics/Rect;
    .locals 5

    .line 52
    invoke-virtual {p0}, Lorg/ebookdroid/core/VScrollController;->getWidth()I

    move-result v0

    .line 53
    invoke-virtual {p0}, Lorg/ebookdroid/core/VScrollController;->getHeight()I

    move-result v1

    .line 55
    iget-object v2, p0, Lorg/ebookdroid/core/VScrollController;->model:Lorg/ebookdroid/core/models/DocumentModel;

    invoke-virtual {v2}, Lorg/ebookdroid/core/models/DocumentModel;->getLastPageObject()Lorg/ebookdroid/core/Page;

    move-result-object v2

    if-nez v2, :cond_0

    .line 57
    iget-object v2, p0, Lorg/ebookdroid/core/VScrollController;->model:Lorg/ebookdroid/core/models/DocumentModel;

    invoke-virtual {v2}, Lorg/ebookdroid/core/models/DocumentModel;->getCurrentPageObject()Lorg/ebookdroid/core/Page;

    move-result-object v2

    .line 60
    :cond_0
    invoke-virtual {p0}, Lorg/ebookdroid/core/VScrollController;->getBase()Lorg/ebookdroid/ui/viewer/IActivityController;

    move-result-object v3

    invoke-interface {v3}, Lorg/ebookdroid/ui/viewer/IActivityController;->getZoomModel()Lorg/ebookdroid/core/models/ZoomModel;

    move-result-object v3

    invoke-virtual {v3}, Lorg/ebookdroid/core/models/ZoomModel;->getZoom()F

    move-result v3

    if-eqz v2, :cond_1

    .line 62
    invoke-virtual {v2, v3}, Lorg/ebookdroid/core/Page;->getBounds(F)Landroid/graphics/RectF;

    move-result-object v2

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    float-to-int v2, v2

    sub-int/2addr v2, v1

    add-int/lit8 v2, v2, 0x78

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    int-to-float v1, v0

    mul-float/2addr v1, v3

    float-to-int v1, v1

    add-int/lit8 v1, v1, -0x78

    mul-int/lit8 v0, v0, -0x1

    add-int/lit8 v0, v0, 0x78

    .line 67
    new-instance v3, Landroid/graphics/Rect;

    const/16 v4, -0x78

    invoke-direct {v3, v0, v4, v1, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object v3
.end method

.method public final declared-synchronized invalidatePageSizes(Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;Lorg/ebookdroid/core/Page;)V
    .locals 9

    monitor-enter p0

    .line 95
    :try_start_0
    iget-boolean v0, p0, Lorg/ebookdroid/core/VScrollController;->isInitialized:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 96
    monitor-exit p0

    return-void

    .line 99
    :cond_0
    :try_start_1
    sget-object v0, Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;->PAGE_ALIGN:Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ne p1, v0, :cond_1

    .line 100
    monitor-exit p0

    return-void

    .line 103
    :cond_1
    :try_start_2
    invoke-virtual {p0}, Lorg/ebookdroid/core/VScrollController;->getWidth()I

    move-result p1

    .line 104
    invoke-virtual {p0}, Lorg/ebookdroid/core/VScrollController;->getHeight()I

    move-result v0

    .line 105
    invoke-static {}, Lorg/ebookdroid/common/settings/SettingsManager;->getBookSettings()Lcom/foobnix/model/AppBook;

    move-result-object v1

    .line 106
    invoke-static {v1}, Lorg/ebookdroid/common/settings/types/DocumentViewMode;->getPageAlign(Lcom/foobnix/model/AppBook;)Lorg/ebookdroid/common/settings/types/PageAlign;

    move-result-object v1

    invoke-static {}, Lorg/ebookdroid/droids/mupdf/codec/NoGaps;->gap()F

    move-result v2

    const/4 v3, 0x0

    if-nez p2, :cond_2

    .line 110
    iget-object p2, p0, Lorg/ebookdroid/core/VScrollController;->model:Lorg/ebookdroid/core/models/DocumentModel;

    invoke-virtual {p2}, Lorg/ebookdroid/core/models/DocumentModel;->getPages()[Lorg/ebookdroid/core/Page;

    move-result-object p2

    array-length v4, p2

    const/4 v5, 0x0

    move v6, v3

    :goto_0
    if-ge v5, v4, :cond_3

    aget-object v7, p2, v5

    .line 111
    invoke-virtual {v7}, Lorg/ebookdroid/core/Page;->getAspectRatio()F

    move-result v8

    invoke-virtual {p0, v1, v8, p1, v0}, Lorg/ebookdroid/core/VScrollController;->calcPageBounds(Lorg/ebookdroid/common/settings/types/PageAlign;FII)Landroid/graphics/RectF;

    move-result-object v8

    .line 112
    invoke-virtual {v8, v3, v6}, Landroid/graphics/RectF;->offset(FF)V

    .line 113
    invoke-virtual {v7, v8}, Lorg/ebookdroid/core/Page;->setBounds(Landroid/graphics/RectF;)V

    .line 114
    invoke-virtual {v8}, Landroid/graphics/RectF;->height()F

    move-result v7

    add-float/2addr v7, v2

    add-float/2addr v6, v7

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_2
    const/high16 v4, 0x3f800000    # 1.0f

    .line 117
    invoke-virtual {p2, v4}, Lorg/ebookdroid/core/Page;->getBounds(F)Landroid/graphics/RectF;

    move-result-object v4

    iget v4, v4, Landroid/graphics/RectF;->top:F

    .line 118
    iget-object v5, p0, Lorg/ebookdroid/core/VScrollController;->model:Lorg/ebookdroid/core/models/DocumentModel;

    iget-object p2, p2, Lorg/ebookdroid/core/Page;->index:Lorg/ebookdroid/core/PageIndex;

    iget p2, p2, Lorg/ebookdroid/core/PageIndex;->viewIndex:I

    invoke-virtual {v5, p2}, Lorg/ebookdroid/core/models/DocumentModel;->getPages(I)Ljava/lang/Iterable;

    move-result-object p2

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/ebookdroid/core/Page;

    .line 119
    invoke-virtual {v5}, Lorg/ebookdroid/core/Page;->getAspectRatio()F

    move-result v6

    invoke-virtual {p0, v1, v6, p1, v0}, Lorg/ebookdroid/core/VScrollController;->calcPageBounds(Lorg/ebookdroid/common/settings/types/PageAlign;FII)Landroid/graphics/RectF;

    move-result-object v6

    .line 120
    invoke-virtual {v6, v3, v4}, Landroid/graphics/RectF;->offset(FF)V

    .line 121
    invoke-virtual {v5, v6}, Lorg/ebookdroid/core/Page;->setBounds(Landroid/graphics/RectF;)V

    .line 122
    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    add-float/2addr v5, v2

    add-float/2addr v4, v5

    goto :goto_1

    .line 125
    :cond_3
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1
.end method
