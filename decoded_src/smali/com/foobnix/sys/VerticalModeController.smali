.class public Lcom/foobnix/sys/VerticalModeController;
.super Lcom/foobnix/pdf/info/wrapper/DocumentController;
.source "VerticalModeController.java"


# static fields
.field private static final ZOOM_VALUE:D = 0.05


# instance fields
.field begin:J

.field private ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

.field currentX:F

.field currentY:F

.field currentZoom:F

.field handler:Landroid/os/Handler;

.field isLocked:Z

.field outline:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;",
            ">;"
        }
    .end annotation
.end field

.field pageN:F

.field t:Ljava/lang/Thread;


# direct methods
.method static bridge synthetic -$$Nest$fgetctr(Lcom/foobnix/sys/VerticalModeController;)Lorg/ebookdroid/ui/viewer/ViewerActivityController;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    return-object p0
.end method

.method public constructor <init>(Landroid/app/Activity;Lorg/ebookdroid/ui/viewer/ViewerActivityController;)V
    .locals 2

    .line 77
    invoke-direct {p0, p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;-><init>(Landroid/app/Activity;)V

    .line 68
    new-instance p1, Ljava/lang/Thread;

    const-string v0, "@T AutoScroll"

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/foobnix/sys/VerticalModeController;->t:Ljava/lang/Thread;

    const-wide/16 v0, 0x0

    .line 70
    iput-wide v0, p0, Lcom/foobnix/sys/VerticalModeController;->begin:J

    .line 78
    iput-object p2, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    .line 79
    invoke-static {}, Lorg/ebookdroid/common/settings/CoreSettings;->getInstance()Lorg/ebookdroid/common/settings/CoreSettings;

    move-result-object p1

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p2

    iget p2, p2, Lcom/foobnix/model/AppState;->fullScreenMode:I

    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p1, Lorg/ebookdroid/common/settings/CoreSettings;->fullScreen:Z

    .line 80
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/foobnix/sys/VerticalModeController;->handler:Landroid/os/Handler;

    return-void
.end method

.method static synthetic access$000(Lcom/foobnix/sys/VerticalModeController;)Landroid/app/Activity;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/foobnix/sys/VerticalModeController;->activity:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$100(Lcom/foobnix/sys/VerticalModeController;)Landroid/app/Activity;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/foobnix/sys/VerticalModeController;->activity:Landroid/app/Activity;

    return-object p0
.end method


# virtual methods
.method public alignDocument()V
    .locals 3

    .line 617
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentModel()Lorg/ebookdroid/core/models/DocumentModel;

    move-result-object v0

    invoke-virtual {v0}, Lorg/ebookdroid/core/models/DocumentModel;->getCurrentDocPageIndex()I

    move-result v0

    .line 619
    iget-object v1, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getZoomModel()Lorg/ebookdroid/core/models/ZoomModel;

    move-result-object v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Lorg/ebookdroid/core/models/ZoomModel;->initZoom(F)V

    .line 620
    iget-object v1, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getZoomModel()Lorg/ebookdroid/core/models/ZoomModel;

    move-result-object v1

    invoke-virtual {v1}, Lorg/ebookdroid/core/models/ZoomModel;->commit()V

    .line 623
    iget-object v1, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object v1

    invoke-interface {v1, v0}, Lorg/ebookdroid/ui/viewer/IViewController;->goToPageAndCenter(I)Lorg/ebookdroid/core/ViewState;

    return-void
.end method

.method public auto()V
    .locals 2

    .line 540
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController;->activity:Landroid/app/Activity;

    new-instance v1, Lcom/foobnix/sys/VerticalModeController$7;

    invoke-direct {v1, p0}, Lcom/foobnix/sys/VerticalModeController$7;-><init>(Lcom/foobnix/sys/VerticalModeController;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public centerHorizontal()V
    .locals 4

    .line 632
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getZoomModel()Lorg/ebookdroid/core/models/ZoomModel;

    move-result-object v0

    invoke-virtual {v0}, Lorg/ebookdroid/core/models/ZoomModel;->getZoom()F

    move-result v0

    .line 633
    iget-object v1, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentModel()Lorg/ebookdroid/core/models/DocumentModel;

    move-result-object v1

    invoke-virtual {v1}, Lorg/ebookdroid/core/models/DocumentModel;->getCurrentPageObject()Lorg/ebookdroid/core/Page;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/ebookdroid/core/Page;->getBounds(F)Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    float-to-int v0, v0

    .line 634
    iget-object v1, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object v1

    invoke-interface {v1}, Lorg/ebookdroid/ui/viewer/IViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object v1

    invoke-interface {v1}, Lorg/ebookdroid/ui/viewer/IView;->getScrollY()I

    move-result v1

    .line 636
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenWidth()I

    move-result v2

    sub-int v2, v0, v2

    div-int/lit8 v2, v2, 0x2

    .line 637
    iget-object v3, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v3}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object v3

    invoke-interface {v3}, Lorg/ebookdroid/ui/viewer/IViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object v3

    invoke-interface {v3, v2, v1}, Lorg/ebookdroid/ui/viewer/IView;->scrollTo(II)V

    .line 638
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "viewWidth"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method

.method public cleanImageMatrix()V
    .locals 0

    return-void
.end method

.method public clearSelectedText()V
    .locals 3

    .line 183
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;

    sget v2, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;->TYPE_HIDE:I

    invoke-direct {v1, v2}, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;-><init>(I)V

    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 184
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object v0

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IViewController;->clearSelectedText()V

    return-void
.end method

.method public commit()V
    .locals 4

    .line 657
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/foobnix/sys/VerticalModeController$8;

    invoke-direct {v1, p0}, Lcom/foobnix/sys/VerticalModeController$8;-><init>(Lcom/foobnix/sys/VerticalModeController;)V

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public copy(Ljava/io/File;Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 667
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 668
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/16 p2, 0x400

    .line 671
    new-array p2, p2, [B

    .line 673
    :goto_0
    invoke-virtual {v0, p2}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-lez v1, :cond_0

    const/4 v2, 0x0

    .line 674
    invoke-virtual {p1, p2, v2, v1}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    .line 676
    :cond_0
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 677
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    return-void
.end method

.method public deleteAnnotation(JII)V
    .locals 7

    .line 303
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDecodeService()Lorg/ebookdroid/core/DecodeService;

    move-result-object v1

    add-int/lit8 v4, p3, -0x1

    new-instance v6, Lcom/foobnix/sys/VerticalModeController$3;

    invoke-direct {v6, p0, p3}, Lcom/foobnix/sys/VerticalModeController$3;-><init>(Lcom/foobnix/sys/VerticalModeController;I)V

    move-wide v2, p1

    move v5, p4

    invoke-interface/range {v1 .. v6}, Lorg/ebookdroid/core/DecodeService;->deleteAnnotation(JIILcom/foobnix/android/utils/ResultResponse;)V

    return-void
.end method

.method public doSearch(Ljava/lang/String;Lcom/foobnix/android/utils/ResultResponse;II)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Ljava/lang/Integer;",
            ">;II)V"
        }
    .end annotation

    .line 856
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0, p1, p2, p3, p4}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->doSearch(Ljava/lang/String;Lcom/foobnix/android/utils/ResultResponse;II)V

    return-void
.end method

.method public getBookHeight()I
    .locals 1

    .line 126
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object v0

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IView;->getHeight()I

    move-result v0

    return v0
.end method

.method public getBookWidth()I
    .locals 1

    .line 98
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object v0

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IView;->getWidth()I

    move-result v0

    return v0
.end method

.method public getCurentPage()I
    .locals 2

    const/4 v0, 0x1

    .line 839
    :try_start_0
    iget-object v1, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentModel()Lorg/ebookdroid/core/models/DocumentModel;

    move-result-object v1

    invoke-virtual {v1}, Lorg/ebookdroid/core/models/DocumentModel;->getCurrentViewPageIndex()I

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/2addr v1, v0

    return v1

    :catch_0
    return v0
.end method

.method public getCurentPageFirst1()I
    .locals 1

    .line 143
    invoke-virtual {p0}, Lcom/foobnix/sys/VerticalModeController;->getCurentPage()I

    move-result v0

    return v0
.end method

.method public getFootNote(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 968
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentModel()Lorg/ebookdroid/core/models/DocumentModel;

    move-result-object v0

    iget-object v0, v0, Lorg/ebookdroid/core/models/DocumentModel;->decodeService:Lorg/ebookdroid/core/DecodeService;

    invoke-interface {v0, p1, p2}, Lorg/ebookdroid/core/DecodeService;->getFooterNote(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getLinksForPage(I)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/PageLink;",
            ">;"
        }
    .end annotation

    .line 415
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDecodeService()Lorg/ebookdroid/core/DecodeService;

    move-result-object v0

    invoke-interface {v0, p1}, Lorg/ebookdroid/core/DecodeService;->getLinksForPage(I)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public getMediaAttachments()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 974
    :try_start_0
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentModel()Lorg/ebookdroid/core/models/DocumentModel;

    move-result-object v0

    iget-object v0, v0, Lorg/ebookdroid/core/models/DocumentModel;->decodeService:Lorg/ebookdroid/core/DecodeService;

    invoke-interface {v0}, Lorg/ebookdroid/core/DecodeService;->getAttachemnts()Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 976
    :catch_0
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object v0
.end method

.method public getOffsetX()F
    .locals 1

    .line 152
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object v0

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IView;->getScrollX()I

    move-result v0

    int-to-float v0, v0

    return v0
.end method

.method public getOffsetY()F
    .locals 1

    .line 162
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object v0

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IView;->getScrollY()I

    move-result v0

    int-to-float v0, v0

    return v0
.end method

.method public declared-synchronized getOutline(Lcom/foobnix/android/utils/ResultResponse;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Ljava/util/List<",
            "Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;",
            ">;>;Z)V"
        }
    .end annotation

    monitor-enter p0

    .line 915
    :try_start_0
    iget-object p2, p0, Lcom/foobnix/sys/VerticalModeController;->outline:Ljava/util/List;

    if-eqz p2, :cond_0

    .line 916
    invoke-interface {p1, p2}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 917
    monitor-exit p0

    return-void

    .line 921
    :cond_0
    :try_start_1
    invoke-virtual {p0}, Lcom/foobnix/sys/VerticalModeController;->getCurrentBook()Ljava/io/File;

    move-result-object p2

    invoke-static {p2}, Lcom/foobnix/ext/CacheZipUtils;->loadJavaCache(Ljava/io/File;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/ArrayList;

    iput-object p2, p0, Lcom/foobnix/sys/VerticalModeController;->outline:Ljava/util/List;

    if-eqz p2, :cond_1

    .line 923
    invoke-interface {p1, p2}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 924
    monitor-exit p0

    return-void

    .line 927
    :cond_1
    :try_start_2
    iget-object p2, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {p2}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentModel()Lorg/ebookdroid/core/models/DocumentModel;

    move-result-object p2

    iget-object p2, p2, Lorg/ebookdroid/core/models/DocumentModel;->decodeService:Lorg/ebookdroid/core/DecodeService;

    new-instance v0, Lcom/foobnix/sys/VerticalModeController$16;

    invoke-direct {v0, p0, p1}, Lcom/foobnix/sys/VerticalModeController$16;-><init>(Lcom/foobnix/sys/VerticalModeController;Lcom/foobnix/android/utils/ResultResponse;)V

    invoke-interface {p2, v0}, Lorg/ebookdroid/core/DecodeService;->getOutline(Lcom/foobnix/android/utils/ResultResponse;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 964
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

.method public getPageCount()I
    .locals 1

    .line 848
    :try_start_0
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentModel()Lorg/ebookdroid/core/models/DocumentModel;

    move-result-object v0

    invoke-virtual {v0}, Lorg/ebookdroid/core/models/DocumentModel;->getPageCount()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    const/4 v0, 0x0

    return v0
.end method

.method public declared-synchronized getPageHtml()Ljava/lang/String;
    .locals 3

    monitor-enter p0

    .line 407
    :try_start_0
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDecodeService()Lorg/ebookdroid/core/DecodeService;

    move-result-object v0

    invoke-virtual {p0}, Lcom/foobnix/sys/VerticalModeController;->getCurentPageFirst1()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Lorg/ebookdroid/core/DecodeService;->getPageHTML(I)Ljava/lang/String;

    move-result-object v0

    .line 408
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->replaceHTMLforTTS(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 409
    const-string v1, "ttsPAUSE"

    const-string v2, "[-]\n"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 410
    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public getPageUrl(I)Lcom/foobnix/pdf/info/PageUrl;
    .locals 3

    .line 157
    invoke-virtual {p0}, Lcom/foobnix/sys/VerticalModeController;->getCurrentBook()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenWidth()I

    move-result v1

    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenHeight()I

    move-result v2

    invoke-static {v0, p1, v1, v2}, Lcom/foobnix/pdf/info/PageUrl;->build(Ljava/lang/String;III)Lcom/foobnix/pdf/info/PageUrl;

    move-result-object p1

    return-object p1
.end method

.method public getPercentage1()F
    .locals 3

    .line 102
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object v0

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IView;->getScrollY()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object v1

    invoke-interface {v1}, Lorg/ebookdroid/ui/viewer/IViewController;->getBottomScrollLimit()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    .line 105
    iget-object v1, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object v1

    invoke-interface {v1}, Lorg/ebookdroid/ui/viewer/IView;->getScrollY()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v2}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object v2

    invoke-interface {v2}, Lorg/ebookdroid/ui/viewer/IViewController;->getBottomScrollLimit()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "getPercentage-"

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 106
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return v0
.end method

.method public getScrollValue()I
    .locals 3

    .line 563
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object v0

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object v0

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IView;->getHeight()I

    move-result v0

    const/4 v1, 0x4

    invoke-static {v1}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v1

    sub-int/2addr v0, v1

    .line 565
    iget-object v1, p0, Lcom/foobnix/sys/VerticalModeController;->activity:Landroid/app/Activity;

    sget v2, Lcom/foobnix/pdf/info/R$id;->titleBar:I

    invoke-virtual {v1, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 566
    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_0

    .line 567
    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    sub-int/2addr v0, v1

    .line 569
    :cond_0
    iget-object v1, p0, Lcom/foobnix/sys/VerticalModeController;->activity:Landroid/app/Activity;

    sget v2, Lcom/foobnix/pdf/info/R$id;->progressDraw:I

    invoke-virtual {v1, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 570
    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_1

    .line 571
    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    sub-int/2addr v0, v1

    :cond_1
    return v0
.end method

.method public declared-synchronized getTextForPage(I)Ljava/lang/String;
    .locals 2

    monitor-enter p0

    .line 395
    :try_start_0
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDecodeService()Lorg/ebookdroid/core/DecodeService;

    move-result-object v0

    invoke-interface {v0, p1}, Lorg/ebookdroid/core/DecodeService;->getPageHTML(I)Ljava/lang/String;

    move-result-object p1

    .line 397
    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->replaceHTMLforTTS(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 399
    const-string v0, "ttsPAUSE"

    const-string v1, " "

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 400
    const-string/jumbo v0, "\u00a0"

    const-string v1, " "

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 402
    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public hasPDFAnnotations()Z
    .locals 1

    .line 178
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDecodeService()Lorg/ebookdroid/core/DecodeService;

    move-result-object v0

    invoke-interface {v0}, Lorg/ebookdroid/core/DecodeService;->hasAnnotationChanges()Z

    move-result v0

    return v0
.end method

.method public isCropCurrentBook()Z
    .locals 1

    .line 317
    invoke-static {}, Lorg/ebookdroid/common/settings/SettingsManager;->getBookSettings()Lcom/foobnix/model/AppBook;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 321
    :cond_0
    iget-boolean v0, v0, Lcom/foobnix/model/AppBook;->cp:Z

    return v0
.end method

.method public onAutoScroll()V
    .locals 3

    .line 474
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController;->t:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 477
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/foobnix/sys/VerticalModeController;->begin:J

    .line 478
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/foobnix/sys/VerticalModeController$6;

    invoke-direct {v1, p0}, Lcom/foobnix/sys/VerticalModeController$6;-><init>(Lcom/foobnix/sys/VerticalModeController;)V

    const-string v2, "@T AutoScroll 2"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/foobnix/sys/VerticalModeController;->t:Ljava/lang/Thread;

    const/4 v1, 0x5

    .line 535
    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setPriority(I)V

    .line 536
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController;->t:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public onClickTop()V
    .locals 4

    .line 246
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentModel()Lorg/ebookdroid/core/models/DocumentModel;

    move-result-object v0

    invoke-virtual {v0}, Lorg/ebookdroid/core/models/DocumentModel;->getCurrentDocPageIndex()I

    move-result v0

    .line 247
    iget-object v1, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object v1

    const/high16 v2, 0x3e800000    # 0.25f

    const/4 v3, 0x0

    invoke-interface {v1, v0, v2, v3}, Lorg/ebookdroid/ui/viewer/IViewController;->goToPage(IFF)Lorg/ebookdroid/core/ViewState;

    return-void
.end method

.method public declared-synchronized onCloseActivityAdnShowInterstial()V
    .locals 4

    monitor-enter p0

    .line 702
    :try_start_0
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/sys/TempHolder;->loadingCancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 703
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 704
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDecodeService()Lorg/ebookdroid/core/DecodeService;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 707
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/foobnix/sys/VerticalModeController;->getCurrentBook()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 710
    iget-object v2, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v2}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDecodeService()Lorg/ebookdroid/core/DecodeService;

    move-result-object v2

    invoke-interface {v2}, Lorg/ebookdroid/core/DecodeService;->hasAnnotationChanges()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 711
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isSaveAnnotatationsAutomatically:Z

    if-eqz v1, :cond_1

    .line 712
    invoke-virtual {p0}, Lcom/foobnix/sys/VerticalModeController;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {p0}, Lcom/foobnix/sys/VerticalModeController;->getActivity()Landroid/app/Activity;

    move-result-object v2

    sget v3, Lcom/foobnix/pdf/info/R$string;->saving_:I

    invoke-virtual {v2, v3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/foobnix/pdf/info/view/MyProgressDialog;->show(Landroid/content/Context;Ljava/lang/String;)Landroid/app/ProgressDialog;

    move-result-object v1

    const/4 v2, 0x0

    .line 713
    invoke-virtual {v1, v2}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 714
    invoke-virtual {v1}, Landroid/app/ProgressDialog;->show()V

    .line 715
    iget-object v2, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v2}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDecodeService()Lorg/ebookdroid/core/DecodeService;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Lcom/foobnix/sys/VerticalModeController$9;

    invoke-direct {v3, p0, v1}, Lcom/foobnix/sys/VerticalModeController$9;-><init>(Lcom/foobnix/sys/VerticalModeController;Landroid/app/ProgressDialog;)V

    invoke-interface {v2, v0, v3}, Lorg/ebookdroid/core/DecodeService;->saveAnnotations(Ljava/lang/String;Ljava/lang/Runnable;)V

    goto :goto_0

    .line 727
    :cond_1
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/foobnix/sys/VerticalModeController;->getActivity()Landroid/app/Activity;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 728
    sget v2, Lcom/foobnix/pdf/info/R$string;->save_changes:I

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 730
    invoke-virtual {p0}, Lcom/foobnix/sys/VerticalModeController;->getCurrentBook()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 731
    sget v2, Lcom/foobnix/pdf/info/R$string;->yes:I

    new-instance v3, Lcom/foobnix/sys/VerticalModeController$10;

    invoke-direct {v3, p0, v0}, Lcom/foobnix/sys/VerticalModeController$10;-><init>(Lcom/foobnix/sys/VerticalModeController;Ljava/lang/StringBuilder;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 763
    sget v2, Lcom/foobnix/pdf/info/R$string;->no:I

    new-instance v3, Lcom/foobnix/sys/VerticalModeController$11;

    invoke-direct {v3, p0}, Lcom/foobnix/sys/VerticalModeController$11;-><init>(Lcom/foobnix/sys/VerticalModeController;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 770
    sget v2, Lcom/foobnix/pdf/info/R$string;->rename:I

    new-instance v3, Lcom/foobnix/sys/VerticalModeController$12;

    invoke-direct {v3, p0, v0, v1}, Lcom/foobnix/sys/VerticalModeController$12;-><init>(Lcom/foobnix/sys/VerticalModeController;Ljava/lang/StringBuilder;Landroid/app/AlertDialog$Builder;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 790
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto :goto_0

    .line 794
    :cond_2
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0, v1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->closeActivity(Lorg/emdev/ui/actions/ActionEx;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 796
    :goto_0
    monitor-exit p0

    return-void

    .line 705
    :cond_3
    :goto_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public onCloseActivityFinal(Ljava/lang/Runnable;)V
    .locals 1

    .line 696
    invoke-virtual {p0}, Lcom/foobnix/sys/VerticalModeController;->stopTimer()V

    .line 697
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0, p1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->closeActivityFinal(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onCrop()V
    .locals 2

    .line 169
    :try_start_0
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppSP;->isCrop:Z

    invoke-virtual {v0, v1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->toggleCrop(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 171
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 982
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/foobnix/model/AppState;->isAutoScroll:Z

    return-void
.end method

.method public onFullScreen()V
    .locals 2

    .line 831
    invoke-static {}, Lorg/ebookdroid/common/settings/CoreSettings;->getInstance()Lorg/ebookdroid/common/settings/CoreSettings;

    move-result-object v0

    invoke-static {}, Lorg/ebookdroid/common/settings/CoreSettings;->getInstance()Lorg/ebookdroid/common/settings/CoreSettings;

    move-result-object v1

    iget-boolean v1, v1, Lorg/ebookdroid/common/settings/CoreSettings;->fullScreen:Z

    xor-int/lit8 v1, v1, 0x1

    iput-boolean v1, v0, Lorg/ebookdroid/common/settings/CoreSettings;->fullScreen:Z

    .line 832
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    .line 833
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController;->activity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/foobnix/sys/VerticalModeController;->activity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public onGoToPage(I)V
    .locals 1

    .line 135
    invoke-virtual {p0}, Lcom/foobnix/sys/VerticalModeController;->checkReadingTimer()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 138
    :cond_0
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object v0

    add-int/lit8 p1, p1, -0x1

    invoke-interface {v0, p1}, Lorg/ebookdroid/ui/viewer/IViewController;->goToPage(I)Lorg/ebookdroid/core/ViewState;

    return-void
.end method

.method public onGoToPage(IFF)V
    .locals 0

    return-void
.end method

.method public onNextPage(Z)V
    .locals 3

    .line 217
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentModel()Lorg/ebookdroid/core/models/DocumentModel;

    move-result-object v0

    invoke-virtual {v0}, Lorg/ebookdroid/core/models/DocumentModel;->getCurrentDocPageIndex()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    .line 220
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0}, Lcom/foobnix/sys/VerticalModeController;->getPageCount()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "onNextPage"

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 221
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppSP;->readingMode:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_0

    invoke-virtual {p0}, Lcom/foobnix/sys/VerticalModeController;->getPageCount()I

    move-result v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    .line 225
    :cond_0
    iget-object v1, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object v1

    invoke-interface {v1, v0, p1}, Lorg/ebookdroid/ui/viewer/IViewController;->goToPage(IZ)Lorg/ebookdroid/core/ViewState;

    return-void
.end method

.method public onNextScreen(Z)V
    .locals 4

    .line 252
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->nextScreenScrollBy:I

    .line 253
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "animate"

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    filled-new-array {v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "nextScreenScrollBy"

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 256
    iget-object v1, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object v1

    invoke-interface {v1}, Lorg/ebookdroid/ui/viewer/IViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object v1

    invoke-interface {v1}, Lorg/ebookdroid/ui/viewer/IView;->getScrollY()I

    move-result v1

    const/4 v2, 0x0

    if-eqz p1, :cond_0

    .line 258
    iget-object p1, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {p1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object p1

    invoke-interface {p1}, Lorg/ebookdroid/ui/viewer/IViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object p1

    invoke-virtual {p0}, Lcom/foobnix/sys/VerticalModeController;->getScrollValue()I

    move-result v3

    mul-int/2addr v0, v3

    div-int/lit8 v0, v0, 0x64

    invoke-interface {p1, v2, v0}, Lorg/ebookdroid/ui/viewer/IView;->startPageScroll(II)V

    goto :goto_0

    .line 260
    :cond_0
    iget-object p1, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {p1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object p1

    invoke-interface {p1}, Lorg/ebookdroid/ui/viewer/IViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object p1

    invoke-virtual {p0}, Lcom/foobnix/sys/VerticalModeController;->getScrollValue()I

    move-result v3

    mul-int/2addr v0, v3

    div-int/lit8 v0, v0, 0x64

    invoke-interface {p1, v2, v0}, Lorg/ebookdroid/ui/viewer/IView;->scrollBy(II)V

    .line 263
    :goto_0
    iget-object p1, p0, Lcom/foobnix/sys/VerticalModeController;->handler:Landroid/os/Handler;

    new-instance v0, Lcom/foobnix/sys/VerticalModeController$1;

    invoke-direct {v0, p0, v1}, Lcom/foobnix/sys/VerticalModeController$1;-><init>(Lcom/foobnix/sys/VerticalModeController;I)V

    const-wide/16 v1, 0x64

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public onNightMode()V
    .locals 2

    .line 800
    invoke-virtual {p0}, Lcom/foobnix/sys/VerticalModeController;->getCurrentBook()Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 805
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isDayNotInvert:Z

    xor-int/lit8 v1, v1, 0x1

    iput-boolean v1, v0, Lcom/foobnix/model/AppState;->isDayNotInvert:Z

    .line 806
    invoke-virtual {p0}, Lcom/foobnix/sys/VerticalModeController;->saveSettings()V

    .line 807
    invoke-virtual {p0}, Lcom/foobnix/sys/VerticalModeController;->restartActivity()V

    return-void
.end method

.method public onPrevPage(Z)V
    .locals 3

    .line 232
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentModel()Lorg/ebookdroid/core/models/DocumentModel;

    move-result-object v0

    invoke-virtual {v0}, Lorg/ebookdroid/core/models/DocumentModel;->getCurrentDocPageIndex()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .line 235
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0}, Lcom/foobnix/sys/VerticalModeController;->getPageCount()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "onPrevPage"

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 236
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppSP;->readingMode:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 237
    invoke-virtual {p0}, Lcom/foobnix/sys/VerticalModeController;->getPageCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .line 241
    :cond_0
    iget-object v1, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object v1

    invoke-interface {v1, v0, p1}, Lorg/ebookdroid/ui/viewer/IViewController;->goToPage(IZ)Lorg/ebookdroid/core/ViewState;

    return-void
.end method

.method public onPrevScreen(Z)V
    .locals 4

    .line 279
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->nextScreenScrollBy:I

    .line 280
    iget-object v1, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object v1

    invoke-interface {v1}, Lorg/ebookdroid/ui/viewer/IViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object v1

    invoke-interface {v1}, Lorg/ebookdroid/ui/viewer/IView;->getScrollY()I

    move-result v1

    const/4 v2, 0x0

    if-eqz p1, :cond_0

    .line 283
    iget-object p1, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {p1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object p1

    invoke-interface {p1}, Lorg/ebookdroid/ui/viewer/IViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object p1

    mul-int/lit8 v0, v0, -0x1

    invoke-virtual {p0}, Lcom/foobnix/sys/VerticalModeController;->getScrollValue()I

    move-result v3

    mul-int/2addr v0, v3

    div-int/lit8 v0, v0, 0x64

    invoke-interface {p1, v2, v0}, Lorg/ebookdroid/ui/viewer/IView;->startPageScroll(II)V

    goto :goto_0

    .line 285
    :cond_0
    iget-object p1, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {p1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object p1

    invoke-interface {p1}, Lorg/ebookdroid/ui/viewer/IViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object p1

    mul-int/lit8 v0, v0, -0x1

    invoke-virtual {p0}, Lcom/foobnix/sys/VerticalModeController;->getScrollValue()I

    move-result v3

    mul-int/2addr v0, v3

    div-int/lit8 v0, v0, 0x64

    invoke-interface {p1, v2, v0}, Lorg/ebookdroid/ui/viewer/IView;->scrollBy(II)V

    .line 288
    :goto_0
    iget-object p1, p0, Lcom/foobnix/sys/VerticalModeController;->handler:Landroid/os/Handler;

    new-instance v0, Lcom/foobnix/sys/VerticalModeController$2;

    invoke-direct {v0, p0, v1}, Lcom/foobnix/sys/VerticalModeController$2;-><init>(Lcom/foobnix/sys/VerticalModeController;I)V

    const-wide/16 v1, 0x64

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public onScrollDown()V
    .locals 3

    .line 207
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object v0

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object v0

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->mouseWheelSpeed:I

    const/4 v2, 0x0

    invoke-interface {v0, v2, v1}, Lorg/ebookdroid/ui/viewer/IView;->scrollBy(II)V

    return-void
.end method

.method public onScrollUp()V
    .locals 3

    .line 201
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object v0

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object v0

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->mouseWheelSpeed:I

    mul-int/lit8 v1, v1, -0x1

    const/4 v2, 0x0

    invoke-interface {v0, v2, v1}, Lorg/ebookdroid/ui/viewer/IView;->scrollBy(II)V

    return-void
.end method

.method public onScrollY(I)V
    .locals 2

    .line 557
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object v0

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object v0

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IView;->getScrollX()I

    move-result v0

    .line 558
    iget-object v1, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object v1

    invoke-interface {v1}, Lorg/ebookdroid/ui/viewer/IViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object v1

    invoke-interface {v1, v0, p1}, Lorg/ebookdroid/ui/viewer/IView;->scrollTo(II)V

    .line 559
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "onScrollY"

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method

.method public onScrollYPercent(F)V
    .locals 1

    float-to-int p1, p1

    .line 114
    invoke-virtual {p0}, Lcom/foobnix/sys/VerticalModeController;->getPageCount()I

    move-result v0

    mul-int/2addr p1, v0

    .line 115
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object v0

    invoke-interface {v0, p1}, Lorg/ebookdroid/ui/viewer/IViewController;->goToPage(I)Lorg/ebookdroid/core/ViewState;

    return-void
.end method

.method public onSrollLeft()V
    .locals 3

    .line 190
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object v0

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object v0

    sget v1, Lcom/foobnix/android/utils/Dips;->DP_3:I

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Lorg/ebookdroid/ui/viewer/IView;->scrollBy(II)V

    return-void
.end method

.method public onSrollRight()V
    .locals 3

    .line 196
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object v0

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object v0

    sget v1, Lcom/foobnix/android/utils/Dips;->DP_3:I

    mul-int/lit8 v1, v1, -0x1

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Lorg/ebookdroid/ui/viewer/IView;->scrollBy(II)V

    return-void
.end method

.method public onZoomDec()V
    .locals 6

    .line 650
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getZoomModel()Lorg/ebookdroid/core/models/ZoomModel;

    move-result-object v0

    invoke-virtual {v0}, Lorg/ebookdroid/core/models/ZoomModel;->getZoom()F

    move-result v0

    .line 651
    iget-object v1, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getZoomModel()Lorg/ebookdroid/core/models/ZoomModel;

    move-result-object v1

    float-to-double v2, v0

    const-wide v4, 0x3fa999999999999aL    # 0.05

    sub-double/2addr v2, v4

    double-to-float v0, v2

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Lorg/ebookdroid/core/models/ZoomModel;->setZoom(FZ)V

    .line 652
    invoke-virtual {p0}, Lcom/foobnix/sys/VerticalModeController;->commit()V

    return-void
.end method

.method public onZoomInOut(II)V
    .locals 5

    .line 587
    iget v0, p0, Lcom/foobnix/sys/VerticalModeController;->currentZoom:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    .line 589
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getZoomModel()Lorg/ebookdroid/core/models/ZoomModel;

    move-result-object v0

    invoke-virtual {v0}, Lorg/ebookdroid/core/models/ZoomModel;->getZoom()F

    move-result v0

    .line 590
    iput v0, p0, Lcom/foobnix/sys/VerticalModeController;->currentZoom:F

    .line 591
    iget-object v1, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object v1

    invoke-interface {v1}, Lorg/ebookdroid/ui/viewer/IViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object v1

    invoke-interface {v1}, Lorg/ebookdroid/ui/viewer/IView;->getScrollX()I

    move-result v1

    int-to-float v1, v1

    iput v1, p0, Lcom/foobnix/sys/VerticalModeController;->currentX:F

    .line 592
    iget-object v1, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object v1

    invoke-interface {v1}, Lorg/ebookdroid/ui/viewer/IViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object v1

    invoke-interface {v1}, Lorg/ebookdroid/ui/viewer/IView;->getScrollY()I

    move-result v1

    int-to-float v1, v1

    iput v1, p0, Lcom/foobnix/sys/VerticalModeController;->currentY:F

    .line 593
    iget-object v1, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object v1

    invoke-interface {v1}, Lorg/ebookdroid/ui/viewer/IViewController;->getFirstVisiblePage()I

    move-result v1

    int-to-float v1, v1

    iput v1, p0, Lcom/foobnix/sys/VerticalModeController;->pageN:F

    .line 594
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    .line 595
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenHeight()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    .line 596
    iget-object v4, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v4}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object v4

    invoke-interface {v4}, Lorg/ebookdroid/ui/viewer/IViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object v4

    sub-int/2addr p1, v1

    sub-int/2addr p2, v3

    invoke-interface {v4, p1, p2}, Lorg/ebookdroid/ui/viewer/IView;->scrollBy(II)V

    .line 597
    iget-object p1, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {p1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getZoomModel()Lorg/ebookdroid/core/models/ZoomModel;

    move-result-object p1

    const/high16 p2, 0x40000000    # 2.0f

    add-float/2addr v0, p2

    invoke-virtual {p1, v0, v2}, Lorg/ebookdroid/core/models/ZoomModel;->setZoom(FZ)V

    .line 598
    invoke-virtual {p0}, Lcom/foobnix/sys/VerticalModeController;->commit()V

    .line 599
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    iget-boolean p1, p1, Lcom/foobnix/model/AppSP;->isLocked:Z

    iput-boolean p1, p0, Lcom/foobnix/sys/VerticalModeController;->isLocked:Z

    .line 600
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    iput-boolean v2, p1, Lcom/foobnix/model/AppSP;->isLocked:Z

    return-void

    .line 602
    :cond_0
    iget-object p1, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {p1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getZoomModel()Lorg/ebookdroid/core/models/ZoomModel;

    move-result-object p1

    iget p2, p0, Lcom/foobnix/sys/VerticalModeController;->currentZoom:F

    invoke-virtual {p1, p2, v2}, Lorg/ebookdroid/core/models/ZoomModel;->setZoom(FZ)V

    .line 603
    iget p1, p0, Lcom/foobnix/sys/VerticalModeController;->pageN:F

    iget-object p2, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {p2}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object p2

    invoke-interface {p2}, Lorg/ebookdroid/ui/viewer/IViewController;->getFirstVisiblePage()I

    move-result p2

    int-to-float p2, p2

    cmpl-float p1, p1, p2

    if-nez p1, :cond_1

    .line 604
    iget-object p1, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {p1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object p1

    invoke-interface {p1}, Lorg/ebookdroid/ui/viewer/IViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object p1

    iget p2, p0, Lcom/foobnix/sys/VerticalModeController;->currentX:F

    float-to-int p2, p2

    iget v0, p0, Lcom/foobnix/sys/VerticalModeController;->currentY:F

    float-to-int v0, v0

    invoke-interface {p1, p2, v0}, Lorg/ebookdroid/ui/viewer/IView;->scrollTo(II)V

    .line 605
    invoke-virtual {p0}, Lcom/foobnix/sys/VerticalModeController;->commit()V

    goto :goto_0

    .line 607
    :cond_1
    invoke-virtual {p0}, Lcom/foobnix/sys/VerticalModeController;->alignDocument()V

    .line 610
    :goto_0
    iput v1, p0, Lcom/foobnix/sys/VerticalModeController;->currentZoom:F

    .line 611
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    iget-boolean p2, p0, Lcom/foobnix/sys/VerticalModeController;->isLocked:Z

    iput-boolean p2, p1, Lcom/foobnix/model/AppSP;->isLocked:Z

    return-void
.end method

.method public onZoomInc()V
    .locals 6

    .line 579
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getZoomModel()Lorg/ebookdroid/core/models/ZoomModel;

    move-result-object v0

    invoke-virtual {v0}, Lorg/ebookdroid/core/models/ZoomModel;->getZoom()F

    move-result v0

    .line 580
    iget-object v1, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getZoomModel()Lorg/ebookdroid/core/models/ZoomModel;

    move-result-object v1

    float-to-double v2, v0

    const-wide v4, 0x3fa999999999999aL    # 0.05

    add-double/2addr v2, v4

    double-to-float v0, v2

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Lorg/ebookdroid/core/models/ZoomModel;->setZoom(FZ)V

    .line 581
    invoke-virtual {p0}, Lcom/foobnix/sys/VerticalModeController;->commit()V

    return-void
.end method

.method public recyclePage(I)V
    .locals 1

    .line 85
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    if-nez v0, :cond_0

    return-void

    .line 89
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDecodeService()Lorg/ebookdroid/core/DecodeService;

    move-result-object v0

    invoke-interface {v0}, Lorg/ebookdroid/core/DecodeService;->getCodecDocument()Lorg/ebookdroid/core/codec/CodecDocument;

    move-result-object v0

    invoke-interface {v0, p1}, Lorg/ebookdroid/core/codec/CodecDocument;->getPage(I)Lorg/ebookdroid/core/codec/CodecPage;

    move-result-object p1

    .line 90
    invoke-interface {p1}, Lorg/ebookdroid/core/codec/CodecPage;->recycle()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const/4 v0, 0x0

    .line 92
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public restartActivity()V
    .locals 2

    .line 822
    :try_start_0
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentModel()Lorg/ebookdroid/core/models/DocumentModel;

    move-result-object v0

    invoke-virtual {v0}, Lorg/ebookdroid/core/models/DocumentModel;->recyclePages()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 824
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 826
    :goto_0
    invoke-super {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->restartActivity()V

    return-void
.end method

.method public saveAnnotationsToFile()V
    .locals 0

    return-void
.end method

.method public saveChanges(Ljava/util/List;I)V
    .locals 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/graphics/PointF;",
            ">;I)V"
        }
    .end annotation

    move-object/from16 v0, p0

    .line 326
    invoke-static {}, Lorg/ebookdroid/common/settings/SettingsManager;->getBookSettings()Lcom/foobnix/model/AppBook;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppBook;->cp:Z

    if-eqz v1, :cond_0

    .line 327
    invoke-virtual {v0}, Lcom/foobnix/sys/VerticalModeController;->onCrop()V

    return-void

    .line 331
    :cond_0
    iget-object v1, v0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getZoomModel()Lorg/ebookdroid/core/models/ZoomModel;

    move-result-object v1

    invoke-virtual {v1}, Lorg/ebookdroid/core/models/ZoomModel;->getZoom()F

    move-result v1

    .line 332
    iget-object v2, v0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v2}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object v2

    invoke-interface {v2}, Lorg/ebookdroid/ui/viewer/IViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object v2

    invoke-interface {v2}, Lorg/ebookdroid/ui/viewer/IView;->getScrollX()I

    move-result v2

    .line 333
    iget-object v3, v0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v3}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object v3

    invoke-interface {v3}, Lorg/ebookdroid/ui/viewer/IViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object v3

    invoke-interface {v3}, Lorg/ebookdroid/ui/viewer/IView;->getScrollY()I

    move-result v3

    .line 335
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    .line 337
    iget-object v4, v0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v4}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object v4

    invoke-interface {v4}, Lorg/ebookdroid/ui/viewer/IViewController;->getFirstVisiblePage()I

    move-result v4

    .line 338
    iget-object v6, v0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v6}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object v6

    invoke-interface {v6}, Lorg/ebookdroid/ui/viewer/IViewController;->getLastVisiblePage()I

    move-result v6

    add-int/lit8 v6, v6, 0x1

    .line 339
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const-string v8, "last"

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array {v7, v8, v9}, [Ljava/lang/Object;

    move-result-object v7

    const-string v8, "first"

    invoke-static {v8, v7}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 341
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_4

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/graphics/PointF;

    .line 342
    new-instance v9, Landroid/graphics/RectF;

    iget v10, v8, Landroid/graphics/PointF;->x:F

    iget v11, v8, Landroid/graphics/PointF;->y:F

    iget v12, v8, Landroid/graphics/PointF;->x:F

    iget v13, v8, Landroid/graphics/PointF;->y:F

    invoke-direct {v9, v10, v11, v12, v13}, Landroid/graphics/RectF;-><init>(FFFF)V

    int-to-float v10, v2

    int-to-float v11, v3

    .line 343
    invoke-virtual {v9, v10, v11}, Landroid/graphics/RectF;->offset(FF)V

    .line 345
    iget-object v12, v0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v12}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentModel()Lorg/ebookdroid/core/models/DocumentModel;

    move-result-object v12

    invoke-virtual {v12, v4, v6}, Lorg/ebookdroid/core/models/DocumentModel;->getPages(II)Ljava/lang/Iterable;

    move-result-object v12

    .line 346
    invoke-interface {v12}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_0
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_1

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lorg/ebookdroid/core/Page;

    .line 347
    invoke-virtual {v13, v1}, Lorg/ebookdroid/core/Page;->getBounds(F)Landroid/graphics/RectF;

    move-result-object v14

    .line 348
    invoke-virtual {v13}, Lorg/ebookdroid/core/Page;->getAspectRatio()F

    move-result v15

    move/from16 v16, v1

    .line 349
    iget-object v1, v13, Lorg/ebookdroid/core/Page;->cpi:Lorg/ebookdroid/core/codec/CodecPageInfo;

    iget v1, v1, Lorg/ebookdroid/core/codec/CodecPageInfo;->width:I

    int-to-float v1, v1

    invoke-virtual {v14}, Landroid/graphics/RectF;->width()F

    move-result v17

    div-float v1, v1, v17

    move/from16 p1, v1

    .line 351
    iget-object v1, v13, Lorg/ebookdroid/core/Page;->index:Lorg/ebookdroid/core/PageIndex;

    iget v1, v1, Lorg/ebookdroid/core/PageIndex;->viewIndex:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    move/from16 v17, v2

    const-string v2, "PAGE #"

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 352
    iget-object v1, v13, Lorg/ebookdroid/core/Page;->cpi:Lorg/ebookdroid/core/codec/CodecPageInfo;

    iget v1, v1, Lorg/ebookdroid/core/codec/CodecPageInfo;->width:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, v13, Lorg/ebookdroid/core/Page;->cpi:Lorg/ebookdroid/core/codec/CodecPageInfo;

    iget v2, v2, Lorg/ebookdroid/core/codec/CodecPageInfo;->height:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "PAGE wxh"

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 353
    iget-object v1, v13, Lorg/ebookdroid/core/Page;->cpi:Lorg/ebookdroid/core/codec/CodecPageInfo;

    iget v1, v1, Lorg/ebookdroid/core/codec/CodecPageInfo;->dpi:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, v13, Lorg/ebookdroid/core/Page;->cpi:Lorg/ebookdroid/core/codec/CodecPageInfo;

    iget v2, v2, Lorg/ebookdroid/core/codec/CodecPageInfo;->dpi:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "PAGE dpi"

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 354
    invoke-static/range {v16 .. v16}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-static {v15}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    move/from16 v18, v3

    const-string/jumbo v3, "z"

    move/from16 v19, v4

    const-string v4, "aspect"

    filled-new-array {v14, v3, v1, v4, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "pbounds p"

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 355
    invoke-static/range {v16 .. v16}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-static {v15}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v15

    filled-new-array {v14, v3, v1, v4, v15}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 357
    invoke-static {v14, v9}, Landroid/graphics/RectF;->intersects(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 358
    iget-object v1, v13, Lorg/ebookdroid/core/Page;->index:Lorg/ebookdroid/core/PageIndex;

    iget v1, v1, Lorg/ebookdroid/core/PageIndex;->docIndex:I

    .line 359
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v5, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    if-nez v2, :cond_2

    .line 361
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 364
    :cond_2
    iget v3, v8, Landroid/graphics/PointF;->x:F

    add-float/2addr v3, v10

    iput v3, v8, Landroid/graphics/PointF;->x:F

    .line 365
    iget v3, v8, Landroid/graphics/PointF;->y:F

    iget v4, v14, Landroid/graphics/RectF;->top:F

    sub-float v4, v11, v4

    add-float/2addr v3, v4

    iput v3, v8, Landroid/graphics/PointF;->y:F

    .line 367
    iget v3, v8, Landroid/graphics/PointF;->x:F

    mul-float v3, v3, p1

    iput v3, v8, Landroid/graphics/PointF;->x:F

    .line 368
    iget v3, v8, Landroid/graphics/PointF;->y:F

    mul-float v3, v3, p1

    iput v3, v8, Landroid/graphics/PointF;->y:F

    .line 370
    invoke-interface {v2, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 371
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v5, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    move/from16 v1, v16

    move/from16 v2, v17

    move/from16 v3, v18

    move/from16 v4, v19

    goto/16 :goto_0

    .line 377
    :cond_4
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->editLineWidth:F

    const/high16 v2, 0x40400000    # 3.0f

    mul-float v7, v1, v2

    .line 378
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->editAlphaColor:I

    int-to-float v8, v1

    .line 380
    iget-object v1, v0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDecodeService()Lorg/ebookdroid/core/DecodeService;

    move-result-object v4

    new-instance v9, Lcom/foobnix/sys/VerticalModeController$4;

    invoke-direct {v9, v0}, Lcom/foobnix/sys/VerticalModeController$4;-><init>(Lcom/foobnix/sys/VerticalModeController;)V

    move/from16 v6, p2

    invoke-interface/range {v4 .. v9}, Lorg/ebookdroid/core/DecodeService;->addAnnotation(Ljava/util/Map;IFFLcom/foobnix/android/utils/ResultResponse;)V

    return-void
.end method

.method public saveSettings()V
    .locals 1

    .line 212
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->onPause()V

    return-void
.end method

.method public toPageDialog()V
    .locals 5

    .line 861
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/foobnix/sys/VerticalModeController;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 862
    new-instance v1, Landroid/widget/EditText;

    invoke-virtual {p0}, Lcom/foobnix/sys/VerticalModeController;->getActivity()Landroid/app/Activity;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x2

    .line 864
    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setInputType(I)V

    .line 865
    invoke-virtual {p0}, Lcom/foobnix/sys/VerticalModeController;->getCurentPage()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 867
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 868
    sget v2, Lcom/foobnix/pdf/info/R$string;->go_to_page_dialog:I

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 869
    new-instance v2, Lcom/foobnix/sys/VerticalModeController$13;

    invoke-direct {v2, p0, v1}, Lcom/foobnix/sys/VerticalModeController$13;-><init>(Lcom/foobnix/sys/VerticalModeController;Landroid/widget/EditText;)V

    .line 885
    sget v3, Lcom/foobnix/pdf/info/R$string;->go:I

    invoke-virtual {v0, v3, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 886
    sget v3, Lcom/foobnix/pdf/info/R$string;->cancel:I

    new-instance v4, Lcom/foobnix/sys/VerticalModeController$14;

    invoke-direct {v4, p0}, Lcom/foobnix/sys/VerticalModeController$14;-><init>(Lcom/foobnix/sys/VerticalModeController;)V

    invoke-virtual {v0, v3, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 893
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    .line 895
    new-instance v3, Lcom/foobnix/sys/VerticalModeController$15;

    invoke-direct {v3, p0, v2, v0}, Lcom/foobnix/sys/VerticalModeController$15;-><init>(Lcom/foobnix/sys/VerticalModeController;Landroid/content/DialogInterface$OnClickListener;Landroid/app/AlertDialog;)V

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    return-void
.end method

.method public underlineText(IFLcom/foobnix/pdf/info/model/AnnotationType;)V
    .locals 9

    .line 420
    iget-object p2, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    if-eqz p2, :cond_7

    invoke-virtual {p2}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object p2

    if-eqz p2, :cond_7

    iget-object p2, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {p2}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentModel()Lorg/ebookdroid/core/models/DocumentModel;

    move-result-object p2

    if-nez p2, :cond_0

    goto/16 :goto_5

    .line 424
    :cond_0
    iget-object p2, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {p2}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object p2

    invoke-interface {p2}, Lorg/ebookdroid/ui/viewer/IViewController;->getFirstVisiblePage()I

    move-result p2

    .line 425
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object v0

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IViewController;->getLastVisiblePage()I

    move-result v0

    move v2, p2

    :goto_0
    add-int/lit8 p2, v0, 0x1

    if-ge v2, p2, :cond_6

    .line 427
    iget-object p2, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {p2}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentModel()Lorg/ebookdroid/core/models/DocumentModel;

    move-result-object p2

    invoke-virtual {p2, v2}, Lorg/ebookdroid/core/models/DocumentModel;->getPageByDocIndex(I)Lorg/ebookdroid/core/Page;

    move-result-object p2

    if-eqz p2, :cond_5

    .line 428
    iget-object v1, p2, Lorg/ebookdroid/core/Page;->selectedText:Ljava/util/List;

    if-nez v1, :cond_1

    goto/16 :goto_3

    .line 431
    :cond_1
    iget-object v1, p2, Lorg/ebookdroid/core/Page;->selectedText:Ljava/util/List;

    .line 433
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 436
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 438
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v5, 0x0

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    .line 439
    invoke-virtual {v6}, Lorg/ebookdroid/droids/mupdf/codec/TextWord;->getOriginal()Landroid/graphics/RectF;

    move-result-object v6

    if-eqz v5, :cond_2

    .line 440
    iget v7, v5, Landroid/graphics/RectF;->top:F

    iget v8, v6, Landroid/graphics/RectF;->top:F

    cmpl-float v7, v7, v8

    if-nez v7, :cond_2

    iget v7, v5, Landroid/graphics/RectF;->bottom:F

    iget v8, v6, Landroid/graphics/RectF;->bottom:F

    cmpl-float v7, v7, v8

    if-nez v7, :cond_2

    .line 441
    invoke-virtual {v5, v6}, Landroid/graphics/RectF;->union(Landroid/graphics/RectF;)V

    goto :goto_1

    .line 444
    :cond_2
    new-instance v5, Landroid/graphics/RectF;

    invoke-direct {v5, v6}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    .line 445
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 448
    :cond_3
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/RectF;

    .line 449
    new-instance v5, Landroid/graphics/PointF;

    iget v6, v4, Landroid/graphics/RectF;->left:F

    iget v7, v4, Landroid/graphics/RectF;->bottom:F

    invoke-direct {v5, v6, v7}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 450
    new-instance v5, Landroid/graphics/PointF;

    iget v6, v4, Landroid/graphics/RectF;->right:F

    iget v7, v4, Landroid/graphics/RectF;->bottom:F

    invoke-direct {v5, v6, v7}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 451
    new-instance v5, Landroid/graphics/PointF;

    iget v6, v4, Landroid/graphics/RectF;->right:F

    iget v7, v4, Landroid/graphics/RectF;->top:F

    invoke-direct {v5, v6, v7}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 452
    new-instance v5, Landroid/graphics/PointF;

    iget v6, v4, Landroid/graphics/RectF;->left:F

    iget v4, v4, Landroid/graphics/RectF;->top:F

    invoke-direct {v5, v6, v4}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 456
    :cond_4
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [Landroid/graphics/PointF;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, [Landroid/graphics/PointF;

    .line 457
    iget-object v1, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDecodeService()Lorg/ebookdroid/core/DecodeService;

    move-result-object v1

    new-instance v6, Lcom/foobnix/sys/VerticalModeController$5;

    invoke-direct {v6, p0, p2}, Lcom/foobnix/sys/VerticalModeController$5;-><init>(Lcom/foobnix/sys/VerticalModeController;Lorg/ebookdroid/core/Page;)V

    move v4, p1

    move-object v5, p3

    invoke-interface/range {v1 .. v6}, Lorg/ebookdroid/core/DecodeService;->underlineText(I[Landroid/graphics/PointF;ILcom/foobnix/pdf/info/model/AnnotationType;Lcom/foobnix/android/utils/ResultResponse;)V

    goto :goto_4

    :cond_5
    :goto_3
    move v4, p1

    move-object v5, p3

    :goto_4
    add-int/lit8 v2, v2, 0x1

    move p1, v4

    move-object p3, v5

    goto/16 :goto_0

    :cond_6
    return-void

    :cond_7
    :goto_5
    const/4 p1, 0x0

    .line 421
    new-array p1, p1, [Ljava/lang/Object;

    const-string p2, "Can\'t underlineText"

    invoke-static {p2, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method

.method public updateRendering()V
    .locals 1

    .line 645
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController;->ctr:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object v0

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IViewController;->toggleRenderingEffects()V

    return-void
.end method
