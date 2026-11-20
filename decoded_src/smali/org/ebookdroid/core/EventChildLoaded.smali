.class public Lorg/ebookdroid/core/EventChildLoaded;
.super Lorg/ebookdroid/core/AbstractEvent;
.source "EventChildLoaded.java"


# instance fields
.field public bitmapBounds:Landroid/graphics/Rect;

.field public child:Lorg/ebookdroid/core/PageTreeNode;

.field private final eventQueue:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "Lorg/ebookdroid/core/EventChildLoaded;",
            ">;"
        }
    .end annotation
.end field

.field public nodes:Lorg/ebookdroid/core/PageTree;

.field public page:Lorg/ebookdroid/core/Page;


# direct methods
.method public constructor <init>(Ljava/util/Queue;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Queue<",
            "Lorg/ebookdroid/core/EventChildLoaded;",
            ">;)V"
        }
    .end annotation

    .line 23
    invoke-direct {p0}, Lorg/ebookdroid/core/AbstractEvent;-><init>()V

    .line 24
    iput-object p1, p0, Lorg/ebookdroid/core/EventChildLoaded;->eventQueue:Ljava/util/Queue;

    return-void
.end method


# virtual methods
.method final init(Lorg/ebookdroid/core/AbstractViewController;Lorg/ebookdroid/core/PageTreeNode;Landroid/graphics/Rect;)V
    .locals 1

    .line 28
    new-instance v0, Lorg/ebookdroid/core/ViewState;

    invoke-direct {v0, p1}, Lorg/ebookdroid/core/ViewState;-><init>(Lorg/ebookdroid/ui/viewer/IViewController;)V

    iput-object v0, p0, Lorg/ebookdroid/core/EventChildLoaded;->viewState:Lorg/ebookdroid/core/ViewState;

    .line 29
    iput-object p1, p0, Lorg/ebookdroid/core/EventChildLoaded;->ctrl:Lorg/ebookdroid/core/AbstractViewController;

    .line 30
    iget-object p1, p2, Lorg/ebookdroid/core/PageTreeNode;->page:Lorg/ebookdroid/core/Page;

    iput-object p1, p0, Lorg/ebookdroid/core/EventChildLoaded;->page:Lorg/ebookdroid/core/Page;

    .line 31
    iget-object p1, p1, Lorg/ebookdroid/core/Page;->nodes:Lorg/ebookdroid/core/PageTree;

    iput-object p1, p0, Lorg/ebookdroid/core/EventChildLoaded;->nodes:Lorg/ebookdroid/core/PageTree;

    .line 32
    iput-object p2, p0, Lorg/ebookdroid/core/EventChildLoaded;->child:Lorg/ebookdroid/core/PageTreeNode;

    .line 33
    iput-object p3, p0, Lorg/ebookdroid/core/EventChildLoaded;->bitmapBounds:Landroid/graphics/Rect;

    return-void
.end method

.method public final process()Lorg/ebookdroid/core/ViewState;
    .locals 3

    .line 55
    :try_start_0
    iget-object v0, p0, Lorg/ebookdroid/core/EventChildLoaded;->ctrl:Lorg/ebookdroid/core/AbstractViewController;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lorg/ebookdroid/core/EventChildLoaded;->viewState:Lorg/ebookdroid/core/ViewState;

    iget-object v0, v0, Lorg/ebookdroid/core/ViewState;->book:Lcom/foobnix/model/AppBook;

    if-nez v0, :cond_0

    goto :goto_0

    .line 59
    :cond_0
    iget-object v0, p0, Lorg/ebookdroid/core/EventChildLoaded;->viewState:Lorg/ebookdroid/core/ViewState;

    iget-object v1, p0, Lorg/ebookdroid/core/EventChildLoaded;->page:Lorg/ebookdroid/core/Page;

    invoke-virtual {v0, v1}, Lorg/ebookdroid/core/ViewState;->getBounds(Lorg/ebookdroid/core/Page;)Landroid/graphics/RectF;

    move-result-object v0

    .line 60
    iget-object v1, p0, Lorg/ebookdroid/core/EventChildLoaded;->child:Lorg/ebookdroid/core/PageTreeNode;

    iget-object v1, v1, Lorg/ebookdroid/core/PageTreeNode;->parent:Lorg/ebookdroid/core/PageTreeNode;

    if-eqz v1, :cond_1

    .line 62
    invoke-virtual {p0, v1, v0}, Lorg/ebookdroid/core/EventChildLoaded;->recycleParent(Lorg/ebookdroid/core/PageTreeNode;Landroid/graphics/RectF;)V

    .line 64
    :cond_1
    invoke-virtual {p0}, Lorg/ebookdroid/core/EventChildLoaded;->recycleChildren()V

    .line 66
    iget-object v0, p0, Lorg/ebookdroid/core/EventChildLoaded;->ctrl:Lorg/ebookdroid/core/AbstractViewController;

    iget-object v1, p0, Lorg/ebookdroid/core/EventChildLoaded;->viewState:Lorg/ebookdroid/core/ViewState;

    iget-object v2, p0, Lorg/ebookdroid/core/EventChildLoaded;->page:Lorg/ebookdroid/core/Page;

    invoke-virtual {v0, v1, v2}, Lorg/ebookdroid/core/AbstractViewController;->pageUpdated(Lorg/ebookdroid/core/ViewState;Lorg/ebookdroid/core/Page;)V

    .line 67
    iget-object v0, p0, Lorg/ebookdroid/core/EventChildLoaded;->ctrl:Lorg/ebookdroid/core/AbstractViewController;

    iget-object v1, p0, Lorg/ebookdroid/core/EventChildLoaded;->viewState:Lorg/ebookdroid/core/ViewState;

    invoke-virtual {v0, v1}, Lorg/ebookdroid/core/AbstractViewController;->redrawView(Lorg/ebookdroid/core/ViewState;)V

    .line 69
    iget-object v0, p0, Lorg/ebookdroid/core/EventChildLoaded;->viewState:Lorg/ebookdroid/core/ViewState;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 71
    invoke-virtual {p0}, Lorg/ebookdroid/core/EventChildLoaded;->release()V

    return-object v0

    :cond_2
    :goto_0
    invoke-virtual {p0}, Lorg/ebookdroid/core/EventChildLoaded;->release()V

    const/4 v0, 0x0

    return-object v0

    :catchall_0
    move-exception v0

    invoke-virtual {p0}, Lorg/ebookdroid/core/EventChildLoaded;->release()V

    .line 72
    throw v0
.end method

.method public process(Lorg/ebookdroid/core/PageTree;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public process(Lorg/ebookdroid/core/PageTreeNode;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method protected recycleChildren()V
    .locals 3

    .line 93
    iget-object v0, p0, Lorg/ebookdroid/core/EventChildLoaded;->nodes:Lorg/ebookdroid/core/PageTree;

    iget-object v1, p0, Lorg/ebookdroid/core/EventChildLoaded;->child:Lorg/ebookdroid/core/PageTreeNode;

    iget-object v2, p0, Lorg/ebookdroid/core/EventChildLoaded;->bitmapsToRecycle:Ljava/util/List;

    invoke-virtual {v0, v1, v2}, Lorg/ebookdroid/core/PageTree;->recycleChildren(Lorg/ebookdroid/core/PageTreeNode;Ljava/util/List;)Z

    .line 94
    iget-object v0, p0, Lorg/ebookdroid/core/EventChildLoaded;->bitmapsToRecycle:Ljava/util/List;

    invoke-static {v0}, Lorg/ebookdroid/common/bitmaps/BitmapManager;->release(Ljava/util/List;)V

    return-void
.end method

.method protected recycleParent(Lorg/ebookdroid/core/PageTreeNode;Landroid/graphics/RectF;)V
    .locals 2

    .line 76
    iget-object v0, p0, Lorg/ebookdroid/core/EventChildLoaded;->nodes:Lorg/ebookdroid/core/PageTree;

    iget-object v1, p0, Lorg/ebookdroid/core/EventChildLoaded;->viewState:Lorg/ebookdroid/core/ViewState;

    invoke-virtual {v0, p1, v1, p2}, Lorg/ebookdroid/core/PageTree;->isHiddenByChildren(Lorg/ebookdroid/core/PageTreeNode;Lorg/ebookdroid/core/ViewState;Landroid/graphics/RectF;)Z

    move-result v0

    .line 82
    iget-object v1, p0, Lorg/ebookdroid/core/EventChildLoaded;->viewState:Lorg/ebookdroid/core/ViewState;

    invoke-virtual {v1, p1, p2}, Lorg/ebookdroid/core/ViewState;->isNodeVisible(Lorg/ebookdroid/core/PageTreeNode;Landroid/graphics/RectF;)Z

    move-result p1

    if-eqz p1, :cond_1

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    return-void

    .line 83
    :cond_1
    :goto_0
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 84
    iget-object p2, p0, Lorg/ebookdroid/core/EventChildLoaded;->nodes:Lorg/ebookdroid/core/PageTree;

    iget-object v0, p0, Lorg/ebookdroid/core/EventChildLoaded;->child:Lorg/ebookdroid/core/PageTreeNode;

    invoke-virtual {p2, v0, p1}, Lorg/ebookdroid/core/PageTree;->recycleParents(Lorg/ebookdroid/core/PageTreeNode;Ljava/util/List;)Z

    .line 85
    invoke-static {p1}, Lorg/ebookdroid/common/bitmaps/BitmapManager;->release(Ljava/util/List;)V

    return-void
.end method

.method final release()V
    .locals 1

    const/4 v0, 0x0

    .line 37
    iput-object v0, p0, Lorg/ebookdroid/core/EventChildLoaded;->ctrl:Lorg/ebookdroid/core/AbstractViewController;

    .line 38
    iput-object v0, p0, Lorg/ebookdroid/core/EventChildLoaded;->viewState:Lorg/ebookdroid/core/ViewState;

    .line 39
    iput-object v0, p0, Lorg/ebookdroid/core/EventChildLoaded;->child:Lorg/ebookdroid/core/PageTreeNode;

    .line 40
    iput-object v0, p0, Lorg/ebookdroid/core/EventChildLoaded;->nodes:Lorg/ebookdroid/core/PageTree;

    .line 41
    iput-object v0, p0, Lorg/ebookdroid/core/EventChildLoaded;->page:Lorg/ebookdroid/core/Page;

    .line 42
    iget-object v0, p0, Lorg/ebookdroid/core/EventChildLoaded;->bitmapsToRecycle:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 43
    iget-object v0, p0, Lorg/ebookdroid/core/EventChildLoaded;->nodesToDecode:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 44
    iget-object v0, p0, Lorg/ebookdroid/core/EventChildLoaded;->eventQueue:Ljava/util/Queue;

    invoke-interface {v0, p0}, Ljava/util/Queue;->offer(Ljava/lang/Object;)Z

    return-void
.end method
