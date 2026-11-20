.class public Lcom/foobnix/LibreraApp;
.super Landroidx/multidex/MultiDexApplication;
.source "LibreraApp.java"


# static fields
.field public static context:Landroid/content/Context;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Landroidx/multidex/MultiDexApplication;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate()V
    .locals 5

    .line 57
    invoke-super {p0}, Landroidx/multidex/MultiDexApplication;->onCreate()V

    .line 61
    invoke-virtual {p0}, Lcom/foobnix/LibreraApp;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/foobnix/LibreraApp;->context:Landroid/content/Context;

    .line 62
    invoke-static {}, Landroidx/work/WorkManager;->isInitialized()Z

    move-result v0

    if-nez v0, :cond_0

    .line 63
    new-instance v0, Landroidx/work/Configuration$Builder;

    invoke-direct {v0}, Landroidx/work/Configuration$Builder;-><init>()V

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroidx/work/Configuration$Builder;->setMinimumLoggingLevel(I)Landroidx/work/Configuration$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/work/Configuration$Builder;->build()Landroidx/work/Configuration;

    move-result-object v0

    invoke-static {p0, v0}, Landroidx/work/WorkManager;->initialize(Landroid/content/Context;Landroidx/work/Configuration;)V

    .line 73
    :cond_0
    invoke-static {p0}, Lcom/foobnix/pdf/info/AppsConfig;->init(Landroid/content/Context;)V

    .line 74
    invoke-static {p0}, Lcom/foobnix/android/utils/Dips;->init(Landroid/content/Context;)V

    .line 75
    invoke-static {}, Lcom/foobnix/pdf/info/Prefs;->get()Lcom/foobnix/pdf/info/Prefs;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/foobnix/pdf/info/Prefs;->init(Landroid/content/Context;)V

    .line 78
    :try_start_0
    invoke-static {p0}, Lcom/foobnix/pdf/info/AppsConfig;->isShowAdsInApp(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 79
    const-string v0, "ADS1"

    const-string v1, "MobileAds.initialize"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 80
    new-instance v0, Lcom/foobnix/LibreraApp$1;

    invoke-direct {v0, p0}, Lcom/foobnix/LibreraApp$1;-><init>(Lcom/foobnix/LibreraApp;)V

    invoke-static {p0, v0}, Lcom/google/android/gms/ads/MobileAds;->initialize(Ljava/lang/Object;Lcom/google/android/gms/ads/initialization/OnInitializationCompleteListener;)V

    .line 89
    const-string v0, "AppsConfig.IS_TEST_DEVICE"

    sget-boolean v1, Lcom/foobnix/pdf/info/AppsConfig;->IS_TEST_DEVICE:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 90
    sget-boolean v0, Lcom/foobnix/pdf/info/AppsConfig;->IS_TEST_DEVICE:Z

    if-eqz v0, :cond_1

    .line 92
    new-instance v0, Lcom/google/android/gms/ads/RequestConfiguration$Builder;

    invoke-direct {v0}, Lcom/google/android/gms/ads/RequestConfiguration$Builder;-><init>()V

    sget-object v1, Lcom/foobnix/pdf/info/AppsConfig;->testDevices:Ljava/util/List;

    .line 93
    invoke-virtual {v0, v1}, Lcom/google/android/gms/ads/RequestConfiguration$Builder;->setTestDeviceIds(Ljava/util/List;)Lcom/google/android/gms/ads/RequestConfiguration$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/gms/ads/RequestConfiguration$Builder;->build()Lcom/google/android/gms/ads/RequestConfiguration;

    move-result-object v0

    .line 94
    invoke-static {v0}, Lcom/google/android/gms/ads/MobileAds;->setRequestConfiguration(Lcom/google/android/gms/ads/RequestConfiguration;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 101
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 104
    :cond_1
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Build.TestDeviceID :"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/foobnix/pdf/info/ADS;->getByTestID(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Build"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Build.MODEL :"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 106
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Build.DEVICE:"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 108
    invoke-static {p0}, Lcom/foobnix/tts/TTSNotification;->initChannels(Landroid/content/Context;)V

    .line 110
    invoke-static {p0}, Lcom/foobnix/ext/CacheZipUtils;->init(Landroid/content/Context;)V

    .line 112
    invoke-static {p0}, Lcom/foobnix/pdf/info/IMG;->init(Landroid/content/Context;)V

    .line 113
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/sys/TempHolder;->loadingCancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 115
    const-string v0, "Build.MANUFACTURER"

    sget-object v3, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    filled-new-array {v0, v3}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 116
    const-string v0, "Build.PRODUCT"

    sget-object v3, Landroid/os/Build;->PRODUCT:Ljava/lang/String;

    filled-new-array {v0, v3}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 117
    const-string v0, "Build.DEVICE"

    sget-object v3, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    filled-new-array {v0, v3}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 118
    const-string v0, "Build.BRAND"

    sget-object v3, Landroid/os/Build;->BRAND:Ljava/lang/String;

    filled-new-array {v0, v3}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 119
    const-string v0, "Build.MODEL"

    sget-object v3, Landroid/os/Build;->MODEL:Ljava/lang/String;

    filled-new-array {v0, v3}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 120
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v3, "Build.VERSION.SDK_INT"

    filled-new-array {v3, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 122
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenWidthDP()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenWidth()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "Build.screenWidth"

    filled-new-array {v4, v0, v3}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 124
    const-string v0, "Context.getFilesDir()"

    invoke-virtual {p0}, Lcom/foobnix/LibreraApp;->getFilesDir()Ljava/io/File;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Build.Context"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 125
    const-string v0, "Context.getCacheDir()"

    invoke-virtual {p0}, Lcom/foobnix/LibreraApp;->getCacheDir()Ljava/io/File;

    move-result-object v3

    filled-new-array {v0, v3}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 126
    const-string v0, "Context.getExternalCacheDir"

    invoke-virtual {p0}, Lcom/foobnix/LibreraApp;->getExternalCacheDir()Ljava/io/File;

    move-result-object v3

    filled-new-array {v0, v3}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    const/4 v0, 0x0

    .line 127
    invoke-virtual {p0, v0}, Lcom/foobnix/LibreraApp;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    const-string v3, "Context.getExternalFilesDir(null)"

    filled-new-array {v3, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 128
    const-string v0, "Environment.getExternalStorageDirectory()"

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v3

    filled-new-array {v0, v3}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 129
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenHeight()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Build.Height"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 131
    const-string v0, "pro"

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 135
    sget-boolean v0, Lcom/foobnix/pdf/info/AppsConfig;->IS_WRITE_LOGS:Z

    if-eqz v0, :cond_2

    .line 136
    sput-boolean v2, Lcom/foobnix/android/utils/LOG;->writeCrashTofile:Z

    .line 137
    new-instance v0, Lcom/foobnix/LibreraApp$2;

    invoke-direct {v0, p0}, Lcom/foobnix/LibreraApp$2;-><init>(Lcom/foobnix/LibreraApp;)V

    invoke-static {v0}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    .line 152
    :cond_2
    sget-object v0, Lcom/foobnix/LibreraApp;->context:Landroid/content/Context;

    invoke-static {v0}, Landroidx/work/WorkManager;->getInstance(Landroid/content/Context;)Landroidx/work/WorkManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/work/WorkManager;->pruneWork()Landroidx/work/Operation;

    .line 153
    sget-object v0, Lcom/foobnix/LibreraApp;->context:Landroid/content/Context;

    invoke-static {v0}, Landroidx/work/WorkManager;->getInstance(Landroid/content/Context;)Landroidx/work/WorkManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/work/WorkManager;->cancelAllWork()Landroidx/work/Operation;

    return-void

    .line 132
    :cond_3
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Application not configured correctly!"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public onLowMemory()V
    .locals 2

    .line 164
    invoke-super {p0}, Landroidx/multidex/MultiDexApplication;->onLowMemory()V

    const/4 v0, 0x0

    .line 165
    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "AppState save onLowMemory"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 166
    invoke-static {}, Lcom/foobnix/pdf/info/IMG;->clearMemoryCache()V

    .line 167
    invoke-static {}, Lcom/foobnix/pdf/info/TintUtil;->clean()V

    .line 168
    sget-object v0, Lcom/foobnix/hypen/HypenUtils;->cache:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 169
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/sys/TempHolder;->loadingCancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method public onTerminate()V
    .locals 2

    .line 182
    invoke-super {p0}, Landroidx/multidex/MultiDexApplication;->onTerminate()V

    .line 183
    invoke-static {}, Lcom/foobnix/pdf/info/IMG;->clearMemoryCache()V

    .line 184
    const-string v0, "onTerminate APP"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "onTerminate"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 185
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/sys/TempHolder;->loadingCancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 186
    sget-object v0, Lcom/foobnix/pdf/info/AppsConfig;->executorService:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    return-void
.end method

.method public onTrimMemory(I)V
    .locals 1

    .line 174
    invoke-super {p0, p1}, Landroidx/multidex/MultiDexApplication;->onTrimMemory(I)V

    .line 175
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "onTrimMemory"

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 176
    invoke-static {}, Lcom/foobnix/pdf/info/IMG;->clearMemoryCache()V

    .line 177
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object p1

    iget-object p1, p1, Lcom/foobnix/sys/TempHolder;->loadingCancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method
