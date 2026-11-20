.class public Lorg/ebookdroid/core/ViewState;
.super Ljava/lang/Object;
.source "ViewState.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/ebookdroid/core/ViewState$Pages;
    }
.end annotation


# instance fields
.field public final app:Lorg/ebookdroid/common/settings/CoreSettings;

.field public final book:Lcom/foobnix/model/AppBook;

.field public final ctrl:Lorg/ebookdroid/ui/viewer/IViewController;

.field public final model:Lorg/ebookdroid/core/models/DocumentModel;

.field public final nightMode:Z

.field public final pageAlign:Lorg/ebookdroid/common/settings/types/PageAlign;

.field public final pages:Lorg/ebookdroid/core/ViewState$Pages;

.field public final paint:Lorg/ebookdroid/core/PagePaint;

.field public final viewBase:Landroid/graphics/PointF;

.field public final viewRect:Landroid/graphics/RectF;

.field public final zoom:F


# direct methods
.method public constructor <init>(Lorg/ebookdroid/core/PageTreeNode;)V
    .locals 0

    .line 35
    iget-object p1, p1, Lorg/ebookdroid/core/PageTreeNode;->page:Lorg/ebookdroid/core/Page;

    iget-object p1, p1, Lorg/ebookdroid/core/Page;->base:Lorg/ebookdroid/ui/viewer/IActivityController;

    invoke-interface {p1}, Lorg/ebookdroid/ui/viewer/IActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/ebookdroid/core/ViewState;-><init>(Lorg/ebookdroid/ui/viewer/IViewController;)V

    return-void
.end method

.method public constructor <init>(Lorg/ebookdroid/core/ViewState;II)V
    .locals 1

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    iget-object v0, p1, Lorg/ebookdroid/core/ViewState;->app:Lorg/ebookdroid/common/settings/CoreSettings;

    iput-object v0, p0, Lorg/ebookdroid/core/ViewState;->app:Lorg/ebookdroid/common/settings/CoreSettings;

    .line 62
    iget-object v0, p1, Lorg/ebookdroid/core/ViewState;->book:Lcom/foobnix/model/AppBook;

    iput-object v0, p0, Lorg/ebookdroid/core/ViewState;->book:Lcom/foobnix/model/AppBook;

    .line 63
    iget-object v0, p1, Lorg/ebookdroid/core/ViewState;->ctrl:Lorg/ebookdroid/ui/viewer/IViewController;

    iput-object v0, p0, Lorg/ebookdroid/core/ViewState;->ctrl:Lorg/ebookdroid/ui/viewer/IViewController;

    .line 64
    iget-object v0, p1, Lorg/ebookdroid/core/ViewState;->model:Lorg/ebookdroid/core/models/DocumentModel;

    iput-object v0, p0, Lorg/ebookdroid/core/ViewState;->model:Lorg/ebookdroid/core/models/DocumentModel;

    .line 66
    iget-object v0, p1, Lorg/ebookdroid/core/ViewState;->viewRect:Landroid/graphics/RectF;

    iput-object v0, p0, Lorg/ebookdroid/core/ViewState;->viewRect:Landroid/graphics/RectF;

    .line 67
    iget-object v0, p1, Lorg/ebookdroid/core/ViewState;->viewBase:Landroid/graphics/PointF;

    iput-object v0, p0, Lorg/ebookdroid/core/ViewState;->viewBase:Landroid/graphics/PointF;

    .line 68
    iget-boolean v0, p1, Lorg/ebookdroid/core/ViewState;->nightMode:Z

    iput-boolean v0, p0, Lorg/ebookdroid/core/ViewState;->nightMode:Z

    .line 69
    iget v0, p1, Lorg/ebookdroid/core/ViewState;->zoom:F

    iput v0, p0, Lorg/ebookdroid/core/ViewState;->zoom:F

    .line 70
    iget-object v0, p1, Lorg/ebookdroid/core/ViewState;->pageAlign:Lorg/ebookdroid/common/settings/types/PageAlign;

    iput-object v0, p0, Lorg/ebookdroid/core/ViewState;->pageAlign:Lorg/ebookdroid/common/settings/types/PageAlign;

    .line 71
    iget-object p1, p1, Lorg/ebookdroid/core/ViewState;->paint:Lorg/ebookdroid/core/PagePaint;

    iput-object p1, p0, Lorg/ebookdroid/core/ViewState;->paint:Lorg/ebookdroid/core/PagePaint;

    .line 73
    new-instance p1, Lorg/ebookdroid/core/ViewState$Pages;

    invoke-direct {p1, p0, p2, p3}, Lorg/ebookdroid/core/ViewState$Pages;-><init>(Lorg/ebookdroid/core/ViewState;II)V

    iput-object p1, p0, Lorg/ebookdroid/core/ViewState;->pages:Lorg/ebookdroid/core/ViewState$Pages;

    return-void
.end method

.method public constructor <init>(Lorg/ebookdroid/ui/viewer/IViewController;)V
    .locals 1

    .line 39
    invoke-interface {p1}, Lorg/ebookdroid/ui/viewer/IViewController;->getBase()Lorg/ebookdroid/ui/viewer/IActivityController;

    move-result-object v0

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IActivityController;->getZoomModel()Lorg/ebookdroid/core/models/ZoomModel;

    move-result-object v0

    invoke-virtual {v0}, Lorg/ebookdroid/core/models/ZoomModel;->getZoom()F

    move-result v0

    invoke-direct {p0, p1, v0}, Lorg/ebookdroid/core/ViewState;-><init>(Lorg/ebookdroid/ui/viewer/IViewController;F)V

    return-void
.end method

.method public constructor <init>(Lorg/ebookdroid/ui/viewer/IViewController;F)V
    .locals 4

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    invoke-static {}, Lorg/ebookdroid/common/settings/CoreSettings;->getInstance()Lorg/ebookdroid/common/settings/CoreSettings;

    move-result-object v0

    iput-object v0, p0, Lorg/ebookdroid/core/ViewState;->app:Lorg/ebookdroid/common/settings/CoreSettings;

    .line 44
    invoke-static {}, Lorg/ebookdroid/common/settings/SettingsManager;->getBookSettings()Lcom/foobnix/model/AppBook;

    move-result-object v1

    iput-object v1, p0, Lorg/ebookdroid/core/ViewState;->book:Lcom/foobnix/model/AppBook;

    .line 45
    iput-object p1, p0, Lorg/ebookdroid/core/ViewState;->ctrl:Lorg/ebookdroid/ui/viewer/IViewController;

    .line 46
    invoke-interface {p1}, Lorg/ebookdroid/ui/viewer/IViewController;->getBase()Lorg/ebookdroid/ui/viewer/IActivityController;

    move-result-object v2

    invoke-interface {v2}, Lorg/ebookdroid/ui/viewer/IActivityController;->getDocumentModel()Lorg/ebookdroid/core/models/DocumentModel;

    move-result-object v2

    iput-object v2, p0, Lorg/ebookdroid/core/ViewState;->model:Lorg/ebookdroid/core/models/DocumentModel;

    .line 48
    new-instance v2, Landroid/graphics/RectF;

    invoke-interface {p1}, Lorg/ebookdroid/ui/viewer/IViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object v3

    invoke-interface {v3}, Lorg/ebookdroid/ui/viewer/IView;->getViewRect()Landroid/graphics/RectF;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    iput-object v2, p0, Lorg/ebookdroid/core/ViewState;->viewRect:Landroid/graphics/RectF;

    .line 49
    invoke-interface {p1}, Lorg/ebookdroid/ui/viewer/IViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object p1

    invoke-interface {p1, v2}, Lorg/ebookdroid/ui/viewer/IView;->getBase(Landroid/graphics/RectF;)Landroid/graphics/PointF;

    move-result-object p1

    iput-object p1, p0, Lorg/ebookdroid/core/ViewState;->viewBase:Landroid/graphics/PointF;

    .line 51
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-boolean p1, p1, Lcom/foobnix/model/AppState;->isDayNotInvert:Z

    iput-boolean p1, p0, Lorg/ebookdroid/core/ViewState;->nightMode:Z

    .line 52
    iput p2, p0, Lorg/ebookdroid/core/ViewState;->zoom:F

    .line 53
    invoke-static {v1}, Lorg/ebookdroid/common/settings/types/DocumentViewMode;->getPageAlign(Lcom/foobnix/model/AppBook;)Lorg/ebookdroid/common/settings/types/PageAlign;

    move-result-object p2

    iput-object p2, p0, Lorg/ebookdroid/core/ViewState;->pageAlign:Lorg/ebookdroid/common/settings/types/PageAlign;

    if-eqz p1, :cond_0

    .line 54
    sget-object p1, Lorg/ebookdroid/core/PagePaint;->NIGHT:Lorg/ebookdroid/core/PagePaint;

    goto :goto_0

    :cond_0
    sget-object p1, Lorg/ebookdroid/core/PagePaint;->DAY:Lorg/ebookdroid/core/PagePaint;

    :goto_0
    iput-object p1, p0, Lorg/ebookdroid/core/ViewState;->paint:Lorg/ebookdroid/core/PagePaint;

    .line 55
    iget-object p1, p1, Lorg/ebookdroid/core/PagePaint;->bitmapPaint:Landroid/graphics/Paint;

    iget-boolean p2, v0, Lorg/ebookdroid/common/settings/CoreSettings;->bitmapFileringEnabled:Z

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 57
    new-instance p1, Lorg/ebookdroid/core/ViewState$Pages;

    invoke-direct {p1, p0}, Lorg/ebookdroid/core/ViewState$Pages;-><init>(Lorg/ebookdroid/core/ViewState;)V

    iput-object p1, p0, Lorg/ebookdroid/core/ViewState;->pages:Lorg/ebookdroid/core/ViewState$Pages;

    return-void
.end method


# virtual methods
.method public getBounds(Lorg/ebookdroid/core/Page;)Landroid/graphics/RectF;
    .locals 1

    .line 77
    iget v0, p0, Lorg/ebookdroid/core/ViewState;->zoom:F

    invoke-virtual {p1, v0}, Lorg/ebookdroid/core/Page;->getBounds(F)Landroid/graphics/RectF;

    move-result-object p1

    return-object p1
.end method

.method public final getPositionOnPage(Lorg/ebookdroid/core/Page;)Landroid/graphics/PointF;
    .locals 4

    .line 108
    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0}, Landroid/graphics/PointF;-><init>()V

    .line 109
    iget-object v1, p0, Lorg/ebookdroid/core/ViewState;->ctrl:Lorg/ebookdroid/ui/viewer/IViewController;

    invoke-interface {v1}, Lorg/ebookdroid/ui/viewer/IViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 111
    invoke-interface {v1}, Lorg/ebookdroid/ui/viewer/IView;->getScrollX()I

    move-result v2

    .line 112
    invoke-interface {v1}, Lorg/ebookdroid/ui/viewer/IView;->getScrollY()I

    move-result v1

    .line 113
    invoke-virtual {p0, p1}, Lorg/ebookdroid/core/ViewState;->getBounds(Lorg/ebookdroid/core/Page;)Landroid/graphics/RectF;

    move-result-object p1

    int-to-float v2, v2

    .line 115
    iget v3, p1, Landroid/graphics/RectF;->left:F

    sub-float/2addr v2, v3

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result v3

    div-float/2addr v2, v3

    iput v2, v0, Landroid/graphics/PointF;->x:F

    int-to-float v1, v1

    .line 116
    iget v2, p1, Landroid/graphics/RectF;->top:F

    sub-float/2addr v1, v2

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result p1

    div-float/2addr v1, p1

    iput v1, v0, Landroid/graphics/PointF;->y:F

    :cond_0
    return-object v0
.end method

.method public final isNodeKeptInMemory(Lorg/ebookdroid/core/PageTreeNode;Landroid/graphics/RectF;)Z
    .locals 6

    .line 89
    iget v0, p0, Lorg/ebookdroid/core/ViewState;->zoom:F

    float-to-double v1, v0

    const-wide/high16 v3, 0x3ff8000000000000L    # 1.5

    cmpg-double v1, v1, v3

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-gez v1, :cond_2

    .line 90
    iget-object p2, p1, Lorg/ebookdroid/core/PageTreeNode;->page:Lorg/ebookdroid/core/Page;

    invoke-virtual {p0, p2}, Lorg/ebookdroid/core/ViewState;->isPageKeptInMemory(Lorg/ebookdroid/core/Page;)Z

    move-result p2

    if-nez p2, :cond_1

    iget-object p1, p1, Lorg/ebookdroid/core/PageTreeNode;->page:Lorg/ebookdroid/core/Page;

    invoke-virtual {p0, p1}, Lorg/ebookdroid/core/ViewState;->isPageVisible(Lorg/ebookdroid/core/Page;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    return v2

    :cond_1
    :goto_0
    return v3

    :cond_2
    float-to-double v0, v0

    const-wide/high16 v4, 0x4004000000000000L    # 2.5

    cmpg-double v0, v0, v4

    if-gez v0, :cond_5

    .line 93
    iget-object v0, p1, Lorg/ebookdroid/core/PageTreeNode;->page:Lorg/ebookdroid/core/Page;

    invoke-virtual {p0, v0}, Lorg/ebookdroid/core/ViewState;->isPageKeptInMemory(Lorg/ebookdroid/core/Page;)Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {p0, p1, p2}, Lorg/ebookdroid/core/ViewState;->isNodeVisible(Lorg/ebookdroid/core/PageTreeNode;Landroid/graphics/RectF;)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_1

    :cond_3
    return v2

    :cond_4
    :goto_1
    return v3

    .line 95
    :cond_5
    invoke-virtual {p0, p1, p2}, Lorg/ebookdroid/core/ViewState;->isNodeVisible(Lorg/ebookdroid/core/PageTreeNode;Landroid/graphics/RectF;)Z

    move-result p1

    return p1
.end method

.method public final isNodeVisible(Landroid/graphics/RectF;)Z
    .locals 1

    .line 104
    iget-object v0, p0, Lorg/ebookdroid/core/ViewState;->viewRect:Landroid/graphics/RectF;

    invoke-static {v0, p1}, Landroid/graphics/RectF;->intersects(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    move-result p1

    return p1
.end method

.method public final isNodeVisible(Lorg/ebookdroid/core/PageTreeNode;Landroid/graphics/RectF;)Z
    .locals 0

    .line 99
    invoke-virtual {p1, p2}, Lorg/ebookdroid/core/PageTreeNode;->getTargetRect(Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object p1

    .line 100
    invoke-virtual {p0, p1}, Lorg/ebookdroid/core/ViewState;->isNodeVisible(Landroid/graphics/RectF;)Z

    move-result p1

    return p1
.end method

.method public final isPageKeptInMemory(Lorg/ebookdroid/core/Page;)Z
    .locals 2

    .line 81
    iget-object v0, p0, Lorg/ebookdroid/core/ViewState;->pages:Lorg/ebookdroid/core/ViewState$Pages;

    iget v0, v0, Lorg/ebookdroid/core/ViewState$Pages;->firstCached:I

    iget-object v1, p1, Lorg/ebookdroid/core/Page;->index:Lorg/ebookdroid/core/PageIndex;

    iget v1, v1, Lorg/ebookdroid/core/PageIndex;->viewIndex:I

    if-gt v0, v1, :cond_0

    iget-object p1, p1, Lorg/ebookdroid/core/Page;->index:Lorg/ebookdroid/core/PageIndex;

    iget p1, p1, Lorg/ebookdroid/core/PageIndex;->viewIndex:I

    iget-object v0, p0, Lorg/ebookdroid/core/ViewState;->pages:Lorg/ebookdroid/core/ViewState$Pages;

    iget v0, v0, Lorg/ebookdroid/core/ViewState$Pages;->lastCached:I

    if-gt p1, v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public final isPageVisible(Lorg/ebookdroid/core/Page;)Z
    .locals 2

    .line 85
    iget-object v0, p0, Lorg/ebookdroid/core/ViewState;->pages:Lorg/ebookdroid/core/ViewState$Pages;

    iget v0, v0, Lorg/ebookdroid/core/ViewState$Pages;->firstVisible:I

    iget-object v1, p1, Lorg/ebookdroid/core/Page;->index:Lorg/ebookdroid/core/PageIndex;

    iget v1, v1, Lorg/ebookdroid/core/PageIndex;->viewIndex:I

    if-gt v0, v1, :cond_0

    iget-object p1, p1, Lorg/ebookdroid/core/Page;->index:Lorg/ebookdroid/core/PageIndex;

    iget p1, p1, Lorg/ebookdroid/core/PageIndex;->viewIndex:I

    iget-object v0, p0, Lorg/ebookdroid/core/ViewState;->pages:Lorg/ebookdroid/core/ViewState$Pages;

    iget v0, v0, Lorg/ebookdroid/core/ViewState$Pages;->lastVisible:I

    if-gt p1, v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 123
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 125
    iget-object v1, p0, Lorg/ebookdroid/core/ViewState;->pages:Lorg/ebookdroid/core/ViewState$Pages;

    invoke-virtual {v1, v0}, Lorg/ebookdroid/core/ViewState$Pages;->toString(Ljava/lang/StringBuilder;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v2, "z: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lorg/ebookdroid/core/ViewState;->zoom:F

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 127
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
