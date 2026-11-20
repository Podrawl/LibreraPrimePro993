.class public abstract Lorg/ebookdroid/core/AbstractEventScroll;
.super Lorg/ebookdroid/core/AbstractEvent;
.source "AbstractEventScroll.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Lorg/ebookdroid/core/AbstractEventScroll<",
        "TE;>;>",
        "Lorg/ebookdroid/core/AbstractEvent;"
    }
.end annotation


# instance fields
.field private final eventQueue:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "TE;>;"
        }
    .end annotation
.end field

.field protected level:Lorg/ebookdroid/core/PageTreeLevel;


# direct methods
.method protected constructor <init>(Ljava/util/Queue;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Queue<",
            "TE;>;)V"
        }
    .end annotation

    .line 13
    invoke-direct {p0}, Lorg/ebookdroid/core/AbstractEvent;-><init>()V

    .line 14
    iput-object p1, p0, Lorg/ebookdroid/core/AbstractEventScroll;->eventQueue:Ljava/util/Queue;

    return-void
.end method


# virtual methods
.method final init(Lorg/ebookdroid/core/AbstractViewController;)V
    .locals 1

    .line 18
    new-instance v0, Lorg/ebookdroid/core/ViewState;

    invoke-direct {v0, p1}, Lorg/ebookdroid/core/ViewState;-><init>(Lorg/ebookdroid/ui/viewer/IViewController;)V

    iput-object v0, p0, Lorg/ebookdroid/core/AbstractEventScroll;->viewState:Lorg/ebookdroid/core/ViewState;

    .line 19
    iput-object p1, p0, Lorg/ebookdroid/core/AbstractEventScroll;->ctrl:Lorg/ebookdroid/core/AbstractViewController;

    .line 20
    iget-object p1, p0, Lorg/ebookdroid/core/AbstractEventScroll;->viewState:Lorg/ebookdroid/core/ViewState;

    iget p1, p1, Lorg/ebookdroid/core/ViewState;->zoom:F

    invoke-static {p1}, Lorg/ebookdroid/core/PageTreeLevel;->getLevel(F)Lorg/ebookdroid/core/PageTreeLevel;

    move-result-object p1

    iput-object p1, p0, Lorg/ebookdroid/core/AbstractEventScroll;->level:Lorg/ebookdroid/core/PageTreeLevel;

    return-void
.end method

.method public final process()Lorg/ebookdroid/core/ViewState;
    .locals 4

    .line 41
    :try_start_0
    invoke-super {p0}, Lorg/ebookdroid/core/AbstractEvent;->process()Lorg/ebookdroid/core/ViewState;

    move-result-object v0

    iput-object v0, p0, Lorg/ebookdroid/core/AbstractEventScroll;->viewState:Lorg/ebookdroid/core/ViewState;

    .line 42
    iget-object v0, p0, Lorg/ebookdroid/core/AbstractEventScroll;->viewState:Lorg/ebookdroid/core/ViewState;

    iget-object v0, v0, Lorg/ebookdroid/core/ViewState;->pages:Lorg/ebookdroid/core/ViewState$Pages;

    invoke-virtual {v0}, Lorg/ebookdroid/core/ViewState$Pages;->getCurrentPage()Lorg/ebookdroid/core/Page;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 44
    iget-object v1, p0, Lorg/ebookdroid/core/AbstractEventScroll;->ctrl:Lorg/ebookdroid/core/AbstractViewController;

    iget-object v1, v1, Lorg/ebookdroid/core/AbstractViewController;->model:Lorg/ebookdroid/core/models/DocumentModel;

    iget-object v2, v0, Lorg/ebookdroid/core/Page;->index:Lorg/ebookdroid/core/PageIndex;

    iget-object v3, p0, Lorg/ebookdroid/core/AbstractEventScroll;->ctrl:Lorg/ebookdroid/core/AbstractViewController;

    iget-object v3, v3, Lorg/ebookdroid/core/AbstractViewController;->model:Lorg/ebookdroid/core/models/DocumentModel;

    invoke-virtual {v3}, Lorg/ebookdroid/core/models/DocumentModel;->getPageCount()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lorg/ebookdroid/core/models/DocumentModel;->setCurrentPageIndex(Lorg/ebookdroid/core/PageIndex;I)V

    .line 45
    iget-object v1, p0, Lorg/ebookdroid/core/AbstractEventScroll;->ctrl:Lorg/ebookdroid/core/AbstractViewController;

    iget-object v2, p0, Lorg/ebookdroid/core/AbstractEventScroll;->viewState:Lorg/ebookdroid/core/ViewState;

    invoke-virtual {v1, v0, v2}, Lorg/ebookdroid/core/AbstractViewController;->updatePosition(Lorg/ebookdroid/core/Page;Lorg/ebookdroid/core/ViewState;)V

    .line 47
    :cond_0
    iget-object v0, p0, Lorg/ebookdroid/core/AbstractEventScroll;->ctrl:Lorg/ebookdroid/core/AbstractViewController;

    invoke-virtual {v0}, Lorg/ebookdroid/core/AbstractViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object v0

    iget-object v1, p0, Lorg/ebookdroid/core/AbstractEventScroll;->viewState:Lorg/ebookdroid/core/ViewState;

    invoke-interface {v0, v1}, Lorg/ebookdroid/ui/viewer/IView;->redrawView(Lorg/ebookdroid/core/ViewState;)V

    .line 48
    iget-object v0, p0, Lorg/ebookdroid/core/AbstractEventScroll;->viewState:Lorg/ebookdroid/core/ViewState;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 50
    invoke-virtual {p0}, Lorg/ebookdroid/core/AbstractEventScroll;->release()V

    return-object v0

    :catchall_0
    move-exception v0

    invoke-virtual {p0}, Lorg/ebookdroid/core/AbstractEventScroll;->release()V

    .line 51
    throw v0
.end method

.method public process(Lorg/ebookdroid/core/PageTree;)Z
    .locals 2

    .line 61
    iget-object v0, p0, Lorg/ebookdroid/core/AbstractEventScroll;->level:Lorg/ebookdroid/core/PageTreeLevel;

    iget-object v0, v0, Lorg/ebookdroid/core/PageTreeLevel;->next:Lorg/ebookdroid/core/PageTreeLevel;

    if-eqz v0, :cond_0

    .line 62
    iget-object v0, p0, Lorg/ebookdroid/core/AbstractEventScroll;->level:Lorg/ebookdroid/core/PageTreeLevel;

    iget-object v0, v0, Lorg/ebookdroid/core/PageTreeLevel;->next:Lorg/ebookdroid/core/PageTreeLevel;

    iget-object v1, p0, Lorg/ebookdroid/core/AbstractEventScroll;->bitmapsToRecycle:Ljava/util/List;

    invoke-virtual {p1, v0, v1}, Lorg/ebookdroid/core/PageTree;->recycleNodes(Lorg/ebookdroid/core/PageTreeLevel;Ljava/util/List;)V

    .line 64
    :cond_0
    iget-object v0, p0, Lorg/ebookdroid/core/AbstractEventScroll;->level:Lorg/ebookdroid/core/PageTreeLevel;

    invoke-virtual {p0, p1, v0}, Lorg/ebookdroid/core/AbstractEventScroll;->process(Lorg/ebookdroid/core/PageTree;Lorg/ebookdroid/core/PageTreeLevel;)Z

    move-result p1

    return p1
.end method

.method public process(Lorg/ebookdroid/core/PageTreeNode;)Z
    .locals 2

    .line 75
    iget-object v0, p0, Lorg/ebookdroid/core/AbstractEventScroll;->viewState:Lorg/ebookdroid/core/ViewState;

    iget-object v1, p1, Lorg/ebookdroid/core/PageTreeNode;->page:Lorg/ebookdroid/core/Page;

    invoke-virtual {v0, v1}, Lorg/ebookdroid/core/ViewState;->getBounds(Lorg/ebookdroid/core/Page;)Landroid/graphics/RectF;

    move-result-object v0

    .line 77
    iget-object v1, p0, Lorg/ebookdroid/core/AbstractEventScroll;->viewState:Lorg/ebookdroid/core/ViewState;

    invoke-virtual {v1, p1, v0}, Lorg/ebookdroid/core/ViewState;->isNodeKeptInMemory(Lorg/ebookdroid/core/PageTreeNode;Landroid/graphics/RectF;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 78
    iget-object v0, p0, Lorg/ebookdroid/core/AbstractEventScroll;->bitmapsToRecycle:Ljava/util/List;

    invoke-virtual {p1, v0}, Lorg/ebookdroid/core/PageTreeNode;->recycle(Ljava/util/List;)Z

    const/4 p1, 0x0

    return p1

    .line 82
    :cond_0
    iget-object v0, p1, Lorg/ebookdroid/core/PageTreeNode;->holder:Lorg/ebookdroid/core/PageTreeNode$BitmapHolder;

    invoke-virtual {v0}, Lorg/ebookdroid/core/PageTreeNode$BitmapHolder;->hasBitmaps()Z

    move-result v0

    if-nez v0, :cond_1

    .line 83
    iget-object v0, p0, Lorg/ebookdroid/core/AbstractEventScroll;->nodesToDecode:Ljava/util/List;

    iget-object v1, p0, Lorg/ebookdroid/core/AbstractEventScroll;->viewState:Lorg/ebookdroid/core/ViewState;

    invoke-virtual {p1, v0, v1}, Lorg/ebookdroid/core/PageTreeNode;->decodePageTreeNode(Ljava/util/List;Lorg/ebookdroid/core/ViewState;)V

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method final release()V
    .locals 1

    const/4 v0, 0x0

    .line 25
    iput-object v0, p0, Lorg/ebookdroid/core/AbstractEventScroll;->ctrl:Lorg/ebookdroid/core/AbstractViewController;

    .line 26
    iput-object v0, p0, Lorg/ebookdroid/core/AbstractEventScroll;->viewState:Lorg/ebookdroid/core/ViewState;

    .line 27
    iput-object v0, p0, Lorg/ebookdroid/core/AbstractEventScroll;->level:Lorg/ebookdroid/core/PageTreeLevel;

    .line 28
    iget-object v0, p0, Lorg/ebookdroid/core/AbstractEventScroll;->bitmapsToRecycle:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 29
    iget-object v0, p0, Lorg/ebookdroid/core/AbstractEventScroll;->nodesToDecode:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 30
    iget-object v0, p0, Lorg/ebookdroid/core/AbstractEventScroll;->eventQueue:Ljava/util/Queue;

    invoke-interface {v0, p0}, Ljava/util/Queue;->offer(Ljava/lang/Object;)Z

    return-void
.end method
