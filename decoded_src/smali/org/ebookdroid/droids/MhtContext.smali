.class public Lorg/ebookdroid/droids/MhtContext;
.super Lorg/ebookdroid/droids/mupdf/codec/PdfContext;
.source "MhtContext.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Lorg/ebookdroid/droids/mupdf/codec/PdfContext;-><init>()V

    return-void
.end method


# virtual methods
.method public openDocumentInner(Ljava/lang/String;Ljava/lang/String;)Lorg/ebookdroid/core/codec/CodecDocument;
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 21
    :try_start_0
    sget-object v2, Lcom/foobnix/ext/CacheZipUtils;->CACHE_BOOK_DIR:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Lcom/foobnix/ext/HtmlExtractor;->extractMht(Ljava/lang/String;Ljava/lang/String;)Lcom/foobnix/ext/FooterNote;

    move-result-object v2

    .line 22
    iget-object p1, v2, Lcom/foobnix/ext/FooterNote;->path:Ljava/lang/String;

    .line 23
    iget-object v1, v2, Lcom/foobnix/ext/FooterNote;->notes:Ljava/util/Map;

    .line 24
    const-string v2, "new file name"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 26
    new-array v3, v0, [Ljava/lang/Object;

    invoke-static {v2, v3}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 29
    :goto_0
    new-instance v2, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;

    invoke-direct {v2, p0, v0, p1, p2}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;-><init>(Lorg/ebookdroid/droids/mupdf/codec/MuPdfContext;ILjava/lang/String;Ljava/lang/String;)V

    .line 30
    invoke-virtual {v2, v1}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->setFootNotes(Ljava/util/Map;)V

    return-object v2
.end method
