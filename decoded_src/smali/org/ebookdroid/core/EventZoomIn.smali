.class public Lorg/ebookdroid/core/EventZoomIn;
.super Lorg/ebookdroid/core/AbstractEventZoom;
.source "EventZoomIn.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/ebookdroid/core/AbstractEventZoom<",
        "Lorg/ebookdroid/core/EventZoomIn;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Ljava/util/Queue;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Queue<",
            "Lorg/ebookdroid/core/EventZoomIn;",
            ">;)V"
        }
    .end annotation

    .line 10
    invoke-direct {p0, p1}, Lorg/ebookdroid/core/AbstractEventZoom;-><init>(Ljava/util/Queue;)V

    return-void
.end method


# virtual methods
.method protected final isReDecodingRequired(Lorg/ebookdroid/core/ViewState;Lorg/ebookdroid/core/PageTreeNode;Z)Z
    .locals 6

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p3, :cond_1

    .line 39
    iget p1, p1, Lorg/ebookdroid/core/ViewState;->zoom:F

    iget p2, p2, Lorg/ebookdroid/core/PageTreeNode;->bitmapZoom:F

    cmpl-float p1, p1, p2

    if-eqz p1, :cond_0

    return v0

    :cond_0
    return v1

    .line 41
    :cond_1
    iget-object p3, p1, Lorg/ebookdroid/core/ViewState;->app:Lorg/ebookdroid/common/settings/CoreSettings;

    iget-boolean p3, p3, Lorg/ebookdroid/common/settings/CoreSettings;->reloadDuringZoom:Z

    if-eqz p3, :cond_2

    iget p1, p1, Lorg/ebookdroid/core/ViewState;->zoom:F

    float-to-double v2, p1

    iget p1, p2, Lorg/ebookdroid/core/PageTreeNode;->bitmapZoom:F

    float-to-double p1, p1

    const-wide v4, 0x3ff3333333333333L    # 1.2

    mul-double/2addr p1, v4

    cmpl-double p1, v2, p1

    if-lez p1, :cond_2

    return v0

    :cond_2
    return v1
.end method

.method public final process(Lorg/ebookdroid/core/PageTreeNode;)Z
    .locals 2

    .line 21
    iget-object v0, p0, Lorg/ebookdroid/core/EventZoomIn;->viewState:Lorg/ebookdroid/core/ViewState;

    iget-object v1, p1, Lorg/ebookdroid/core/PageTreeNode;->page:Lorg/ebookdroid/core/Page;

    invoke-virtual {v0, v1}, Lorg/ebookdroid/core/ViewState;->getBounds(Lorg/ebookdroid/core/Page;)Landroid/graphics/RectF;

    move-result-object v0

    .line 23
    iget-object v1, p0, Lorg/ebookdroid/core/EventZoomIn;->viewState:Lorg/ebookdroid/core/ViewState;

    invoke-virtual {v1, p1, v0}, Lorg/ebookdroid/core/ViewState;->isNodeKeptInMemory(Lorg/ebookdroid/core/PageTreeNode;Landroid/graphics/RectF;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 24
    iget-object v0, p0, Lorg/ebookdroid/core/EventZoomIn;->bitmapsToRecycle:Ljava/util/List;

    invoke-virtual {p1, v0}, Lorg/ebookdroid/core/PageTreeNode;->recycle(Ljava/util/List;)Z

    const/4 p1, 0x0

    return p1

    .line 28
    :cond_0
    iget-object v0, p0, Lorg/ebookdroid/core/EventZoomIn;->viewState:Lorg/ebookdroid/core/ViewState;

    iget-boolean v1, p0, Lorg/ebookdroid/core/EventZoomIn;->committed:Z

    invoke-virtual {p0, v0, p1, v1}, Lorg/ebookdroid/core/EventZoomIn;->isReDecodingRequired(Lorg/ebookdroid/core/ViewState;Lorg/ebookdroid/core/PageTreeNode;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 29
    const-string v0, "Zoom changed"

    invoke-virtual {p1, v0}, Lorg/ebookdroid/core/PageTreeNode;->stopDecodingThisNode(Ljava/lang/String;)V

    .line 30
    iget-object v0, p0, Lorg/ebookdroid/core/EventZoomIn;->nodesToDecode:Ljava/util/List;

    iget-object v1, p0, Lorg/ebookdroid/core/EventZoomIn;->viewState:Lorg/ebookdroid/core/ViewState;

    invoke-virtual {p1, v0, v1}, Lorg/ebookdroid/core/PageTreeNode;->decodePageTreeNode(Ljava/util/List;Lorg/ebookdroid/core/ViewState;)V

    goto :goto_0

    .line 31
    :cond_1
    iget-object v0, p1, Lorg/ebookdroid/core/PageTreeNode;->holder:Lorg/ebookdroid/core/PageTreeNode$BitmapHolder;

    invoke-virtual {v0}, Lorg/ebookdroid/core/PageTreeNode$BitmapHolder;->hasBitmaps()Z

    move-result v0

    if-nez v0, :cond_2

    .line 32
    iget-object v0, p0, Lorg/ebookdroid/core/EventZoomIn;->nodesToDecode:Ljava/util/List;

    iget-object v1, p0, Lorg/ebookdroid/core/EventZoomIn;->viewState:Lorg/ebookdroid/core/ViewState;

    invoke-virtual {p1, v0, v1}, Lorg/ebookdroid/core/PageTreeNode;->decodePageTreeNode(Ljava/util/List;Lorg/ebookdroid/core/ViewState;)V

    :cond_2
    :goto_0
    const/4 p1, 0x1

    return p1
.end method
