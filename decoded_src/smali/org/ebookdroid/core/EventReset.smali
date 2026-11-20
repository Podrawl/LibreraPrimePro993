.class public Lorg/ebookdroid/core/EventReset;
.super Lorg/ebookdroid/core/AbstractEvent;
.source "EventReset.java"


# instance fields
.field protected clearPages:Z

.field private final eventQueue:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "Lorg/ebookdroid/core/EventReset;",
            ">;"
        }
    .end annotation
.end field

.field protected level:Lorg/ebookdroid/core/PageTreeLevel;

.field protected reason:Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;


# direct methods
.method constructor <init>(Ljava/util/Queue;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Queue<",
            "Lorg/ebookdroid/core/EventReset;",
            ">;)V"
        }
    .end annotation

    .line 21
    invoke-direct {p0}, Lorg/ebookdroid/core/AbstractEvent;-><init>()V

    .line 22
    iput-object p1, p0, Lorg/ebookdroid/core/EventReset;->eventQueue:Ljava/util/Queue;

    return-void
.end method


# virtual methods
.method init(Lorg/ebookdroid/core/AbstractViewController;Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;Z)V
    .locals 1

    .line 26
    new-instance v0, Lorg/ebookdroid/core/ViewState;

    invoke-direct {v0, p1}, Lorg/ebookdroid/core/ViewState;-><init>(Lorg/ebookdroid/ui/viewer/IViewController;)V

    iput-object v0, p0, Lorg/ebookdroid/core/EventReset;->viewState:Lorg/ebookdroid/core/ViewState;

    .line 27
    iput-object p1, p0, Lorg/ebookdroid/core/EventReset;->ctrl:Lorg/ebookdroid/core/AbstractViewController;

    .line 28
    iget-object p1, p0, Lorg/ebookdroid/core/EventReset;->viewState:Lorg/ebookdroid/core/ViewState;

    iget p1, p1, Lorg/ebookdroid/core/ViewState;->zoom:F

    invoke-static {p1}, Lorg/ebookdroid/core/PageTreeLevel;->getLevel(F)Lorg/ebookdroid/core/PageTreeLevel;

    move-result-object p1

    iput-object p1, p0, Lorg/ebookdroid/core/EventReset;->level:Lorg/ebookdroid/core/PageTreeLevel;

    .line 29
    iput-object p2, p0, Lorg/ebookdroid/core/EventReset;->reason:Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;

    .line 30
    iput-boolean p3, p0, Lorg/ebookdroid/core/EventReset;->clearPages:Z

    return-void
.end method

.method public process()Lorg/ebookdroid/core/ViewState;
    .locals 6

    .line 51
    :try_start_0
    iget-boolean v0, p0, Lorg/ebookdroid/core/EventReset;->clearPages:Z

    if-eqz v0, :cond_1

    .line 52
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 53
    iget-object v1, p0, Lorg/ebookdroid/core/EventReset;->ctrl:Lorg/ebookdroid/core/AbstractViewController;

    iget-object v1, v1, Lorg/ebookdroid/core/AbstractViewController;->model:Lorg/ebookdroid/core/models/DocumentModel;

    invoke-virtual {v1}, Lorg/ebookdroid/core/models/DocumentModel;->getPages()[Lorg/ebookdroid/core/Page;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, v1, v3

    .line 54
    iget-object v4, v4, Lorg/ebookdroid/core/Page;->nodes:Lorg/ebookdroid/core/PageTree;

    const/4 v5, 0x1

    invoke-virtual {v4, v0, v5}, Lorg/ebookdroid/core/PageTree;->recycleAll(Ljava/util/List;Z)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 56
    :cond_0
    invoke-static {v0}, Lorg/ebookdroid/common/bitmaps/BitmapManager;->release(Ljava/util/List;)V

    .line 58
    :cond_1
    iget-object v0, p0, Lorg/ebookdroid/core/EventReset;->reason:Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;

    if-eqz v0, :cond_2

    .line 59
    iget-object v0, p0, Lorg/ebookdroid/core/EventReset;->ctrl:Lorg/ebookdroid/core/AbstractViewController;

    iget-object v1, p0, Lorg/ebookdroid/core/EventReset;->reason:Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/ebookdroid/core/AbstractViewController;->invalidatePageSizes(Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;Lorg/ebookdroid/core/Page;)V

    .line 60
    iget-object v0, p0, Lorg/ebookdroid/core/EventReset;->ctrl:Lorg/ebookdroid/core/AbstractViewController;

    invoke-virtual {v0}, Lorg/ebookdroid/core/AbstractViewController;->invalidateScroll()V

    .line 61
    new-instance v0, Lorg/ebookdroid/core/ViewState;

    iget-object v1, p0, Lorg/ebookdroid/core/EventReset;->ctrl:Lorg/ebookdroid/core/AbstractViewController;

    invoke-direct {v0, v1}, Lorg/ebookdroid/core/ViewState;-><init>(Lorg/ebookdroid/ui/viewer/IViewController;)V

    iput-object v0, p0, Lorg/ebookdroid/core/EventReset;->viewState:Lorg/ebookdroid/core/ViewState;

    .line 63
    :cond_2
    invoke-super {p0}, Lorg/ebookdroid/core/AbstractEvent;->process()Lorg/ebookdroid/core/ViewState;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 65
    invoke-virtual {p0}, Lorg/ebookdroid/core/EventReset;->release()V

    return-object v0

    :catchall_0
    move-exception v0

    invoke-virtual {p0}, Lorg/ebookdroid/core/EventReset;->release()V

    .line 66
    throw v0
.end method

.method public process(Lorg/ebookdroid/core/PageTree;)Z
    .locals 1

    .line 76
    iget-object v0, p0, Lorg/ebookdroid/core/EventReset;->level:Lorg/ebookdroid/core/PageTreeLevel;

    invoke-virtual {p0, p1, v0}, Lorg/ebookdroid/core/EventReset;->process(Lorg/ebookdroid/core/PageTree;Lorg/ebookdroid/core/PageTreeLevel;)Z

    move-result p1

    return p1
.end method

.method public process(Lorg/ebookdroid/core/PageTreeNode;)Z
    .locals 2

    .line 87
    iget-object v0, p0, Lorg/ebookdroid/core/EventReset;->viewState:Lorg/ebookdroid/core/ViewState;

    iget-object v1, p1, Lorg/ebookdroid/core/PageTreeNode;->page:Lorg/ebookdroid/core/Page;

    invoke-virtual {v0, v1}, Lorg/ebookdroid/core/ViewState;->getBounds(Lorg/ebookdroid/core/Page;)Landroid/graphics/RectF;

    move-result-object v0

    .line 89
    iget-object v1, p0, Lorg/ebookdroid/core/EventReset;->viewState:Lorg/ebookdroid/core/ViewState;

    invoke-virtual {v1, p1, v0}, Lorg/ebookdroid/core/ViewState;->isNodeKeptInMemory(Lorg/ebookdroid/core/PageTreeNode;Landroid/graphics/RectF;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 90
    iget-object v0, p0, Lorg/ebookdroid/core/EventReset;->bitmapsToRecycle:Ljava/util/List;

    invoke-virtual {p1, v0}, Lorg/ebookdroid/core/PageTreeNode;->recycle(Ljava/util/List;)Z

    const/4 p1, 0x0

    return p1

    .line 94
    :cond_0
    iget-object v0, p1, Lorg/ebookdroid/core/PageTreeNode;->holder:Lorg/ebookdroid/core/PageTreeNode$BitmapHolder;

    invoke-virtual {v0}, Lorg/ebookdroid/core/PageTreeNode$BitmapHolder;->hasBitmaps()Z

    move-result v0

    if-nez v0, :cond_1

    .line 95
    iget-object v0, p0, Lorg/ebookdroid/core/EventReset;->nodesToDecode:Ljava/util/List;

    iget-object v1, p0, Lorg/ebookdroid/core/EventReset;->viewState:Lorg/ebookdroid/core/ViewState;

    invoke-virtual {p1, v0, v1}, Lorg/ebookdroid/core/PageTreeNode;->decodePageTreeNode(Ljava/util/List;Lorg/ebookdroid/core/ViewState;)V

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method release()V
    .locals 1

    const/4 v0, 0x0

    .line 34
    iput-object v0, p0, Lorg/ebookdroid/core/EventReset;->ctrl:Lorg/ebookdroid/core/AbstractViewController;

    .line 35
    iput-object v0, p0, Lorg/ebookdroid/core/EventReset;->viewState:Lorg/ebookdroid/core/ViewState;

    .line 36
    iput-object v0, p0, Lorg/ebookdroid/core/EventReset;->level:Lorg/ebookdroid/core/PageTreeLevel;

    .line 37
    iput-object v0, p0, Lorg/ebookdroid/core/EventReset;->reason:Lorg/ebookdroid/ui/viewer/IViewController$InvalidateSizeReason;

    .line 38
    iget-object v0, p0, Lorg/ebookdroid/core/EventReset;->bitmapsToRecycle:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 39
    iget-object v0, p0, Lorg/ebookdroid/core/EventReset;->nodesToDecode:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 40
    iget-object v0, p0, Lorg/ebookdroid/core/EventReset;->eventQueue:Ljava/util/Queue;

    invoke-interface {v0, p0}, Ljava/util/Queue;->offer(Ljava/lang/Object;)Z

    return-void
.end method
