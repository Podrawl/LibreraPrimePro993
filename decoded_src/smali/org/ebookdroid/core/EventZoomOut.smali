.class public Lorg/ebookdroid/core/EventZoomOut;
.super Lorg/ebookdroid/core/AbstractEventZoom;
.source "EventZoomOut.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/ebookdroid/core/AbstractEventZoom<",
        "Lorg/ebookdroid/core/EventZoomOut;",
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
            "Lorg/ebookdroid/core/EventZoomOut;",
            ">;)V"
        }
    .end annotation

    .line 10
    invoke-direct {p0, p1}, Lorg/ebookdroid/core/AbstractEventZoom;-><init>(Ljava/util/Queue;)V

    return-void
.end method


# virtual methods
.method public process(Lorg/ebookdroid/core/PageTreeNode;)Z
    .locals 2

    .line 21
    iget-object v0, p0, Lorg/ebookdroid/core/EventZoomOut;->viewState:Lorg/ebookdroid/core/ViewState;

    iget-object v1, p1, Lorg/ebookdroid/core/PageTreeNode;->page:Lorg/ebookdroid/core/Page;

    invoke-virtual {v0, v1}, Lorg/ebookdroid/core/ViewState;->getBounds(Lorg/ebookdroid/core/Page;)Landroid/graphics/RectF;

    move-result-object v0

    .line 23
    iget-object v1, p0, Lorg/ebookdroid/core/EventZoomOut;->viewState:Lorg/ebookdroid/core/ViewState;

    invoke-virtual {v1, p1, v0}, Lorg/ebookdroid/core/ViewState;->isNodeKeptInMemory(Lorg/ebookdroid/core/PageTreeNode;Landroid/graphics/RectF;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 24
    iget-object v0, p0, Lorg/ebookdroid/core/EventZoomOut;->bitmapsToRecycle:Ljava/util/List;

    invoke-virtual {p1, v0}, Lorg/ebookdroid/core/PageTreeNode;->recycle(Ljava/util/List;)Z

    const/4 p1, 0x0

    return p1

    .line 28
    :cond_0
    iget-object v0, p1, Lorg/ebookdroid/core/PageTreeNode;->holder:Lorg/ebookdroid/core/PageTreeNode$BitmapHolder;

    invoke-virtual {v0}, Lorg/ebookdroid/core/PageTreeNode$BitmapHolder;->hasBitmaps()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lorg/ebookdroid/core/EventZoomOut;->committed:Z

    if-eqz v0, :cond_2

    .line 29
    :cond_1
    iget-object v0, p0, Lorg/ebookdroid/core/EventZoomOut;->nodesToDecode:Ljava/util/List;

    iget-object v1, p0, Lorg/ebookdroid/core/EventZoomOut;->viewState:Lorg/ebookdroid/core/ViewState;

    invoke-virtual {p1, v0, v1}, Lorg/ebookdroid/core/PageTreeNode;->decodePageTreeNode(Ljava/util/List;Lorg/ebookdroid/core/ViewState;)V

    :cond_2
    const/4 p1, 0x1

    return p1
.end method
