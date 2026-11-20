.class public Lcom/foobnix/pdf/info/FontExtractor;
.super Ljava/lang/Object;
.source "FontExtractor.java"


# static fields
.field public static FONT_HTTP_ZIP1:Ljava/lang/String; = "https://raw.github.com/foobnix/LirbiReader/master/Builder/fonts/fonts.zip"

.field public static FONT_HTTP_ZIP2:Ljava/lang/String; = "https://www.dropbox.com/s/c8v7d05vskmjt28/fonts.zip?raw=1"

.field static final lock:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 37
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/foobnix/pdf/info/FontExtractor;->lock:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static copyFontsFromZip(Ljava/io/File;)V
    .locals 2

    .line 154
    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/pdf/info/model/BookCSS;->fontFolder:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 155
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 157
    sget-object v1, Lcom/foobnix/model/AppProfile;->FONT_LOCAL_ZIP:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 158
    invoke-static {p0, v0}, Lcom/foobnix/ext/CacheZipUtils;->extractArchive(Ljava/io/File;Ljava/io/File;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const/4 v0, 0x0

    .line 160
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public static extractFonts(Landroid/content/Context;)V
    .locals 2

    .line 42
    sget-object v0, Lcom/foobnix/model/AppProfile;->SYNC_FOLDER_DEVICE_PROFILE:Ljava/io/File;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "extractFonts to"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    if-nez p0, :cond_0

    return-void

    .line 46
    :cond_0
    new-instance v0, Lcom/foobnix/pdf/info/FontExtractor$1;

    const-string v1, "@T extractFonts"

    invoke-direct {v0, v1, p0}, Lcom/foobnix/pdf/info/FontExtractor$1;-><init>(Ljava/lang/String;Landroid/content/Context;)V

    .line 119
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/FontExtractor$1;->start()V

    return-void
.end method

.method private static extractInside(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 9

    const/4 v0, 0x0

    .line 125
    :try_start_0
    invoke-static {p0, p2}, Lcom/foobnix/pdf/info/FontExtractor;->getFontsDir(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object p2

    .line 126
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 127
    const-string v1, "FontExtractor Dir exists"

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    goto :goto_0

    .line 129
    :cond_0
    invoke-virtual {p2}, Ljava/io/File;->mkdirs()Z

    .line 131
    :goto_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 132
    array-length v2, v1

    move v3, v0

    :goto_1
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    .line 133
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, p2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 134
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v6

    if-nez v6, :cond_1

    .line 135
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "FontExtractor Copy file"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "to"

    filled-new-array {v7, v5}, [Ljava/lang/Object;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 136
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v4

    .line 137
    new-instance v6, Ljava/io/FileOutputStream;

    invoke-direct {v6, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-static {v4, v6}, Lcom/foobnix/ext/EpubExtractor;->writeToStream(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 138
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    return-void

    :catch_0
    move-exception p0

    .line 143
    new-array p1, v0, [Ljava/lang/Object;

    invoke-static {p0, p1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public static getFontsDir(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;
    .locals 1

    .line 148
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getExternalCacheDir()Ljava/io/File;

    move-result-object p0

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public static hasZipFonts()Z
    .locals 5

    const/4 v0, 0x0

    .line 167
    :try_start_0
    sget-object v1, Lcom/foobnix/model/AppProfile;->FONT_LOCAL_ZIP:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Lcom/foobnix/model/AppProfile;->FONT_LOCAL_ZIP:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-wide/32 v3, 0x500000

    cmp-long v1, v1, v3

    if-lez v1, :cond_0

    const/4 v0, 0x1

    :catch_0
    :cond_0
    return v0
.end method

.method public static showDownloadFontsDialog(Landroid/app/Activity;Landroid/view/View;Landroid/view/View;)V
    .locals 3

    .line 174
    sget v0, Lcom/foobnix/pdf/info/R$string;->do_you_want_to_download_more_book_fonts_10mb_:I

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    sget v1, Lcom/foobnix/pdf/info/R$string;->download:I

    invoke-virtual {p0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/foobnix/pdf/info/FontExtractor$2;

    invoke-direct {v2, p0, p1, p2}, Lcom/foobnix/pdf/info/FontExtractor$2;-><init>(Landroid/app/Activity;Landroid/view/View;Landroid/view/View;)V

    invoke-static {p0, v0, v1, v2}, Lcom/foobnix/pdf/info/view/AlertDialogs;->showDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method
