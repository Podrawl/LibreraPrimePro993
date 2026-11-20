.class public Lcom/foobnix/sys/AdvGuestureDetector;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "AdvGuestureDetector.java"

# interfaces
.implements Lorg/ebookdroid/common/touch/IMultiTouchListener;


# instance fields
.field alowConfirm:Z

.field annotation:Lorg/ebookdroid/core/codec/Annotation;

.field private final avc:Lorg/ebookdroid/core/AbstractViewController;

.field brightnessHelper:Lcom/foobnix/pdf/info/view/BrightnessHelper;

.field clickUtils:Lcom/foobnix/sys/ClickUtils;

.field private contex:Landroid/content/Context;

.field d1:I

.field d2:I

.field private final docCtrl:Lcom/foobnix/pdf/info/wrapper/DocumentController;

.field factor1:F

.field public innerDetector:Lorg/ebookdroid/common/touch/IGestureDetector;

.field private isLongMovement:Z

.field private isScrollFinished:Z

.field private isTextFormat:Z

.field t:J

.field time:J

.field time2:J


# direct methods
.method static bridge synthetic -$$Nest$fgetavc(Lcom/foobnix/sys/AdvGuestureDetector;)Lorg/ebookdroid/core/AbstractViewController;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/sys/AdvGuestureDetector;->avc:Lorg/ebookdroid/core/AbstractViewController;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetdocCtrl(Lcom/foobnix/sys/AdvGuestureDetector;)Lcom/foobnix/pdf/info/wrapper/DocumentController;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/sys/AdvGuestureDetector;->docCtrl:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetisLongMovement(Lcom/foobnix/sys/AdvGuestureDetector;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/foobnix/sys/AdvGuestureDetector;->isLongMovement:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputisLongMovement(Lcom/foobnix/sys/AdvGuestureDetector;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/foobnix/sys/AdvGuestureDetector;->isLongMovement:Z

    return-void
.end method

.method public constructor <init>(Lorg/ebookdroid/core/AbstractViewController;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
    .locals 4

    .line 44
    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    const/4 v0, 0x0

    .line 39
    iput-boolean v0, p0, Lcom/foobnix/sys/AdvGuestureDetector;->isLongMovement:Z

    const-wide/16 v1, 0x0

    .line 67
    iput-wide v1, p0, Lcom/foobnix/sys/AdvGuestureDetector;->time2:J

    .line 69
    new-instance v3, Lcom/foobnix/sys/AdvGuestureDetector$1;

    invoke-direct {v3, p0}, Lcom/foobnix/sys/AdvGuestureDetector$1;-><init>(Lcom/foobnix/sys/AdvGuestureDetector;)V

    iput-object v3, p0, Lcom/foobnix/sys/AdvGuestureDetector;->innerDetector:Lorg/ebookdroid/common/touch/IGestureDetector;

    const/4 v3, 0x1

    .line 131
    iput-boolean v3, p0, Lcom/foobnix/sys/AdvGuestureDetector;->isScrollFinished:Z

    .line 163
    iput-boolean v0, p0, Lcom/foobnix/sys/AdvGuestureDetector;->alowConfirm:Z

    .line 388
    iput-wide v1, p0, Lcom/foobnix/sys/AdvGuestureDetector;->time:J

    const/high16 v1, 0x3f800000    # 1.0f

    .line 389
    iput v1, p0, Lcom/foobnix/sys/AdvGuestureDetector;->factor1:F

    .line 45
    iput-object p1, p0, Lcom/foobnix/sys/AdvGuestureDetector;->avc:Lorg/ebookdroid/core/AbstractViewController;

    .line 47
    iput-object p2, p0, Lcom/foobnix/sys/AdvGuestureDetector;->docCtrl:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    .line 49
    :try_start_0
    iget-object p2, p1, Lorg/ebookdroid/core/AbstractViewController;->base:Lorg/ebookdroid/ui/viewer/IActivityController;

    invoke-interface {p2}, Lorg/ebookdroid/ui/viewer/IActivityController;->getListener()Lcom/foobnix/sys/VerticalModeController;

    move-result-object p2

    invoke-virtual {p2}, Lcom/foobnix/sys/VerticalModeController;->getCurrentBook()Ljava/io/File;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p2

    .line 50
    invoke-static {p2}, Lcom/foobnix/pdf/info/ExtUtils;->isTextFomat(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Lorg/ebookdroid/BookType;->TXT:Lorg/ebookdroid/BookType;

    invoke-virtual {v1, p2}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    move v3, v0

    :goto_0
    iput-boolean v3, p0, Lcom/foobnix/sys/AdvGuestureDetector;->isTextFormat:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p2

    .line 52
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p2, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 55
    :goto_1
    invoke-virtual {p1}, Lorg/ebookdroid/core/AbstractViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object p1

    invoke-interface {p1}, Lorg/ebookdroid/ui/viewer/IView;->getView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/foobnix/sys/AdvGuestureDetector;->contex:Landroid/content/Context;

    .line 57
    new-instance p1, Lcom/foobnix/sys/ClickUtils;

    invoke-direct {p1}, Lcom/foobnix/sys/ClickUtils;-><init>()V

    iput-object p1, p0, Lcom/foobnix/sys/AdvGuestureDetector;->clickUtils:Lcom/foobnix/sys/ClickUtils;

    .line 58
    invoke-virtual {p0}, Lcom/foobnix/sys/AdvGuestureDetector;->updateBorders()V

    .line 59
    new-instance p1, Lcom/foobnix/pdf/info/view/BrightnessHelper;

    iget-object p2, p0, Lcom/foobnix/sys/AdvGuestureDetector;->contex:Landroid/content/Context;

    invoke-direct {p1, p2}, Lcom/foobnix/pdf/info/view/BrightnessHelper;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/foobnix/sys/AdvGuestureDetector;->brightnessHelper:Lcom/foobnix/pdf/info/view/BrightnessHelper;

    .line 60
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    invoke-virtual {p1, p0}, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V

    return-void
.end method

.method private isNoLock()Z
    .locals 1

    .line 332
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppSP;->isLocked:Z

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 124
    iget-object v0, p0, Lcom/foobnix/sys/AdvGuestureDetector;->clickUtils:Lcom/foobnix/sys/ClickUtils;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/foobnix/sys/ClickUtils;->isClickCenter(FF)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 125
    iget-object v0, p0, Lcom/foobnix/sys/AdvGuestureDetector;->docCtrl:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    invoke-virtual {v0, v1, p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->onDoubleTap(II)V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 136
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;

    sget v2, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;->TYPE_HIDE:I

    invoke-direct {v1, v2}, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;-><init>(I)V

    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 137
    iget-object v0, p0, Lcom/foobnix/sys/AdvGuestureDetector;->avc:Lorg/ebookdroid/core/AbstractViewController;

    invoke-virtual {v0}, Lorg/ebookdroid/core/AbstractViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object v0

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IView;->getScroller()Landroid/widget/Scroller;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v0

    iput-boolean v0, p0, Lcom/foobnix/sys/AdvGuestureDetector;->isScrollFinished:Z

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 139
    iget-object v0, p0, Lcom/foobnix/sys/AdvGuestureDetector;->avc:Lorg/ebookdroid/core/AbstractViewController;

    invoke-virtual {v0}, Lorg/ebookdroid/core/AbstractViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object v0

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IView;->getScroller()Landroid/widget/Scroller;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/Scroller;->forceFinished(Z)V

    .line 140
    iput-boolean v1, p0, Lcom/foobnix/sys/AdvGuestureDetector;->isScrollFinished:Z

    .line 143
    :cond_0
    iget-object v0, p0, Lcom/foobnix/sys/AdvGuestureDetector;->clickUtils:Lcom/foobnix/sys/ClickUtils;

    invoke-virtual {v0}, Lcom/foobnix/sys/ClickUtils;->initMusician()V

    .line 145
    iget-object v0, p0, Lcom/foobnix/sys/AdvGuestureDetector;->brightnessHelper:Lcom/foobnix/pdf/info/view/BrightnessHelper;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {v0, v2, p1}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->onActoinDown(FF)V

    return v1
.end method

.method public onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 6

    const/4 p2, 0x0

    .line 258
    :try_start_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isBrightnessEnable:Z

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    sget v0, Lcom/foobnix/pdf/info/view/BrightnessHelper;->BRIGHTNESS_WIDTH:I

    int-to-float v0, v0

    cmpg-float p1, p1, v0

    if-gez p1, :cond_0

    return p2

    .line 262
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    iget p1, p1, Lcom/foobnix/model/AppSP;->readingMode:I

    const/4 v0, 0x3

    if-ne p1, v0, :cond_1

    return p2

    .line 265
    :cond_1
    iget-object p1, p0, Lcom/foobnix/sys/AdvGuestureDetector;->avc:Lorg/ebookdroid/core/AbstractViewController;

    invoke-virtual {p1}, Lorg/ebookdroid/core/AbstractViewController;->getScrollLimits()Landroid/graphics/Rect;

    move-result-object p1

    div-float v0, p3, p4

    .line 267
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    float-to-double v0, v0

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    cmpg-double v0, v0, v2

    const/4 v1, 0x0

    if-gez v0, :cond_2

    move v0, v1

    goto :goto_0

    :cond_2
    move v0, p3

    :goto_0
    div-float p3, p4, p3

    .line 270
    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p3

    float-to-double v4, p3

    cmpg-double p3, v4, v2

    if-gez p3, :cond_3

    move p4, v1

    .line 273
    :cond_3
    invoke-direct {p0}, Lcom/foobnix/sys/AdvGuestureDetector;->isNoLock()Z

    move-result p3

    if-eqz p3, :cond_4

    .line 274
    iget-object p3, p0, Lcom/foobnix/sys/AdvGuestureDetector;->avc:Lorg/ebookdroid/core/AbstractViewController;

    invoke-virtual {p3}, Lorg/ebookdroid/core/AbstractViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object p3

    invoke-interface {p3, v0, p4, p1}, Lorg/ebookdroid/ui/viewer/IView;->startFling(FFLandroid/graphics/Rect;)V

    .line 275
    iget-object p1, p0, Lcom/foobnix/sys/AdvGuestureDetector;->avc:Lorg/ebookdroid/core/AbstractViewController;

    invoke-virtual {p1}, Lorg/ebookdroid/core/AbstractViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object p1

    invoke-interface {p1}, Lorg/ebookdroid/ui/viewer/IView;->redrawView()V

    goto :goto_1

    .line 277
    :cond_4
    iget-object p3, p0, Lcom/foobnix/sys/AdvGuestureDetector;->avc:Lorg/ebookdroid/core/AbstractViewController;

    invoke-virtual {p3}, Lorg/ebookdroid/core/AbstractViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object p3

    invoke-interface {p3, v1, p4, p1}, Lorg/ebookdroid/ui/viewer/IView;->startFling(FFLandroid/graphics/Rect;)V

    .line 278
    iget-object p1, p0, Lcom/foobnix/sys/AdvGuestureDetector;->avc:Lorg/ebookdroid/core/AbstractViewController;

    invoke-virtual {p1}, Lorg/ebookdroid/core/AbstractViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object p1

    invoke-interface {p1}, Lorg/ebookdroid/ui/viewer/IView;->redrawView()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    const/4 p1, 0x1

    return p1

    :catch_0
    return p2
.end method

.method public onLongPress(Landroid/view/MotionEvent;)V
    .locals 3

    const/4 v0, 0x0

    .line 342
    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "ADV-onLongPress"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 343
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isAllowTextSelection:Z

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 344
    sget-object p1, Lcom/foobnix/LibreraApp;->context:Landroid/content/Context;

    sget v0, Lcom/foobnix/pdf/info/R$string;->text_highlight_mode_is_disable:I

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 347
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isCropNotification:Z

    if-eqz v0, :cond_1

    .line 348
    invoke-static {}, Lcom/foobnix/android/utils/Vibro;->vibrate()V

    .line 350
    :cond_1
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppSP;->isCut:Z

    if-nez v0, :cond_4

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppSP;->isCrop:Z

    if-eqz v0, :cond_2

    goto :goto_0

    .line 359
    :cond_2
    iput-boolean v1, p0, Lcom/foobnix/sys/AdvGuestureDetector;->isLongMovement:Z

    .line 361
    invoke-static {}, Lorg/ebookdroid/common/settings/SettingsManager;->getBookSettings()Lcom/foobnix/model/AppBook;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-static {}, Lorg/ebookdroid/common/settings/SettingsManager;->getBookSettings()Lcom/foobnix/model/AppBook;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppBook;->cp:Z

    if-eqz v0, :cond_3

    .line 362
    iget-object v0, p0, Lcom/foobnix/sys/AdvGuestureDetector;->docCtrl:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->onCrop()V

    .line 364
    :cond_3
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v2, p0, Lcom/foobnix/sys/AdvGuestureDetector;->avc:Lorg/ebookdroid/core/AbstractViewController;

    invoke-virtual {v2, v1, p1, p1, v1}, Lorg/ebookdroid/core/AbstractViewController;->processLongTap(ZLandroid/view/MotionEvent;Landroid/view/MotionEvent;Z)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/foobnix/model/AppState;->selectedText:Ljava/lang/String;

    return-void

    .line 351
    :cond_4
    :goto_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-boolean p1, p1, Lcom/foobnix/model/AppState;->isCropNotification:Z

    if-eqz p1, :cond_5

    .line 352
    sget-object p1, Lcom/foobnix/LibreraApp;->context:Landroid/content/Context;

    sget v0, Lcom/foobnix/pdf/info/R$string;->the_page_is_clipped_the_text_selection_does_not_work:I

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    .line 354
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_5
    return-void
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 3

    .line 300
    iget-object p1, p0, Lcom/foobnix/sys/AdvGuestureDetector;->docCtrl:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->checkReadingTimer()Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    return v0

    .line 305
    :cond_0
    iget p1, p0, Lcom/foobnix/sys/AdvGuestureDetector;->d1:I

    int-to-float p1, p1

    add-float/2addr p1, p3

    float-to-int p1, p1

    iput p1, p0, Lcom/foobnix/sys/AdvGuestureDetector;->d1:I

    .line 306
    iget p1, p0, Lcom/foobnix/sys/AdvGuestureDetector;->d2:I

    int-to-float p1, p1

    add-float/2addr p1, p4

    float-to-int p1, p1

    iput p1, p0, Lcom/foobnix/sys/AdvGuestureDetector;->d2:I

    .line 308
    iget-object p1, p0, Lcom/foobnix/sys/AdvGuestureDetector;->brightnessHelper:Lcom/foobnix/pdf/info/view/BrightnessHelper;

    invoke-virtual {p1, p2}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->onActionMove(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_1

    return v0

    .line 312
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p3

    iget-wide v1, p0, Lcom/foobnix/sys/AdvGuestureDetector;->t:J

    sub-long/2addr p3, v1

    .line 313
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    iget-boolean p1, p1, Lcom/foobnix/model/AppSP;->isLocked:Z

    if-eqz p1, :cond_2

    const-wide/16 v1, 0x5

    goto :goto_0

    :cond_2
    const-wide/16 v1, 0xa

    :goto_0
    cmp-long p1, p3, v1

    if-lez p1, :cond_5

    .line 316
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p3

    iput-wide p3, p0, Lcom/foobnix/sys/AdvGuestureDetector;->t:J

    .line 317
    invoke-direct {p0}, Lcom/foobnix/sys/AdvGuestureDetector;->isNoLock()Z

    move-result p1

    const/4 p3, 0x0

    if-nez p1, :cond_4

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result p1

    const/4 p2, 0x2

    if-ne p1, p2, :cond_3

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    iget p1, p1, Lcom/foobnix/model/AppSP;->readingMode:I

    const/4 p2, 0x3

    if-eq p1, p2, :cond_3

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-boolean p1, p1, Lcom/foobnix/model/AppState;->isZoomInOutWithLock:Z

    if-eqz p1, :cond_3

    goto :goto_1

    .line 320
    :cond_3
    iget-object p1, p0, Lcom/foobnix/sys/AdvGuestureDetector;->avc:Lorg/ebookdroid/core/AbstractViewController;

    invoke-virtual {p1}, Lorg/ebookdroid/core/AbstractViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object p1

    iget p2, p0, Lcom/foobnix/sys/AdvGuestureDetector;->d2:I

    invoke-interface {p1, p3, p2}, Lorg/ebookdroid/ui/viewer/IView;->scrollBy(II)V

    goto :goto_2

    .line 318
    :cond_4
    :goto_1
    iget-object p1, p0, Lcom/foobnix/sys/AdvGuestureDetector;->avc:Lorg/ebookdroid/core/AbstractViewController;

    invoke-virtual {p1}, Lorg/ebookdroid/core/AbstractViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object p1

    iget p2, p0, Lcom/foobnix/sys/AdvGuestureDetector;->d1:I

    iget p4, p0, Lcom/foobnix/sys/AdvGuestureDetector;->d2:I

    invoke-interface {p1, p2, p4}, Lorg/ebookdroid/ui/viewer/IView;->scrollBy(II)V

    .line 322
    :goto_2
    iput p3, p0, Lcom/foobnix/sys/AdvGuestureDetector;->d2:I

    iput p3, p0, Lcom/foobnix/sys/AdvGuestureDetector;->d1:I

    .line 323
    iget-object p1, p0, Lcom/foobnix/sys/AdvGuestureDetector;->avc:Lorg/ebookdroid/core/AbstractViewController;

    invoke-virtual {p1}, Lorg/ebookdroid/core/AbstractViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object p1

    invoke-interface {p1}, Lorg/ebookdroid/ui/viewer/IView;->getScrollY()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object p2, p0, Lcom/foobnix/sys/AdvGuestureDetector;->avc:Lorg/ebookdroid/core/AbstractViewController;

    invoke-virtual {p2}, Lorg/ebookdroid/core/AbstractViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object p2

    invoke-interface {p2}, Lorg/ebookdroid/ui/viewer/IView;->getHeight()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    iget-object p3, p0, Lcom/foobnix/sys/AdvGuestureDetector;->avc:Lorg/ebookdroid/core/AbstractViewController;

    invoke-virtual {p3}, Lorg/ebookdroid/core/AbstractViewController;->getScrollLimits()Landroid/graphics/Rect;

    move-result-object p3

    iget p3, p3, Landroid/graphics/Rect;->bottom:I

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    filled-new-array {p1, p2, p3}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "onScroll yes"

    invoke-static {p2, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    :cond_5
    return v0
.end method

.method public onSelectTextByAnchors(Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;)V
    .locals 10
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
    .end annotation

    .line 369
    sget v0, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;->TYPE_SELECT_TEXT:I

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;->getType()I

    move-result v1

    if-ne v0, v1, :cond_0

    .line 371
    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;->getX()F

    move-result v0

    sget v1, Lcom/foobnix/android/utils/Dips;->DP_36:I

    int-to-float v1, v1

    sub-float v7, v0, v1

    .line 372
    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;->getY()F

    move-result v0

    sget v1, Lcom/foobnix/android/utils/Dips;->DP_36:I

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    sub-float v8, v0, v1

    const/4 v6, 0x0

    const/4 v9, 0x0

    const-wide/16 v2, 0x0

    const-wide/16 v4, 0x0

    .line 374
    invoke-static/range {v2 .. v9}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object v0

    .line 375
    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;->getX1()F

    move-result v6

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;->getY1()F

    move-result v7

    const/4 v8, 0x0

    const-wide/16 v1, 0x0

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    invoke-static/range {v1 .. v8}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object p1

    .line 376
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-object v2, p0, Lcom/foobnix/sys/AdvGuestureDetector;->avc:Lorg/ebookdroid/core/AbstractViewController;

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v0, p1, v4}, Lorg/ebookdroid/core/AbstractViewController;->processLongTap(ZLandroid/view/MotionEvent;Landroid/view/MotionEvent;Z)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v1, Lcom/foobnix/model/AppState;->selectedText:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method public onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 156
    iget-boolean v0, p0, Lcom/foobnix/sys/AdvGuestureDetector;->alowConfirm:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/foobnix/sys/AdvGuestureDetector;->clickUtils:Lcom/foobnix/sys/ClickUtils;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {v0, v1, p1}, Lcom/foobnix/sys/ClickUtils;->isClickCenter(FF)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 157
    iget-object p1, p0, Lcom/foobnix/sys/AdvGuestureDetector;->docCtrl:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->onSingleTap()V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public onSingleTapUp(Landroid/view/MotionEvent;)Z
    .locals 6

    .line 167
    invoke-virtual {p0}, Lcom/foobnix/sys/AdvGuestureDetector;->updateBorders()V

    .line 168
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->editWith:I

    sget v1, Lcom/foobnix/model/AppState;->EDIT_DELETE:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/foobnix/sys/AdvGuestureDetector;->docCtrl:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->closeDialogs()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 169
    iput-boolean v2, p0, Lcom/foobnix/sys/AdvGuestureDetector;->alowConfirm:Z

    return v3

    .line 173
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppSP;->readingMode:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isIgnoreAnnotatations:Z

    if-eqz v0, :cond_2

    :cond_1
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->editWith:I

    sget v4, Lcom/foobnix/model/AppState;->EDIT_DELETE:I

    if-ne v0, v4, :cond_8

    .line 174
    :cond_2
    iput-boolean v2, p0, Lcom/foobnix/sys/AdvGuestureDetector;->alowConfirm:Z

    .line 175
    iget-object v0, p0, Lcom/foobnix/sys/AdvGuestureDetector;->avc:Lorg/ebookdroid/core/AbstractViewController;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    invoke-virtual {v0, v4, v5}, Lorg/ebookdroid/core/AbstractViewController;->isAnnotationTap(FF)Lorg/ebookdroid/core/codec/Annotation;

    move-result-object v0

    const/4 v4, 0x0

    if-nez v0, :cond_3

    .line 177
    iget-object v5, p0, Lcom/foobnix/sys/AdvGuestureDetector;->annotation:Lorg/ebookdroid/core/codec/Annotation;

    if-eqz v5, :cond_3

    .line 178
    iput-object v4, p0, Lcom/foobnix/sys/AdvGuestureDetector;->annotation:Lorg/ebookdroid/core/codec/Annotation;

    .line 179
    iget-object p1, p0, Lcom/foobnix/sys/AdvGuestureDetector;->avc:Lorg/ebookdroid/core/AbstractViewController;

    invoke-virtual {p1, v4}, Lorg/ebookdroid/core/AbstractViewController;->selectAnnotation(Lorg/ebookdroid/core/codec/Annotation;)V

    return v3

    .line 182
    :cond_3
    iput-object v0, p0, Lcom/foobnix/sys/AdvGuestureDetector;->annotation:Lorg/ebookdroid/core/codec/Annotation;

    if-eqz v0, :cond_6

    .line 185
    iget-object p1, p0, Lcom/foobnix/sys/AdvGuestureDetector;->avc:Lorg/ebookdroid/core/AbstractViewController;

    invoke-virtual {p1, v0}, Lorg/ebookdroid/core/AbstractViewController;->selectAnnotation(Lorg/ebookdroid/core/codec/Annotation;)V

    .line 186
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget p1, p1, Lcom/foobnix/model/AppState;->editWith:I

    sget v0, Lcom/foobnix/model/AppState;->EDIT_DELETE:I

    if-ne p1, v0, :cond_4

    .line 187
    iget-object p1, p0, Lcom/foobnix/sys/AdvGuestureDetector;->docCtrl:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iget-object v0, p0, Lcom/foobnix/sys/AdvGuestureDetector;->annotation:Lorg/ebookdroid/core/codec/Annotation;

    invoke-virtual {v0}, Lorg/ebookdroid/core/codec/Annotation;->getPageHandler()J

    move-result-wide v0

    iget-object v2, p0, Lcom/foobnix/sys/AdvGuestureDetector;->annotation:Lorg/ebookdroid/core/codec/Annotation;

    invoke-virtual {v2}, Lorg/ebookdroid/core/codec/Annotation;->getPage()I

    move-result v2

    iget-object v5, p0, Lcom/foobnix/sys/AdvGuestureDetector;->annotation:Lorg/ebookdroid/core/codec/Annotation;

    invoke-virtual {v5}, Lorg/ebookdroid/core/codec/Annotation;->getIndex()I

    move-result v5

    invoke-virtual {p1, v0, v1, v2, v5}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->onAnnotationTap(JII)V

    .line 188
    iget-object p1, p0, Lcom/foobnix/sys/AdvGuestureDetector;->avc:Lorg/ebookdroid/core/AbstractViewController;

    invoke-virtual {p1, v4}, Lorg/ebookdroid/core/AbstractViewController;->selectAnnotation(Lorg/ebookdroid/core/codec/Annotation;)V

    .line 189
    iput-object v4, p0, Lcom/foobnix/sys/AdvGuestureDetector;->annotation:Lorg/ebookdroid/core/codec/Annotation;

    goto :goto_0

    .line 191
    :cond_4
    iget-object p1, p0, Lcom/foobnix/sys/AdvGuestureDetector;->annotation:Lorg/ebookdroid/core/codec/Annotation;

    iget-object p1, p1, Lorg/ebookdroid/core/codec/Annotation;->type:Lcom/foobnix/pdf/info/model/AnnotationType;

    sget-object v0, Lcom/foobnix/pdf/info/model/AnnotationType;->TEXT:Lcom/foobnix/pdf/info/model/AnnotationType;

    if-ne p1, v0, :cond_5

    .line 192
    iget-object p1, p0, Lcom/foobnix/sys/AdvGuestureDetector;->docCtrl:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iget-object v0, p0, Lcom/foobnix/sys/AdvGuestureDetector;->annotation:Lorg/ebookdroid/core/codec/Annotation;

    invoke-virtual {p1, v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->showAnnotation(Lorg/ebookdroid/core/codec/Annotation;)V

    goto :goto_0

    .line 194
    :cond_5
    iget-object p1, p0, Lcom/foobnix/sys/AdvGuestureDetector;->docCtrl:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->showEditDialogIfNeed()V

    :goto_0
    return v3

    .line 200
    :cond_6
    iget-boolean v0, p0, Lcom/foobnix/sys/AdvGuestureDetector;->isTextFormat:Z

    if-eqz v0, :cond_8

    .line 201
    sget-boolean v0, Lcom/foobnix/sys/TempHolder;->isSeaching:Z

    if-nez v0, :cond_8

    .line 202
    iget-object v0, p0, Lcom/foobnix/sys/AdvGuestureDetector;->avc:Lorg/ebookdroid/core/AbstractViewController;

    invoke-virtual {v0, v3, p1, p1, v2}, Lorg/ebookdroid/core/AbstractViewController;->processLongTap(ZLandroid/view/MotionEvent;Landroid/view/MotionEvent;Z)Ljava/lang/String;

    move-result-object v0

    .line 203
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isFooterNote(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_7

    .line 204
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iput-object v0, v1, Lcom/foobnix/model/AppState;->selectedText:Ljava/lang/String;

    .line 205
    iget-object v0, p0, Lcom/foobnix/sys/AdvGuestureDetector;->avc:Lorg/ebookdroid/core/AbstractViewController;

    invoke-virtual {v0, v3, p1, p1, v3}, Lorg/ebookdroid/core/AbstractViewController;->processLongTap(ZLandroid/view/MotionEvent;Landroid/view/MotionEvent;Z)Ljava/lang/String;

    .line 206
    iget-object v0, p0, Lcom/foobnix/sys/AdvGuestureDetector;->docCtrl:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0, p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->onLongPress(Landroid/view/MotionEvent;)V

    return v2

    .line 209
    :cond_7
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 210
    iget-object v0, p0, Lcom/foobnix/sys/AdvGuestureDetector;->docCtrl:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->clearSelectedText()V

    .line 212
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iput-object v4, v0, Lcom/foobnix/model/AppState;->selectedText:Ljava/lang/String;

    .line 213
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v4, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;

    sget v5, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;->TYPE_HIDE:I

    invoke-direct {v4, v5}, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;-><init>(I)V

    invoke-virtual {v0, v4}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 220
    :cond_8
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppSP;->readingMode:I

    if-eq v0, v1, :cond_9

    .line 221
    iget-object v0, p0, Lcom/foobnix/sys/AdvGuestureDetector;->avc:Lorg/ebookdroid/core/AbstractViewController;

    sget-object v1, Lorg/ebookdroid/common/touch/TouchManager$Touch;->SingleTap:Lorg/ebookdroid/common/touch/TouchManager$Touch;

    invoke-virtual {v0, v1, p1}, Lorg/ebookdroid/core/AbstractViewController;->processTap(Lorg/ebookdroid/common/touch/TouchManager$Touch;Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_9

    return v2

    .line 227
    :cond_9
    iget-object v0, p0, Lcom/foobnix/sys/AdvGuestureDetector;->clickUtils:Lcom/foobnix/sys/ClickUtils;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    invoke-virtual {v0, v1, v4}, Lcom/foobnix/sys/ClickUtils;->isClickRight(FF)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 228
    iget-object p1, p0, Lcom/foobnix/sys/AdvGuestureDetector;->docCtrl:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->onRightPress()V

    goto :goto_1

    .line 230
    :cond_a
    iget-object v0, p0, Lcom/foobnix/sys/AdvGuestureDetector;->clickUtils:Lcom/foobnix/sys/ClickUtils;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    invoke-virtual {v0, v1, v4}, Lcom/foobnix/sys/ClickUtils;->isClickLeft(FF)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 231
    iget-object p1, p0, Lcom/foobnix/sys/AdvGuestureDetector;->docCtrl:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->onLeftPress()V

    goto :goto_1

    .line 233
    :cond_b
    iget-object v0, p0, Lcom/foobnix/sys/AdvGuestureDetector;->clickUtils:Lcom/foobnix/sys/ClickUtils;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    invoke-virtual {v0, v1, v4}, Lcom/foobnix/sys/ClickUtils;->isClickTop(FF)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 234
    iget-object p1, p0, Lcom/foobnix/sys/AdvGuestureDetector;->docCtrl:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->onTopPress()V

    goto :goto_1

    .line 236
    :cond_c
    iget-object v0, p0, Lcom/foobnix/sys/AdvGuestureDetector;->clickUtils:Lcom/foobnix/sys/ClickUtils;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    invoke-virtual {v0, v1, v4}, Lcom/foobnix/sys/ClickUtils;->isClickBottom(FF)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 237
    iget-object p1, p0, Lcom/foobnix/sys/AdvGuestureDetector;->docCtrl:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->onBottomPress()V

    goto :goto_1

    .line 239
    :cond_d
    iget-object v0, p0, Lcom/foobnix/sys/AdvGuestureDetector;->clickUtils:Lcom/foobnix/sys/ClickUtils;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {v0, v1, p1}, Lcom/foobnix/sys/ClickUtils;->isClickCenter(FF)Z

    move-result p1

    if-eqz p1, :cond_e

    .line 241
    iput-boolean v3, p0, Lcom/foobnix/sys/AdvGuestureDetector;->alowConfirm:Z

    return v2

    :cond_e
    :goto_1
    return v3
.end method

.method public onTwoFingerPinch(Landroid/view/MotionEvent;FF)V
    .locals 2

    .line 393
    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-static {p3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    filled-new-array {p1, v0}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "onTwoFingerPinch"

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 394
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    iget-boolean p1, p1, Lcom/foobnix/model/AppSP;->isLocked:Z

    if-eqz p1, :cond_1

    .line 395
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    iget p1, p1, Lcom/foobnix/model/AppSP;->readingMode:I

    const/4 v0, 0x3

    if-ne p1, v0, :cond_0

    goto :goto_0

    .line 398
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-boolean p1, p1, Lcom/foobnix/model/AppState;->isZoomInOutWithLock:Z

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    div-float/2addr p3, p2

    float-to-double p1, p3

    .line 403
    invoke-static {p1, p2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p1

    double-to-float p1, p1

    .line 404
    iget p2, p0, Lcom/foobnix/sys/AdvGuestureDetector;->factor1:F

    mul-float/2addr p2, p1

    iput p2, p0, Lcom/foobnix/sys/AdvGuestureDetector;->factor1:F

    .line 405
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iget-wide v0, p0, Lcom/foobnix/sys/AdvGuestureDetector;->time:J

    sub-long/2addr p1, v0

    const-wide/16 v0, 0x19

    cmp-long p1, p1, v0

    if-lez p1, :cond_2

    .line 407
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/foobnix/sys/AdvGuestureDetector;->time:J

    .line 408
    iget-object p1, p0, Lcom/foobnix/sys/AdvGuestureDetector;->avc:Lorg/ebookdroid/core/AbstractViewController;

    iget-object p1, p1, Lorg/ebookdroid/core/AbstractViewController;->base:Lorg/ebookdroid/ui/viewer/IActivityController;

    invoke-interface {p1}, Lorg/ebookdroid/ui/viewer/IActivityController;->getZoomModel()Lorg/ebookdroid/core/models/ZoomModel;

    move-result-object p1

    iget p2, p0, Lcom/foobnix/sys/AdvGuestureDetector;->factor1:F

    invoke-virtual {p1, p2}, Lorg/ebookdroid/core/models/ZoomModel;->scaleZoom(F)V

    const/high16 p1, 0x3f800000    # 1.0f

    .line 409
    iput p1, p0, Lcom/foobnix/sys/AdvGuestureDetector;->factor1:F

    :cond_2
    :goto_0
    return-void
.end method

.method public onTwoFingerPinchEnd(Landroid/view/MotionEvent;)V
    .locals 1

    .line 421
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    iget-boolean p1, p1, Lcom/foobnix/model/AppSP;->isLocked:Z

    if-eqz p1, :cond_1

    .line 422
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    iget p1, p1, Lcom/foobnix/model/AppSP;->readingMode:I

    const/4 v0, 0x3

    if-ne p1, v0, :cond_0

    goto :goto_0

    .line 425
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-boolean p1, p1, Lcom/foobnix/model/AppState;->isZoomInOutWithLock:Z

    if-nez p1, :cond_1

    :goto_0
    return-void

    .line 430
    :cond_1
    iget-object p1, p0, Lcom/foobnix/sys/AdvGuestureDetector;->avc:Lorg/ebookdroid/core/AbstractViewController;

    iget-object p1, p1, Lorg/ebookdroid/core/AbstractViewController;->base:Lorg/ebookdroid/ui/viewer/IActivityController;

    invoke-interface {p1}, Lorg/ebookdroid/ui/viewer/IActivityController;->getZoomModel()Lorg/ebookdroid/core/models/ZoomModel;

    move-result-object p1

    invoke-virtual {p1}, Lorg/ebookdroid/core/models/ZoomModel;->commit()V

    return-void
.end method

.method public onTwoFingerTap(Landroid/view/MotionEvent;)V
    .locals 2

    .line 440
    iget-boolean v0, p0, Lcom/foobnix/sys/AdvGuestureDetector;->isScrollFinished:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/foobnix/sys/AdvGuestureDetector;->clickUtils:Lcom/foobnix/sys/ClickUtils;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {v0, v1, p1}, Lcom/foobnix/sys/ClickUtils;->isClickCenter(FF)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/foobnix/sys/AdvGuestureDetector;->avc:Lorg/ebookdroid/core/AbstractViewController;

    invoke-virtual {p1}, Lorg/ebookdroid/core/AbstractViewController;->getView()Lorg/ebookdroid/ui/viewer/IView;

    move-result-object p1

    invoke-interface {p1}, Lorg/ebookdroid/ui/viewer/IView;->getScroller()Landroid/widget/Scroller;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Scroller;->isFinished()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 441
    iget-object p1, p0, Lcom/foobnix/sys/AdvGuestureDetector;->docCtrl:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->onSingleTap()V

    :cond_0
    return-void
.end method

.method public updateBorders()V
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/foobnix/sys/AdvGuestureDetector;->clickUtils:Lcom/foobnix/sys/ClickUtils;

    invoke-virtual {v0}, Lcom/foobnix/sys/ClickUtils;->initMusician()V

    return-void
.end method
