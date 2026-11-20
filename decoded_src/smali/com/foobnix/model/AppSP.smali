.class public Lcom/foobnix/model/AppSP;
.super Ljava/lang/Object;
.source "AppSP.java"


# static fields
.field private static instance:Lcom/foobnix/model/AppSP;


# instance fields
.field public currentProfile:Ljava/lang/String;

.field public hypenLang:Ljava/lang/String;

.field public interstitialAdShowTime:J

.field public interstitialLoadAdTime:J

.field public isCrop:Z

.field public isCropSymetry:Z

.field public isCut:Z

.field public isDouble:Z

.field public isDoubleCoverAlone:Z

.field public isEnableSync:Z

.field public isFirstTimeHorizontal:Z

.field public isFirstTimeVertical:Z

.field public isLocked:Z

.field public isRTL:Z

.field public isSmartReflow:Z

.field public lastBookHeight:I

.field public lastBookLang:Ljava/lang/String;

.field public lastBookPage:I

.field public lastBookPageCount:I

.field public volatile lastBookParagraph:I

.field public lastBookPath:Ljava/lang/String;

.field public lastBookTitle:Ljava/lang/String;

.field public lastBookWidth:I

.field public lastFontSize:I

.field public readingMode:I

.field public rewardShowTime:J

.field public rewardedAdLoadedTime:J

.field public rootPath1:Ljava/lang/String;

.field transient sp:Landroid/content/SharedPreferences;

.field public syncRootID:Ljava/lang/String;

.field public syncTime:J

.field public syncTimeStatus:I

.field public tempBookPage:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 17
    new-instance v0, Lcom/foobnix/model/AppSP;

    invoke-direct {v0}, Lcom/foobnix/model/AppSP;-><init>()V

    sput-object v0, Lcom/foobnix/model/AppSP;->instance:Lcom/foobnix/model/AppSP;

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 20
    iput v0, p0, Lcom/foobnix/model/AppSP;->lastBookPage:I

    .line 21
    iput v0, p0, Lcom/foobnix/model/AppSP;->lastBookPageCount:I

    .line 22
    iput v0, p0, Lcom/foobnix/model/AppSP;->tempBookPage:I

    .line 23
    iput v0, p0, Lcom/foobnix/model/AppSP;->lastBookParagraph:I

    .line 25
    iput v0, p0, Lcom/foobnix/model/AppSP;->lastBookWidth:I

    .line 26
    iput v0, p0, Lcom/foobnix/model/AppSP;->lastBookHeight:I

    .line 27
    iput v0, p0, Lcom/foobnix/model/AppSP;->lastFontSize:I

    .line 28
    const-string v1, ""

    iput-object v1, p0, Lcom/foobnix/model/AppSP;->lastBookLang:Ljava/lang/String;

    .line 29
    iput-boolean v0, p0, Lcom/foobnix/model/AppSP;->isLocked:Z

    const/4 v2, 0x1

    .line 30
    iput-boolean v2, p0, Lcom/foobnix/model/AppSP;->isFirstTimeVertical:Z

    .line 31
    iput-boolean v2, p0, Lcom/foobnix/model/AppSP;->isFirstTimeHorizontal:Z

    const/4 v2, 0x2

    .line 33
    iput v2, p0, Lcom/foobnix/model/AppSP;->readingMode:I

    const/4 v2, 0x0

    .line 36
    iput-object v2, p0, Lcom/foobnix/model/AppSP;->hypenLang:Ljava/lang/String;

    .line 37
    iput-boolean v0, p0, Lcom/foobnix/model/AppSP;->isCut:Z

    .line 38
    iput-boolean v0, p0, Lcom/foobnix/model/AppSP;->isDouble:Z

    .line 39
    invoke-static {}, Lcom/foobnix/pdf/info/Urls;->isRtl()Z

    move-result v2

    iput-boolean v2, p0, Lcom/foobnix/model/AppSP;->isRTL:Z

    .line 40
    iput-boolean v0, p0, Lcom/foobnix/model/AppSP;->isDoubleCoverAlone:Z

    .line 41
    iput-boolean v0, p0, Lcom/foobnix/model/AppSP;->isCrop:Z

    .line 42
    iput-boolean v0, p0, Lcom/foobnix/model/AppSP;->isCropSymetry:Z

    .line 43
    iput-boolean v0, p0, Lcom/foobnix/model/AppSP;->isSmartReflow:Z

    .line 47
    iput-object v1, p0, Lcom/foobnix/model/AppSP;->currentProfile:Ljava/lang/String;

    .line 48
    invoke-virtual {p0}, Lcom/foobnix/model/AppSP;->getRootDir()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/model/AppSP;->rootPath1:Ljava/lang/String;

    const-wide/16 v0, 0x0

    .line 52
    iput-wide v0, p0, Lcom/foobnix/model/AppSP;->interstitialLoadAdTime:J

    .line 53
    iput-wide v0, p0, Lcom/foobnix/model/AppSP;->interstitialAdShowTime:J

    .line 55
    iput-wide v0, p0, Lcom/foobnix/model/AppSP;->rewardedAdLoadedTime:J

    .line 56
    iput-wide v0, p0, Lcom/foobnix/model/AppSP;->rewardShowTime:J

    return-void
.end method

.method public static get()Lcom/foobnix/model/AppSP;
    .locals 1

    .line 60
    sget-object v0, Lcom/foobnix/model/AppSP;->instance:Lcom/foobnix/model/AppSP;

    return-object v0
.end method


# virtual methods
.method public getRootDir()Ljava/lang/String;
    .locals 3

    .line 73
    new-instance v0, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    const-string v2, "Librera"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getRootPath(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    .line 80
    iget-object v0, p0, Lcom/foobnix/model/AppSP;->rootPath1:Ljava/lang/String;

    iget-object v1, p0, Lcom/foobnix/model/AppSP;->currentProfile:Ljava/lang/String;

    const-string v2, "getRootPath-1"

    filled-new-array {v2, v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "rootPath2"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 81
    sget-object v0, Lcom/foobnix/model/AppSP;->instance:Lcom/foobnix/model/AppSP;

    iget-object v0, v0, Lcom/foobnix/model/AppSP;->currentProfile:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 82
    invoke-static {p1}, Lcom/foobnix/pdf/info/Android6;->canWrite(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 83
    sget-object v0, Lcom/foobnix/model/AppSP;->instance:Lcom/foobnix/model/AppSP;

    invoke-virtual {p0, p1}, Lcom/foobnix/model/AppSP;->getTempDir(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/foobnix/model/AppSP;->rootPath1:Ljava/lang/String;

    .line 84
    sget-object p1, Lcom/foobnix/model/AppSP;->instance:Lcom/foobnix/model/AppSP;

    const-string v0, "Demo"

    iput-object v0, p1, Lcom/foobnix/model/AppSP;->currentProfile:Ljava/lang/String;

    goto :goto_1

    .line 86
    :cond_0
    sget-object p1, Lcom/foobnix/model/AppSP;->instance:Lcom/foobnix/model/AppSP;

    invoke-virtual {p0}, Lcom/foobnix/model/AppSP;->getRootDir()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/foobnix/model/AppSP;->rootPath1:Ljava/lang/String;

    .line 87
    sget-object p1, Lcom/foobnix/model/AppSP;->instance:Lcom/foobnix/model/AppSP;

    sget-boolean v0, Lcom/foobnix/pdf/info/AppsConfig;->IS_LOG:Z

    if-eqz v0, :cond_1

    const-string v0, "BETA"

    goto :goto_0

    :cond_1
    const-string v0, "Librera"

    :goto_0
    iput-object v0, p1, Lcom/foobnix/model/AppSP;->currentProfile:Ljava/lang/String;

    .line 91
    :cond_2
    :goto_1
    iget-object p1, p0, Lcom/foobnix/model/AppSP;->rootPath1:Ljava/lang/String;

    iget-object v0, p0, Lcom/foobnix/model/AppSP;->currentProfile:Ljava/lang/String;

    const-string v2, "getRootPath-2"

    filled-new-array {v2, p1, v0}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 92
    sget-object p1, Lcom/foobnix/model/AppSP;->instance:Lcom/foobnix/model/AppSP;

    iget-object p1, p1, Lcom/foobnix/model/AppSP;->rootPath1:Ljava/lang/String;

    return-object p1
.end method

.method public getTempDir(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 70
    new-instance v0, Ljava/io/File;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    const-string v1, "Demo"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getTempDownloadBooks(Landroid/content/Context;)Ljava/io/File;
    .locals 2

    .line 76
    new-instance v0, Ljava/io/File;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    const-string v1, "TempDownloads"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public init(Landroid/content/Context;)V
    .locals 2

    .line 64
    const-string v0, "AppTemp"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/model/AppSP;->sp:Landroid/content/SharedPreferences;

    .line 65
    invoke-virtual {p0, p1}, Lcom/foobnix/model/AppSP;->load(Landroid/content/Context;)V

    .line 66
    invoke-virtual {p0, p1}, Lcom/foobnix/model/AppSP;->getRootPath(Landroid/content/Context;)Ljava/lang/String;

    return-void
.end method

.method public load(Landroid/content/Context;)V
    .locals 1

    .line 96
    sget-object p1, Lcom/foobnix/model/AppSP;->instance:Lcom/foobnix/model/AppSP;

    iget-object v0, p0, Lcom/foobnix/model/AppSP;->sp:Landroid/content/SharedPreferences;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/Objects;->loadFromSp(Ljava/lang/Object;Landroid/content/SharedPreferences;)V

    return-void
.end method

.method public save()V
    .locals 4

    .line 100
    sget-object v0, Lcom/foobnix/model/AppSP;->instance:Lcom/foobnix/model/AppSP;

    iget-object v1, p0, Lcom/foobnix/model/AppSP;->sp:Landroid/content/SharedPreferences;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/Objects;->saveToSP(Ljava/lang/Object;Landroid/content/SharedPreferences;)V

    .line 101
    iget-object v0, p0, Lcom/foobnix/model/AppSP;->rootPath1:Ljava/lang/String;

    iget-object v1, p0, Lcom/foobnix/model/AppSP;->currentProfile:Ljava/lang/String;

    const-string v2, "save-1"

    filled-new-array {v2, v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "rootPath2"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 102
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppSP;->rootPath1:Ljava/lang/String;

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v2

    iget-object v2, v2, Lcom/foobnix/model/AppSP;->currentProfile:Ljava/lang/String;

    const-string v3, "save-2"

    filled-new-array {v3, v0, v2}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method
