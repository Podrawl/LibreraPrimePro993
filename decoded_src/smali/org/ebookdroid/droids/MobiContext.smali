.class public Lorg/ebookdroid/droids/MobiContext;
.super Lorg/ebookdroid/droids/mupdf/codec/PdfContext;
.source "MobiContext.java"


# instance fields
.field cacheFile:Ljava/io/File;

.field fileNameEpub:Ljava/lang/String;

.field public originalHashCode:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 20
    invoke-direct {p0}, Lorg/ebookdroid/droids/mupdf/codec/PdfContext;-><init>()V

    const/4 v0, 0x0

    .line 22
    iput-object v0, p0, Lorg/ebookdroid/droids/MobiContext;->fileNameEpub:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getCacheFileName(Ljava/lang/String;)Ljava/io/File;
    .locals 3

    .line 29
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/pdf/info/model/BookCSS;->isAutoHypens:Z

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppSP;->hypenLang:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p1

    iput p1, p0, Lorg/ebookdroid/droids/MobiContext;->originalHashCode:I

    .line 30
    new-instance p1, Ljava/io/File;

    sget-object v0, Lcom/foobnix/ext/CacheZipUtils;->CACHE_BOOK_DIR:Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Lorg/ebookdroid/droids/MobiContext;->originalHashCode:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lorg/ebookdroid/droids/MobiContext;->originalHashCode:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".epub"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object p1, p0, Lorg/ebookdroid/droids/MobiContext;->cacheFile:Ljava/io/File;

    return-object p1
.end method

.method public openDocumentInner(Ljava/lang/String;Ljava/lang/String;)Lorg/ebookdroid/core/codec/CodecDocument;
    .locals 6

    .line 37
    const-string v0, "MobiContext"

    filled-new-array {v0, p1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Context"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 39
    sget-boolean v0, Lcom/foobnix/pdf/info/AppsConfig;->IS_LOG:Z

    const/4 v2, 0x0

    if-nez v0, :cond_0

    iget-object v0, p0, Lorg/ebookdroid/droids/MobiContext;->cacheFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 40
    iget-object p1, p0, Lorg/ebookdroid/droids/MobiContext;->cacheFile:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/ebookdroid/droids/MobiContext;->fileNameEpub:Ljava/lang/String;

    .line 41
    const-string v0, "MobiContext cache"

    filled-new-array {v0, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    goto :goto_1

    .line 45
    :cond_0
    :try_start_0
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/pdf/info/model/BookCSS;->isAutoHypens:Z

    if-eqz v0, :cond_1

    const-string v0, "temp"

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    goto :goto_0

    :cond_1
    iget v0, p0, Lorg/ebookdroid/droids/MobiContext;->originalHashCode:I

    .line 47
    :goto_0
    sget-object v3, Lcom/foobnix/ext/CacheZipUtils;->CACHE_BOOK_DIR:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {p1, v3, v4}, Lcom/foobnix/ext/MobiExtract;->extract(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/foobnix/ext/FooterNote;

    move-result-object p1

    .line 48
    iget-object v3, p1, Lcom/foobnix/ext/FooterNote;->path:Ljava/lang/String;

    iput-object v3, p0, Lorg/ebookdroid/droids/MobiContext;->fileNameEpub:Ljava/lang/String;

    .line 49
    const-string v3, "MobiContext outName"

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object p1, p1, Lcom/foobnix/ext/FooterNote;->path:Ljava/lang/String;

    filled-new-array {v3, v0, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 50
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object p1

    iget-boolean p1, p1, Lcom/foobnix/pdf/info/model/BookCSS;->isAutoHypens:Z

    if-eqz p1, :cond_2

    .line 52
    iget-object p1, p0, Lorg/ebookdroid/droids/MobiContext;->fileNameEpub:Ljava/lang/String;

    iget-object v0, p0, Lorg/ebookdroid/droids/MobiContext;->cacheFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x0

    invoke-static {p1, v0, v3}, Lcom/foobnix/ext/EpubExtractor;->proccessHypens(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    .line 53
    iget-object p1, p0, Lorg/ebookdroid/droids/MobiContext;->cacheFile:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lorg/ebookdroid/droids/MobiContext;->fileNameEpub:Ljava/lang/String;

    .line 55
    :cond_2
    const-string p1, "MobiContext extract"

    iget-object v0, p0, Lorg/ebookdroid/droids/MobiContext;->fileNameEpub:Ljava/lang/String;

    filled-new-array {p1, v0}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 58
    new-array v0, v2, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 62
    :goto_1
    new-instance p1, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;

    iget-object v0, p0, Lorg/ebookdroid/droids/MobiContext;->fileNameEpub:Ljava/lang/String;

    invoke-direct {p1, p0, v2, v0, p2}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;-><init>(Lorg/ebookdroid/droids/mupdf/codec/MuPdfContext;ILjava/lang/String;Ljava/lang/String;)V

    .line 64
    new-instance p2, Ljava/io/File;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lorg/ebookdroid/droids/MobiContext;->cacheFile:Ljava/io/File;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".json"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 65
    invoke-virtual {p2}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 66
    invoke-static {p2}, Lcom/foobnix/pdf/info/JsonHelper;->fileToMap(Ljava/io/File;)Ljava/util/Map;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->setFootNotes(Ljava/util/Map;)V

    .line 67
    const-string v0, "Load notes from file"

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {v0, p2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    goto :goto_2

    .line 70
    :cond_3
    new-instance v0, Lorg/ebookdroid/droids/MobiContext$1;

    const-string v1, "@T mobi set footernotes"

    invoke-direct {v0, p0, v1, p1, p2}, Lorg/ebookdroid/droids/MobiContext$1;-><init>(Lorg/ebookdroid/droids/MobiContext;Ljava/lang/String;Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;Ljava/io/File;)V

    .line 95
    invoke-virtual {v0}, Lorg/ebookdroid/droids/MobiContext$1;->start()V

    :goto_2
    return-object p1
.end method
