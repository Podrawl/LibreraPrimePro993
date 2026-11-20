.class public Lorg/ebookdroid/droids/HtmlContext;
.super Lorg/ebookdroid/droids/mupdf/codec/PdfContext;
.source "HtmlContext.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Lorg/ebookdroid/droids/mupdf/codec/PdfContext;-><init>()V

    return-void
.end method


# virtual methods
.method public openDocumentInner(Ljava/lang/String;Ljava/lang/String;)Lorg/ebookdroid/core/codec/CodecDocument;
    .locals 2

    const/4 v0, 0x0

    .line 20
    :try_start_0
    invoke-virtual {p0, p1, p2, v0}, Lorg/ebookdroid/droids/HtmlContext;->openDocumentInnerForce(Ljava/lang/String;Ljava/lang/String;Z)Lorg/ebookdroid/core/codec/CodecDocument;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception v1

    .line 22
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    const/4 v0, 0x1

    .line 23
    invoke-virtual {p0, p1, p2, v0}, Lorg/ebookdroid/droids/HtmlContext;->openDocumentInnerForce(Ljava/lang/String;Ljava/lang/String;Z)Lorg/ebookdroid/core/codec/CodecDocument;

    move-result-object p1

    return-object p1
.end method

.method public openDocumentInnerForce(Ljava/lang/String;Ljava/lang/String;Z)Lorg/ebookdroid/core/codec/CodecDocument;
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 40
    :try_start_0
    sget-object v2, Lcom/foobnix/ext/CacheZipUtils;->CACHE_BOOK_DIR:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2, p3}, Lcom/foobnix/ext/HtmlExtractor;->extract(Ljava/lang/String;Ljava/lang/String;Z)Lcom/foobnix/ext/FooterNote;

    move-result-object p3

    .line 42
    iget-object p1, p3, Lcom/foobnix/ext/FooterNote;->path:Ljava/lang/String;

    .line 43
    iget-object v1, p3, Lcom/foobnix/ext/FooterNote;->notes:Ljava/util/Map;

    .line 44
    const-string p3, "new file name"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {p3, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p3

    .line 46
    new-array v2, v0, [Ljava/lang/Object;

    invoke-static {p3, v2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 49
    :goto_0
    new-instance p3, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;

    invoke-direct {p3, p0, v0, p1, p2}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;-><init>(Lorg/ebookdroid/droids/mupdf/codec/MuPdfContext;ILjava/lang/String;Ljava/lang/String;)V

    .line 50
    invoke-virtual {p3, v1}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;->setFootNotes(Ljava/util/Map;)V

    return-object p3
.end method
