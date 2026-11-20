.class public Lorg/ebookdroid/ui/viewer/VerticalViewActivity;
.super Lorg/emdev/ui/AbstractActionActivity;
.source "VerticalViewActivity.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/emdev/ui/AbstractActionActivity<",
        "Lorg/ebookdroid/ui/viewer/VerticalViewActivity;",
        "Lorg/ebookdroid/ui/viewer/ViewerActivityController;",
        ">;"
    }
.end annotation


# static fields
.field public static final DM:Landroid/util/DisplayMetrics;


# instance fields
.field closeRunnable:Ljava/lang/Runnable;

.field private frameLayout:Landroid/widget/FrameLayout;

.field private handler:Landroid/os/Handler;

.field isInitOrientation:I

.field isInitPosition:Ljava/lang/Boolean;

.field private volatile isMyKey:Z

.field keyTimeout:J

.field needToRestore:Z

.field rotationDialog:Landroid/app/Dialog;

.field view:Lorg/ebookdroid/ui/viewer/IView;


# direct methods
.method static bridge synthetic -$$Nest$fgethandler(Lorg/ebookdroid/ui/viewer/VerticalViewActivity;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 52
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    sput-object v0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->DM:Landroid/util/DisplayMetrics;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 62
    invoke-direct {p0}, Lorg/emdev/ui/AbstractActionActivity;-><init>()V

    const/4 v0, 0x0

    .line 237
    iput-boolean v0, p0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->needToRestore:Z

    .line 284
    new-instance v1, Lorg/ebookdroid/ui/viewer/VerticalViewActivity$3;

    invoke-direct {v1, p0}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity$3;-><init>(Lorg/ebookdroid/ui/viewer/VerticalViewActivity;)V

    iput-object v1, p0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->closeRunnable:Ljava/lang/Runnable;

    .line 438
    iput-boolean v0, p0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->isMyKey:Z

    const-wide/16 v0, 0x0

    .line 453
    iput-wide v0, p0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->keyTimeout:J

    return-void
.end method


# virtual methods
.method protected attachBaseContext(Landroid/content/Context;)V
    .locals 0

    .line 187
    invoke-static {p1}, Lcom/foobnix/ui2/MyContextWrapper;->wrap(Landroid/content/Context;)Landroid/content/ContextWrapper;

    move-result-object p1

    invoke-super {p0, p1}, Lorg/emdev/ui/AbstractActionActivity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method protected createController()Lorg/ebookdroid/ui/viewer/ViewerActivityController;
    .locals 1

    .line 91
    new-instance v0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-direct {v0, p0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;-><init>(Lorg/ebookdroid/ui/viewer/VerticalViewActivity;)V

    return-object v0
.end method

.method protected bridge synthetic createController()Lorg/emdev/ui/actions/ActionController;
    .locals 1

    .line 51
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->createController()Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    move-result-object v0

    return-object v0
.end method

.method public doConfigChange()V
    .locals 3

    const/4 v0, 0x0

    .line 352
    :try_start_0
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->getController()Lorg/emdev/ui/actions/ActionController;

    move-result-object v1

    check-cast v1, Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object v1

    invoke-interface {v1}, Lorg/ebookdroid/ui/viewer/IViewController;->isInitialized()Z

    move-result v1

    if-nez v1, :cond_0

    .line 353
    const-string v1, "Skip onConfigurationChanged"

    new-array v2, v0, [Ljava/lang/Object;

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 361
    :cond_0
    invoke-static {p0}, Lcom/foobnix/model/AppProfile;->save(Landroid/content/Context;)V

    .line 363
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/pdf/info/ExtUtils;->isTextFomat(Landroid/content/Intent;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 370
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->getController()Lorg/emdev/ui/actions/ActionController;

    move-result-object v0

    check-cast v0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    new-instance v1, Lorg/ebookdroid/ui/viewer/VerticalViewActivity$5;

    invoke-direct {v1, p0}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity$5;-><init>(Lorg/ebookdroid/ui/viewer/VerticalViewActivity;)V

    invoke-virtual {v0, v1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->closeActivityFinal(Ljava/lang/Runnable;)V

    return-void

    .line 379
    :cond_1
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->getController()Lorg/emdev/ui/actions/ActionController;

    move-result-object v0

    check-cast v0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->onConfigChanged()V

    return-void

    :catch_0
    move-exception v1

    .line 357
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    .line 227
    invoke-super {p0, p1, p2, p3}, Lorg/emdev/ui/AbstractActionActivity;->onActivityResult(IILandroid/content/Intent;)V

    const/4 p1, -0x1

    if-ne p2, p1, :cond_0

    .line 231
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->getController()Lorg/emdev/ui/actions/ActionController;

    move-result-object p1

    check-cast p1, Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {p1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentModel()Lorg/ebookdroid/core/models/DocumentModel;

    move-result-object p1

    invoke-virtual {p1}, Lorg/ebookdroid/core/models/DocumentModel;->getPageCount()I

    move-result p1

    int-to-float p1, p1

    const-string p2, "p"

    invoke-static {p3, p2}, Lcom/foobnix/android/utils/Intents;->getFloatAndClear(Landroid/content/Intent;Ljava/lang/String;)F

    move-result p2

    mul-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 233
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->getController()Lorg/emdev/ui/actions/ActionController;

    move-result-object p2

    check-cast p2, Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {p2}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object p2

    invoke-interface {p2, p1}, Lorg/ebookdroid/ui/viewer/IViewController;->goToPage(I)Lorg/ebookdroid/core/ViewState;

    :cond_0
    return-void
.end method

.method public onBackPressedFinishImpl()V
    .locals 0

    .line 411
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->showInterstitial()V

    return-void
.end method

.method public onBackPressedImpl()V
    .locals 3

    .line 417
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->getController()Lorg/emdev/ui/actions/ActionController;

    move-result-object v0

    check-cast v0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    .line 418
    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getWrapperControlls()Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    move-result-object v0

    new-instance v1, Landroid/view/KeyEvent;

    const/4 v2, 0x4

    invoke-direct {v1, v2, v2}, Landroid/view/KeyEvent;-><init>(II)V

    .line 419
    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->checkBack(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 424
    :cond_0
    :try_start_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isShowLongBackDialog:Z

    if-eqz v0, :cond_1

    .line 425
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->getController()Lorg/emdev/ui/actions/ActionController;

    move-result-object v0

    check-cast v0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getActivity()Landroid/app/Activity;

    move-result-object v0

    .line 427
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->getController()Lorg/emdev/ui/actions/ActionController;

    move-result-object v1

    check-cast v1, Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getListener()Lcom/foobnix/sys/VerticalModeController;

    move-result-object v1

    const/4 v2, 0x0

    .line 425
    invoke-static {v0, v2, v1}, Lcom/foobnix/pdf/search/view/CloseAppDialog;->showOnLongClickDialog(Landroid/app/Activity;Landroid/view/View;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V

    return-void

    .line 430
    :cond_1
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->getController()Lorg/emdev/ui/actions/ActionController;

    move-result-object v0

    check-cast v0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getListener()Lcom/foobnix/sys/VerticalModeController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/sys/VerticalModeController;->onCloseActivityAdnShowInterstial()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 433
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 3

    .line 309
    invoke-super {p0, p1}, Lorg/emdev/ui/AbstractActionActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 310
    sget-object p1, Lcom/foobnix/sys/TempHolder;->isActiveSpeedRead:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 311
    iget-object p1, p0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->isInitPosition:Ljava/lang/Boolean;

    if-nez p1, :cond_0

    return-void

    .line 315
    :cond_0
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenHeight()I

    move-result p1

    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenWidth()I

    move-result v1

    if-le p1, v1, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    move p1, v0

    .line 317
    :goto_0
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-static {v1}, Lcom/foobnix/pdf/info/ExtUtils;->isTextFomat(Landroid/content/Intent;)Z

    move-result v1

    if-eqz v1, :cond_3

    iget v1, p0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->isInitOrientation:I

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget v2, v2, Lcom/foobnix/model/AppState;->orientation:I

    if-ne v1, v2, :cond_3

    .line 319
    iget-object v1, p0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->rotationDialog:Landroid/app/Dialog;

    if-eqz v1, :cond_2

    .line 321
    :try_start_0
    invoke-virtual {v1}, Landroid/app/Dialog;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 323
    new-array v2, v0, [Ljava/lang/Object;

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 327
    :cond_2
    :goto_1
    iget-object v1, p0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->isInitPosition:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eq v1, p1, :cond_4

    .line 328
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 329
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 330
    sget v0, Lcom/foobnix/pdf/info/R$string;->apply_a_new_screen_orientation_:I

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    .line 331
    sget v0, Lcom/foobnix/pdf/info/R$string;->yes:I

    new-instance v2, Lorg/ebookdroid/ui/viewer/VerticalViewActivity$4;

    invoke-direct {v2, p0, p1}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity$4;-><init>(Lorg/ebookdroid/ui/viewer/VerticalViewActivity;Z)V

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 339
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p1

    iput-object p1, p0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->rotationDialog:Landroid/app/Dialog;

    .line 340
    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenMinWH()I

    move-result v0

    int-to-float v0, v0

    const v1, 0x3f4ccccd    # 0.8f

    mul-float/2addr v0, v1

    float-to-int v0, v0

    const/4 v1, -0x2

    invoke-virtual {p1, v0, v1}, Landroid/view/Window;->setLayout(II)V

    goto :goto_2

    .line 344
    :cond_3
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->doConfigChange()V

    .line 347
    :cond_4
    :goto_2
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget p1, p1, Lcom/foobnix/model/AppState;->orientation:I

    iput p1, p0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->isInitOrientation:I

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 6

    invoke-static {}, Lorg/ebookdroid/droids/mupdf/codec/NoGaps;->enter()V

    .line 102
    const-class v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-static {p0, v0}, Lcom/foobnix/pdf/info/ExtUtils;->finishOtherViewer(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 103
    invoke-static {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->doRotation(Landroid/app/Activity;)V

    .line 104
    invoke-static {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->doContextMenu(Landroid/app/Activity;)V

    .line 106
    invoke-static {p0}, Lcom/foobnix/ui2/FileMetaCore;->checkOrCreateMetaInfo(Landroid/app/Activity;)V

    .line 108
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 109
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 110
    invoke-static {v0}, Lorg/ebookdroid/common/settings/SettingsManager;->getBookSettings(Ljava/lang/String;)Lcom/foobnix/model/AppBook;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 114
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget v3, v1, Lcom/foobnix/model/AppBook;->s:I

    iput v3, v2, Lcom/foobnix/model/AppState;->autoScrollSpeed:I

    .line 115
    iget-object v2, v1, Lcom/foobnix/model/AppBook;->path:Ljava/lang/String;

    invoke-static {v2}, Lcom/foobnix/pdf/info/ExtUtils;->isTextFomat(Ljava/lang/String;)Z

    move-result v2

    .line 116
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v3

    const/4 v4, 0x0

    if-eqz v2, :cond_0

    move v5, v4

    goto :goto_0

    :cond_0
    iget-boolean v5, v1, Lcom/foobnix/model/AppBook;->sp:Z

    :goto_0
    iput-boolean v5, v3, Lcom/foobnix/model/AppSP;->isCut:Z

    .line 117
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v3

    iget-boolean v5, v1, Lcom/foobnix/model/AppBook;->cp:Z

    iput-boolean v5, v3, Lcom/foobnix/model/AppSP;->isCrop:Z

    .line 118
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v3

    iput-boolean v4, v3, Lcom/foobnix/model/AppSP;->isDouble:Z

    .line 119
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v3

    iput-boolean v4, v3, Lcom/foobnix/model/AppSP;->isDoubleCoverAlone:Z

    .line 120
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v3

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v4

    iget-boolean v4, v4, Lcom/foobnix/model/AppState;->lockBooksByDefault:Z

    invoke-virtual {v1, v2, v4}, Lcom/foobnix/model/AppBook;->getLock(ZZ)Z

    move-result v4

    iput-boolean v4, v3, Lcom/foobnix/model/AppSP;->isLocked:Z

    .line 121
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v3

    iget v1, v1, Lcom/foobnix/model/AppBook;->d:I

    iput v1, v3, Lcom/foobnix/sys/TempHolder;->pageDelta:I

    .line 122
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isCropPDF:Z

    if-eqz v1, :cond_1

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppSP;->isCut:Z

    if-nez v1, :cond_1

    if-nez v2, :cond_1

    .line 123
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    const/4 v2, 0x1

    iput-boolean v2, v1, Lcom/foobnix/model/AppSP;->isCrop:Z

    .line 127
    :cond_1
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/foobnix/pdf/info/model/BookCSS;->detectLang(Ljava/lang/String;)V

    .line 130
    :cond_2
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->getController()Lorg/emdev/ui/actions/ActionController;

    move-result-object v0

    check-cast v0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0, p0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->beforeCreate(Lorg/ebookdroid/ui/viewer/VerticalViewActivity;)V

    .line 132
    invoke-static {p0}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->applyBrigtness(Landroid/app/Activity;)V

    .line 134
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isDayNotInvert:Z

    if-eqz v0, :cond_3

    .line 135
    sget v0, Lcom/foobnix/pdf/info/R$style;->StyledIndicatorsWhite:I

    invoke-virtual {p0, v0}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->setTheme(I)V

    goto :goto_1

    .line 137
    :cond_3
    sget v0, Lcom/foobnix/pdf/info/R$style;->StyledIndicatorsBlack:I

    invoke-virtual {p0, v0}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->setTheme(I)V

    .line 139
    :goto_1
    invoke-super {p0, p1}, Lorg/emdev/ui/AbstractActionActivity;->onCreate(Landroid/os/Bundle;)V

    .line 143
    invoke-static {p0}, Lcom/foobnix/pdf/info/PasswordDialog;->isNeedPasswordDialog(Landroid/app/Activity;)Z

    move-result p1

    if-eqz p1, :cond_4

    return-void

    .line 146
    :cond_4
    sget p1, Lcom/foobnix/pdf/info/R$layout;->activity_vertical_view:I

    invoke-virtual {p0, p1}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->setContentView(I)V

    .line 147
    invoke-static {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->applyEdgeToEdge(Landroid/app/Activity;)V

    .line 154
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->getController()Lorg/emdev/ui/actions/ActionController;

    move-result-object p1

    check-cast p1, Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {p1, p0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->createWrapper(Lcom/foobnix/ui2/AdsFragmentActivity;)V

    .line 155
    sget p1, Lcom/foobnix/pdf/info/R$id;->documentView:I

    invoke-virtual {p0, p1}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    iput-object p1, p0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->frameLayout:Landroid/widget/FrameLayout;

    .line 157
    new-instance p1, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;

    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->getController()Lorg/emdev/ui/actions/ActionController;

    move-result-object v0

    check-cast v0, Lorg/ebookdroid/ui/viewer/IActivityController;

    invoke-direct {p1, v0}, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;-><init>(Lorg/ebookdroid/ui/viewer/IActivityController;)V

    iput-object p1, p0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->view:Lorg/ebookdroid/ui/viewer/IView;

    .line 159
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->frameLayout:Landroid/widget/FrameLayout;

    invoke-interface {p1}, Lorg/ebookdroid/ui/viewer/IView;->getView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 161
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->getController()Lorg/emdev/ui/actions/ActionController;

    move-result-object p1

    check-cast p1, Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {p1, p0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->afterCreate(Lorg/ebookdroid/ui/viewer/VerticalViewActivity;)V

    .line 165
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->handler:Landroid/os/Handler;

    .line 167
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->getController()Lorg/emdev/ui/actions/ActionController;

    move-result-object p1

    check-cast p1, Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    new-instance v0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity$1;

    invoke-direct {v0, p0}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity$1;-><init>(Lorg/ebookdroid/ui/viewer/VerticalViewActivity;)V

    invoke-virtual {p1, v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->onBookLoaded(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    invoke-static {}, Lorg/ebookdroid/droids/mupdf/codec/NoGaps;->leave()V

    .line 296
    invoke-super {p0}, Lorg/emdev/ui/AbstractActionActivity;->onDestroy()V

    .line 297
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->handler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 298
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public onFinishActivity()V
    .locals 2

    .line 482
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->getController()Lorg/emdev/ui/actions/ActionController;

    move-result-object v0

    check-cast v0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->closeActivityFinal(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onGenericMotionEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 393
    invoke-static {p1, p0}, Lorg/ebookdroid/ui/viewer/GenericMotionEvent12;->onGenericMotionEvent(Landroid/view/MotionEvent;Lorg/ebookdroid/ui/viewer/VerticalViewActivity;)Z

    move-result p1

    return p1
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 6

    const/4 v0, 0x0

    .line 457
    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "onKeyDown"

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 458
    iput-boolean v0, p0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->isMyKey:Z

    .line 459
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v0

    const/4 v1, 0x1

    if-lt v0, v1, :cond_0

    const/16 v2, 0xf

    if-ge v0, v2, :cond_0

    .line 461
    iput-boolean v1, p0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->isMyKey:Z

    return v1

    :cond_0
    if-nez v0, :cond_1

    .line 465
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->keyTimeout:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0xfa

    cmp-long v0, v2, v4

    if-gez v0, :cond_1

    .line 466
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iget-wide v2, p0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->keyTimeout:J

    sub-long/2addr p1, v2

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "onKeyDown timeout"

    invoke-static {p2, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 467
    iput-boolean v1, p0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->isMyKey:Z

    return v1

    .line 471
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->keyTimeout:J

    .line 473
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->getController()Lorg/emdev/ui/actions/ActionController;

    move-result-object v0

    check-cast v0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getWrapperControlls()Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->dispatchKeyEventDown(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 474
    iput-boolean v1, p0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->isMyKey:Z

    return v1

    .line 477
    :cond_2
    invoke-super {p0, p1, p2}, Lorg/emdev/ui/AbstractActionActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public onKeyLongPress(ILandroid/view/KeyEvent;)Z
    .locals 1

    .line 401
    invoke-static {p0, p2}, Lcom/foobnix/pdf/search/view/CloseAppDialog;->checkLongPress(Landroid/content/Context;Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 402
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->getController()Lorg/emdev/ui/actions/ActionController;

    move-result-object p1

    check-cast p1, Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {p1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getActivity()Landroid/app/Activity;

    move-result-object p1

    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->getController()Lorg/emdev/ui/actions/ActionController;

    move-result-object p2

    check-cast p2, Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {p2}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getListener()Lcom/foobnix/sys/VerticalModeController;

    move-result-object p2

    const/4 v0, 0x0

    invoke-static {p1, v0, p2}, Lcom/foobnix/pdf/search/view/CloseAppDialog;->showOnLongClickDialog(Landroid/app/Activity;Landroid/view/View;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V

    const/4 p1, 0x1

    return p1

    .line 405
    :cond_0
    invoke-super {p0, p1, p2}, Lorg/emdev/ui/AbstractActionActivity;->onKeyLongPress(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 2

    const/4 v0, 0x0

    .line 442
    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "onKeyUp"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 443
    iget-boolean v0, p0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->isMyKey:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 447
    :cond_0
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->getController()Lorg/emdev/ui/actions/ActionController;

    move-result-object v0

    check-cast v0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getWrapperControlls()Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->dispatchKeyEventUp(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 450
    :cond_1
    invoke-super {p0, p1, p2}, Lorg/emdev/ui/AbstractActionActivity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 2

    .line 67
    const-class v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-static {p0, v0}, Lcom/foobnix/pdf/info/ExtUtils;->finishOtherViewer(Landroid/app/Activity;Ljava/lang/Class;)V

    .line 68
    const-string v0, "onNewIntent"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "VerticalViewActivity"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 69
    const-string v0, "TTSNotification_TTS"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 72
    :cond_0
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/Intent;->filterEquals(Landroid/content/Intent;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 73
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->finish()V

    .line 74
    invoke-virtual {p0, p1}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->startActivity(Landroid/content/Intent;)V

    :cond_1
    :goto_0
    return-void
.end method

.method protected onPause()V
    .locals 4

    .line 241
    invoke-super {p0}, Lorg/emdev/ui/AbstractActionActivity;->onPause()V

    .line 242
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "onPause"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 243
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->getController()Lorg/emdev/ui/actions/ActionController;

    move-result-object v0

    check-cast v0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->onPause()V

    .line 244
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isAutoScroll:Z

    iput-boolean v0, p0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->needToRestore:Z

    .line 245
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/foobnix/model/AppState;->isAutoScroll:Z

    .line 246
    invoke-static {p0}, Lcom/foobnix/model/AppProfile;->save(Landroid/content/Context;)V

    .line 247
    sput-boolean v1, Lcom/foobnix/sys/TempHolder;->isSeaching:Z

    .line 248
    sget-object v0, Lcom/foobnix/sys/TempHolder;->isActiveSpeedRead:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 250
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->handler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    .line 251
    iget-object v1, p0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->closeRunnable:Ljava/lang/Runnable;

    sget-wide v2, Lcom/foobnix/model/AppState;->APP_CLOSE_AUTOMATIC:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 253
    :cond_0
    invoke-static {p0}, Lcom/foobnix/drive/GFile;->runSyncService(Landroid/app/Activity;)V

    return-void
.end method

.method protected onPostCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 386
    invoke-super {p0, p1}, Lorg/emdev/ui/AbstractActionActivity;->onPostCreate(Landroid/os/Bundle;)V

    .line 387
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->getController()Lorg/emdev/ui/actions/ActionController;

    move-result-object p1

    check-cast p1, Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {p1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->afterPostCreate()V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    .line 192
    invoke-static {p0, p1, p2, p3}, Lcom/foobnix/pdf/info/Android6;->onRequestPermissionsResult(Landroid/app/Activity;I[Ljava/lang/String;[I)V

    return-void
.end method

.method protected onResume()V
    .locals 4

    .line 197
    invoke-super {p0}, Lorg/emdev/ui/AbstractActionActivity;->onResume()V

    .line 198
    invoke-static {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->doRotation(Landroid/app/Activity;)V

    .line 200
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->fullScreenMode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 201
    invoke-static {p0}, Lcom/foobnix/android/utils/Keyboards;->hideNavigation(Landroid/app/Activity;)V

    .line 203
    :cond_0
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->getController()Lorg/emdev/ui/actions/ActionController;

    move-result-object v0

    check-cast v0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->onResume()V

    .line 204
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->handler:Landroid/os/Handler;

    if-eqz v0, :cond_1

    .line 205
    iget-object v1, p0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->closeRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 207
    :cond_1
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->inactivityTime:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_2

    .line 208
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x80

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 209
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->inactivityTime:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "FLAG_KEEP_SCREEN_ON"

    const-string v2, "add"

    filled-new-array {v1, v2, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "FLAG clearFlags"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 212
    :cond_2
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->handler:Landroid/os/Handler;

    if-eqz v0, :cond_3

    .line 213
    new-instance v1, Lorg/ebookdroid/ui/viewer/VerticalViewActivity$2;

    invoke-direct {v1, p0}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity$2;-><init>(Lorg/ebookdroid/ui/viewer/VerticalViewActivity;)V

    const-wide/16 v2, 0x32

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_3
    return-void
.end method

.method public onRewardLoaded()V
    .locals 1

    .line 80
    invoke-super {p0}, Lorg/emdev/ui/AbstractActionActivity;->onRewardLoaded()V

    .line 81
    sget v0, Lcom/foobnix/pdf/info/R$id;->showRewardVideo:I

    invoke-virtual {p0, v0}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-static {p0, v0}, Lcom/foobnix/pdf/search/activity/ViewBinder;->hideShowRewardButton(Lcom/foobnix/ui2/AdsFragmentActivity;Landroid/widget/TextView;)V

    return-void
.end method

.method protected onStart()V
    .locals 2

    .line 259
    invoke-super {p0}, Lorg/emdev/ui/AbstractActionActivity;->onStart()V

    .line 262
    :try_start_0
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->getController()Lorg/emdev/ui/actions/ActionController;

    move-result-object v0

    check-cast v0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentModel()Lorg/ebookdroid/core/models/DocumentModel;

    move-result-object v0

    iget-object v0, v0, Lorg/ebookdroid/core/models/DocumentModel;->decodeService:Lorg/ebookdroid/core/DecodeService;

    invoke-interface {v0}, Lorg/ebookdroid/core/DecodeService;->restore()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 264
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 267
    :goto_0
    iget-boolean v0, p0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->needToRestore:Z

    if-eqz v0, :cond_0

    .line 268
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/foobnix/model/AppState;->isAutoScroll:Z

    .line 269
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->getController()Lorg/emdev/ui/actions/ActionController;

    move-result-object v0

    check-cast v0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getListener()Lcom/foobnix/sys/VerticalModeController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/sys/VerticalModeController;->onAutoScroll()V

    :cond_0
    return-void
.end method

.method protected onStop()V
    .locals 2

    .line 277
    :try_start_0
    invoke-virtual {p0}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->getController()Lorg/emdev/ui/actions/ActionController;

    move-result-object v0

    check-cast v0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentModel()Lorg/ebookdroid/core/models/DocumentModel;

    move-result-object v0

    iget-object v0, v0, Lorg/ebookdroid/core/models/DocumentModel;->decodeService:Lorg/ebookdroid/core/DecodeService;

    invoke-interface {v0}, Lorg/ebookdroid/core/DecodeService;->shutdown()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 279
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 281
    :goto_0
    invoke-super {p0}, Lorg/emdev/ui/AbstractActionActivity;->onStop()V

    return-void
.end method
