.class Lcom/foobnix/pdf/info/widget/ShareDialog$5;
.super Ljava/lang/Object;
.source "ShareDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/ShareDialog;->show(Landroid/app/Activity;Ljava/io/File;Ljava/lang/Runnable;ILcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$canCopy:Z

.field final synthetic val$canDelete:Z

.field final synthetic val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

.field final synthetic val$file:Ljava/io/File;

.field final synthetic val$hideShow:Ljava/lang/Runnable;

.field final synthetic val$isExternalOrCloud:Z

.field final synthetic val$isMainTabs:Z

.field final synthetic val$isPDF:Z

.field final synthetic val$isPlaylist:Z

.field final synthetic val$isRemovedFromLibrary:Z

.field final synthetic val$isShowInfo:Z

.field final synthetic val$isSyncronized:Z

.field final synthetic val$isTxt:Z

.field final synthetic val$onDeleteAction:Ljava/lang/Runnable;

.field final synthetic val$page:I


# direct methods
.method constructor <init>(ZLandroid/app/Activity;Ljava/io/File;Lcom/foobnix/pdf/info/wrapper/DocumentController;ZILjava/lang/Runnable;ZZLjava/lang/Runnable;ZZZZZZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 360
    iput-boolean p1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$isTxt:Z

    iput-object p2, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$a:Landroid/app/Activity;

    iput-object p3, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$file:Ljava/io/File;

    iput-object p4, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iput-boolean p5, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$isPDF:Z

    iput p6, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$page:I

    iput-object p7, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$hideShow:Ljava/lang/Runnable;

    iput-boolean p8, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$isMainTabs:Z

    iput-boolean p9, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$canDelete:Z

    iput-object p10, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$onDeleteAction:Ljava/lang/Runnable;

    iput-boolean p11, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$canCopy:Z

    iput-boolean p12, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$isRemovedFromLibrary:Z

    iput-boolean p13, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$isExternalOrCloud:Z

    iput-boolean p14, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$isPlaylist:Z

    iput-boolean p15, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$isSyncronized:Z

    move/from16 p1, p16

    iput-boolean p1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$isShowInfo:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 7

    .line 364
    iget-boolean p1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$isTxt:Z

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 470
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    .line 365
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$a:Landroid/app/Activity;

    iget-object v3, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$file:Ljava/io/File;

    sget-object v4, Lcom/foobnix/model/AppProfile;->DOWNLOADS_DIR:Ljava/io/File;

    new-instance v5, Lcom/foobnix/pdf/info/widget/ShareDialog$5$1;

    invoke-direct {v5, p0}, Lcom/foobnix/pdf/info/widget/ShareDialog$5$1;-><init>(Lcom/foobnix/pdf/info/widget/ShareDialog$5;)V

    invoke-static {p1, v3, v4, v5}, Lcom/foobnix/pdf/info/view/AlertDialogs;->editFileTxt(Landroid/app/Activity;Ljava/io/File;Ljava/io/File;Lcom/foobnix/StringResponse;)V

    :cond_0
    move p1, v0

    goto :goto_0

    :cond_1
    move p1, v1

    .line 387
    :goto_0
    iget-object v3, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    if-eqz v3, :cond_4

    iget-object v4, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$a:Landroid/app/Activity;

    instance-of v4, v4, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    if-nez v4, :cond_2

    invoke-virtual {v3}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->isMusicianMode()Z

    move-result v3

    if-eqz v3, :cond_4

    :cond_2
    add-int/lit8 v3, p1, 0x1

    if-ne p2, p1, :cond_3

    .line 388
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    new-instance v4, Lcom/foobnix/pdf/info/widget/ShareDialog$5$2;

    invoke-direct {v4, p0}, Lcom/foobnix/pdf/info/widget/ShareDialog$5$2;-><init>(Lcom/foobnix/pdf/info/widget/ShareDialog$5;)V

    invoke-virtual {p1, v4}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->onCloseActivityFinal(Ljava/lang/Runnable;)V

    :cond_3
    move p1, v3

    .line 404
    :cond_4
    iget-object v3, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    if-eqz v3, :cond_7

    iget-object v4, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$a:Landroid/app/Activity;

    instance-of v4, v4, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;

    if-nez v4, :cond_5

    invoke-virtual {v3}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->isMusicianMode()Z

    move-result v3

    if-eqz v3, :cond_7

    :cond_5
    add-int/lit8 v3, p1, 0x1

    if-ne p2, p1, :cond_6

    .line 405
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    if-eqz p1, :cond_6

    .line 406
    new-instance v4, Lcom/foobnix/pdf/info/widget/ShareDialog$5$3;

    invoke-direct {v4, p0}, Lcom/foobnix/pdf/info/widget/ShareDialog$5$3;-><init>(Lcom/foobnix/pdf/info/widget/ShareDialog$5;)V

    invoke-virtual {p1, v4}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->onCloseActivityFinal(Ljava/lang/Runnable;)V

    :cond_6
    move p1, v3

    .line 421
    :cond_7
    iget-object v3, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    if-eqz v3, :cond_9

    invoke-virtual {v3}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->isMusicianMode()Z

    move-result v3

    if-nez v3, :cond_9

    add-int/lit8 v3, p1, 0x1

    if-ne p2, p1, :cond_8

    .line 422
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    new-instance v4, Lcom/foobnix/pdf/info/widget/ShareDialog$5$4;

    invoke-direct {v4, p0}, Lcom/foobnix/pdf/info/widget/ShareDialog$5$4;-><init>(Lcom/foobnix/pdf/info/widget/ShareDialog$5;)V

    invoke-virtual {p1, v4}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->onCloseActivityFinal(Ljava/lang/Runnable;)V

    :cond_8
    move p1, v3

    .line 432
    :cond_9
    iget-boolean v3, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$isPDF:Z

    if-eqz v3, :cond_b

    add-int/lit8 v3, p1, 0x1

    if-ne p2, p1, :cond_a

    .line 433
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$a:Landroid/app/Activity;

    iget-object v4, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$file:Ljava/io/File;

    iget v5, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$page:I

    add-int/2addr v5, v0

    iget-object v6, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-static {p1, v4, v5, v6}, Lcom/foobnix/pdf/info/ExtUtils;->openPDFInTextReflow(Landroid/app/Activity;Ljava/io/File;ILcom/foobnix/pdf/info/wrapper/DocumentController;)V

    :cond_a
    move p1, v3

    .line 435
    :cond_b
    iget-object v3, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    if-eqz v3, :cond_e

    add-int/lit8 v3, p1, 0x1

    if-ne p2, p1, :cond_d

    .line 436
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$hideShow:Ljava/lang/Runnable;

    if-eqz p1, :cond_c

    .line 437
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput-boolean v1, p1, Lcom/foobnix/model/AppState;->isEditMode:Z

    .line 438
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$hideShow:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 440
    :cond_c
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$a:Landroid/app/Activity;

    iget-object p2, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-static {p1, p2}, Lcom/foobnix/pdf/info/DialogSpeedRead;->show(Landroid/content/Context;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V

    return-void

    :cond_d
    move p1, v3

    :cond_e
    add-int/lit8 v3, p1, 0x1

    if-ne p2, p1, :cond_f

    .line 442
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$a:Landroid/app/Activity;

    iget-object p2, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$file:Ljava/io/File;

    invoke-static {p1, p2}, Lcom/foobnix/pdf/info/ExtUtils;->openWith(Landroid/content/Context;Ljava/io/File;)V

    return-void

    :cond_f
    add-int/lit8 v4, p1, 0x2

    if-ne p2, v3, :cond_10

    .line 444
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$a:Landroid/app/Activity;

    iget-object p2, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$file:Ljava/io/File;

    invoke-static {p1, p2}, Lcom/foobnix/pdf/info/ExtUtils;->sendFileTo(Landroid/app/Activity;Ljava/io/File;)V

    return-void

    .line 445
    :cond_10
    iget-boolean v3, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$isMainTabs:Z

    if-eqz v3, :cond_12

    iget-boolean v5, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$canDelete:Z

    if-eqz v5, :cond_12

    add-int/lit8 p1, p1, 0x3

    if-ne p2, v4, :cond_11

    .line 446
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$a:Landroid/app/Activity;

    iget-object p2, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$file:Ljava/io/File;

    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$onDeleteAction:Ljava/lang/Runnable;

    invoke-static {p1, p2, v0}, Lcom/foobnix/pdf/info/widget/FileInformationDialog;->dialogDelete(Landroid/app/Activity;Ljava/io/File;Ljava/lang/Runnable;)V

    return-void

    :cond_11
    move v4, p1

    :cond_12
    if-eqz v3, :cond_14

    .line 447
    iget-boolean p1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$canCopy:Z

    if-eqz p1, :cond_14

    add-int/lit8 p1, v4, 0x1

    if-ne p2, v4, :cond_13

    .line 448
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object p1

    iget-object p2, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$file:Ljava/io/File;

    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lcom/foobnix/sys/TempHolder;->copyFromPath:Ljava/lang/String;

    .line 449
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$a:Landroid/app/Activity;

    sget p2, Lcom/foobnix/pdf/info/R$string;->copy:I

    invoke-static {p1, p2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    .line 450
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 451
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance p2, Lcom/foobnix/pdf/search/activity/msg/UpdateAllFragments;

    invoke-direct {p2}, Lcom/foobnix/pdf/search/activity/msg/UpdateAllFragments;-><init>()V

    .line 452
    invoke-virtual {p1, p2}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void

    :cond_13
    move v4, p1

    :cond_14
    if-eqz v3, :cond_18

    add-int/lit8 p1, v4, 0x1

    if-ne p2, v4, :cond_17

    .line 454
    iget-boolean p1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$isRemovedFromLibrary:Z

    if-eqz p1, :cond_15

    .line 456
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object p1

    iget-object p2, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$file:Ljava/io/File;

    .line 457
    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/foobnix/ui2/AppDB;->load(Ljava/lang/String;)Lcom/foobnix/dao2/FileMeta;

    move-result-object p1

    if-eqz p1, :cond_16

    .line 459
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/foobnix/dao2/FileMeta;->setIsSearchBook(Ljava/lang/Boolean;)V

    .line 460
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object p2

    .line 461
    invoke-virtual {p2, p1}, Lcom/foobnix/ui2/AppDB;->update(Lcom/foobnix/dao2/FileMeta;)V

    .line 462
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object p2

    .line 463
    invoke-virtual {p2, p1}, Lcom/foobnix/model/AppData;->removeExcluded(Lcom/foobnix/dao2/FileMeta;)V

    goto :goto_1

    .line 467
    :cond_15
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object p1

    iget-object p2, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$file:Ljava/io/File;

    .line 468
    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/foobnix/ui2/AppDB;->load(Ljava/lang/String;)Lcom/foobnix/dao2/FileMeta;

    move-result-object p1

    if-eqz p1, :cond_16

    .line 470
    invoke-virtual {p1, v2}, Lcom/foobnix/dao2/FileMeta;->setIsSearchBook(Ljava/lang/Boolean;)V

    .line 471
    invoke-virtual {p1, v2}, Lcom/foobnix/dao2/FileMeta;->setIsStar(Ljava/lang/Boolean;)V

    .line 473
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object p2

    .line 474
    invoke-virtual {p2, p1}, Lcom/foobnix/ui2/AppDB;->update(Lcom/foobnix/dao2/FileMeta;)V

    .line 476
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object p2

    .line 477
    invoke-virtual {p2, p1}, Lcom/foobnix/model/AppData;->removeFavorite(Lcom/foobnix/dao2/FileMeta;)V

    .line 478
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object p2

    .line 479
    invoke-virtual {p1}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/foobnix/model/AppData;->addExclue(Ljava/lang/String;)V

    .line 481
    invoke-static {}, Lcom/foobnix/model/Tags2;->updateTagsDB()V

    .line 486
    :cond_16
    :goto_1
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance p2, Lcom/foobnix/pdf/search/activity/msg/UpdateAllFragments;

    invoke-direct {p2}, Lcom/foobnix/pdf/search/activity/msg/UpdateAllFragments;-><init>()V

    .line 487
    invoke-virtual {p1, p2}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void

    :cond_17
    move v4, p1

    .line 488
    :cond_18
    iget-boolean p1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$isExternalOrCloud:Z

    if-nez p1, :cond_1a

    add-int/lit8 p1, v4, 0x1

    if-ne p2, v4, :cond_19

    .line 489
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$a:Landroid/app/Activity;

    iget-object p2, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$file:Ljava/io/File;

    new-instance v0, Lcom/foobnix/pdf/info/widget/ShareDialog$5$5;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/info/widget/ShareDialog$5$5;-><init>(Lcom/foobnix/pdf/info/widget/ShareDialog$5;)V

    invoke-static {p1, p2, v1, v0}, Lcom/foobnix/pdf/info/view/Dialogs;->showTagsDialog(Landroid/app/Activity;Ljava/io/File;ZLjava/lang/Runnable;)V

    return-void

    :cond_19
    move v4, p1

    .line 495
    :cond_1a
    sget-boolean p1, Lcom/foobnix/pdf/info/AppsConfig;->isCloudsEnable:Z

    if-eqz p1, :cond_1c

    add-int/lit8 p1, v4, 0x1

    if-ne p2, v4, :cond_1b

    .line 496
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$a:Landroid/app/Activity;

    iget-object p2, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$file:Ljava/io/File;

    invoke-static {p1, p2}, Lcom/foobnix/pdf/info/widget/ShareDialog;->showAddToCloudDialog(Landroid/app/Activity;Ljava/io/File;)V

    return-void

    :cond_1b
    move v4, p1

    .line 497
    :cond_1c
    iget-boolean p1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$isPlaylist:Z

    if-nez p1, :cond_1e

    add-int/lit8 p1, v4, 0x1

    if-ne p2, v4, :cond_1d

    .line 498
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$a:Landroid/app/Activity;

    const/4 p2, 0x0

    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$file:Ljava/io/File;

    invoke-static {p1, p2, v0}, Lcom/foobnix/pdf/info/view/DialogsPlaylist;->showPlaylistsDialog(Landroid/content/Context;Ljava/lang/Runnable;Ljava/io/File;)V

    return-void

    :cond_1d
    move v4, p1

    .line 499
    :cond_1e
    iget-boolean p1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$isSyncronized:Z

    if-nez p1, :cond_24

    add-int/lit8 p1, v4, 0x1

    if-ne p2, v4, :cond_23

    .line 500
    new-instance p1, Ljava/io/File;

    sget-object p2, Lcom/foobnix/model/AppProfile;->SYNC_FOLDER_BOOKS:Ljava/io/File;

    iget-object v2, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$file:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p1, p2, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 501
    iget-object p2, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$file:Ljava/io/File;

    invoke-static {p2, p1}, Lcom/foobnix/android/utils/IO;->copyFile(Ljava/io/File;Ljava/io/File;)Z

    move-result p2

    if-eqz p2, :cond_22

    .line 502
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p2

    iget-boolean p2, p2, Lcom/foobnix/model/AppSP;->isEnableSync:Z

    if-eqz p2, :cond_22

    .line 504
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object p2

    iget-object v2, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$file:Ljava/io/File;

    .line 505
    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2, v1}, Lcom/foobnix/ui2/AppDB;->setIsSearchBook(Ljava/lang/String;Z)V

    .line 506
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, v0}, Lcom/foobnix/ui2/FileMetaCore;->createMetaIfNeed(Ljava/lang/String;Z)Lcom/foobnix/dao2/FileMeta;

    .line 511
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object p2

    .line 512
    invoke-virtual {p2, v1}, Lcom/foobnix/model/AppData;->getAllRecent(Z)Ljava/util/List;

    move-result-object p2

    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$file:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    .line 511
    invoke-static {p2, v1}, Lcom/foobnix/model/AppData;->contains(Ljava/util/List;Ljava/lang/String;)Z

    move-result p2

    .line 513
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iget-object v2, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$file:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "isRecent"

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    if-eqz p2, :cond_20

    .line 516
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object p2

    new-instance v1, Lcom/foobnix/dao2/FileMeta;

    iget-object v2, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$file:Ljava/io/File;

    .line 517
    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/foobnix/dao2/FileMeta;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v1}, Lcom/foobnix/model/AppData;->removeRecent(Lcom/foobnix/dao2/FileMeta;)V

    .line 519
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object p2

    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$file:Ljava/io/File;

    .line 520
    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Lcom/foobnix/ui2/AppDB;->load(Ljava/lang/String;)Lcom/foobnix/dao2/FileMeta;

    move-result-object p2

    if-eqz p2, :cond_1f

    .line 521
    invoke-virtual {p2}, Lcom/foobnix/dao2/FileMeta;->getIsRecentTime()Ljava/lang/Long;

    move-result-object v1

    if-eqz v1, :cond_1f

    .line 522
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object v1

    new-instance v2, Lcom/foobnix/model/SimpleMeta;

    .line 523
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2}, Lcom/foobnix/dao2/FileMeta;->getIsRecentTime()Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    invoke-direct {v2, v3, v4, v5}, Lcom/foobnix/model/SimpleMeta;-><init>(Ljava/lang/String;J)V

    invoke-virtual {v1, v2}, Lcom/foobnix/model/AppData;->addRecent(Lcom/foobnix/model/SimpleMeta;)V

    goto :goto_2

    .line 525
    :cond_1f
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object p2

    new-instance v1, Lcom/foobnix/model/SimpleMeta;

    .line 526
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/foobnix/model/SimpleMeta;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v1}, Lcom/foobnix/model/AppData;->addRecent(Lcom/foobnix/model/SimpleMeta;)V

    .line 530
    :cond_20
    :goto_2
    invoke-static {}, Lcom/foobnix/pdf/info/BookmarksData;->get()Lcom/foobnix/pdf/info/BookmarksData;

    move-result-object p2

    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$file:Ljava/io/File;

    .line 531
    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Lcom/foobnix/pdf/info/BookmarksData;->getBookmarksByBook(Ljava/lang/String;)Ljava/util/List;

    move-result-object p2

    .line 532
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_3
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_21

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/foobnix/model/AppBookmark;

    .line 533
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/foobnix/model/MyPath;->toRelative(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/foobnix/model/AppBookmark;->path:Ljava/lang/String;

    .line 534
    invoke-static {}, Lcom/foobnix/pdf/info/BookmarksData;->get()Lcom/foobnix/pdf/info/BookmarksData;

    move-result-object v2

    .line 535
    invoke-virtual {v2, v1}, Lcom/foobnix/pdf/info/BookmarksData;->add(Lcom/foobnix/model/AppBookmark;)V

    goto :goto_3

    .line 538
    :cond_21
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/foobnix/drive/GFile;->runSyncService(Landroid/app/Activity;)V

    .line 541
    :cond_22
    sget p1, Lcom/foobnix/sys/TempHolder;->listHash:I

    add-int/2addr p1, v0

    sput p1, Lcom/foobnix/sys/TempHolder;->listHash:I

    .line 542
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance p2, Lcom/foobnix/pdf/search/activity/msg/UpdateAllFragments;

    invoke-direct {p2}, Lcom/foobnix/pdf/search/activity/msg/UpdateAllFragments;-><init>()V

    .line 543
    invoke-virtual {p1, p2}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void

    :cond_23
    move v4, p1

    .line 545
    :cond_24
    iget-boolean p1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$isMainTabs:Z

    if-eqz p1, :cond_26

    add-int/lit8 p1, v4, 0x1

    if-ne p2, v4, :cond_25

    .line 546
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$file:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/ebookdroid/common/settings/books/SharedBooks;->deleteProgress(Ljava/lang/String;)V

    .line 547
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance p2, Lcom/foobnix/pdf/search/activity/msg/UpdateAllFragments;

    invoke-direct {p2}, Lcom/foobnix/pdf/search/activity/msg/UpdateAllFragments;-><init>()V

    .line 548
    invoke-virtual {p1, p2}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void

    :cond_25
    move v4, p1

    .line 550
    :cond_26
    iget-boolean p1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$isShowInfo:Z

    if-eqz p1, :cond_27

    if-ne p2, v4, :cond_27

    .line 551
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$a:Landroid/app/Activity;

    iget-object p2, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$file:Ljava/io/File;

    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$onDeleteAction:Ljava/lang/Runnable;

    invoke-static {p1, p2, v0}, Lcom/foobnix/pdf/info/widget/FileInformationDialog;->showFileInfoDialog(Landroid/app/Activity;Ljava/io/File;Ljava/lang/Runnable;)V

    :cond_27
    return-void
.end method
