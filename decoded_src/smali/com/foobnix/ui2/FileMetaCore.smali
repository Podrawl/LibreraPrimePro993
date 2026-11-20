.class public Lcom/foobnix/ui2/FileMetaCore;
.super Ljava/lang/Object;
.source "FileMetaCore.java"


# static fields
.field public static STATE_BASIC:I = 0x1

.field public static STATE_FULL:I = 0x2

.field public static STATE_NONE:I

.field private static in:Lcom/foobnix/ui2/FileMetaCore;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 42
    new-instance v0, Lcom/foobnix/ui2/FileMetaCore;

    invoke-direct {v0}, Lcom/foobnix/ui2/FileMetaCore;-><init>()V

    sput-object v0, Lcom/foobnix/ui2/FileMetaCore;->in:Lcom/foobnix/ui2/FileMetaCore;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static checkOrCreateMetaInfo(Landroid/app/Activity;)V
    .locals 5

    .line 51
    const-string v0, "checkOrCreateMetaInfo"

    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p0

    .line 53
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 54
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 55
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v1

    invoke-virtual {v1, p0}, Lcom/foobnix/ui2/AppDB;->getOrCreate(Ljava/lang/String;)Lcom/foobnix/dao2/FileMeta;

    move-result-object v1

    .line 56
    invoke-virtual {v1}, Lcom/foobnix/dao2/FileMeta;->getState()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    sget v3, Lcom/foobnix/ui2/FileMetaCore;->STATE_FULL:I

    if-eq v2, v3, :cond_0

    .line 57
    invoke-static {}, Lcom/foobnix/ui2/FileMetaCore;->get()Lcom/foobnix/ui2/FileMetaCore;

    move-result-object v2

    sget-object v3, Lcom/foobnix/ext/CacheZipUtils$CacheDir;->ZipApp:Lcom/foobnix/ext/CacheZipUtils$CacheDir;

    const/4 v4, 0x1

    invoke-virtual {v2, p0, v3, v4}, Lcom/foobnix/ui2/FileMetaCore;->getEbookMeta(Ljava/lang/String;Lcom/foobnix/ext/CacheZipUtils$CacheDir;Z)Lcom/foobnix/ext/EbookMeta;

    move-result-object v2

    .line 59
    invoke-static {}, Lcom/foobnix/ui2/FileMetaCore;->get()Lcom/foobnix/ui2/FileMetaCore;

    move-result-object v3

    new-instance v4, Ljava/io/File;

    invoke-direct {v4, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1, v4}, Lcom/foobnix/ui2/FileMetaCore;->upadteBasicMeta(Lcom/foobnix/dao2/FileMeta;Ljava/io/File;)V

    .line 60
    invoke-static {}, Lcom/foobnix/ui2/FileMetaCore;->get()Lcom/foobnix/ui2/FileMetaCore;

    move-result-object v3

    invoke-virtual {v3, v1, v2}, Lcom/foobnix/ui2/FileMetaCore;->udpateFullMeta(Lcom/foobnix/dao2/FileMeta;Lcom/foobnix/ext/EbookMeta;)V

    .line 62
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/foobnix/ui2/AppDB;->update(Lcom/foobnix/dao2/FileMeta;)V

    .line 63
    const-string v1, "UPDATE"

    filled-new-array {v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    move-exception p0

    const/4 v0, 0x0

    .line 67
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public static createMetaIfNeed(Ljava/lang/String;Z)Lcom/foobnix/dao2/FileMeta;
    .locals 4

    .line 81
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/foobnix/ui2/AppDB;->getOrCreate(Ljava/lang/String;)Lcom/foobnix/dao2/FileMeta;

    move-result-object v0

    .line 83
    invoke-virtual {v0}, Lcom/foobnix/dao2/FileMeta;->getState()Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {p0, v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "BooksService-createMetaIfNeed"

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 86
    :try_start_0
    sget v1, Lcom/foobnix/ui2/FileMetaCore;->STATE_FULL:I

    invoke-virtual {v0}, Lcom/foobnix/dao2/FileMeta;->getState()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-eq v1, v2, :cond_1

    .line 87
    invoke-static {}, Lcom/foobnix/ui2/FileMetaCore;->get()Lcom/foobnix/ui2/FileMetaCore;

    move-result-object v1

    sget-object v2, Lcom/foobnix/ext/CacheZipUtils$CacheDir;->ZipApp:Lcom/foobnix/ext/CacheZipUtils$CacheDir;

    const/4 v3, 0x1

    invoke-virtual {v1, p0, v2, v3}, Lcom/foobnix/ui2/FileMetaCore;->getEbookMeta(Ljava/lang/String;Lcom/foobnix/ext/CacheZipUtils$CacheDir;Z)Lcom/foobnix/ext/EbookMeta;

    move-result-object v1

    .line 89
    invoke-static {}, Lcom/foobnix/ui2/FileMetaCore;->get()Lcom/foobnix/ui2/FileMetaCore;

    move-result-object v2

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0, v3}, Lcom/foobnix/ui2/FileMetaCore;->upadteBasicMeta(Lcom/foobnix/dao2/FileMeta;Ljava/io/File;)V

    .line 90
    invoke-static {}, Lcom/foobnix/ui2/FileMetaCore;->get()Lcom/foobnix/ui2/FileMetaCore;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Lcom/foobnix/ui2/FileMetaCore;->udpateFullMeta(Lcom/foobnix/dao2/FileMeta;Lcom/foobnix/ext/EbookMeta;)V

    if-eqz p1, :cond_0

    .line 94
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/foobnix/dao2/FileMeta;->setIsSearchBook(Ljava/lang/Boolean;)V

    .line 97
    :cond_0
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/foobnix/ui2/AppDB;->update(Lcom/foobnix/dao2/FileMeta;)V

    .line 98
    const-string v1, "BooksService"

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const-string v2, "UPDATE"

    filled-new-array {p1, v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    return-object v0

    :catch_0
    move-exception p0

    const/4 p1, 0x0

    .line 101
    new-array p1, p1, [Ljava/lang/Object;

    invoke-static {p0, p1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-object v0
.end method

.method public static createMetaIfNeedSafe(Ljava/lang/String;Z)V
    .locals 0

    .line 73
    invoke-static {p0, p1}, Lcom/foobnix/ui2/FileMetaCore;->createMetaIfNeed(Ljava/lang/String;Z)Lcom/foobnix/dao2/FileMeta;

    return-void
.end method

.method public static extractYear(Ljava/lang/String;)I
    .locals 2

    .line 179
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 180
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x4

    if-le v0, v1, :cond_0

    .line 181
    const-string v0, "(19|20)[0-9]{2}"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 182
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 183
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object p0

    .line 186
    :cond_0
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p0

    const/4 v0, 0x0

    .line 188
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    const/4 p0, -0x1

    return p0
.end method

.method public static get()Lcom/foobnix/ui2/FileMetaCore;
    .locals 1

    .line 45
    sget-object v0, Lcom/foobnix/ui2/FileMetaCore;->in:Lcom/foobnix/ui2/FileMetaCore;

    return-object v0
.end method

.method public static getBookOverview(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 112
    const-string v0, ""

    const/4 v1, 0x0

    .line 115
    :try_start_0
    invoke-static {p0}, Lcom/foobnix/ext/CalirbeExtractor;->isCalibre(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 116
    invoke-static {p0}, Lcom/foobnix/ext/CalirbeExtractor;->getBookOverview(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 119
    :cond_0
    sget-object v2, Lcom/foobnix/ext/CacheZipUtils$CacheDir;->ZipApp:Lcom/foobnix/ext/CacheZipUtils$CacheDir;

    invoke-static {p0, v2}, Lcom/foobnix/ext/CacheZipUtils;->extracIfNeed(Ljava/lang/String;Lcom/foobnix/ext/CacheZipUtils$CacheDir;)Lcom/foobnix/ext/CacheZipUtils$UnZipRes;

    move-result-object p0

    iget-object p0, p0, Lcom/foobnix/ext/CacheZipUtils$UnZipRes;->unZipPath:Ljava/lang/String;

    .line 121
    sget-object v2, Lorg/ebookdroid/BookType;->EPUB:Lorg/ebookdroid/BookType;

    invoke-virtual {v2, p0}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 122
    invoke-static {}, Lcom/foobnix/ext/EpubExtractor;->get()Lcom/foobnix/ext/EpubExtractor;

    move-result-object v2

    invoke-virtual {v2, p0}, Lcom/foobnix/ext/EpubExtractor;->getBookOverview(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 123
    :cond_1
    sget-object v2, Lorg/ebookdroid/BookType;->FB2:Lorg/ebookdroid/BookType;

    invoke-virtual {v2, p0}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 124
    invoke-static {}, Lcom/foobnix/ext/Fb2Extractor;->get()Lcom/foobnix/ext/Fb2Extractor;

    move-result-object v2

    invoke-virtual {v2, p0}, Lcom/foobnix/ext/Fb2Extractor;->getBookOverview(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 125
    :cond_2
    sget-object v2, Lorg/ebookdroid/BookType;->MOBI:Lorg/ebookdroid/BookType;

    invoke-virtual {v2, p0}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 126
    invoke-static {p0}, Lcom/foobnix/ext/MobiExtract;->getBookOverview(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 127
    :cond_3
    sget-object v2, Lorg/ebookdroid/BookType;->DJVU:Lorg/ebookdroid/BookType;

    invoke-virtual {v2, p0}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 128
    invoke-static {p0}, Lcom/foobnix/ext/DjvuExtract;->getBookOverview(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 129
    :cond_4
    sget-object v2, Lorg/ebookdroid/BookType;->PDF:Lorg/ebookdroid/BookType;

    invoke-virtual {v2, p0}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 130
    invoke-static {p0}, Lcom/foobnix/ext/PdfExtract;->getBookOverview(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 131
    :cond_5
    sget-object v2, Lorg/ebookdroid/BookType;->CBR:Lorg/ebookdroid/BookType;

    invoke-virtual {v2, p0}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_7

    sget-object v2, Lorg/ebookdroid/BookType;->CBZ:Lorg/ebookdroid/BookType;

    invoke-virtual {v2, p0}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    goto :goto_0

    :cond_6
    move-object p0, v0

    goto :goto_1

    .line 132
    :cond_7
    :goto_0
    invoke-static {p0}, Lcom/foobnix/ext/CbzCbrExtractor;->getBookOverview(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 134
    :goto_1
    :try_start_1
    invoke-static {p0}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    if-eqz v2, :cond_8

    return-object v0

    .line 138
    :cond_8
    :try_start_2
    invoke-static {}, Lorg/jsoup/safety/Safelist;->none()Lorg/jsoup/safety/Safelist;

    move-result-object v0

    invoke-static {p0, v0}, Lorg/jsoup/Jsoup;->clean(Ljava/lang/String;Lorg/jsoup/safety/Safelist;)Ljava/lang/String;

    move-result-object p0

    .line 139
    const-string v0, "&nbsp;"

    const-string v2, " "

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v0

    .line 141
    :try_start_3
    new-array v2, v1, [Ljava/lang/Object;

    invoke-static {v0, v2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_3

    :catch_0
    move-exception v0

    move-object v3, v0

    move-object v0, p0

    move-object p0, v3

    goto :goto_2

    :catch_1
    move-exception p0

    .line 144
    :goto_2
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    move-object p0, v0

    :goto_3
    return-object p0
.end method

.method private getEbookMeta(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/foobnix/ext/EbookMeta;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 228
    const-string p3, ","

    invoke-static {}, Lcom/foobnix/ext/EbookMeta;->Empty()Lcom/foobnix/ext/EbookMeta;

    move-result-object v0

    .line 229
    invoke-static {p2}, Lcom/foobnix/pdf/info/ExtUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 230
    invoke-static {p1}, Lcom/foobnix/pdf/info/ExtUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 232
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->isShowOnlyOriginalFileNames:Z

    if-eqz v3, :cond_0

    .line 233
    invoke-virtual {v0, v1}, Lcom/foobnix/ext/EbookMeta;->setTitle(Ljava/lang/String;)V

    return-object v0

    .line 238
    :cond_0
    sget-object v3, Lorg/ebookdroid/BookType;->FB2:Lorg/ebookdroid/BookType;

    invoke-virtual {v3, p2}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 239
    invoke-static {v2}, Lcom/foobnix/android/utils/TxtUtils;->encode1251(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 240
    invoke-static {v2}, Lcom/foobnix/android/utils/TxtUtils;->encode1251(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 242
    :cond_1
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->isUseCalibreOpf:Z

    const/4 v4, 0x1

    if-eqz v3, :cond_2

    invoke-static {p2}, Lcom/foobnix/ext/CalirbeExtractor;->isCalibre(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 243
    invoke-static {p2}, Lcom/foobnix/ext/CalirbeExtractor;->getBookMetaInformation(Ljava/lang/String;)Lcom/foobnix/ext/EbookMeta;

    move-result-object v0

    .line 244
    iget-object v3, v0, Lcom/foobnix/ext/EbookMeta;->coverImage:[B

    filled-new-array {p2, v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v5, "isCalibre find"

    invoke-static {v5, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    goto/16 :goto_3

    .line 245
    :cond_2
    sget-object v3, Lorg/ebookdroid/BookType;->EPUB:Lorg/ebookdroid/BookType;

    invoke-virtual {v3, p2}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_e

    sget-object v3, Lorg/ebookdroid/BookType;->ODT:Lorg/ebookdroid/BookType;

    invoke-virtual {v3, p2}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    goto/16 :goto_2

    .line 247
    :cond_3
    sget-object v3, Lorg/ebookdroid/BookType;->FB2:Lorg/ebookdroid/BookType;

    invoke-virtual {v3, p2}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 248
    invoke-static {}, Lcom/foobnix/ext/Fb2Extractor;->get()Lcom/foobnix/ext/Fb2Extractor;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/foobnix/ext/Fb2Extractor;->getBookMetaInformation(Ljava/lang/String;)Lcom/foobnix/ext/EbookMeta;

    move-result-object v0

    goto/16 :goto_3

    .line 249
    :cond_4
    sget-object v3, Lorg/ebookdroid/BookType;->MOBI:Lorg/ebookdroid/BookType;

    invoke-virtual {v3, p2}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 250
    invoke-static {p2, v4}, Lcom/foobnix/ext/MobiExtract;->getBookMetaInformation(Ljava/lang/String;Z)Lcom/foobnix/ext/EbookMeta;

    move-result-object v0

    goto/16 :goto_3

    .line 251
    :cond_5
    sget-object v3, Lorg/ebookdroid/BookType;->DJVU:Lorg/ebookdroid/BookType;

    invoke-virtual {v3, p2}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 252
    invoke-static {p2}, Lcom/foobnix/ext/DjvuExtract;->getBookMetaInformation(Ljava/lang/String;)Lcom/foobnix/ext/EbookMeta;

    move-result-object v0

    goto/16 :goto_3

    .line 253
    :cond_6
    sget-object v3, Lorg/ebookdroid/BookType;->DOCX:Lorg/ebookdroid/BookType;

    invoke-virtual {v3, p2}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 254
    invoke-static {p2}, Lcom/foobnix/ext/DocxExtractor;->getLang(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/foobnix/ext/EbookMeta;->setLang(Ljava/lang/String;)V

    goto/16 :goto_3

    .line 255
    :cond_7
    sget-object v3, Lorg/ebookdroid/BookType;->JSON:Lorg/ebookdroid/BookType;

    invoke-virtual {v3, p2}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 256
    const-string v3, "en"

    invoke-virtual {v0, v3}, Lcom/foobnix/ext/EbookMeta;->setLang(Ljava/lang/String;)V

    goto/16 :goto_3

    .line 257
    :cond_8
    sget-object v3, Lorg/ebookdroid/BookType;->PDF:Lorg/ebookdroid/BookType;

    invoke-virtual {v3, p2}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_b

    .line 258
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->isAuthorTitleFromMetaPDF:Z

    if-eqz v3, :cond_9

    move v3, v4

    goto :goto_0

    :cond_9
    invoke-static {p2}, Lcom/foobnix/ui2/FileMetaCore;->isNeedToExtractPDFMeta(Ljava/lang/String;)Z

    move-result v3

    .line 259
    :goto_0
    invoke-static {p2}, Lcom/foobnix/ext/PdfExtract;->getBookMetaInformation(Ljava/lang/String;)Lcom/foobnix/ext/EbookMeta;

    move-result-object v5

    if-eqz v3, :cond_a

    .line 261
    invoke-virtual {v5}, Lcom/foobnix/ext/EbookMeta;->getTitle()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/foobnix/ext/EbookMeta;->setTitle(Ljava/lang/String;)V

    .line 262
    invoke-virtual {v5}, Lcom/foobnix/ext/EbookMeta;->getAuthor()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/foobnix/ext/EbookMeta;->setAuthor(Ljava/lang/String;)V

    .line 264
    :cond_a
    invoke-virtual {v5}, Lcom/foobnix/ext/EbookMeta;->getKeywords()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/foobnix/ext/EbookMeta;->setKeywords(Ljava/lang/String;)V

    .line 265
    invoke-virtual {v5}, Lcom/foobnix/ext/EbookMeta;->getGenre()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/foobnix/ext/EbookMeta;->setGenre(Ljava/lang/String;)V

    .line 266
    invoke-virtual {v5}, Lcom/foobnix/ext/EbookMeta;->getSequence()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/foobnix/ext/EbookMeta;->setSequence(Ljava/lang/String;)V

    .line 267
    invoke-virtual {v5}, Lcom/foobnix/ext/EbookMeta;->getPagesCount()I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/foobnix/ext/EbookMeta;->setPagesCount(I)V

    .line 268
    invoke-virtual {v5}, Lcom/foobnix/ext/EbookMeta;->getYear()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/foobnix/ext/EbookMeta;->setYear(Ljava/lang/String;)V

    .line 269
    invoke-virtual {v5}, Lcom/foobnix/ext/EbookMeta;->getIsbn()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/foobnix/ext/EbookMeta;->setIsbn(Ljava/lang/String;)V

    .line 270
    invoke-virtual {v5}, Lcom/foobnix/ext/EbookMeta;->getPublisher()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/foobnix/ext/EbookMeta;->setPublisher(Ljava/lang/String;)V

    goto :goto_3

    .line 272
    :cond_b
    sget-object v3, Lorg/ebookdroid/BookType;->CBR:Lorg/ebookdroid/BookType;

    invoke-virtual {v3, p2}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_d

    sget-object v3, Lorg/ebookdroid/BookType;->CBZ:Lorg/ebookdroid/BookType;

    invoke-virtual {v3, p2}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_c

    goto :goto_1

    .line 274
    :cond_c
    sget-object v3, Lorg/ebookdroid/BookType;->FOLDER:Lorg/ebookdroid/BookType;

    invoke-virtual {v3, p2}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_f

    .line 275
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v3

    .line 276
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/foobnix/ext/EbookMeta;->setTitle(Ljava/lang/String;)V

    .line 277
    invoke-static {p2}, Lorg/ebookdroid/droids/FolderContext;->getPageCount(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/foobnix/ext/EbookMeta;->setPagesCount(I)V

    goto :goto_3

    .line 273
    :cond_d
    :goto_1
    invoke-static {p2}, Lcom/foobnix/ext/CbzCbrExtractor;->getBookMetaInformation(Ljava/lang/String;)Lcom/foobnix/ext/EbookMeta;

    move-result-object v0

    goto :goto_3

    .line 246
    :cond_e
    :goto_2
    invoke-static {}, Lcom/foobnix/ext/EpubExtractor;->get()Lcom/foobnix/ext/EpubExtractor;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/foobnix/ext/EpubExtractor;->getBookMetaInformation(Ljava/lang/String;)Lcom/foobnix/ext/EbookMeta;

    move-result-object v0

    :cond_f
    :goto_3
    const/4 v3, 0x0

    .line 281
    :try_start_0
    invoke-virtual {v0}, Lcom/foobnix/ext/EbookMeta;->getSequence()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_10

    .line 282
    invoke-virtual {v5, p3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_10

    .line 283
    invoke-virtual {v5, p3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p3

    .line 284
    aget-object v5, p3, v3

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 285
    aget-object p3, p3, v4

    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p3

    .line 287
    invoke-static {p3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p3

    .line 288
    invoke-virtual {v0, v5}, Lcom/foobnix/ext/EbookMeta;->setSequence(Ljava/lang/String;)V

    .line 289
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {v0, p3}, Lcom/foobnix/ext/EbookMeta;->setsIndex(Ljava/lang/Integer;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    :catch_0
    move-exception p3

    .line 292
    new-array v5, v3, [Ljava/lang/Object;

    invoke-static {p3, v5}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 295
    :cond_10
    :goto_4
    invoke-virtual {v0}, Lcom/foobnix/ext/EbookMeta;->getTitle()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_12

    .line 296
    invoke-static {v1}, Lcom/foobnix/android/utils/TxtUtils;->getTitleAuthorByPath(Ljava/lang/String;)Landroidx/core/util/Pair;

    move-result-object p3

    .line 297
    iget-object v1, p3, Landroidx/core/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/foobnix/ext/EbookMeta;->setTitle(Ljava/lang/String;)V

    .line 298
    invoke-virtual {v0}, Lcom/foobnix/ext/EbookMeta;->getAuthor()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_11

    invoke-virtual {v0}, Lcom/foobnix/ext/EbookMeta;->getAuthor()Ljava/lang/String;

    move-result-object p3

    goto :goto_5

    :cond_11
    iget-object p3, p3, Landroidx/core/util/Pair;->second:Ljava/lang/Object;

    check-cast p3, Ljava/lang/String;

    :goto_5
    invoke-virtual {v0, p3}, Lcom/foobnix/ext/EbookMeta;->setAuthor(Ljava/lang/String;)V

    .line 301
    :cond_12
    invoke-virtual {v0}, Lcom/foobnix/ext/EbookMeta;->getsIndex()Ljava/lang/Integer;

    move-result-object p3

    if-nez p3, :cond_16

    const-string p3, "_"

    invoke-virtual {p1, p3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    const-string v5, ")"

    if-nez v1, :cond_13

    invoke-virtual {p1, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_16

    :cond_13
    const/16 v1, 0x14

    :goto_6
    if-lt v1, v4, :cond_16

    .line 303
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_15

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, " "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_15

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, " 0"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_14

    goto :goto_7

    :cond_14
    add-int/lit8 v1, v1, -0x1

    goto :goto_6

    .line 304
    :cond_15
    :goto_7
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {v0, p3}, Lcom/foobnix/ext/EbookMeta;->setsIndex(Ljava/lang/Integer;)V

    .line 310
    :cond_16
    invoke-virtual {v0}, Lcom/foobnix/ext/EbookMeta;->getsIndex()Ljava/lang/Integer;

    .line 314
    invoke-static {p1}, Lcom/foobnix/pdf/info/ExtUtils;->isZip(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_17

    const-string p1, "fb2"

    invoke-virtual {p2, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_17

    .line 315
    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo p2, "{"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string/jumbo p2, "} "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v0}, Lcom/foobnix/ext/EbookMeta;->getTitle()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/foobnix/ext/EbookMeta;->setTitle(Ljava/lang/String;)V

    .line 318
    :cond_17
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-boolean p1, p1, Lcom/foobnix/model/AppState;->isFirstSurname:Z

    if-eqz p1, :cond_18

    .line 319
    invoke-virtual {v0}, Lcom/foobnix/ext/EbookMeta;->getAuthor()Ljava/lang/String;

    move-result-object p1

    .line 320
    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->replaceLastFirstNameSplit(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/foobnix/ext/EbookMeta;->setAuthor(Ljava/lang/String;)V

    .line 321
    const-string p2, "=>"

    invoke-virtual {v0}, Lcom/foobnix/ext/EbookMeta;->getAuthor()Ljava/lang/String;

    move-result-object p3

    filled-new-array {p1, p2, p3}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "isFirstSurname1"

    invoke-static {p2, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 324
    :cond_18
    invoke-virtual {v0}, Lcom/foobnix/ext/EbookMeta;->getYear()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1a

    .line 326
    const-string p2, "D:"

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_19

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    const/4 p3, 0x7

    if-lt p2, p3, :cond_19

    const/4 p2, 0x2

    const/4 p3, 0x6

    .line 327
    invoke-virtual {p1, p2, p3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/foobnix/ext/EbookMeta;->setYear(Ljava/lang/String;)V

    goto :goto_8

    .line 328
    :cond_19
    const-string p2, "-"

    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p3

    if-eqz p3, :cond_1a

    .line 329
    invoke-virtual {p1, p2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, v3, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/foobnix/ext/EbookMeta;->setYear(Ljava/lang/String;)V

    :cond_1a
    :goto_8
    return-object v0
.end method

.method public static isNeedToExtractPDFMeta(Ljava/lang/String;)Z
    .locals 1

    .line 108
    const-string v0, " - "

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lorg/ebookdroid/BookType;->PDF:Lorg/ebookdroid/BookType;

    invoke-virtual {v0, p0}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static reUpdateIfNeed(Lcom/foobnix/dao2/FileMeta;)V
    .locals 4

    .line 167
    invoke-virtual {p0}, Lcom/foobnix/dao2/FileMeta;->getState()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/foobnix/dao2/FileMeta;->getState()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    sget v1, Lcom/foobnix/ui2/FileMetaCore;->STATE_FULL:I

    if-eq v0, v1, :cond_0

    .line 168
    invoke-virtual {p0}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/foobnix/dao2/FileMeta;->getState()Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "reupdateIfNeed 1"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 169
    invoke-static {}, Lcom/foobnix/ui2/FileMetaCore;->get()Lcom/foobnix/ui2/FileMetaCore;

    move-result-object v0

    invoke-virtual {p0}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/foobnix/ext/CacheZipUtils$CacheDir;->ZipApp:Lcom/foobnix/ext/CacheZipUtils$CacheDir;

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Lcom/foobnix/ui2/FileMetaCore;->getEbookMeta(Ljava/lang/String;Lcom/foobnix/ext/CacheZipUtils$CacheDir;Z)Lcom/foobnix/ext/EbookMeta;

    move-result-object v0

    .line 170
    invoke-static {}, Lcom/foobnix/ui2/FileMetaCore;->get()Lcom/foobnix/ui2/FileMetaCore;

    move-result-object v1

    new-instance v2, Ljava/io/File;

    invoke-virtual {p0}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0, v2}, Lcom/foobnix/ui2/FileMetaCore;->upadteBasicMeta(Lcom/foobnix/dao2/FileMeta;Ljava/io/File;)V

    .line 171
    invoke-static {}, Lcom/foobnix/ui2/FileMetaCore;->get()Lcom/foobnix/ui2/FileMetaCore;

    move-result-object v1

    invoke-virtual {v1, p0, v0}, Lcom/foobnix/ui2/FileMetaCore;->udpateFullMeta(Lcom/foobnix/dao2/FileMeta;Lcom/foobnix/ext/EbookMeta;)V

    .line 172
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/foobnix/ui2/AppDB;->save(Lcom/foobnix/dao2/FileMeta;)V

    .line 173
    invoke-virtual {p0}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/foobnix/dao2/FileMeta;->getState()Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "reupdateIfNeed 2"

    invoke-static {v0, p0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public static replaceComma(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 150
    invoke-static {p0}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    .line 153
    :cond_0
    const-string v0, "; "

    const-string v1, ","

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, ";"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 155
    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 156
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 159
    :cond_1
    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 160
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_2
    return-object p0
.end method


# virtual methods
.method public getEbookMeta(Ljava/lang/String;Lcom/foobnix/ext/CacheZipUtils$CacheDir;Z)Lcom/foobnix/ext/EbookMeta;
    .locals 2

    .line 196
    invoke-static {p1}, Lcom/foobnix/pdf/info/Clouds;->isCacheFileExist(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 197
    invoke-static {p1}, Lcom/foobnix/pdf/info/Clouds;->getCacheFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    .line 200
    :cond_0
    invoke-static {}, Lcom/foobnix/ext/EbookMeta;->Empty()Lcom/foobnix/ext/EbookMeta;

    move-result-object v0

    .line 202
    :try_start_0
    invoke-static {p1}, Lcom/foobnix/pdf/info/ExtUtils;->isZip(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 203
    sget-object v1, Lcom/foobnix/ext/CacheZipUtils;->cacheLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->lock()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 205
    :try_start_1
    invoke-static {p1, p2}, Lcom/foobnix/ext/CacheZipUtils;->extracIfNeed(Ljava/lang/String;Lcom/foobnix/ext/CacheZipUtils$CacheDir;)Lcom/foobnix/ext/CacheZipUtils$UnZipRes;

    move-result-object p2

    if-eqz p3, :cond_1

    .line 207
    iget-object p3, p2, Lcom/foobnix/ext/CacheZipUtils$UnZipRes;->unZipPath:Ljava/lang/String;

    iget-object v1, p2, Lcom/foobnix/ext/CacheZipUtils$UnZipRes;->entryName:Ljava/lang/String;

    invoke-direct {p0, p1, p3, v1}, Lcom/foobnix/ui2/FileMetaCore;->getEbookMeta(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/foobnix/ext/EbookMeta;

    move-result-object v0

    .line 209
    :cond_1
    iget-object p1, p2, Lcom/foobnix/ext/CacheZipUtils$UnZipRes;->unZipPath:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/foobnix/ext/EbookMeta;->setUnzipPath(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 211
    :try_start_2
    sget-object p1, Lcom/foobnix/ext/CacheZipUtils;->cacheLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-object v0

    :catchall_0
    move-exception p1

    sget-object p2, Lcom/foobnix/ext/CacheZipUtils;->cacheLock:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p2}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 212
    throw p1

    :cond_2
    if-eqz p3, :cond_3

    const/4 p2, 0x0

    .line 215
    invoke-direct {p0, p1, p1, p2}, Lcom/foobnix/ui2/FileMetaCore;->getEbookMeta(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/foobnix/ext/EbookMeta;

    move-result-object v0

    .line 217
    :cond_3
    invoke-virtual {v0, p1}, Lcom/foobnix/ext/EbookMeta;->setUnzipPath(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return-object v0

    :catch_0
    move-exception p1

    const/4 p2, 0x0

    .line 221
    new-array p2, p2, [Ljava/lang/Object;

    invoke-static {p1, p2}, Lcom/foobnix/android/utils/LOG;->w(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-object v0
.end method

.method public udpateFullMeta(Lcom/foobnix/dao2/FileMeta;Lcom/foobnix/ext/EbookMeta;)V
    .locals 4

    .line 337
    invoke-virtual {p2}, Lcom/foobnix/ext/EbookMeta;->getAuthor()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->trim(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/foobnix/dao2/FileMeta;->setAuthor(Ljava/lang/String;)V

    .line 338
    invoke-virtual {p2}, Lcom/foobnix/ext/EbookMeta;->getTitle()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/foobnix/dao2/FileMeta;->setTitle(Ljava/lang/String;)V

    .line 339
    invoke-virtual {p2}, Lcom/foobnix/ext/EbookMeta;->getSequence()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->firstUppercase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/ui2/FileMetaCore;->replaceComma(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/foobnix/dao2/FileMeta;->setSequence(Ljava/lang/String;)V

    .line 340
    invoke-virtual {p2}, Lcom/foobnix/ext/EbookMeta;->getGenre()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/ui2/FileMetaCore;->replaceComma(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/foobnix/dao2/FileMeta;->setGenre(Ljava/lang/String;)V

    .line 341
    invoke-virtual {p2}, Lcom/foobnix/ext/EbookMeta;->getAnnotation()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/foobnix/dao2/FileMeta;->setAnnotation(Ljava/lang/String;)V

    .line 342
    invoke-virtual {p2}, Lcom/foobnix/ext/EbookMeta;->getsIndex()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/foobnix/dao2/FileMeta;->setSIndex(Ljava/lang/Integer;)V

    .line 343
    invoke-virtual {p2}, Lcom/foobnix/ext/EbookMeta;->getUnzipPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/pdf/info/ExtUtils;->getFileExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/foobnix/dao2/FileMeta;->setChild(Ljava/lang/String;)V

    .line 344
    invoke-virtual {p2}, Lcom/foobnix/ext/EbookMeta;->getLang()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->toLowerCase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/foobnix/dao2/FileMeta;->setLang(Ljava/lang/String;)V

    .line 345
    invoke-virtual {p2}, Lcom/foobnix/ext/EbookMeta;->getKeywords()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/ui2/FileMetaCore;->replaceComma(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/foobnix/dao2/FileMeta;->setKeyword(Ljava/lang/String;)V

    .line 346
    invoke-virtual {p2}, Lcom/foobnix/ext/EbookMeta;->getPagesCount()I

    move-result v0

    if-eqz v0, :cond_0

    .line 348
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/foobnix/dao2/FileMeta;->setPages(Ljava/lang/Integer;)V

    .line 351
    :cond_0
    invoke-virtual {p2}, Lcom/foobnix/ext/EbookMeta;->getYear()Ljava/lang/String;

    move-result-object v0

    .line 352
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 354
    :try_start_0
    invoke-static {v0}, Lcom/foobnix/ui2/FileMetaCore;->extractYear(Ljava/lang/String;)I

    move-result v1

    .line 355
    const-string v2, "extractYear"

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v0, v3}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    if-lez v1, :cond_1

    .line 357
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/foobnix/dao2/FileMeta;->setYear(Ljava/lang/Integer;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 360
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 363
    :cond_1
    :goto_0
    invoke-virtual {p2}, Lcom/foobnix/ext/EbookMeta;->getPublisher()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/foobnix/dao2/FileMeta;->setPublisher(Ljava/lang/String;)V

    .line 364
    invoke-virtual {p2}, Lcom/foobnix/ext/EbookMeta;->getIsbn()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/foobnix/dao2/FileMeta;->setIsbn(Ljava/lang/String;)V

    .line 366
    sget p2, Lcom/foobnix/ui2/FileMetaCore;->STATE_FULL:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/foobnix/dao2/FileMeta;->setState(Ljava/lang/Integer;)V

    return-void
.end method

.method public upadteBasicMeta(Lcom/foobnix/dao2/FileMeta;Ljava/io/File;)V
    .locals 2

    .line 371
    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/foobnix/dao2/FileMeta;->setTitle(Ljava/lang/String;)V

    .line 373
    invoke-virtual {p2}, Ljava/io/File;->length()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/foobnix/dao2/FileMeta;->setSize(Ljava/lang/Long;)V

    .line 374
    invoke-virtual {p2}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/foobnix/dao2/FileMeta;->setDate(Ljava/lang/Long;)V

    .line 375
    invoke-virtual {p2}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/foobnix/dao2/FileMeta;->setParentPath(Ljava/lang/String;)V

    .line 377
    invoke-static {p2}, Lcom/foobnix/pdf/info/ExtUtils;->getFileExtension(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/foobnix/dao2/FileMeta;->setExt(Ljava/lang/String;)V

    .line 378
    invoke-virtual {p2}, Ljava/io/File;->length()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/ExtUtils;->readableFileSize(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/foobnix/dao2/FileMeta;->setSizeTxt(Ljava/lang/String;)V

    .line 379
    sget-object v0, Lorg/ebookdroid/BookType;->TXT:Lorg/ebookdroid/BookType;

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 380
    invoke-static {p2}, Lcom/foobnix/pdf/info/ExtUtils;->getDateTimeFormat(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/foobnix/dao2/FileMeta;->setDateTxt(Ljava/lang/String;)V

    goto :goto_0

    .line 382
    :cond_0
    invoke-static {p2}, Lcom/foobnix/pdf/info/ExtUtils;->getDateFormat(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/foobnix/dao2/FileMeta;->setDateTxt(Ljava/lang/String;)V

    .line 386
    :goto_0
    sget-object v0, Lorg/ebookdroid/BookType;->FB2:Lorg/ebookdroid/BookType;

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 387
    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/foobnix/android/utils/TxtUtils;->encode1251(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/foobnix/dao2/FileMeta;->setPathTxt(Ljava/lang/String;)V

    goto :goto_1

    .line 389
    :cond_1
    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/foobnix/dao2/FileMeta;->setPathTxt(Ljava/lang/String;)V

    .line 392
    :goto_1
    sget p2, Lcom/foobnix/ui2/FileMetaCore;->STATE_BASIC:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/foobnix/dao2/FileMeta;->setState(Ljava/lang/Integer;)V

    return-void
.end method
