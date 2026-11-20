.class public Lcom/foobnix/ext/DjvuExtract;
.super Ljava/lang/Object;
.source "DjvuExtract.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getBookMetaInformation(Ljava/lang/String;)Lcom/foobnix/ext/EbookMeta;
    .locals 5

    .line 30
    new-instance v0, Lorg/ebookdroid/droids/djvu/codec/DjvuContext;

    invoke-direct {v0}, Lorg/ebookdroid/droids/djvu/codec/DjvuContext;-><init>()V

    .line 33
    :try_start_0
    const-string v1, ""

    invoke-virtual {v0, p0, v1}, Lorg/ebookdroid/droids/djvu/codec/DjvuContext;->openDocument(Ljava/lang/String;Ljava/lang/String;)Lorg/ebookdroid/core/codec/CodecDocument;

    move-result-object v0

    if-nez v0, :cond_0

    .line 35
    invoke-static {}, Lcom/foobnix/ext/EbookMeta;->Empty()Lcom/foobnix/ext/EbookMeta;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 41
    :cond_0
    new-instance v1, Lcom/foobnix/ext/EbookMeta;

    invoke-interface {v0}, Lorg/ebookdroid/core/codec/CodecDocument;->getBookTitle()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0}, Lorg/ebookdroid/core/codec/CodecDocument;->getBookAuthor()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/foobnix/ext/EbookMeta;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 42
    invoke-interface {v0}, Lorg/ebookdroid/core/codec/CodecDocument;->getPageCount()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/foobnix/ext/EbookMeta;->setPagesCount(I)V

    .line 43
    const-string v2, "keywords"

    invoke-interface {v0, v2}, Lorg/ebookdroid/core/codec/CodecDocument;->getMeta(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/foobnix/ext/EbookMeta;->setKeywords(Ljava/lang/String;)V

    .line 44
    const-string v2, "sequence"

    invoke-interface {v0, v2}, Lorg/ebookdroid/core/codec/CodecDocument;->getMeta(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "seria"

    invoke-interface {v0, v3}, Lorg/ebookdroid/core/codec/CodecDocument;->getMeta(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, " "

    invoke-static {v3, v2}, Lcom/foobnix/android/utils/TxtUtils;->joinTrim(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/foobnix/ext/EbookMeta;->setSequence(Ljava/lang/String;)V

    .line 45
    const-string v2, "subject"

    invoke-interface {v0, v2}, Lorg/ebookdroid/core/codec/CodecDocument;->getMeta(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "subjects"

    invoke-interface {v0, v4}, Lorg/ebookdroid/core/codec/CodecDocument;->getMeta(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    filled-new-array {v2, v4}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/foobnix/android/utils/TxtUtils;->joinTrim(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/foobnix/ext/EbookMeta;->setGenre(Ljava/lang/String;)V

    .line 46
    const-string/jumbo v2, "year"

    invoke-interface {v0, v2}, Lorg/ebookdroid/core/codec/CodecDocument;->getMeta(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/foobnix/ext/EbookMeta;->setYear(Ljava/lang/String;)V

    .line 47
    const-string v2, "publisher"

    invoke-interface {v0, v2}, Lorg/ebookdroid/core/codec/CodecDocument;->getMeta(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/foobnix/ext/EbookMeta;->setPublisher(Ljava/lang/String;)V

    .line 48
    const-string v2, "isbn"

    invoke-interface {v0, v2}, Lorg/ebookdroid/core/codec/CodecDocument;->getMeta(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/foobnix/ext/EbookMeta;->setIsbn(Ljava/lang/String;)V

    .line 49
    const-string v2, "Language"

    invoke-interface {v0, v2}, Lorg/ebookdroid/core/codec/CodecDocument;->getMeta(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/foobnix/ext/EbookMeta;->setLang(Ljava/lang/String;)V

    .line 50
    const-string v2, "Edition"

    invoke-interface {v0, v2}, Lorg/ebookdroid/core/codec/CodecDocument;->getMeta(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 51
    invoke-static {v2}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 52
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Lcom/foobnix/ext/EbookMeta;->getTitle()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " - "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " ed."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/foobnix/ext/EbookMeta;->setTitle(Ljava/lang/String;)V

    .line 54
    :cond_1
    invoke-virtual {v1}, Lcom/foobnix/ext/EbookMeta;->getAuthor()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Lcom/foobnix/ext/EbookMeta;->getTitle()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Lcom/foobnix/ext/EbookMeta;->getPagesCount()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v2, v3, v4, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v2, "DjvuExtract"

    invoke-static {v2, p0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 55
    invoke-interface {v0}, Lorg/ebookdroid/core/codec/CodecDocument;->recycle()V

    return-object v1

    :catch_0
    move-exception p0

    const/4 v0, 0x0

    .line 38
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 39
    invoke-static {}, Lcom/foobnix/ext/EbookMeta;->Empty()Lcom/foobnix/ext/EbookMeta;

    move-result-object p0

    return-object p0
.end method

.method public static getBookOverview(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 13
    const-string v0, ""

    :try_start_0
    new-instance v1, Lorg/ebookdroid/droids/djvu/codec/DjvuContext;

    invoke-direct {v1}, Lorg/ebookdroid/droids/djvu/codec/DjvuContext;-><init>()V

    .line 14
    invoke-virtual {v1, p0, v0}, Lorg/ebookdroid/droids/djvu/codec/DjvuContext;->openDocument(Ljava/lang/String;Ljava/lang/String;)Lorg/ebookdroid/core/codec/CodecDocument;

    move-result-object p0

    .line 15
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 17
    const-string v2, "annotation"

    invoke-interface {p0, v2}, Lorg/ebookdroid/core/codec/CodecDocument;->getMeta(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 18
    const-string v2, "Description"

    invoke-interface {p0, v2}, Lorg/ebookdroid/core/codec/CodecDocument;->getMeta(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 19
    const-string v2, "summary"

    invoke-interface {p0, v2}, Lorg/ebookdroid/core/codec/CodecDocument;->getMeta(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 20
    const-string v2, "comment"

    invoke-interface {p0, v2}, Lorg/ebookdroid/core/codec/CodecDocument;->getMeta(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 22
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    const/4 v1, 0x0

    .line 24
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-object v0
.end method
