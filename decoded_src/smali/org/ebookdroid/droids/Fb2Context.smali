.class public Lorg/ebookdroid/droids/Fb2Context;
.super Lorg/ebookdroid/droids/mupdf/codec/PdfContext;
.source "Fb2Context.java"


# instance fields
.field cacheFile:Ljava/io/File;

.field muPdfDocument:Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Lorg/ebookdroid/droids/mupdf/codec/PdfContext;-><init>()V

    return-void
.end method


# virtual methods
.method public getCacheFileName(Ljava/lang/String;)Ljava/io/File;
    .locals 3

    .line 24
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 25
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isShowFooterNotesInText:Z

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 26
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/pdf/info/model/BookCSS;->isAutoHypens:Z

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 27
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppSP;->hypenLang:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 28
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isBionicMode:Z

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 29
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->enableImageScale:Z

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 30
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppSP;->isDouble:Z

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 32
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/pdf/info/model/BookCSS;->documentStyle:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 33
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/pdf/info/model/BookCSS;->isCapitalLetter:Z

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 34
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/foobnix/ext/CacheZipUtils;->CACHE_BOOK_DIR:Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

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

    iput-object v0, p0, Lorg/ebookdroid/droids/Fb2Context;->cacheFile:Ljava/io/File;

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

    .line 100
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lorg/ebookdroid/droids/Fb2Context;->cacheFile:Ljava/io/File;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".json"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 101
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 102
    invoke-static {v0}, Lcom/foobnix/pdf/info/JsonHelper;->fileToMap(Ljava/io/File;)Ljava/util/Map;

    move-result-object p1

    return-object p1

    .line 104
    :cond_0
    invoke-static {}, Lcom/foobnix/ext/Fb2Extractor;->get()Lcom/foobnix/ext/Fb2Extractor;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/foobnix/ext/Fb2Extractor;->getFooterNotes(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    .line 105
    invoke-static {v0, p1}, Lcom/foobnix/pdf/info/JsonHelper;->mapToFile(Ljava/io/File;Ljava/util/Map;)V

    .line 106
    const-string v1, "save notes to file"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-object p1
.end method

.method public openDocumentInner(Ljava/lang/String;Ljava/lang/String;)Lorg/ebookdroid/core/codec/CodecDocument;
    .locals 5

    .line 42
    iget-object v0, p0, Lorg/ebookdroid/droids/Fb2Context;->cacheFile:Ljava/io/File;

    if-nez v0, :cond_0

    .line 43
    invoke-virtual {p0, p1}, Lorg/ebookdroid/droids/Fb2Context;->getCacheFileName(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    iput-object v0, p0, Lorg/ebookdroid/droids/Fb2Context;->cacheFile:Ljava/io/File;

    .line 48
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isShowFooterNotesInText:Z

    if-eqz v0, :cond_1

    .line 49
    invoke-virtual {p0, p1}, Lorg/ebookdroid/droids/Fb2Context;->getNotes(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 53
    :goto_0
    iget-object v1, p0, Lorg/ebookdroid/droids/Fb2Context;->cacheFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    .line 54
    iget-object v1, p0, Lorg/ebookdroid/droids/Fb2Context;->cacheFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    .line 56
    :cond_2
    iget-object v1, p0, Lorg/ebookdroid/droids/Fb2Context;->cacheFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    .line 57
    invoke-static {}, Lcom/foobnix/ext/Fb2Extractor;->get()Lcom/foobnix/ext/Fb2Extractor;

    move-result-object v3

    invoke-virtual {v3, p1, v1, v2, v0}, Lcom/foobnix/ext/Fb2Extractor;->convert(Ljava/lang/String;Ljava/lang/String;ZLjava/util/Map;)Z

    .line 58
    const-string v3, "to"

    filled-new-array {p1, v3, v1}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "Fb2Context create"

    invoke-static {v4, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 61
    :goto_1
    const-string v3, "Fb2Context open"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 64
    :try_start_0
    new-instance v3, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;

    invoke-direct {v3, p0, v2, v1, p2}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;-><init>(Lorg/ebookdroid/droids/mupdf/codec/MuPdfContext;ILjava/lang/String;Ljava/lang/String;)V

    iput-object v3, p0, Lorg/ebookdroid/droids/Fb2Context;->muPdfDocument:Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;

    .line 65
    invoke-virtual {v3}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->getPageCount()I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v3

    .line 67
    new-array v4, v2, [Ljava/lang/Object;

    invoke-static {v3, v4}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 68
    const-string v3, "Fb2Context Fix XML true"

    new-array v4, v2, [Ljava/lang/Object;

    invoke-static {v3, v4}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 69
    iget-object v3, p0, Lorg/ebookdroid/droids/Fb2Context;->cacheFile:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 70
    iget-object v3, p0, Lorg/ebookdroid/droids/Fb2Context;->cacheFile:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 72
    :cond_3
    invoke-static {}, Lcom/foobnix/ext/Fb2Extractor;->get()Lcom/foobnix/ext/Fb2Extractor;

    move-result-object v3

    const/4 v4, 0x1

    invoke-virtual {v3, p1, v1, v4, v0}, Lcom/foobnix/ext/Fb2Extractor;->convert(Ljava/lang/String;Ljava/lang/String;ZLjava/util/Map;)Z

    .line 73
    const-string v3, "Fb2Context create 2"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 74
    new-instance v3, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;

    invoke-direct {v3, p0, v2, v1, p2}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;-><init>(Lorg/ebookdroid/droids/mupdf/codec/MuPdfContext;ILjava/lang/String;Ljava/lang/String;)V

    iput-object v3, p0, Lorg/ebookdroid/droids/Fb2Context;->muPdfDocument:Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;

    :goto_2
    if-eqz v0, :cond_4

    .line 78
    iget-object p1, p0, Lorg/ebookdroid/droids/Fb2Context;->muPdfDocument:Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;

    invoke-virtual {p1, v0}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->setFootNotes(Ljava/util/Map;)V

    goto :goto_3

    .line 80
    :cond_4
    new-instance p2, Lorg/ebookdroid/droids/Fb2Context$1;

    const-string v0, "@T fb2 set footnotes"

    invoke-direct {p2, p0, v0, p1}, Lorg/ebookdroid/droids/Fb2Context$1;-><init>(Lorg/ebookdroid/droids/Fb2Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 92
    invoke-virtual {p2}, Lorg/ebookdroid/droids/Fb2Context$1;->start()V

    .line 95
    :goto_3
    iget-object p1, p0, Lorg/ebookdroid/droids/Fb2Context;->muPdfDocument:Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;

    return-object p1
.end method
