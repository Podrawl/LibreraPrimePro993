.class public abstract Lorg/ebookdroid/core/AbstractEvent;
.super Ljava/lang/Object;
.source "AbstractEvent.java"

# interfaces
.implements Lorg/ebookdroid/core/IEvent;


# instance fields
.field protected final bitmapsToRecycle:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/ebookdroid/common/bitmaps/Bitmaps;",
            ">;"
        }
    .end annotation
.end field

.field public ctrl:Lorg/ebookdroid/core/AbstractViewController;

.field protected final nodesToDecode:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/PageTreeNode;",
            ">;"
        }
    .end annotation
.end field

.field public viewState:Lorg/ebookdroid/core/ViewState;


# direct methods
.method protected constructor <init>()V
    .locals 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/ebookdroid/core/AbstractEvent;->nodesToDecode:Ljava/util/List;

    .line 13
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/ebookdroid/core/AbstractEvent;->bitmapsToRecycle:Ljava/util/List;

    return-void
.end method


# virtual methods
.method protected calculatePageVisibility(Lorg/ebookdroid/core/ViewState;)Lorg/ebookdroid/core/ViewState;
    .locals 8

    .line 84
    iget-object v0, p0, Lorg/ebookdroid/core/AbstractEvent;->ctrl:Lorg/ebookdroid/core/AbstractViewController;

    iget-object v0, v0, Lorg/ebookdroid/core/AbstractViewController;->model:Lorg/ebookdroid/core/models/DocumentModel;

    invoke-virtual {v0}, Lorg/ebookdroid/core/models/DocumentModel;->getPages()[Lorg/ebookdroid/core/Page;

    move-result-object v0

    array-length v1, v0

    const/4 v2, -0x1

    const/4 v3, 0x0

    move v4, v2

    move v5, v4

    :goto_0
    if-ge v3, v1, :cond_3

    aget-object v6, v0, v3

    .line 85
    iget-object v7, p0, Lorg/ebookdroid/core/AbstractEvent;->ctrl:Lorg/ebookdroid/core/AbstractViewController;

    invoke-virtual {v7, v6, p1}, Lorg/ebookdroid/core/AbstractViewController;->isPageVisible(Lorg/ebookdroid/core/Page;Lorg/ebookdroid/core/ViewState;)Z

    move-result v7

    if-eqz v7, :cond_1

    if-ne v4, v2, :cond_0

    .line 87
    iget-object v4, v6, Lorg/ebookdroid/core/Page;->index:Lorg/ebookdroid/core/PageIndex;

    iget v4, v4, Lorg/ebookdroid/core/PageIndex;->viewIndex:I

    .line 89
    :cond_0
    iget-object v5, v6, Lorg/ebookdroid/core/Page;->index:Lorg/ebookdroid/core/PageIndex;

    iget v5, v5, Lorg/ebookdroid/core/PageIndex;->viewIndex:I

    goto :goto_1

    :cond_1
    if-eq v4, v2, :cond_2

    goto :goto_2

    :cond_2
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 94
    :cond_3
    :goto_2
    new-instance v0, Lorg/ebookdroid/core/ViewState;

    invoke-direct {v0, p1, v4, v5}, Lorg/ebookdroid/core/ViewState;-><init>(Lorg/ebookdroid/core/ViewState;II)V

    return-object v0
.end method

.method protected final decodePageTreeNodes(Lorg/ebookdroid/core/ViewState;Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/ebookdroid/core/ViewState;",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/PageTreeNode;",
            ">;)V"
        }
    .end annotation

    .line 98
    new-instance v0, Lorg/ebookdroid/core/PageTreeNodeComparator;

    invoke-direct {v0, p1}, Lorg/ebookdroid/core/PageTreeNodeComparator;-><init>(Lorg/ebookdroid/core/ViewState;)V

    invoke-static {p2, v0}, Ljava/util/Collections;->min(Ljava/util/Collection;Ljava/util/Comparator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/ebookdroid/core/PageTreeNode;

    .line 99
    iget-object v1, p0, Lorg/ebookdroid/core/AbstractEvent;->ctrl:Lorg/ebookdroid/core/AbstractViewController;

    invoke-virtual {v1}, Lorg/ebookdroid/core/AbstractViewController;->getBase()Lorg/ebookdroid/ui/viewer/IActivityController;

    move-result-object v1

    invoke-interface {v1}, Lorg/ebookdroid/ui/viewer/IActivityController;->getDecodeService()Lorg/ebookdroid/core/DecodeService;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 102
    invoke-interface {v1, p1, v0}, Lorg/ebookdroid/core/DecodeService;->decodePage(Lorg/ebookdroid/core/ViewState;Lorg/ebookdroid/core/PageTreeNode;)V

    .line 104
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/ebookdroid/core/PageTreeNode;

    if-eq v2, v0, :cond_0

    .line 106
    invoke-interface {v1, p1, v2}, Lorg/ebookdroid/core/DecodeService;->decodePage(Lorg/ebookdroid/core/ViewState;Lorg/ebookdroid/core/PageTreeNode;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public process()Lorg/ebookdroid/core/ViewState;
    .locals 8

    .line 28
    iget-object v0, p0, Lorg/ebookdroid/core/AbstractEvent;->viewState:Lorg/ebookdroid/core/ViewState;

    invoke-virtual {p0, v0}, Lorg/ebookdroid/core/AbstractEvent;->calculatePageVisibility(Lorg/ebookdroid/core/ViewState;)Lorg/ebookdroid/core/ViewState;

    move-result-object v0

    iput-object v0, p0, Lorg/ebookdroid/core/AbstractEvent;->viewState:Lorg/ebookdroid/core/ViewState;

    .line 30
    iget-object v1, p0, Lorg/ebookdroid/core/AbstractEvent;->ctrl:Lorg/ebookdroid/core/AbstractViewController;

    iget-object v0, v0, Lorg/ebookdroid/core/ViewState;->pages:Lorg/ebookdroid/core/ViewState$Pages;

    iget v0, v0, Lorg/ebookdroid/core/ViewState$Pages;->firstVisible:I

    iput v0, v1, Lorg/ebookdroid/core/AbstractViewController;->firstVisiblePage:I

    .line 31
    iget-object v0, p0, Lorg/ebookdroid/core/AbstractEvent;->ctrl:Lorg/ebookdroid/core/AbstractViewController;

    iget-object v1, p0, Lorg/ebookdroid/core/AbstractEvent;->viewState:Lorg/ebookdroid/core/ViewState;

    iget-object v1, v1, Lorg/ebookdroid/core/ViewState;->pages:Lorg/ebookdroid/core/ViewState$Pages;

    iget v1, v1, Lorg/ebookdroid/core/ViewState$Pages;->lastVisible:I

    iput v1, v0, Lorg/ebookdroid/core/AbstractViewController;->lastVisiblePage:I

    .line 33
    iget-object v0, p0, Lorg/ebookdroid/core/AbstractEvent;->ctrl:Lorg/ebookdroid/core/AbstractViewController;

    iget-object v0, v0, Lorg/ebookdroid/core/AbstractViewController;->model:Lorg/ebookdroid/core/models/DocumentModel;

    invoke-virtual {v0}, Lorg/ebookdroid/core/models/DocumentModel;->getPages()[Lorg/ebookdroid/core/Page;

    move-result-object v0

    .line 34
    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    .line 35
    iget-object v5, v4, Lorg/ebookdroid/core/Page;->index:Lorg/ebookdroid/core/PageIndex;

    iget v5, v5, Lorg/ebookdroid/core/PageIndex;->viewIndex:I

    array-length v6, v0

    const/4 v7, 0x1

    sub-int/2addr v6, v7

    if-ne v5, v6, :cond_0

    .line 36
    iput-boolean v7, v4, Lorg/ebookdroid/core/Page;->isLastPage:Z

    goto :goto_1

    .line 38
    :cond_0
    iput-boolean v2, v4, Lorg/ebookdroid/core/Page;->isLastPage:Z

    .line 40
    :goto_1
    invoke-virtual {p0, v4}, Lorg/ebookdroid/core/AbstractEvent;->process(Lorg/ebookdroid/core/Page;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 43
    :cond_1
    iget-object v0, p0, Lorg/ebookdroid/core/AbstractEvent;->bitmapsToRecycle:Ljava/util/List;

    invoke-static {v0}, Lorg/ebookdroid/common/bitmaps/BitmapManager;->release(Ljava/util/List;)V

    .line 45
    iget-object v0, p0, Lorg/ebookdroid/core/AbstractEvent;->nodesToDecode:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 46
    iget-object v0, p0, Lorg/ebookdroid/core/AbstractEvent;->viewState:Lorg/ebookdroid/core/ViewState;

    iget-object v1, p0, Lorg/ebookdroid/core/AbstractEvent;->nodesToDecode:Ljava/util/List;

    invoke-virtual {p0, v0, v1}, Lorg/ebookdroid/core/AbstractEvent;->decodePageTreeNodes(Lorg/ebookdroid/core/ViewState;Ljava/util/List;)V

    .line 49
    :cond_2
    iget-object v0, p0, Lorg/ebookdroid/core/AbstractEvent;->viewState:Lorg/ebookdroid/core/ViewState;

    return-object v0
.end method

.method public final process(Lorg/ebookdroid/core/Page;)Z
    .locals 2

    .line 59
    iget-boolean v0, p1, Lorg/ebookdroid/core/Page;->recycled:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 62
    :cond_0
    iget-object v0, p0, Lorg/ebookdroid/core/AbstractEvent;->viewState:Lorg/ebookdroid/core/ViewState;

    invoke-virtual {v0, p1}, Lorg/ebookdroid/core/ViewState;->isPageKeptInMemory(Lorg/ebookdroid/core/Page;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lorg/ebookdroid/core/AbstractEvent;->viewState:Lorg/ebookdroid/core/ViewState;

    invoke-virtual {v0, p1}, Lorg/ebookdroid/core/ViewState;->isPageVisible(Lorg/ebookdroid/core/Page;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 66
    :cond_1
    iget-object v0, p0, Lorg/ebookdroid/core/AbstractEvent;->viewState:Lorg/ebookdroid/core/ViewState;

    invoke-virtual {p0, v0, p1}, Lorg/ebookdroid/core/AbstractEvent;->recyclePage(Lorg/ebookdroid/core/ViewState;Lorg/ebookdroid/core/Page;)V

    return v1

    .line 63
    :cond_2
    :goto_0
    iget-object p1, p1, Lorg/ebookdroid/core/Page;->nodes:Lorg/ebookdroid/core/PageTree;

    invoke-virtual {p0, p1}, Lorg/ebookdroid/core/AbstractEvent;->process(Lorg/ebookdroid/core/PageTree;)Z

    move-result p1

    return p1
.end method

.method public process(Lorg/ebookdroid/core/PageTree;Lorg/ebookdroid/core/PageTreeLevel;)Z
    .locals 1

    const/4 v0, 0x1

    .line 78
    invoke-virtual {p1, p0, p2, v0}, Lorg/ebookdroid/core/PageTree;->process(Lorg/ebookdroid/core/IEvent;Lorg/ebookdroid/core/PageTreeLevel;Z)Z

    move-result p1

    return p1
.end method

.method protected final recyclePage(Lorg/ebookdroid/core/ViewState;Lorg/ebookdroid/core/Page;)V
    .locals 1

    .line 113
    iget-object p1, p2, Lorg/ebookdroid/core/Page;->nodes:Lorg/ebookdroid/core/PageTree;

    iget-object p2, p0, Lorg/ebookdroid/core/AbstractEvent;->bitmapsToRecycle:Ljava/util/List;

    const/4 v0, 0x1

    invoke-virtual {p1, p2, v0}, Lorg/ebookdroid/core/PageTree;->recycleAll(Ljava/util/List;Z)Z

    return-void
.end method
