.class public Lorg/ebookdroid/droids/EpubContext;
.super Lorg/ebookdroid/droids/mupdf/codec/PdfContext;
.source "EpubContext.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "EpubContext"


# instance fields
.field cacheFile:Ljava/io/File;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Lorg/ebookdroid/droids/mupdf/codec/PdfContext;-><init>()V

    return-void
.end method


# virtual methods
.method public getCacheFileName(Ljava/lang/String;)Ljava/io/File;
    .locals 5

    .line 31
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppSP;->hypenLang:Ljava/lang/String;

    const-string v1, "getCacheFileName"

    filled-new-array {v1, p1, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "EpubContext"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 32
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/foobnix/ext/CacheZipUtils;->CACHE_BOOK_DIR:Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 33
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->isReferenceMode:Z

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 34
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->isShowPageNumbers:Z

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 35
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->isShowFooterNotesInText:Z

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 36
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget v3, v3, Lcom/foobnix/model/AppState;->fullScreenMode:I

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 38
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v3

    iget v3, v3, Lcom/foobnix/pdf/info/model/BookCSS;->documentStyle:I

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 39
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/pdf/info/model/BookCSS;->isAutoHypens:Z

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 40
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->isBionicMode:Z

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 41
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v3

    iget-object v3, v3, Lcom/foobnix/model/AppSP;->hypenLang:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 42
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->enableImageScale:Z

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 43
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-wide v3, v3, Lcom/foobnix/model/AppState;->textReplacementHash:J

    invoke-virtual {p1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 44
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->isExperimental:Z

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 45
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, ".epub"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lorg/ebookdroid/droids/EpubContext;->cacheFile:Ljava/io/File;

    return-object v0
.end method

.method public getNotes(Ljava/lang/String;)Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 117
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lorg/ebookdroid/droids/EpubContext;->cacheFile:Ljava/io/File;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".json"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 118
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 119
    const-string v1, "getNotes cache"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 120
    invoke-static {v0}, Lcom/foobnix/pdf/info/JsonHelper;->fileToMap(Ljava/io/File;)Ljava/util/Map;

    move-result-object p1

    return-object p1

    .line 122
    :cond_0
    const-string v1, "getNotes extract"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 123
    invoke-static {}, Lcom/foobnix/ext/EpubExtractor;->get()Lcom/foobnix/ext/EpubExtractor;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/foobnix/ext/EpubExtractor;->getFooterNotes(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    .line 124
    invoke-static {v0, p1}, Lcom/foobnix/pdf/info/JsonHelper;->mapToFile(Ljava/io/File;Ljava/util/Map;)V

    .line 125
    const-string v1, "save notes to file"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-object p1
.end method

.method public openDocumentInner(Ljava/lang/String;Ljava/lang/String;)Lorg/ebookdroid/core/codec/CodecDocument;
    .locals 6

    .line 51
    const-string v0, "EpubContext"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 54
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isShowFooterNotesInText:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 55
    invoke-virtual {p0, p1}, Lorg/ebookdroid/droids/EpubContext;->getNotes(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    .line 56
    const-string v2, "footer-notes-extracted"

    new-array v3, v1, [Ljava/lang/Object;

    invoke-static {v2, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 58
    :goto_0
    iget-object v2, p0, Lorg/ebookdroid/droids/EpubContext;->cacheFile:Ljava/io/File;

    if-nez v2, :cond_1

    .line 59
    invoke-virtual {p0, p1}, Lorg/ebookdroid/droids/EpubContext;->getCacheFileName(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    iput-object v2, p0, Lorg/ebookdroid/droids/EpubContext;->cacheFile:Ljava/io/File;

    .line 62
    :cond_1
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/model/AppState;->isEnableTextReplacement:Z

    if-nez v2, :cond_2

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/pdf/info/model/BookCSS;->isAutoHypens:Z

    if-nez v2, :cond_2

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/model/AppState;->isReferenceMode:Z

    if-nez v2, :cond_2

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/model/AppState;->isShowFooterNotesInText:Z

    if-eqz v2, :cond_3

    :cond_2
    iget-object v2, p0, Lorg/ebookdroid/droids/EpubContext;->cacheFile:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_3

    .line 63
    iget-object v2, p0, Lorg/ebookdroid/droids/EpubContext;->cacheFile:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2, v0}, Lcom/foobnix/ext/EpubExtractor;->proccessHypens(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    .line 66
    :cond_3
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/model/AppState;->isEnableTextReplacement:Z

    if-nez v2, :cond_5

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/pdf/info/model/BookCSS;->isAutoHypens:Z

    if-nez v2, :cond_5

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/model/AppState;->isReferenceMode:Z

    if-nez v2, :cond_5

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/model/AppState;->isShowFooterNotesInText:Z

    if-eqz v2, :cond_4

    goto :goto_1

    :cond_4
    move-object v2, p1

    goto :goto_2

    :cond_5
    :goto_1
    iget-object v2, p0, Lorg/ebookdroid/droids/EpubContext;->cacheFile:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    .line 68
    :goto_2
    sget-boolean v3, Lcom/foobnix/pdf/info/AppsConfig;->IS_LOG:Z

    if-eqz v3, :cond_7

    .line 69
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lorg/ebookdroid/droids/EpubContext;->cacheFile:Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "-source"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 71
    :try_start_0
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-nez v4, :cond_6

    .line 72
    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .line 73
    new-instance v4, Lnet/lingala/zip4j/ZipFile;

    invoke-direct {v4, v2}, Lnet/lingala/zip4j/ZipFile;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lnet/lingala/zip4j/ZipFile;->extractAll(Ljava/lang/String;)V

    .line 74
    const-string v4, "EpubContext unzip all"

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v4, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 78
    :cond_6
    const-string v3, "EpubContext open"

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_0
    .catch Lnet/lingala/zip4j/exception/ZipException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    move-exception v3

    .line 80
    new-array v4, v1, [Ljava/lang/Object;

    invoke-static {v3, v4}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 85
    :cond_7
    :goto_3
    new-instance v3, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;

    invoke-direct {v3, p0, v1, v2, p2}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;-><init>(Lorg/ebookdroid/droids/mupdf/codec/MuPdfContext;ILjava/lang/String;Ljava/lang/String;)V

    .line 86
    iput-object v2, v3, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->cacheFilename:Ljava/lang/String;

    if-eqz v0, :cond_8

    .line 89
    invoke-virtual {v3, v0}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->setFootNotes(Ljava/util/Map;)V

    .line 92
    :cond_8
    new-instance p2, Lorg/ebookdroid/droids/EpubContext$1;

    const-string v0, "@T openDocument"

    invoke-direct {p2, p0, v0, v3, p1}, Lorg/ebookdroid/droids/EpubContext$1;-><init>(Lorg/ebookdroid/droids/EpubContext;Ljava/lang/String;Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 109
    invoke-virtual {p2, p1}, Ljava/lang/Thread;->setPriority(I)V

    .line 110
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    return-object v3
.end method
