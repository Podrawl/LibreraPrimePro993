.class public Lcom/foobnix/pdf/info/Clouds;
.super Ljava/lang/Object;
.source "Clouds.java"


# static fields
.field public static final LIBRERA_SYNC_ONLINE_FOLDER:Ljava/lang/String; = "/Librera.Cloud"

.field public static final PREFIX_CLOUD:Ljava/lang/String; = "cloud-"

.field public static final PREFIX_CLOUD_DROPBOX:Ljava/lang/String; = "cloud-dropbox:"

.field public static final PREFIX_CLOUD_GDRIVE:Ljava/lang/String; = "cloud-gdrive:"

.field public static final PREFIX_CLOUD_ONEDRIVE:Ljava/lang/String; = "cloud-onedrive:"

.field private static final TOKEN_EMPTY:Ljava/lang/String; = "[{}]"

.field private static final instance:Lcom/foobnix/pdf/info/Clouds;


# instance fields
.field private context:Landroid/content/Context;

.field public volatile transient dropbox:Lcom/cloudrail/si/interfaces/CloudStorage;

.field public volatile dropboxInfo:Ljava/lang/String;

.field public volatile dropboxSpace:Ljava/lang/String;

.field public volatile dropboxToken:Ljava/lang/String;

.field public volatile transient googleDrive:Lcom/cloudrail/si/interfaces/CloudStorage;

.field public volatile googleDriveInfo:Ljava/lang/String;

.field public volatile googleDriveToken:Ljava/lang/String;

.field public volatile googleSpace:Ljava/lang/String;

.field public volatile transient oneDrive:Lcom/cloudrail/si/interfaces/CloudStorage;

.field public volatile oneDriveInfo:Ljava/lang/String;

.field public volatile oneDriveSpace:Ljava/lang/String;

.field public volatile oneDriveToken:Ljava/lang/String;

.field transient sp:Landroid/content/SharedPreferences;


# direct methods
.method static bridge synthetic -$$Nest$mcreateLibreraCloudFolder(Lcom/foobnix/pdf/info/Clouds;Lcom/cloudrail/si/interfaces/CloudStorage;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/foobnix/pdf/info/Clouds;->createLibreraCloudFolder(Lcom/cloudrail/si/interfaces/CloudStorage;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 50
    new-instance v0, Lcom/foobnix/pdf/info/Clouds;

    invoke-direct {v0}, Lcom/foobnix/pdf/info/Clouds;-><init>()V

    sput-object v0, Lcom/foobnix/pdf/info/Clouds;->instance:Lcom/foobnix/pdf/info/Clouds;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private createLibreraCloudFolder(Lcom/cloudrail/si/interfaces/CloudStorage;)V
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 474
    const-string p1, "CloudStorage NULL"

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 479
    :cond_0
    const-string v1, "/Librera.Cloud"

    invoke-virtual {p1, v1}, Lcom/cloudrail/si/interfaces/CloudStorage;->exists(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 480
    invoke-virtual {p1, v1}, Lcom/cloudrail/si/interfaces/CloudStorage;->createFolder(Ljava/lang/String;)V

    .line 481
    const-string p1, "Create folder/Librera.Cloud"

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    :cond_1
    return-void
.end method

.method public static get()Lcom/foobnix/pdf/info/Clouds;
    .locals 1

    .line 717
    sget-object v0, Lcom/foobnix/pdf/info/Clouds;->instance:Lcom/foobnix/pdf/info/Clouds;

    return-object v0
.end method

.method public static getCacheFile(Ljava/lang/String;)Ljava/io/File;
    .locals 2

    .line 111
    const-string v0, "cloud-"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 115
    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/pdf/info/model/BookCSS;->cachePath:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 116
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1

    .line 117
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 120
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/foobnix/pdf/info/ExtUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 122
    const-string v1, ".Cloud/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 123
    new-instance p0, Ljava/io/File;

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/pdf/info/model/BookCSS;->cachePath:Ljava/lang/String;

    invoke-direct {p0, v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 124
    const-string v0, "cacheFile-1"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-object p0

    .line 128
    :cond_2
    invoke-static {p0}, Lcom/foobnix/pdf/info/ExtUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 131
    const-string v1, "cloud-dropbox:"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 132
    new-instance p0, Ljava/io/File;

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/pdf/info/model/BookCSS;->syncDropboxPath:Ljava/lang/String;

    invoke-direct {p0, v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 133
    :cond_3
    const-string v1, "cloud-gdrive:"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 134
    new-instance p0, Ljava/io/File;

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/pdf/info/model/BookCSS;->syncGdrivePath:Ljava/lang/String;

    invoke-direct {p0, v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 135
    :cond_4
    const-string v1, "cloud-onedrive:"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_5

    .line 136
    new-instance p0, Ljava/io/File;

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/pdf/info/model/BookCSS;->syncOneDrivePath:Ljava/lang/String;

    invoke-direct {p0, v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 138
    :cond_5
    new-instance p0, Ljava/io/File;

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/pdf/info/model/BookCSS;->cachePath:Ljava/lang/String;

    invoke-direct {p0, v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 140
    :goto_0
    const-string v0, "cacheFile-2"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-object p0
.end method

.method public static getPath(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 153
    const-string v0, "cloud-dropbox:"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "cloud-gdrive:"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "cloud-onedrive:"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getPrefix(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 211
    const-string v0, "cloud-dropbox:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    .line 214
    :cond_0
    const-string v0, "cloud-gdrive:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-object v0

    .line 217
    :cond_1
    const-string v0, "cloud-onedrive:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    return-object v0

    .line 220
    :cond_2
    const-string p0, ""

    return-object p0
.end method

.method public static getPrefixName(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 224
    const-string v0, "cloud-dropbox:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 225
    const-string p0, "Dropbox"

    return-object p0

    .line 227
    :cond_0
    const-string v0, "cloud-gdrive:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 228
    const-string p0, "GDrive"

    return-object p0

    .line 230
    :cond_1
    const-string v0, "cloud-onedrive:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    .line 231
    const-string p0, "OneDrive"

    return-object p0

    .line 233
    :cond_2
    const-string p0, "File"

    return-object p0
.end method

.method public static isCacheFileExist(Ljava/lang/String;)Z
    .locals 0

    .line 147
    invoke-static {p0}, Lcom/foobnix/pdf/info/Clouds;->getCacheFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 148
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isCloud(Ljava/lang/String;)Z
    .locals 1

    .line 97
    const-string v0, "cloud-"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static isCloudDir(Ljava/lang/String;)Z
    .locals 1

    .line 93
    const-string v0, "cloud-"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/foobnix/pdf/info/Clouds;->isCloudFile(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isCloudFile(Ljava/lang/String;)Z
    .locals 1

    .line 90
    const-string v0, "cloud-"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x2e

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    add-int/lit8 p0, p0, -0x6

    if-le v0, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isCloudImage(Ljava/lang/String;)Z
    .locals 1

    .line 101
    const-string v0, "Librera.Cloud"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    return p0
.end method

.method public static isLibreraSyncFile(Ljava/io/File;)Z
    .locals 0

    .line 639
    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/foobnix/pdf/info/Clouds;->isLibreraSyncFile(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static isLibreraSyncFile(Ljava/lang/String;)Z
    .locals 3

    .line 643
    invoke-static {p0}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 646
    :cond_0
    sget-object v0, Lcom/foobnix/model/AppProfile;->SYNC_FOLDER_BOOKS:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    new-instance v0, Ljava/io/File;

    sget-object v2, Lcom/foobnix/model/AppProfile;->SYNC_FOLDER_BOOKS:Ljava/io/File;

    invoke-static {p0}, Lcom/foobnix/pdf/info/ExtUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v2, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    return v1

    :cond_2
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public static isLibreraSyncRootFolder(Ljava/lang/String;)Z
    .locals 1

    .line 650
    invoke-static {p0}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 653
    :cond_0
    sget-object v0, Lcom/foobnix/model/AppProfile;->SYNC_FOLDER_ROOT:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static isSyncFileExist(Ljava/io/File;)Z
    .locals 4

    .line 486
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/pdf/info/model/BookCSS;->syncDropboxPath:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 487
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-lez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static runSync(Landroid/app/Activity;)V
    .locals 0

    .line 106
    invoke-static {p0}, Lcom/foobnix/work/SyncDropboxWorker;->run(Landroid/content/Context;)V

    return-void
.end method

.method public static saveProgress(Lcom/foobnix/model/AppBook;)V
    .locals 4

    .line 72
    const-string v0, "Save progress"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 73
    iget-object v0, p0, Lcom/foobnix/model/AppBook;->path:Ljava/lang/String;

    invoke-static {v0}, Lcom/foobnix/pdf/info/Clouds;->isCloudImage(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 76
    :cond_0
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/foobnix/model/AppBook;->path:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 77
    new-instance v1, Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    const-string v3, ".data"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 78
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 80
    new-instance v2, Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 82
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayInputStream;

    invoke-static {p0}, Lcom/foobnix/android/utils/Objects;->toJSONString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->getBytes()[B

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-static {v0, v2}, Lcom/foobnix/ext/CacheZipUtils;->copyFile(Ljava/io/InputStream;Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const/4 v0, 0x0

    .line 84
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public static showHideCloudImage(Landroid/widget/ImageView;Ljava/lang/String;)Z
    .locals 4

    .line 658
    invoke-static {p1}, Lcom/foobnix/pdf/info/ExtUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    .line 660
    invoke-static {p1}, Lcom/foobnix/pdf/info/Clouds;->isLibreraSyncFile(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 661
    invoke-virtual {p0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 662
    sget p1, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_761_sync:I

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 665
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object p1

    instance-of p1, p1, Lcom/foobnix/ui2/MainTabs2;

    if-eqz p1, :cond_0

    invoke-static {}, Lcom/foobnix/pdf/info/TintUtil;->getColorInDayNighth()I

    move-result p1

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/foobnix/pdf/info/TintUtil;->getColorInDayNighthBook()I

    move-result p1

    :goto_0
    invoke-static {p0, p1}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    return v1

    :cond_1
    const/16 v0, 0x8

    .line 669
    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    const/4 v3, 0x0

    .line 670
    invoke-virtual {p0, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 674
    sget-boolean v3, Lcom/foobnix/pdf/info/AppsConfig;->isCloudsEnable:Z

    if-nez v3, :cond_2

    .line 675
    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    return v2

    .line 679
    :cond_2
    const-string v3, "/Librera.Cloud"

    invoke-virtual {p1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_9

    .line 680
    invoke-virtual {p0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 681
    const-string v2, "Librera.Cloud-Dropbox"

    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_8

    const-string v2, "cloud-dropbox:"

    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_3

    .line 683
    :cond_3
    const-string v2, "Librera.Cloud-GoogleDrive"

    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_7

    const-string v2, "cloud-gdrive:"

    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    goto :goto_2

    .line 685
    :cond_4
    const-string v2, "Librera.Cloud-OneDrive"

    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_6

    const-string v2, "cloud-onedrive:"

    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_5

    goto :goto_1

    .line 689
    :cond_5
    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_4

    .line 686
    :cond_6
    :goto_1
    sget p1, Lcom/foobnix/pdf/info/R$drawable;->onedrive:I

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_4

    .line 684
    :cond_7
    :goto_2
    sget p1, Lcom/foobnix/pdf/info/R$drawable;->gdrive:I

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_4

    .line 682
    :cond_8
    :goto_3
    sget p1, Lcom/foobnix/pdf/info/R$drawable;->dropbox:I

    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    :goto_4
    return v1

    .line 693
    :cond_9
    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    return v2
.end method

.method private syncronizeGet(Lcom/cloudrail/si/interfaces/CloudStorage;Ljava/lang/String;)V
    .locals 10

    .line 309
    const-string v0, "/Librera.Cloud"

    const-string v1, "syncronizeGet begin"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    const/4 v1, 0x0

    if-nez p1, :cond_0

    .line 312
    const-string p1, "CloudStorage NULL"

    new-array p2, v1, [Ljava/lang/Object;

    invoke-static {p1, p2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 316
    :cond_0
    instance-of v2, p1, Lcom/cloudrail/si/services/Dropbox;

    if-eqz v2, :cond_1

    invoke-virtual {p0}, Lcom/foobnix/pdf/info/Clouds;->isDropbox()Z

    move-result v2

    if-nez v2, :cond_1

    .line 317
    const-string p1, "Dropbox is not connected"

    new-array p2, v1, [Ljava/lang/Object;

    invoke-static {p1, p2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 321
    :cond_1
    instance-of v2, p1, Lcom/cloudrail/si/services/GoogleDrive;

    if-eqz v2, :cond_2

    invoke-virtual {p0}, Lcom/foobnix/pdf/info/Clouds;->isGoogleDrive()Z

    move-result v2

    if-nez v2, :cond_2

    .line 322
    const-string p1, "GoogleDrive is not connected"

    new-array p2, v1, [Ljava/lang/Object;

    invoke-static {p1, p2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 326
    :cond_2
    instance-of v2, p1, Lcom/cloudrail/si/services/OneDrive;

    if-eqz v2, :cond_3

    invoke-virtual {p0}, Lcom/foobnix/pdf/info/Clouds;->isOneDrive()Z

    move-result v2

    if-nez v2, :cond_3

    .line 327
    const-string p1, "OneDrive is not connected"

    new-array p2, v1, [Ljava/lang/Object;

    invoke-static {p1, p2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 333
    :cond_3
    :try_start_0
    invoke-virtual {p1, v0}, Lcom/cloudrail/si/interfaces/CloudStorage;->exists(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 334
    const-string p1, "syncronize No sync folder"

    new-array p2, v1, [Ljava/lang/Object;

    invoke-static {p1, p2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 338
    :cond_4
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 339
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 341
    invoke-virtual {p1, v0}, Lcom/cloudrail/si/interfaces/CloudStorage;->getChildren(Ljava/lang/String;)Ljava/util/List;

    move-result-object p2

    .line 342
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/cloudrail/si/types/CloudMetaData;

    .line 344
    const-string v4, "get-cloud"

    invoke-virtual {v3}, Lcom/cloudrail/si/types/CloudMetaData;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3}, Lcom/cloudrail/si/types/CloudMetaData;->getModifiedAt()Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v3}, Lcom/cloudrail/si/types/CloudMetaData;->getSize()J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    filled-new-array {v5, v6, v7}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 346
    invoke-virtual {v3}, Lcom/cloudrail/si/types/CloudMetaData;->getFolder()Z

    move-result v4

    if-eqz v4, :cond_5

    .line 347
    const-string v4, "syncronize Skip folder"

    invoke-virtual {v3}, Lcom/cloudrail/si/types/CloudMetaData;->getPath()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v4, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    goto :goto_0

    .line 351
    :cond_5
    invoke-virtual {v3}, Lcom/cloudrail/si/types/CloudMetaData;->getName()Ljava/lang/String;

    move-result-object v4

    .line 352
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 354
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-virtual {v3}, Lcom/cloudrail/si/types/CloudMetaData;->getSize()J

    move-result-wide v6

    const-wide/16 v8, 0x0

    cmp-long v4, v6, v8

    if-eqz v4, :cond_7

    invoke-virtual {v3}, Lcom/cloudrail/si/types/CloudMetaData;->getSize()J

    move-result-wide v6

    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v8

    cmp-long v4, v6, v8

    if-eqz v4, :cond_7

    .line 355
    :cond_6
    invoke-virtual {v3}, Lcom/cloudrail/si/types/CloudMetaData;->getPath()Ljava/lang/String;

    move-result-object v3

    .line 356
    const-string v4, "get-syncronize copy begin"

    const-string v6, "to"

    invoke-virtual {v5}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v7

    filled-new-array {v3, v6, v7}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v4, v6}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 358
    :try_start_1
    invoke-virtual {p1, v3}, Lcom/cloudrail/si/interfaces/CloudStorage;->download(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v4

    .line 359
    invoke-static {v4, v5}, Lcom/foobnix/ext/CacheZipUtils;->copyFile(Ljava/io/InputStream;Ljava/io/File;)V

    .line 360
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    .line 362
    invoke-virtual {v5}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x1

    invoke-static {v4, v6}, Lcom/foobnix/ui2/FileMetaCore;->createMetaIfNeed(Ljava/lang/String;Z)Lcom/foobnix/dao2/FileMeta;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception v4

    .line 365
    :try_start_2
    const-string v6, "Download error"

    invoke-virtual {v5}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v7

    filled-new-array {v3, v7}, [Ljava/lang/Object;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 366
    new-array v6, v1, [Ljava/lang/Object;

    invoke-static {v4, v6}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 368
    :goto_1
    const-string v4, "syncronize copy sync"

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v4, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 369
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v3

    new-instance v4, Lcom/foobnix/pdf/search/activity/msg/MessageSyncUpdateList;

    invoke-direct {v4}, Lcom/foobnix/pdf/search/activity/msg/MessageSyncUpdateList;-><init>()V

    invoke-virtual {v3, v4}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 372
    :cond_7
    const-string v3, "get-file-"

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    filled-new-array {v4, v6, v5}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    goto/16 :goto_0

    .line 376
    :cond_8
    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_d

    .line 377
    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    array-length v0, p1

    move v2, v1

    :goto_2
    if-ge v2, v0, :cond_d

    aget-object v3, p1, v2

    .line 378
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_9

    goto :goto_4

    .line 382
    :cond_9
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_a
    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_c

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/cloudrail/si/types/CloudMetaData;

    .line 383
    invoke-virtual {v5}, Lcom/cloudrail/si/types/CloudMetaData;->getFolder()Z

    move-result v6

    if-eqz v6, :cond_b

    goto :goto_3

    .line 386
    :cond_b
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5}, Lcom/cloudrail/si/types/CloudMetaData;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_a

    goto :goto_4

    .line 393
    :cond_c
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 394
    const-string v4, "get-delete"

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v4, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    :goto_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :catch_1
    move-exception p1

    .line 400
    new-array p2, v1, [Ljava/lang/Object;

    invoke-static {p1, p2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :cond_d
    return-void
.end method

.method public static updateSpace()V
    .locals 6

    .line 492
    :try_start_0
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/Clouds;->isDropbox()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v1, "/"

    if-eqz v0, :cond_0

    .line 493
    :try_start_1
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/pdf/info/Clouds;->dropbox:Lcom/cloudrail/si/interfaces/CloudStorage;

    invoke-virtual {v0}, Lcom/cloudrail/si/interfaces/CloudStorage;->getAllocation()Lcom/cloudrail/si/types/SpaceAllocation;

    move-result-object v0

    .line 494
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/cloudrail/si/types/SpaceAllocation;->getUsed()J

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/foobnix/pdf/info/ExtUtils;->readableFileSize(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Lcom/cloudrail/si/types/SpaceAllocation;->getTotal()J

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/foobnix/pdf/info/ExtUtils;->readableFileSize(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Lcom/foobnix/pdf/info/Clouds;->dropboxSpace:Ljava/lang/String;

    .line 496
    :cond_0
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/Clouds;->isGoogleDrive()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 497
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/pdf/info/Clouds;->googleDrive:Lcom/cloudrail/si/interfaces/CloudStorage;

    invoke-virtual {v0}, Lcom/cloudrail/si/interfaces/CloudStorage;->getAllocation()Lcom/cloudrail/si/types/SpaceAllocation;

    move-result-object v0

    .line 498
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/cloudrail/si/types/SpaceAllocation;->getUsed()J

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/foobnix/pdf/info/ExtUtils;->readableFileSize(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Lcom/cloudrail/si/types/SpaceAllocation;->getTotal()J

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/foobnix/pdf/info/ExtUtils;->readableFileSize(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Lcom/foobnix/pdf/info/Clouds;->googleSpace:Ljava/lang/String;

    .line 500
    :cond_1
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/Clouds;->isOneDrive()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 501
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/pdf/info/Clouds;->oneDrive:Lcom/cloudrail/si/interfaces/CloudStorage;

    invoke-virtual {v0}, Lcom/cloudrail/si/interfaces/CloudStorage;->getAllocation()Lcom/cloudrail/si/types/SpaceAllocation;

    move-result-object v0

    .line 502
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/cloudrail/si/types/SpaceAllocation;->getUsed()J

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/foobnix/pdf/info/ExtUtils;->readableFileSize(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Lcom/cloudrail/si/types/SpaceAllocation;->getTotal()J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/foobnix/pdf/info/ExtUtils;->readableFileSize(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Lcom/foobnix/pdf/info/Clouds;->oneDriveSpace:Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :cond_2
    return-void

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 505
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public cloud(Ljava/lang/String;)Lcom/cloudrail/si/interfaces/CloudStorage;
    .locals 1

    .line 184
    const-string v0, "cloud-dropbox:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 185
    iget-object p1, p0, Lcom/foobnix/pdf/info/Clouds;->dropbox:Lcom/cloudrail/si/interfaces/CloudStorage;

    return-object p1

    .line 187
    :cond_0
    const-string v0, "cloud-gdrive:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 188
    iget-object p1, p0, Lcom/foobnix/pdf/info/Clouds;->googleDrive:Lcom/cloudrail/si/interfaces/CloudStorage;

    return-object p1

    .line 191
    :cond_1
    const-string v0, "cloud-onedrive:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 192
    iget-object p1, p0, Lcom/foobnix/pdf/info/Clouds;->oneDrive:Lcom/cloudrail/si/interfaces/CloudStorage;

    return-object p1

    :cond_2
    const/4 p1, 0x0

    return-object p1
.end method

.method public getUserLogin(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 198
    const-string v0, "cloud-dropbox:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 199
    iget-object p1, p0, Lcom/foobnix/pdf/info/Clouds;->dropboxInfo:Ljava/lang/String;

    return-object p1

    .line 201
    :cond_0
    const-string v0, "cloud-gdrive:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 202
    iget-object p1, p0, Lcom/foobnix/pdf/info/Clouds;->googleDriveInfo:Ljava/lang/String;

    return-object p1

    .line 204
    :cond_1
    const-string v0, "cloud-onedrive:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 205
    iget-object p1, p0, Lcom/foobnix/pdf/info/Clouds;->oneDriveInfo:Ljava/lang/String;

    return-object p1

    .line 207
    :cond_2
    const-string p1, ""

    return-object p1
.end method

.method public init(Landroid/content/Context;)V
    .locals 0

    .line 237
    iput-object p1, p0, Lcom/foobnix/pdf/info/Clouds;->context:Landroid/content/Context;

    return-void
.end method

.method public isDropbox()Z
    .locals 1

    .line 699
    iget-object v0, p0, Lcom/foobnix/pdf/info/Clouds;->dropbox:Lcom/cloudrail/si/interfaces/CloudStorage;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/foobnix/pdf/info/Clouds;->dropboxToken:Ljava/lang/String;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isGoogleDrive()Z
    .locals 1

    .line 703
    iget-object v0, p0, Lcom/foobnix/pdf/info/Clouds;->googleDrive:Lcom/cloudrail/si/interfaces/CloudStorage;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/foobnix/pdf/info/Clouds;->googleDriveToken:Ljava/lang/String;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isOneDrive()Z
    .locals 1

    .line 707
    iget-object v0, p0, Lcom/foobnix/pdf/info/Clouds;->oneDrive:Lcom/cloudrail/si/interfaces/CloudStorage;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/foobnix/pdf/info/Clouds;->oneDriveToken:Ljava/lang/String;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public loginToDropbox(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 2

    .line 511
    new-instance v0, Lcom/foobnix/pdf/info/Clouds$2;

    const-string v1, "@T loginToDropbox"

    invoke-direct {v0, p0, v1, p1, p2}, Lcom/foobnix/pdf/info/Clouds$2;-><init>(Lcom/foobnix/pdf/info/Clouds;Ljava/lang/String;Landroid/app/Activity;Ljava/lang/Runnable;)V

    .line 552
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/Clouds$2;->start()V

    return-void
.end method

.method public loginToGoogleDrive(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 2

    .line 598
    new-instance v0, Lcom/foobnix/pdf/info/Clouds$4;

    const-string v1, "@T loginToGoogleDrive"

    invoke-direct {v0, p0, v1, p1, p2}, Lcom/foobnix/pdf/info/Clouds$4;-><init>(Lcom/foobnix/pdf/info/Clouds;Ljava/lang/String;Landroid/app/Activity;Ljava/lang/Runnable;)V

    .line 635
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/Clouds$4;->start()V

    return-void
.end method

.method public loginToOneDrive(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 2

    .line 556
    new-instance v0, Lcom/foobnix/pdf/info/Clouds$3;

    const-string v1, "@T loginToOneDrive"

    invoke-direct {v0, p0, v1, p1, p2}, Lcom/foobnix/pdf/info/Clouds$3;-><init>(Lcom/foobnix/pdf/info/Clouds;Ljava/lang/String;Landroid/app/Activity;Ljava/lang/Runnable;)V

    .line 594
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/Clouds$3;->start()V

    return-void
.end method

.method public logout(Ljava/lang/String;)V
    .locals 2

    .line 157
    const-string v0, "Logout"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 160
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/Clouds;->cloud(Ljava/lang/String;)Lcom/cloudrail/si/interfaces/CloudStorage;

    move-result-object v0

    .line 161
    invoke-virtual {v0}, Lcom/cloudrail/si/interfaces/CloudStorage;->logout()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 163
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 166
    :goto_0
    const-string v0, "cloud-dropbox:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 167
    iput-object v1, p0, Lcom/foobnix/pdf/info/Clouds;->dropboxInfo:Ljava/lang/String;

    .line 168
    iput-object v1, p0, Lcom/foobnix/pdf/info/Clouds;->dropboxToken:Ljava/lang/String;

    .line 170
    :cond_0
    const-string v0, "cloud-gdrive:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 171
    iput-object v1, p0, Lcom/foobnix/pdf/info/Clouds;->googleDriveInfo:Ljava/lang/String;

    .line 172
    iput-object v1, p0, Lcom/foobnix/pdf/info/Clouds;->googleDriveToken:Ljava/lang/String;

    .line 175
    :cond_1
    const-string v0, "cloud-onedrive:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 176
    iput-object v1, p0, Lcom/foobnix/pdf/info/Clouds;->oneDriveInfo:Ljava/lang/String;

    .line 177
    iput-object v1, p0, Lcom/foobnix/pdf/info/Clouds;->oneDriveToken:Ljava/lang/String;

    .line 179
    :cond_2
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/Clouds;->save()V

    return-void
.end method

.method public save()V
    .locals 2

    const/4 v0, 0x0

    .line 711
    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "CloudRail save"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 712
    iget-object v0, p0, Lcom/foobnix/pdf/info/Clouds;->sp:Landroid/content/SharedPreferences;

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/Objects;->saveToSP(Ljava/lang/Object;Landroid/content/SharedPreferences;)V

    return-void
.end method

.method public syncronizeAdd(Landroid/app/Activity;Ljava/io/File;Lcom/cloudrail/si/interfaces/CloudStorage;)V
    .locals 2

    const/4 v0, 0x0

    if-nez p3, :cond_0

    .line 408
    const-string p1, "CloudStorage NULL"

    new-array p2, v0, [Ljava/lang/Object;

    invoke-static {p1, p2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 412
    :cond_0
    new-instance v1, Lcom/foobnix/pdf/info/Clouds$1;

    invoke-direct {v1, p0, p1, p3, p2}, Lcom/foobnix/pdf/info/Clouds$1;-><init>(Lcom/foobnix/pdf/info/Clouds;Landroid/app/Activity;Lcom/cloudrail/si/interfaces/CloudStorage;Ljava/io/File;)V

    new-array p1, v0, [Ljava/lang/Object;

    .line 468
    invoke-virtual {v1, p1}, Lcom/foobnix/pdf/info/Clouds$1;->execute([Ljava/lang/Object;)V

    return-void
.end method

.method public syncronizeGet()V
    .locals 2

    .line 295
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->updateSpace()V

    .line 300
    iget-object v0, p0, Lcom/foobnix/pdf/info/Clouds;->dropbox:Lcom/cloudrail/si/interfaces/CloudStorage;

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/pdf/info/model/BookCSS;->syncDropboxPath:Ljava/lang/String;

    invoke-direct {p0, v0, v1}, Lcom/foobnix/pdf/info/Clouds;->syncronizeGet(Lcom/cloudrail/si/interfaces/CloudStorage;Ljava/lang/String;)V

    .line 302
    iget-object v0, p0, Lcom/foobnix/pdf/info/Clouds;->googleDrive:Lcom/cloudrail/si/interfaces/CloudStorage;

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/pdf/info/model/BookCSS;->syncGdrivePath:Ljava/lang/String;

    invoke-direct {p0, v0, v1}, Lcom/foobnix/pdf/info/Clouds;->syncronizeGet(Lcom/cloudrail/si/interfaces/CloudStorage;Ljava/lang/String;)V

    .line 303
    iget-object v0, p0, Lcom/foobnix/pdf/info/Clouds;->oneDrive:Lcom/cloudrail/si/interfaces/CloudStorage;

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/pdf/info/model/BookCSS;->syncOneDrivePath:Ljava/lang/String;

    invoke-direct {p0, v0, v1}, Lcom/foobnix/pdf/info/Clouds;->syncronizeGet(Lcom/cloudrail/si/interfaces/CloudStorage;Ljava/lang/String;)V

    return-void
.end method
