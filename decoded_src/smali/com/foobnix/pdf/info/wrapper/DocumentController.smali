.class public abstract Lcom/foobnix/pdf/info/wrapper/DocumentController;
.super Ljava/lang/Object;
.source "DocumentController.java"


# static fields
.field public static final EXTRA_PASSWORD:Ljava/lang/String; = "password"

.field public static final EXTRA_PERCENT:Ljava/lang/String; = "p"

.field public static final EXTRA_PLAYLIST:Ljava/lang/String; = "playlist"

.field public static final REPEAT_SKIP_AMOUNT:I = 0xf

.field public static final orientationIds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final orientationTexts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field protected final activity:Landroid/app/Activity;

.field alertDialog:Landroid/app/AlertDialog;

.field private anchor:Landroid/widget/FrameLayout;

.field private currentBook:Ljava/io/File;

.field public volatile floatingBookmark:Lcom/foobnix/model/AppBookmark;

.field public handler:Landroid/os/Handler;

.field public handler2:Landroid/os/Handler;

.field public isEpub3:Ljava/lang/Boolean;

.field private final linkHistory:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field protected volatile outline:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;",
            ">;"
        }
    .end annotation
.end field

.field public readTimeStart:J

.field saveCurrentPageRunnable:Ljava/lang/Runnable;

.field private timeout:I

.field timer:Ljava/lang/Runnable;

.field private timerTask:Ljava/lang/Runnable;

.field private title:Ljava/lang/String;

.field private ui:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;


# direct methods
.method public static synthetic $r8$lambda$o5WPHXjcnX0PY3V9vzS_xRi4ahI(Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
    .locals 0

    invoke-direct {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->lambda$checkReadingTimer$3()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgettimeout(Lcom/foobnix/pdf/info/wrapper/DocumentController;)I
    .locals 0

    iget p0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->timeout:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgettimerTask(Lcom/foobnix/pdf/info/wrapper/DocumentController;)Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->timerTask:Ljava/lang/Runnable;

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 9

    const/4 v0, 0x6

    .line 78
    new-array v1, v0, [Ljava/lang/Integer;

    const/4 v2, -0x1

    .line 79
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x4

    .line 80
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x1

    aput-object v4, v1, v5

    .line 81
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v6, 0x2

    aput-object v4, v1, v6

    .line 82
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v7, 0x3

    aput-object v4, v1, v7

    .line 83
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v1, v2

    const/4 v4, 0x7

    .line 84
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v8, 0x5

    aput-object v4, v1, v8

    .line 78
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    sput-object v1, Lcom/foobnix/pdf/info/wrapper/DocumentController;->orientationIds:Ljava/util/List;

    .line 87
    new-array v0, v0, [Ljava/lang/Integer;

    sget v1, Lcom/foobnix/pdf/info/R$string;->system:I

    .line 88
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, v3

    sget v1, Lcom/foobnix/pdf/info/R$string;->automatic:I

    .line 89
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, v5

    sget v1, Lcom/foobnix/pdf/info/R$string;->landscape:I

    .line 90
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, v6

    sget v1, Lcom/foobnix/pdf/info/R$string;->portrait:I

    .line 91
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, v7

    sget v1, Lcom/foobnix/pdf/info/R$string;->landscape_180:I

    .line 92
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, v2

    sget v1, Lcom/foobnix/pdf/info/R$string;->portrait_180:I

    .line 93
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, v8

    .line 87
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->orientationTexts:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;)V
    .locals 2

    .line 132
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 96
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->linkHistory:Ljava/util/LinkedList;

    .line 97
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->handler:Landroid/os/Handler;

    .line 98
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->handler2:Landroid/os/Handler;

    .line 102
    new-instance v0, Lcom/foobnix/pdf/info/wrapper/DocumentController$1;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController$1;-><init>(Lcom/foobnix/pdf/info/wrapper/DocumentController;)V

    iput-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->saveCurrentPageRunnable:Ljava/lang/Runnable;

    .line 114
    new-instance v0, Lcom/foobnix/pdf/info/wrapper/DocumentController$2;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController$2;-><init>(Lcom/foobnix/pdf/info/wrapper/DocumentController;)V

    iput-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->timer:Ljava/lang/Runnable;

    .line 133
    iput-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->activity:Landroid/app/Activity;

    .line 134
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object p1

    invoke-virtual {p1}, Lcom/foobnix/tts/TTSEngine;->mp3Destroy()V

    .line 135
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->resetReadTimer()V

    const/4 p1, 0x0

    .line 136
    new-array p1, p1, [Ljava/lang/Object;

    const-string v0, "readTimeStart"

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method

.method public static applyEdgeToEdge(Landroid/app/Activity;)V
    .locals 2

    .line 365
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_0

    .line 366
    sget v0, Lcom/foobnix/pdf/info/R$id;->parentParent:I

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 367
    sget v1, Lcom/foobnix/pdf/info/R$id;->systemBarHack:I

    invoke-virtual {p0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    if-eqz v0, :cond_0

    .line 370
    new-instance v1, Lcom/foobnix/pdf/info/wrapper/DocumentController$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController$$ExternalSyntheticLambda0;-><init>(Landroid/view/View;)V

    invoke-static {v0, v1}, Landroidx/core/view/ViewCompat;->setOnApplyWindowInsetsListener(Landroid/view/View;Landroidx/core/view/OnApplyWindowInsetsListener;)V

    :cond_0
    return-void
.end method

.method private static applyTheme(Landroid/app/Activity;)V
    .locals 1

    .line 357
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->appTheme:I

    if-nez v0, :cond_0

    .line 358
    sget v0, Lcom/foobnix/pdf/info/R$style;->StyledIndicatorsWhite:I

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setTheme(I)V

    return-void

    .line 360
    :cond_0
    sget v0, Lcom/foobnix/pdf/info/R$style;->StyledIndicatorsBlack:I

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setTheme(I)V

    return-void
.end method

.method public static chooseFullScreen(Landroid/app/Activity;I)V
    .locals 5

    const/4 v0, 0x2

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    .line 249
    invoke-static {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->runFullScreen(Landroid/app/Activity;)V

    goto :goto_0

    :cond_0
    if-nez p1, :cond_1

    .line 251
    invoke-static {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->runNormalScreen(Landroid/app/Activity;)V

    goto :goto_0

    :cond_1
    if-ne p1, v0, :cond_2

    .line 253
    invoke-static {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->runFullScreenCutOut(Landroid/app/Activity;)V

    .line 257
    :cond_2
    :goto_0
    :try_start_0
    sget v2, Lcom/foobnix/pdf/info/R$id;->bookName:I

    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    if-nez v2, :cond_3

    goto :goto_1

    .line 261
    :cond_3
    sget v3, Lcom/foobnix/pdf/info/R$id;->imageToolbar:I

    invoke-virtual {p0, v3}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 263
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup$MarginLayoutParams;

    if-nez v3, :cond_4

    :goto_1
    return-void

    .line 267
    :cond_4
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Landroid/view/ViewGroup$MarginLayoutParams;

    if-ne p1, v1, :cond_5

    const/16 p1, 0xa

    .line 270
    invoke-static {p1}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result p1

    iput p1, v3, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iput p1, v4, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    goto :goto_2

    :cond_5
    if-nez p1, :cond_6

    const/4 p1, 0x4

    .line 272
    invoke-static {p1}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result p1

    iput p1, v3, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iput p1, v4, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    goto :goto_2

    :cond_6
    if-ne p1, v0, :cond_7

    const/16 p1, 0xf

    .line 274
    invoke-static {p1}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result p1

    iput p1, v3, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iput p1, v4, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 276
    :cond_7
    :goto_2
    invoke-virtual {v2, v3}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 277
    invoke-virtual {p0, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const/4 p1, 0x0

    .line 279
    new-array p1, p1, [Ljava/lang/Object;

    invoke-static {p0, p1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public static doContextMenu(Landroid/app/Activity;)V
    .locals 4

    .line 406
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 408
    new-instance v1, Landroid/content/ComponentName;

    .line 409
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const-string v2, "com.foobnix.zipmanager.SendReceiveActivityAlias"

    invoke-direct {v1, p0, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 410
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p0

    iget-boolean p0, p0, Lcom/foobnix/model/AppState;->isMenuIntegration:Z

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz p0, :cond_0

    .line 411
    invoke-virtual {v0, v1, v3, v3}, Landroid/content/pm/PackageManager;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V

    .line 412
    const-string p0, "COMPONENT_ENABLED_STATE_ENABLED"

    new-array v0, v2, [Ljava/lang/Object;

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    :cond_0
    const/4 p0, 0x2

    .line 414
    invoke-virtual {v0, v1, p0, v3}, Landroid/content/pm/PackageManager;->setComponentEnabledSetting(Landroid/content/ComponentName;II)V

    .line 415
    const-string p0, "COMPONENT_ENABLED_STATE_DISABLED"

    new-array v0, v2, [Ljava/lang/Object;

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method

.method public static doRotation(Landroid/app/Activity;)V
    .locals 1

    .line 399
    :try_start_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->orientation:I

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setRequestedOrientation(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const/4 v0, 0x0

    .line 401
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public static getFullScreenIcon(Landroid/app/Activity;I)I
    .locals 0

    if-eqz p1, :cond_2

    const/4 p0, 0x1

    if-eq p1, p0, :cond_1

    const/4 p0, 0x2

    if-eq p1, p0, :cond_0

    .line 305
    sget p0, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_216_fullscreen:I

    return p0

    .line 299
    :cond_0
    sget p0, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_215_fullscreen_off:I

    return p0

    .line 303
    :cond_1
    sget p0, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_215_fullscreen_off:I

    return p0

    .line 301
    :cond_2
    sget p0, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_216_fullscreen:I

    return p0
.end method

.method public static getFullScreenName(Landroid/app/Activity;I)Ljava/lang/String;
    .locals 1

    if-eqz p1, :cond_2

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    .line 293
    const-string p0, "-"

    return-object p0

    .line 287
    :cond_0
    sget p1, Lcom/foobnix/pdf/info/R$string;->with_cutout:I

    invoke-virtual {p0, p1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 291
    :cond_1
    sget p1, Lcom/foobnix/pdf/info/R$string;->full_screen:I

    invoke-virtual {p0, p1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 289
    :cond_2
    sget p1, Lcom/foobnix/pdf/info/R$string;->normal_screen:I

    invoke-virtual {p0, p1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getRotationText()I
    .locals 3

    .line 153
    sget-object v0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->orientationTexts:Ljava/util/List;

    sget-object v1, Lcom/foobnix/pdf/info/wrapper/DocumentController;->orientationIds:Ljava/util/List;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget v2, v2, Lcom/foobnix/model/AppState;->orientation:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public static isEinkOrMode(Landroid/content/Context;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 160
    :cond_0
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->isEInk()Z

    move-result p0

    if-nez p0, :cond_2

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p0

    iget p0, p0, Lcom/foobnix/model/AppState;->appTheme:I

    const/4 v1, 0x3

    if-ne p0, v1, :cond_1

    goto :goto_0

    :cond_1
    return v0

    :cond_2
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$applyEdgeToEdge$2(Landroid/view/View;Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;
    .locals 2

    .line 371
    invoke-static {}, Landroidx/core/view/WindowInsetsCompat$Type;->systemBars()I

    move-result v0

    invoke-virtual {p2, v0}, Landroidx/core/view/WindowInsetsCompat;->getInsets(I)Landroidx/core/graphics/Insets;

    move-result-object p2

    .line 373
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 374
    iget v1, p2, Landroidx/core/graphics/Insets;->left:I

    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 375
    iget v1, p2, Landroidx/core/graphics/Insets;->bottom:I

    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 376
    iget v1, p2, Landroidx/core/graphics/Insets;->right:I

    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 377
    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz p0, :cond_0

    .line 380
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    .line 381
    iget p2, p2, Landroidx/core/graphics/Insets;->top:I

    iput p2, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 382
    invoke-virtual {p0, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 384
    sget p1, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-virtual {p0, p1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 388
    :cond_0
    sget-object p0, Landroidx/core/view/WindowInsetsCompat;->CONSUMED:Landroidx/core/view/WindowInsetsCompat;

    return-object p0
.end method

.method private synthetic lambda$checkReadingTimer$3()V
    .locals 2

    const/4 v0, 0x0

    .line 905
    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "checkReadingTimer action"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 906
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->resetReadTimer()V

    return-void
.end method

.method static synthetic lambda$checkReadingTimer$4()V
    .locals 2

    const/4 v0, 0x0

    .line 908
    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "checkReadingTimer dismiss"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$showFullScreenPopup$0(Lcom/foobnix/android/utils/IntegerResponse;ILandroid/view/MenuItem;)Z
    .locals 0

    .line 331
    invoke-interface {p0, p1}, Lcom/foobnix/android/utils/IntegerResponse;->onResultRecive(I)Z

    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$showFullScreenPopup$1(Lcom/foobnix/android/utils/IntegerResponse;ILandroid/view/MenuItem;)Z
    .locals 0

    .line 339
    invoke-interface {p0, p1}, Lcom/foobnix/android/utils/IntegerResponse;->onResultRecive(I)Z

    const/4 p0, 0x0

    return p0
.end method

.method public static runFullScreen(Landroid/app/Activity;)V
    .locals 2

    .line 174
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x400

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 175
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x800

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    .line 177
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_0

    .line 178
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/high16 v1, 0x4000000

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    .line 179
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    const/4 v1, 0x2

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 181
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 184
    :cond_0
    invoke-static {p0}, Lcom/foobnix/android/utils/Keyboards;->hideNavigation(Landroid/app/Activity;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const/4 v0, 0x0

    .line 187
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public static runFullScreenCutOut(Landroid/app/Activity;)V
    .locals 3

    .line 194
    :try_start_0
    invoke-static {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->setNavBarTintColor(Landroid/app/Activity;)V

    .line 196
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_0

    .line 198
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x800

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    .line 199
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x400

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    .line 201
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/high16 v2, 0x4000000

    invoke-virtual {v0, v2}, Landroid/view/Window;->addFlags(I)V

    .line 202
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 204
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    const/4 v1, 0x1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 206
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 210
    :cond_0
    invoke-static {p0}, Lcom/foobnix/android/utils/Keyboards;->hideNavigation(Landroid/app/Activity;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const/4 v0, 0x0

    .line 213
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public static runNormalScreen(Landroid/app/Activity;)V
    .locals 3

    const/4 v0, 0x0

    .line 226
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/16 v2, 0x800

    invoke-virtual {v1, v2}, Landroid/view/Window;->addFlags(I)V

    .line 227
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/16 v2, 0x400

    invoke-virtual {v1, v2}, Landroid/view/Window;->clearFlags(I)V

    .line 229
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    const/16 v2, 0x100

    .line 230
    invoke-virtual {v1, v2}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 232
    invoke-static {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->setNavBarTintColor(Landroid/app/Activity;)V

    .line 234
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1c

    if-lt v1, v2, :cond_0

    .line 235
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/high16 v2, 0x4000000

    invoke-virtual {v1, v2}, Landroid/view/Window;->clearFlags(I)V

    .line 236
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 238
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    move-exception p0

    .line 242
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public static setNavBarTintColor(Landroid/app/Activity;)V
    .locals 2

    .line 219
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    sget v1, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-virtual {v0, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 220
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    sget v0, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-virtual {p0, v0}, Landroid/view/Window;->setStatusBarColor(I)V

    return-void
.end method

.method public static showFullScreenPopup(Landroid/app/Activity;Landroid/view/View;Lcom/foobnix/android/utils/IntegerResponse;I)V
    .locals 5

    .line 310
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/16 v3, 0x1c

    if-lt v0, v3, :cond_3

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 311
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 312
    invoke-virtual {v0}, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object v0

    .line 313
    invoke-virtual {v0}, Landroid/view/WindowInsets;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object v0

    if-eqz v0, :cond_3

    const/4 p3, 0x3

    .line 315
    new-array p3, p3, [Ljava/lang/Integer;

    const/4 v0, 0x2

    .line 316
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, p3, v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, p3, v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, p3, v0

    invoke-static {p3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p3

    .line 318
    new-instance v1, Lcom/foobnix/pdf/info/view/MyPopupMenu;

    invoke-direct {v1, p0, p1}, Lcom/foobnix/pdf/info/view/MyPopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 319
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    .line 321
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x23

    if-lt v2, v4, :cond_0

    if-ne p3, v0, :cond_0

    goto :goto_0

    :cond_0
    if-ne p3, v0, :cond_1

    .line 325
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v2, v3, :cond_1

    .line 326
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/WindowInsets;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v4, "getDisplayCutout"

    invoke-static {v4, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 328
    invoke-virtual {v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v2

    .line 329
    invoke-static {p0, p3}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getFullScreenName(Landroid/app/Activity;I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(Ljava/lang/String;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v2

    new-instance v4, Lcom/foobnix/pdf/info/wrapper/DocumentController$$ExternalSyntheticLambda1;

    invoke-direct {v4, p2, p3}, Lcom/foobnix/pdf/info/wrapper/DocumentController$$ExternalSyntheticLambda1;-><init>(Lcom/foobnix/android/utils/IntegerResponse;I)V

    .line 330
    invoke-virtual {v2, v4}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    goto :goto_1

    .line 336
    :cond_1
    invoke-virtual {v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v2

    .line 337
    invoke-static {p0, p3}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getFullScreenName(Landroid/app/Activity;I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(Ljava/lang/String;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v2

    new-instance v4, Lcom/foobnix/pdf/info/wrapper/DocumentController$$ExternalSyntheticLambda2;

    invoke-direct {v4, p2, p3}, Lcom/foobnix/pdf/info/wrapper/DocumentController$$ExternalSyntheticLambda2;-><init>(Lcom/foobnix/android/utils/IntegerResponse;I)V

    .line 338
    invoke-virtual {v2, v4}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    .line 344
    :goto_1
    invoke-virtual {v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->show()V

    goto :goto_0

    :cond_2
    return-void

    :cond_3
    if-nez p3, :cond_4

    .line 348
    invoke-interface {p2, v1}, Lcom/foobnix/android/utils/IntegerResponse;->onResultRecive(I)Z

    return-void

    .line 350
    :cond_4
    invoke-interface {p2, v2}, Lcom/foobnix/android/utils/IntegerResponse;->onResultRecive(I)Z

    return-void
.end method

.method public static turnOffButtons(Landroid/app/Activity;)V
    .locals 1

    .line 165
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p0

    const/4 v0, 0x0

    iput v0, p0, Landroid/view/WindowManager$LayoutParams;->buttonBrightness:F

    return-void
.end method

.method public static turnOnButtons(Landroid/app/Activity;)V
    .locals 1

    .line 169
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object p0

    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Landroid/view/WindowManager$LayoutParams;->buttonBrightness:F

    return-void
.end method


# virtual methods
.method public addRecent(Ljava/lang/String;)V
    .locals 1

    .line 702
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/foobnix/ui2/AppDB;->addRecent(Ljava/lang/String;)V

    return-void
.end method

.method public abstract alignDocument()V
.end method

.method public abstract centerHorizontal()V
.end method

.method public checkReadingTimer()Z
    .locals 6

    .line 894
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->readTimeStart:J

    sub-long/2addr v0, v2

    .line 895
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    sget-object v3, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v4

    iget v4, v4, Lcom/foobnix/model/AppState;->remindRestTime:I

    int-to-long v4, v4

    invoke-virtual {v3, v4, v5}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "readTimeStart  checkReadingTimer"

    invoke-static {v3, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 898
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget v2, v2, Lcom/foobnix/model/AppState;->remindRestTime:I

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    sget-object v2, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget v3, v3, Lcom/foobnix/model/AppState;->remindRestTime:I

    int-to-long v3, v3

    invoke-virtual {v2, v3, v4}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 899
    :goto_0
    iget-object v1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->alertDialog:Landroid/app/AlertDialog;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    if-eqz v0, :cond_2

    .line 903
    iget-object v1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->activity:Landroid/app/Activity;

    sget v2, Lcom/foobnix/pdf/info/R$string;->remind_msg:I

    .line 904
    invoke-virtual {p0, v2}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget v3, Lcom/foobnix/pdf/info/R$string;->read_a_book:I

    new-instance v4, Lcom/foobnix/pdf/info/wrapper/DocumentController$$ExternalSyntheticLambda3;

    invoke-direct {v4, p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController$$ExternalSyntheticLambda3;-><init>(Lcom/foobnix/pdf/info/wrapper/DocumentController;)V

    new-instance v5, Lcom/foobnix/pdf/info/wrapper/DocumentController$$ExternalSyntheticLambda4;

    invoke-direct {v5}, Lcom/foobnix/pdf/info/wrapper/DocumentController$$ExternalSyntheticLambda4;-><init>()V

    invoke-static {v1, v2, v3, v4, v5}, Lcom/foobnix/pdf/info/view/AlertDialogs;->showOkDialog(Landroid/app/Activity;Ljava/lang/String;ILjava/lang/Runnable;Ljava/lang/Runnable;)Landroid/app/AlertDialog;

    move-result-object v1

    iput-object v1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->alertDialog:Landroid/app/AlertDialog;

    :cond_2
    :goto_1
    return v0
.end method

.method public abstract cleanImageMatrix()V
.end method

.method public abstract clearSelectedText()V
.end method

.method public closeActivity()V
    .locals 2

    .line 545
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->handler2:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 546
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->handler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    return-void
.end method

.method public closeDialogs()Z
    .locals 5

    .line 665
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->anchor:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    const-string v2, "closeDialogs"

    if-nez v0, :cond_0

    .line 666
    const-string v0, "anchor false"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return v1

    .line 670
    :cond_0
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    move v0, v1

    .line 671
    :goto_0
    const-string v3, "isVisible"

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    if-eqz v0, :cond_3

    .line 674
    :try_start_0
    iget-object v3, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->activity:Landroid/app/Activity;

    sget v4, Lcom/foobnix/pdf/info/R$id;->closePopup:I

    invoke-virtual {v3, v4}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 675
    iget-object v3, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->activity:Landroid/app/Activity;

    sget v4, Lcom/foobnix/pdf/info/R$id;->closePopup:I

    invoke-virtual {v3, v4}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->performClick()Z

    .line 677
    :cond_2
    iget-object v3, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->anchor:Landroid/widget/FrameLayout;

    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 678
    const-string v3, "performClick"

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v2

    .line 680
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 682
    :goto_1
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->clearSelectedText()V

    :cond_3
    return v0
.end method

.method public abstract deleteAnnotation(JII)V
.end method

.method public abstract doSearch(Ljava/lang/String;Lcom/foobnix/android/utils/ResultResponse;II)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Ljava/lang/Integer;",
            ">;II)V"
        }
    .end annotation
.end method

.method public getActivity()Landroid/app/Activity;
    .locals 1

    .line 841
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->activity:Landroid/app/Activity;

    return-object v0
.end method

.method public getBookFileMeta()Lcom/foobnix/dao2/FileMeta;
    .locals 2

    .line 609
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v0

    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentBook()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/foobnix/ui2/AppDB;->getOrCreate(Ljava/lang/String;)Lcom/foobnix/dao2/FileMeta;

    move-result-object v0

    return-object v0
.end method

.method public getBookFileMetaName()Ljava/lang/String;
    .locals 1

    .line 613
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getBookFileMeta()Lcom/foobnix/dao2/FileMeta;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->getFileMetaBookName(Lcom/foobnix/dao2/FileMeta;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public abstract getBookHeight()I
.end method

.method public abstract getBookWidth()I
.end method

.method public getColor(I)I
    .locals 1

    .line 144
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->activity:Landroid/app/Activity;

    invoke-static {v0, p1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    return p1
.end method

.method public abstract getCurentPage()I
.end method

.method public abstract getCurentPageFirst1()I
.end method

.method public getCurrentBook()Ljava/io/File;
    .locals 1

    .line 861
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->currentBook:Ljava/io/File;

    return-object v0
.end method

.method public getCurrentChapter()Ljava/lang/String;
    .locals 1

    .line 641
    invoke-static {p0}, Lcom/foobnix/pdf/info/OutlineHelper;->getCurrentChapterAsString(Lcom/foobnix/pdf/info/wrapper/DocumentController;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getCurrentChapterFile()Ljava/lang/String;
    .locals 1

    .line 645
    invoke-static {p0}, Lcom/foobnix/pdf/info/OutlineHelper;->getCurrentChapterFile(Lcom/foobnix/pdf/info/wrapper/DocumentController;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getCurrentOutline()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;",
            ">;"
        }
    .end annotation

    .line 635
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->outline:Ljava/util/List;

    return-object v0
.end method

.method public getDrawable(I)Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 140
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->activity:Landroid/app/Activity;

    invoke-static {v0, p1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1
.end method

.method public abstract getFootNote(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end method

.method public getLinkHistory()Ljava/util/LinkedList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/LinkedList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 880
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->linkHistory:Ljava/util/LinkedList;

    return-object v0
.end method

.method public abstract getLinksForPage(I)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lorg/ebookdroid/core/codec/PageLink;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getMediaAttachments()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public getOffsetX()F
    .locals 1

    const/high16 v0, -0x40800000    # -1.0f

    return v0
.end method

.method public getOffsetY()F
    .locals 1

    const/high16 v0, -0x40800000    # -1.0f

    return v0
.end method

.method public abstract getOutline(Lcom/foobnix/android/utils/ResultResponse;Z)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Ljava/util/List<",
            "Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;",
            ">;>;Z)V"
        }
    .end annotation
.end method

.method public abstract getPageCount()I
.end method

.method public abstract getPageHtml()Ljava/lang/String;
.end method

.method public abstract getPageUrl(I)Lcom/foobnix/pdf/info/PageUrl;
.end method

.method public getPercentage()F
    .locals 2

    .line 519
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurentPageFirst1()I

    move-result v0

    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getPageCount()I

    move-result v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/MyMath;->percent(II)F

    move-result v0

    return v0
.end method

.method public getString(I)Ljava/lang/String;
    .locals 1

    .line 712
    :try_start_0
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->activity:Landroid/app/Activity;

    invoke-virtual {v0, p1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 714
    :catch_0
    const-string p1, ""

    return-object p1
.end method

.method public abstract getTextForPage(I)Ljava/lang/String;
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 872
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->title:Ljava/lang/String;

    return-object v0
.end method

.method public getUi()Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;
    .locals 1

    .line 849
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->ui:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    return-object v0
.end method

.method public goToPageByTTS()V
    .locals 3

    .line 526
    :try_start_0
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/tts/TTSEngine;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 528
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentBook()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/ebookdroid/common/settings/SettingsManager;->getBookSettings(Ljava/lang/String;)Lcom/foobnix/model/AppBook;

    move-result-object v0

    .line 530
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentBook()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v2

    iget-object v2, v2, Lcom/foobnix/model/AppSP;->lastBookPath:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 531
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getPageCount()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/foobnix/model/AppBook;->getCurrentPage(I)Lorg/ebookdroid/core/PageIndex;

    move-result-object v0

    iget v0, v0, Lorg/ebookdroid/core/PageIndex;->viewIndex:I

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->onGoToPage(I)V

    .line 532
    const-string v0, "goToPageByTTS"

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppSP;->lastBookPage:I

    add-int/lit8 v1, v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 536
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public abstract hasPDFAnnotations()Z
.end method

.method public initAnchor(Landroid/widget/FrameLayout;)V
    .locals 0

    .line 631
    iput-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->anchor:Landroid/widget/FrameLayout;

    return-void
.end method

.method public isBookMode()Z
    .locals 2

    .line 583
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppSP;->readingMode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public abstract isCropCurrentBook()Z
.end method

.method public isMusicianMode()Z
    .locals 2

    .line 591
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppSP;->readingMode:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isPasswordProtected()Z
    .locals 2

    .line 422
    :try_start_0
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "password"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    const/4 v0, 0x0

    return v0
.end method

.method public isScrollMode()Z
    .locals 2

    .line 587
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppSP;->readingMode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isTextFormat()Z
    .locals 4

    .line 650
    :try_start_0
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentBook()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/pdf/info/ExtUtils;->isTextFomat(Ljava/lang/String;)Z

    move-result v0

    .line 651
    const-string v1, "isTextFormat"

    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentBook()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 654
    new-array v2, v1, [Ljava/lang/Object;

    invoke-static {v0, v2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return v1
.end method

.method public isVisibleDialog()Z
    .locals 1

    .line 660
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->anchor:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public loadOutline(Lcom/foobnix/android/utils/ResultResponse;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Ljava/util/List<",
            "Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;",
            ">;>;)V"
        }
    .end annotation

    .line 617
    new-instance v0, Lcom/foobnix/pdf/info/wrapper/DocumentController$3;

    invoke-direct {v0, p0, p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController$3;-><init>(Lcom/foobnix/pdf/info/wrapper/DocumentController;Lcom/foobnix/android/utils/ResultResponse;)V

    const/4 p1, 0x0

    invoke-virtual {p0, v0, p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getOutline(Lcom/foobnix/android/utils/ResultResponse;Z)V

    return-void
.end method

.method public onAnnotationTap(JII)V
    .locals 0

    .line 825
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->deleteAnnotation(JII)V

    .line 826
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->showEditDialogIfNeed()V

    .line 827
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->saveAnnotationsToFile()V

    return-void
.end method

.method public abstract onAutoScroll()V
.end method

.method public onBottomPress()V
    .locals 3

    .line 774
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->tapZoneBottom:I

    sget v1, Lcom/foobnix/model/AppState;->TAP_DO_NOTHING:I

    if-ne v0, v1, :cond_0

    return-void

    .line 777
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->tapZoneBottom:I

    sget v1, Lcom/foobnix/model/AppState;->TAP_NEXT_PAGE:I

    const/4 v2, 0x0

    if-ne v0, v1, :cond_1

    .line 778
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->ui:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-virtual {v0, v2}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->nextChose(Z)V

    return-void

    .line 780
    :cond_1
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->ui:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-virtual {v0, v2}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->prevChose(Z)V

    return-void
.end method

.method public onClickTop()V
    .locals 0

    return-void
.end method

.method public abstract onCloseActivityAdnShowInterstial()V
.end method

.method public abstract onCloseActivityFinal(Ljava/lang/Runnable;)V
.end method

.method public abstract onCrop()V
.end method

.method public onDoubleTap(II)V
    .locals 1

    .line 815
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->ui:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-virtual {v0, p1, p2}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->doDoubleTap(II)V

    return-void
.end method

.method public abstract onFullScreen()V
.end method

.method public abstract onGoToPage(I)V
.end method

.method public onGoToPage(IFF)V
    .locals 0

    return-void
.end method

.method public onLeftPress()V
    .locals 3

    .line 752
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->tapZoneLeft:I

    sget v1, Lcom/foobnix/model/AppState;->TAP_DO_NOTHING:I

    if-ne v0, v1, :cond_0

    return-void

    .line 755
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->tapZoneLeft:I

    sget v1, Lcom/foobnix/model/AppState;->TAP_PREV_PAGE:I

    const/4 v2, 0x0

    if-ne v0, v1, :cond_1

    .line 756
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->ui:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-virtual {v0, v2}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->prevChose(Z)V

    return-void

    .line 758
    :cond_1
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->ui:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-virtual {v0, v2}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->nextChose(Z)V

    return-void
.end method

.method public onLeftPressAnimate()V
    .locals 2

    .line 796
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->ui:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->prevChose(Z)V

    return-void
.end method

.method public onLinkHistory()V
    .locals 2

    .line 719
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getLinkHistory()Ljava/util/LinkedList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 720
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getLinkHistory()Ljava/util/LinkedList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/LinkedList;->removeLast()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 721
    invoke-virtual {p0, v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->onScrollY(I)V

    .line 722
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "onLinkHistory"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public onLongPress(Landroid/view/MotionEvent;)V
    .locals 1

    .line 835
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->ui:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-virtual {v0, p1}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->onLongPress(Landroid/view/MotionEvent;)V

    return-void
.end method

.method public abstract onNextPage(Z)V
.end method

.method public abstract onNextScreen(Z)V
.end method

.method public abstract onNightMode()V
.end method

.method public abstract onPrevPage(Z)V
.end method

.method public abstract onPrevScreen(Z)V
.end method

.method public onResume()V
    .locals 3

    .line 597
    :try_start_0
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getPageCount()I

    move-result v0

    if-eqz v0, :cond_0

    .line 598
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentBook()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/ebookdroid/common/settings/SettingsManager;->getBookSettings(Ljava/lang/String;)Lcom/foobnix/model/AppBook;

    move-result-object v0

    .line 599
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurentPage()I

    move-result v1

    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getPageCount()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/foobnix/model/AppBook;->getCurrentPage(I)Lorg/ebookdroid/core/PageIndex;

    move-result-object v2

    iget v2, v2, Lorg/ebookdroid/core/PageIndex;->viewIndex:I

    add-int/lit8 v2, v2, 0x1

    if-eq v1, v2, :cond_0

    .line 600
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getPageCount()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/foobnix/model/AppBook;->getCurrentPage(I)Lorg/ebookdroid/core/PageIndex;

    move-result-object v0

    iget v0, v0, Lorg/ebookdroid/core/PageIndex;->viewIndex:I

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->onGoToPage(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 604
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public onRightPress()V
    .locals 3

    .line 785
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->tapZoneRight:I

    sget v1, Lcom/foobnix/model/AppState;->TAP_DO_NOTHING:I

    if-ne v0, v1, :cond_0

    return-void

    .line 788
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->tapZoneRight:I

    sget v1, Lcom/foobnix/model/AppState;->TAP_NEXT_PAGE:I

    const/4 v2, 0x0

    if-ne v0, v1, :cond_1

    .line 789
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->ui:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-virtual {v0, v2}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->nextChose(Z)V

    return-void

    .line 791
    :cond_1
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->ui:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-virtual {v0, v2}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->prevChose(Z)V

    return-void
.end method

.method public onRightPressAnimate()V
    .locals 2

    .line 800
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->ui:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->nextChose(Z)V

    return-void
.end method

.method public abstract onScrollDown()V
.end method

.method public abstract onScrollUp()V
.end method

.method public abstract onScrollY(I)V
.end method

.method public abstract onScrollYPercent(F)V
.end method

.method public onSingleTap()V
    .locals 1

    .line 811
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->ui:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->onSingleTap()V

    return-void
.end method

.method public abstract onSrollLeft()V
.end method

.method public abstract onSrollRight()V
.end method

.method public onTopPress()V
    .locals 3

    .line 763
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->tapZoneTop:I

    sget v1, Lcom/foobnix/model/AppState;->TAP_DO_NOTHING:I

    if-ne v0, v1, :cond_0

    return-void

    .line 766
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->tapZoneTop:I

    sget v1, Lcom/foobnix/model/AppState;->TAP_PREV_PAGE:I

    const/4 v2, 0x0

    if-ne v0, v1, :cond_1

    .line 767
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->ui:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-virtual {v0, v2}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->prevChose(Z)V

    return-void

    .line 769
    :cond_1
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->ui:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-virtual {v0, v2}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->nextChose(Z)V

    return-void
.end method

.method public abstract onZoomDec()V
.end method

.method public abstract onZoomInOut(II)V
.end method

.method public abstract onZoomInc()V
.end method

.method public abstract recyclePage(I)V
.end method

.method public resetReadTimer()V
    .locals 2

    .line 148
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->readTimeStart:J

    const/4 v0, 0x0

    .line 149
    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "resetReadTimer"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method

.method public restartActivity()V
    .locals 1

    .line 729
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->saveAppState()V

    .line 730
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/tts/TTSEngine;->stop()V

    .line 732
    new-instance v0, Lcom/foobnix/pdf/info/wrapper/DocumentController$4;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController$4;-><init>(Lcom/foobnix/pdf/info/wrapper/DocumentController;)V

    invoke-static {v0}, Lcom/foobnix/android/utils/Safe;->run(Ljava/lang/Runnable;)V

    return-void
.end method

.method public declared-synchronized runTimer(ILjava/lang/Runnable;)V
    .locals 0

    monitor-enter p0

    .line 429
    :try_start_0
    iput p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->timeout:I

    .line 430
    iput-object p2, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->timerTask:Ljava/lang/Runnable;

    .line 431
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->stopTimer()V

    .line 432
    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->handler:Landroid/os/Handler;

    if-eqz p1, :cond_0

    .line 433
    iget-object p2, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->timer:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 435
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public abstract saveAnnotationsToFile()V
.end method

.method public saveAppState()V
    .locals 1

    .line 744
    invoke-static {}, Lorg/ebookdroid/common/settings/SettingsManager;->getBookSettings()Lcom/foobnix/model/AppBook;

    move-result-object v0

    .line 745
    invoke-virtual {v0}, Lcom/foobnix/model/AppBook;->updateFromAppState()V

    .line 746
    invoke-static {v0}, Lorg/ebookdroid/common/settings/books/SharedBooks;->save(Lcom/foobnix/model/AppBook;)V

    .line 748
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/foobnix/model/AppProfile;->save(Landroid/content/Context;)V

    return-void
.end method

.method public abstract saveChanges(Ljava/util/List;I)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/graphics/PointF;",
            ">;I)V"
        }
    .end annotation
.end method

.method public saveCurrentPage()V
    .locals 4

    .line 550
    invoke-static {}, Lorg/ebookdroid/common/settings/SettingsManager;->getBookSettings()Lcom/foobnix/model/AppBook;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 552
    invoke-virtual {v0}, Lcom/foobnix/model/AppBook;->updateFromAppState()V

    .line 553
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurentPageFirst1()I

    move-result v1

    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getPageCount()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/foobnix/model/AppBook;->currentPageChanged(II)V

    .line 555
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->handler2:Landroid/os/Handler;

    iget-object v1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->saveCurrentPageRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 556
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->handler2:Landroid/os/Handler;

    iget-object v1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->saveCurrentPageRunnable:Ljava/lang/Runnable;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method public saveCurrentPageAsync()V
    .locals 3

    .line 562
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurentPageFirst1()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getPageCount()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "saveCurrentPage"

    filled-new-array {v2, v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "_PAGE"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 564
    :try_start_0
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getPageCount()I

    move-result v0

    if-gtz v0, :cond_0

    .line 565
    const-string v0, "saveCurrentPage skip"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 568
    :cond_0
    invoke-static {}, Lorg/ebookdroid/common/settings/SettingsManager;->getBookSettings()Lcom/foobnix/model/AppBook;

    move-result-object v0

    .line 569
    invoke-virtual {v0}, Lcom/foobnix/model/AppBook;->updateFromAppState()V

    .line 570
    invoke-static {v0}, Lorg/ebookdroid/common/settings/books/SharedBooks;->save(Lcom/foobnix/model/AppBook;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 577
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public saveSettings()V
    .locals 0

    return-void
.end method

.method public setCurrentBook(Ljava/io/File;)V
    .locals 2

    .line 865
    iput-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->currentBook:Ljava/io/File;

    .line 866
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/foobnix/model/AppSP;->lastBookPath:Ljava/lang/String;

    .line 867
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/sys/TempHolder;->loadingCancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 868
    const-string v0, "setCurrentBook"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 876
    iput-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->title:Ljava/lang/String;

    return-void
.end method

.method public setUi(Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;)V
    .locals 0

    .line 853
    iput-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->ui:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    return-void
.end method

.method public showAnnotation(Lorg/ebookdroid/core/codec/Annotation;)V
    .locals 1

    .line 804
    iget-object v0, p1, Lorg/ebookdroid/core/codec/Annotation;->text:Ljava/lang/String;

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 805
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->activity:Landroid/app/Activity;

    iget-object p1, p1, Lorg/ebookdroid/core/codec/Annotation;->text:Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/foobnix/pdf/info/view/Dialogs;->showTextDialog(Landroid/content/Context;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public showContent(Landroid/widget/ListView;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public showEditDialogIfNeed()V
    .locals 1

    .line 831
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->ui:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->showEditDialogIfNeed()V

    return-void
.end method

.method public stopTimer()V
    .locals 2

    .line 438
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->handler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    .line 439
    iget-object v1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->timer:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public toPageDialog()V
    .locals 0

    return-void
.end method

.method public toast(Ljava/lang/String;)V
    .locals 2

    .line 845
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->activity:Landroid/app/Activity;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public abstract underlineText(IFLcom/foobnix/pdf/info/model/AnnotationType;)V
.end method

.method public abstract updateRendering()V
.end method
