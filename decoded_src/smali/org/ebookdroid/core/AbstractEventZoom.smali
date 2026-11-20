.class public abstract Lorg/ebookdroid/core/AbstractEventZoom;
.super Lorg/ebookdroid/core/AbstractEvent;
.source "AbstractEventZoom.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Lorg/ebookdroid/core/AbstractEventZoom<",
        "TE;>;>",
        "Lorg/ebookdroid/core/AbstractEvent;"
    }
.end annotation


# instance fields
.field public committed:Z

.field private final eventQueue:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "TE;>;"
        }
    .end annotation
.end field

.field public newLevel:Lorg/ebookdroid/core/PageTreeLevel;

.field public newZoom:F

.field public oldLevel:Lorg/ebookdroid/core/PageTreeLevel;

.field public oldZoom:F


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

    .line 20
    invoke-direct {p0}, Lorg/ebookdroid/core/AbstractEvent;-><init>()V

    .line 21
    iput-object p1, p0, Lorg/ebookdroid/core/AbstractEventZoom;->eventQueue:Ljava/util/Queue;

    return-void
.end method


# virtual methods
.method protected final calculatePageVisibility(Lorg/ebookdroid/core/ViewState;)Lorg/ebookdroid/core/ViewState;
    .locals 6

    .line 93
    iget-object v0, p0, Lorg/ebookdroid/core/AbstractEventZoom;->ctrl:Lorg/ebookdroid/core/AbstractViewController;

    iget-object v0, v0, Lorg/ebookdroid/core/AbstractViewController;->model:Lorg/ebookdroid/core/models/DocumentModel;

    invoke-virtual {v0}, Lorg/ebookdroid/core/models/DocumentModel;->getCurrentViewPageIndex()I

    move-result v0

    .line 97
    iget-object v1, p0, Lorg/ebookdroid/core/AbstractEventZoom;->ctrl:Lorg/ebookdroid/core/AbstractViewController;

    iget-object v1, v1, Lorg/ebookdroid/core/AbstractViewController;->model:Lorg/ebookdroid/core/models/DocumentModel;

    invoke-virtual {v1}, Lorg/ebookdroid/core/models/DocumentModel;->getPages()[Lorg/ebookdroid/core/Page;

    move-result-object v1

    .line 98
    invoke-static {v1}, Lorg/emdev/utils/LengthUtils;->isEmpty([Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object p1

    :cond_0
    move v2, v0

    :goto_0
    if-lez v2, :cond_2

    add-int/lit8 v3, v2, -0x1

    .line 104
    iget-object v4, p0, Lorg/ebookdroid/core/AbstractEventZoom;->ctrl:Lorg/ebookdroid/core/AbstractViewController;

    aget-object v5, v1, v3

    invoke-virtual {v4, v5, p1}, Lorg/ebookdroid/core/AbstractViewController;->isPageVisible(Lorg/ebookdroid/core/Page;Lorg/ebookdroid/core/ViewState;)Z

    move-result v4

    if-nez v4, :cond_1

    goto :goto_1

    :cond_1
    move v2, v3

    goto :goto_0

    .line 109
    :cond_2
    :goto_1
    array-length v3, v1

    add-int/lit8 v3, v3, -0x1

    if-ge v0, v3, :cond_4

    add-int/lit8 v3, v0, 0x1

    .line 111
    iget-object v4, p0, Lorg/ebookdroid/core/AbstractEventZoom;->ctrl:Lorg/ebookdroid/core/AbstractViewController;

    aget-object v5, v1, v3

    invoke-virtual {v4, v5, p1}, Lorg/ebookdroid/core/AbstractViewController;->isPageVisible(Lorg/ebookdroid/core/Page;Lorg/ebookdroid/core/ViewState;)Z

    move-result v4

    if-nez v4, :cond_3

    goto :goto_2

    :cond_3
    move v0, v3

    goto :goto_1

    .line 117
    :cond_4
    :goto_2
    new-instance v1, Lorg/ebookdroid/core/ViewState;

    invoke-direct {v1, p1, v2, v0}, Lorg/ebookdroid/core/ViewState;-><init>(Lorg/ebookdroid/core/ViewState;II)V

    return-object v1
.end method

.method final init(Lorg/ebookdroid/core/AbstractViewController;FFZ)V
    .locals 1

    .line 25
    new-instance v0, Lorg/ebookdroid/core/ViewState;

    invoke-direct {v0, p1, p3}, Lorg/ebookdroid/core/ViewState;-><init>(Lorg/ebookdroid/ui/viewer/IViewController;F)V

    iput-object v0, p0, Lorg/ebookdroid/core/AbstractEventZoom;->viewState:Lorg/ebookdroid/core/ViewState;

    .line 26
    iput-object p1, p0, Lorg/ebookdroid/core/AbstractEventZoom;->ctrl:Lorg/ebookdroid/core/AbstractViewController;

    .line 28
    iput p2, p0, Lorg/ebookdroid/core/AbstractEventZoom;->oldZoom:F

    .line 29
    iput p3, p0, Lorg/ebookdroid/core/AbstractEventZoom;->newZoom:F

    .line 31
    invoke-static {p2}, Lorg/ebookdroid/core/PageTreeLevel;->getLevel(F)Lorg/ebookdroid/core/PageTreeLevel;

    move-result-object p1

    iput-object p1, p0, Lorg/ebookdroid/core/AbstractEventZoom;->oldLevel:Lorg/ebookdroid/core/PageTreeLevel;

    .line 32
    invoke-static {p3}, Lorg/ebookdroid/core/PageTreeLevel;->getLevel(F)Lorg/ebookdroid/core/PageTreeLevel;

    move-result-object p1

    iput-object p1, p0, Lorg/ebookdroid/core/AbstractEventZoom;->newLevel:Lorg/ebookdroid/core/PageTreeLevel;

    .line 34
    iput-boolean p4, p0, Lorg/ebookdroid/core/AbstractEventZoom;->committed:Z

    return-void
.end method

.method public final process()Lorg/ebookdroid/core/ViewState;
    .locals 3

    .line 57
    :try_start_0
    iget-boolean v0, p0, Lorg/ebookdroid/core/AbstractEventZoom;->committed:Z

    if-nez v0, :cond_0

    .line 58
    iget-object v0, p0, Lorg/ebookdroid/core/AbstractEventZoom;->ctrl:Lorg/ebookdroid/core/AbstractViewController;

    invoke-virtual {v0}, Lorg/ebookdroid/core/AbstractViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object v0

    iget v1, p0, Lorg/ebookdroid/core/AbstractEventZoom;->newZoom:F

    iget v2, p0, Lorg/ebookdroid/core/AbstractEventZoom;->oldZoom:F

    invoke-interface {v0, v1, v2}, Lorg/ebookdroid/ui/viewer/IView;->invalidateScroll(FF)V

    .line 59
    new-instance v0, Lorg/ebookdroid/core/ViewState;

    iget-object v1, p0, Lorg/ebookdroid/core/AbstractEventZoom;->ctrl:Lorg/ebookdroid/core/AbstractViewController;

    invoke-direct {v0, v1}, Lorg/ebookdroid/core/ViewState;-><init>(Lorg/ebookdroid/ui/viewer/IViewController;)V

    iput-object v0, p0, Lorg/ebookdroid/core/AbstractEventZoom;->viewState:Lorg/ebookdroid/core/ViewState;

    .line 62
    :cond_0
    invoke-super {p0}, Lorg/ebookdroid/core/AbstractEvent;->process()Lorg/ebookdroid/core/ViewState;

    move-result-object v0

    iput-object v0, p0, Lorg/ebookdroid/core/AbstractEventZoom;->viewState:Lorg/ebookdroid/core/ViewState;

    .line 64
    iget-boolean v0, p0, Lorg/ebookdroid/core/AbstractEventZoom;->committed:Z

    if-nez v0, :cond_1

    .line 65
    iget-object v0, p0, Lorg/ebookdroid/core/AbstractEventZoom;->ctrl:Lorg/ebookdroid/core/AbstractViewController;

    iget-object v1, p0, Lorg/ebookdroid/core/AbstractEventZoom;->viewState:Lorg/ebookdroid/core/ViewState;

    invoke-virtual {v0, v1}, Lorg/ebookdroid/core/AbstractViewController;->redrawView(Lorg/ebookdroid/core/ViewState;)V

    goto :goto_0

    .line 67
    :cond_1
    iget v0, p0, Lorg/ebookdroid/core/AbstractEventZoom;->newZoom:F

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lorg/ebookdroid/common/settings/SettingsManager;->zoomChanged(FZ)V

    .line 68
    iget-object v0, p0, Lorg/ebookdroid/core/AbstractEventZoom;->ctrl:Lorg/ebookdroid/core/AbstractViewController;

    iget-object v1, p0, Lorg/ebookdroid/core/AbstractEventZoom;->ctrl:Lorg/ebookdroid/core/AbstractViewController;

    iget-object v1, v1, Lorg/ebookdroid/core/AbstractViewController;->model:Lorg/ebookdroid/core/models/DocumentModel;

    invoke-virtual {v1}, Lorg/ebookdroid/core/models/DocumentModel;->getCurrentPageObject()Lorg/ebookdroid/core/Page;

    move-result-object v1

    iget-object v2, p0, Lorg/ebookdroid/core/AbstractEventZoom;->viewState:Lorg/ebookdroid/core/ViewState;

    invoke-virtual {v0, v1, v2}, Lorg/ebookdroid/core/AbstractViewController;->updatePosition(Lorg/ebookdroid/core/Page;Lorg/ebookdroid/core/ViewState;)V

    .line 70
    :goto_0
    iget-object v0, p0, Lorg/ebookdroid/core/AbstractEventZoom;->viewState:Lorg/ebookdroid/core/ViewState;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 72
    invoke-virtual {p0}, Lorg/ebookdroid/core/AbstractEventZoom;->release()V

    return-object v0

    :catchall_0
    move-exception v0

    invoke-virtual {p0}, Lorg/ebookdroid/core/AbstractEventZoom;->release()V

    .line 73
    throw v0
.end method

.method public final process(Lorg/ebookdroid/core/PageTree;)Z
    .locals 1

    .line 83
    iget-object v0, p0, Lorg/ebookdroid/core/AbstractEventZoom;->newLevel:Lorg/ebookdroid/core/PageTreeLevel;

    invoke-virtual {p0, p1, v0}, Lorg/ebookdroid/core/AbstractEventZoom;->process(Lorg/ebookdroid/core/PageTree;Lorg/ebookdroid/core/PageTreeLevel;)Z

    move-result p1

    return p1
.end method

.method final release()V
    .locals 1

    const/4 v0, 0x0

    .line 40
    iput-object v0, p0, Lorg/ebookdroid/core/AbstractEventZoom;->ctrl:Lorg/ebookdroid/core/AbstractViewController;

    .line 41
    iput-object v0, p0, Lorg/ebookdroid/core/AbstractEventZoom;->viewState:Lorg/ebookdroid/core/ViewState;

    .line 42
    iput-object v0, p0, Lorg/ebookdroid/core/AbstractEventZoom;->oldLevel:Lorg/ebookdroid/core/PageTreeLevel;

    .line 43
    iput-object v0, p0, Lorg/ebookdroid/core/AbstractEventZoom;->newLevel:Lorg/ebookdroid/core/PageTreeLevel;

    .line 44
    iget-object v0, p0, Lorg/ebookdroid/core/AbstractEventZoom;->bitmapsToRecycle:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 45
    iget-object v0, p0, Lorg/ebookdroid/core/AbstractEventZoom;->nodesToDecode:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 46
    iget-object v0, p0, Lorg/ebookdroid/core/AbstractEventZoom;->eventQueue:Ljava/util/Queue;

    invoke-interface {v0, p0}, Ljava/util/Queue;->offer(Ljava/lang/Object;)Z

    return-void
.end method
