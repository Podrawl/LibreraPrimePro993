.class public Lcom/foobnix/pdf/info/AppsConfig;
.super Ljava/lang/Object;
.source "AppsConfig.java"


# static fields
.field public static final ADS_ON_PAGE:Z = false

.field public static final CURRENT_BITMAP:Lcom/bumptech/glide/load/DecodeFormat;

.field public static final CURRENT_BITMAP_ARGB:Landroid/graphics/Bitmap$Config;

.field public static final FLAVOR:Ljava/lang/String; = "pro"

.field public static IS_EMULATOR:Z = false

.field public static final IS_ENABLE_1_PAGE_SEARCH:Z = true

.field public static final IS_FDROID:Z

.field public static IS_LOG:Z = false

.field public static IS_TEST_DEVICE:Z = false

.field public static final IS_WRITE_LOGS:Z

.field public static final LIBRERA_READER:Ljava/lang/String; = "com.foobnix.pdf.reader"

.field public static MUPDF_1_11:Ljava/lang/String; = null

.field public static MUPDF_FZ_VERSION:Ljava/lang/String; = null

.field public static final PRO_LIBRERA_READER:Ljava/lang/String; = "com.foobnix.pro.pdf.reader"

.field public static final SEARCH_FRAGMENT_WORKER_NAME:Ljava/lang/String; = "search"

.field public static final WORKER_POLICY:Landroidx/work/ExistingWorkPolicy;

.field static cpuCores:I

.field public static final executorService:Ljava/util/concurrent/ExecutorService;

.field public static final executorServiceSingle:Ljava/util/concurrent/ExecutorService;

.field public static isCloudsEnable:Z

.field public static isDOCXSupported:Z

.field public static final testDevices:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 30
    sget-object v0, Lcom/bumptech/glide/load/DecodeFormat;->PREFER_ARGB_8888:Lcom/bumptech/glide/load/DecodeFormat;

    sput-object v0, Lcom/foobnix/pdf/info/AppsConfig;->CURRENT_BITMAP:Lcom/bumptech/glide/load/DecodeFormat;

    .line 31
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    sput-object v0, Lcom/foobnix/pdf/info/AppsConfig;->CURRENT_BITMAP_ARGB:Landroid/graphics/Bitmap$Config;

    .line 36
    const-string v0, "fdroid"

    .line 37
    const-string v1, "pro"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v0, :cond_1

    const-string v0, "huawei"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v3

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v2

    :goto_1
    sput-boolean v0, Lcom/foobnix/pdf/info/AppsConfig;->IS_FDROID:Z

    const/4 v1, 0x6

    .line 38
    new-array v1, v1, [Ljava/lang/String;

    const-string v4, "77EA5ED1B6B3C6C8511E2696FB1B7D08"

    aput-object v4, v1, v3

    const-string v4, "394FC2536F98E69D313F47CA4B26AB2D"

    aput-object v4, v1, v2

    const-string v4, "15B8E113746E8241A97A23D7F6FEAA2B"

    const/4 v5, 0x2

    aput-object v4, v1, v5

    const/4 v4, 0x3

    const-string v6, "DBD4EE494036921735BA1981B883D379"

    aput-object v6, v1, v4

    const/4 v4, 0x4

    const-string v6, "51C86C5778E8E588602F7DD6215975E8"

    aput-object v6, v1, v4

    const/4 v4, 0x5

    const-string v6, "00AC2A127826E69269908EF10F066517"

    aput-object v6, v1, v4

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    sput-object v1, Lcom/foobnix/pdf/info/AppsConfig;->testDevices:Ljava/util/List;

    .line 46
    sput-boolean v0, Lcom/foobnix/pdf/info/AppsConfig;->IS_WRITE_LOGS:Z

    .line 51
    sget-object v0, Landroidx/work/ExistingWorkPolicy;->REPLACE:Landroidx/work/ExistingWorkPolicy;

    sput-object v0, Lcom/foobnix/pdf/info/AppsConfig;->WORKER_POLICY:Landroidx/work/ExistingWorkPolicy;

    .line 53
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v0

    div-int/2addr v0, v5

    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    sput v0, Lcom/foobnix/pdf/info/AppsConfig;->cpuCores:I

    .line 61
    invoke-static {v5}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/foobnix/pdf/info/AppsConfig;->executorService:Ljava/util/concurrent/ExecutorService;

    .line 62
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/foobnix/pdf/info/AppsConfig;->executorServiceSingle:Ljava/util/concurrent/ExecutorService;

    .line 65
    sget-object v0, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    .line 66
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "emu"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v4, "sdk"

    if-nez v0, :cond_3

    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_2

    :cond_2
    move v0, v3

    goto :goto_3

    :cond_3
    :goto_2
    move v0, v2

    :goto_3
    sput-boolean v0, Lcom/foobnix/pdf/info/AppsConfig;->IS_LOG:Z

    .line 68
    sget-object v0, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    .line 69
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5

    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_4

    :cond_4
    move v0, v3

    goto :goto_5

    :cond_5
    :goto_4
    move v0, v2

    :goto_5
    sput-boolean v0, Lcom/foobnix/pdf/info/AppsConfig;->IS_EMULATOR:Z

    .line 70
    sput-boolean v3, Lcom/foobnix/pdf/info/AppsConfig;->IS_TEST_DEVICE:Z

    .line 71
    const-string v0, ""

    sput-object v0, Lcom/foobnix/pdf/info/AppsConfig;->MUPDF_FZ_VERSION:Ljava/lang/String;

    .line 72
    const-string v0, "1.11"

    sput-object v0, Lcom/foobnix/pdf/info/AppsConfig;->MUPDF_1_11:Ljava/lang/String;

    .line 73
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_6

    goto :goto_6

    :cond_6
    move v2, v3

    :goto_6
    sput-boolean v2, Lcom/foobnix/pdf/info/AppsConfig;->isDOCXSupported:Z

    .line 74
    sput-boolean v3, Lcom/foobnix/pdf/info/AppsConfig;->isCloudsEnable:Z

    .line 79
    const-string v0, "MuPDF"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 80
    invoke-static {}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->getFzVersion()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/foobnix/pdf/info/AppsConfig;->MUPDF_FZ_VERSION:Ljava/lang/String;

    .line 81
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "MUPDF_VERSION "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/foobnix/pdf/info/AppsConfig;->MUPDF_FZ_VERSION:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Librera"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static init(Landroid/content/Context;)V
    .locals 2

    .line 89
    invoke-static {p0}, Lcom/foobnix/pdf/info/ADS;->getByTestID(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 90
    sget-object v0, Lcom/foobnix/pdf/info/AppsConfig;->testDevices:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Lcom/foobnix/pdf/info/AppsConfig;->IS_TEST_DEVICE:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 92
    sput-boolean v0, Lcom/foobnix/pdf/info/AppsConfig;->IS_LOG:Z

    .line 94
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DEVICE_ID "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "DEVICE_ID"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 95
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "IS_TEST_DEVICE  "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-boolean v0, Lcom/foobnix/pdf/info/AppsConfig;->IS_TEST_DEVICE:Z

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "IS_TEST_DEVICE"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 96
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "IS_LOG "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-boolean v0, Lcom/foobnix/pdf/info/AppsConfig;->IS_LOG:Z

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "IS_LOG"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static isGooglePlayServicesAvailable(Landroid/content/Context;)Z
    .locals 1

    .line 131
    invoke-static {}, Lcom/google/android/gms/common/GoogleApiAvailability;->getInstance()Lcom/google/android/gms/common/GoogleApiAvailability;

    move-result-object v0

    .line 132
    invoke-virtual {v0, p0}, Lcom/google/android/gms/common/GoogleApiAvailability;->isGooglePlayServicesAvailable(Landroid/content/Context;)I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isPDF_DRAW_ENABLE()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public static isPackageExisted(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 1

    .line 138
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/16 v0, 0x80

    .line 139
    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p0, 0x1

    return p0

    :catch_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isShowAdsInApp(Landroid/content/Context;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 101
    const-string p0, "no-ads error context null"

    new-array v1, v0, [Ljava/lang/Object;

    invoke-static {p0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return v0

    .line 105
    :cond_0
    invoke-static {p0}, Lcom/foobnix/pdf/info/AppsConfig;->isGooglePlayServicesAvailable(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 107
    const-string p0, "no-ads isGooglePlayServicesAvailable not available"

    new-array v1, v0, [Ljava/lang/Object;

    invoke-static {p0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return v0

    .line 110
    :cond_1
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->isEInk()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 111
    const-string p0, "no-ads old device or eink"

    new-array v1, v0, [Ljava/lang/Object;

    invoke-static {p0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return v0

    .line 115
    :cond_2
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isEnableAccessibility:Z

    if-eqz v1, :cond_3

    return v0

    .line 118
    :cond_3
    invoke-static {p0}, Lcom/foobnix/android/utils/Apps;->isAccessibilityEnable(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_4

    return v0

    .line 122
    :cond_4
    const-string v1, "com.foobnix.pro.pdf.reader"

    invoke-static {p0, v1}, Lcom/foobnix/pdf/info/AppsConfig;->isPackageExisted(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    .line 123
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "isPackageExisted"

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    if-eqz p0, :cond_5

    return v0

    :cond_5
    const/4 p0, 0x1

    return p0
.end method
