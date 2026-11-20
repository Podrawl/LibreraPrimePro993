.class public Lorg/ebookdroid/droids/CbrContext;
.super Lorg/ebookdroid/droids/mupdf/codec/PdfContext;
.source "CbrContext.java"


# instance fields
.field cacheFile:Ljava/io/File;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Lorg/ebookdroid/droids/mupdf/codec/PdfContext;-><init>()V

    return-void
.end method


# virtual methods
.method public getCacheFileName(Ljava/lang/String;)Ljava/io/File;
    .locals 3

    .line 22
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/foobnix/ext/CacheZipUtils;->CACHE_BOOK_DIR:Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, ".cbz"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lorg/ebookdroid/droids/CbrContext;->cacheFile:Ljava/io/File;

    return-object v0
.end method

.method public openDocumentInner(Ljava/lang/String;Ljava/lang/String;)Lorg/ebookdroid/core/codec/CodecDocument;
    .locals 4

    .line 29
    iget-object v0, p0, Lorg/ebookdroid/droids/CbrContext;->cacheFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 30
    const-string v0, "Type no cache file"

    new-array v2, v1, [Ljava/lang/Object;

    invoke-static {v0, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 33
    :try_start_0
    invoke-static {p1}, Lcom/foobnix/ext/CbzCbrExtractor;->isZip(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 34
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    iget-object p1, p0, Lorg/ebookdroid/droids/CbrContext;->cacheFile:Ljava/io/File;

    invoke-static {v0, p1}, Lcom/foobnix/ext/CacheZipUtils;->copyFile(Ljava/io/File;Ljava/io/File;)V

    goto :goto_1

    .line 37
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/foobnix/ext/CacheZipUtils;->CACHE_BOOK_DIR:Ljava/io/File;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/CBR_"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 39
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 40
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 43
    :try_start_1
    invoke-static {p1, v0}, Lcom/github/junrar/Junrar;->extract(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    :try_end_1
    .catch Ljava/lang/OutOfMemoryError; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_0
    move-exception p1

    .line 45
    :try_start_2
    new-array v3, v1, [Ljava/lang/Object;

    invoke-static {p1, v3}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 48
    :goto_0
    iget-object p1, p0, Lorg/ebookdroid/droids/CbrContext;->cacheFile:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/foobnix/ext/CacheZipUtils;->zipFolder(Ljava/lang/String;Ljava/lang/String;)V

    .line 50
    invoke-static {v2}, Lcom/foobnix/ext/CacheZipUtils;->deleteDir(Ljava/io/File;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_1

    :catch_1
    move-exception p1

    .line 54
    new-array v0, v1, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 58
    :cond_1
    :goto_1
    new-instance p1, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;

    iget-object v0, p0, Lorg/ebookdroid/droids/CbrContext;->cacheFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, p0, v1, v0, p2}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;-><init>(Lorg/ebookdroid/droids/mupdf/codec/MuPdfContext;ILjava/lang/String;Ljava/lang/String;)V

    return-object p1
.end method
