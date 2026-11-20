.class public Lcom/foobnix/ext/PdfExtract;
.super Ljava/lang/Object;
.source "PdfExtract.java"


# static fields
.field public static SUBJECT_LIMIT:I = 0xc8


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getBookMetaInformation(Ljava/lang/String;)Lcom/foobnix/ext/EbookMeta;
    .locals 6

    .line 30
    const-string v0, ""

    new-instance v1, Lorg/ebookdroid/droids/mupdf/codec/PdfContext;

    invoke-direct {v1}, Lorg/ebookdroid/droids/mupdf/codec/PdfContext;-><init>()V

    .line 33
    :try_start_0
    invoke-virtual {v1, p0, v0}, Lorg/ebookdroid/droids/mupdf/codec/PdfContext;->openDocument(Ljava/lang/String;Ljava/lang/String;)Lorg/ebookdroid/core/codec/CodecDocument;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v1, :cond_0

    .line 39
    invoke-static {}, Lcom/foobnix/ext/EbookMeta;->Empty()Lcom/foobnix/ext/EbookMeta;

    move-result-object p0

    return-object p0

    .line 41
    :cond_0
    invoke-interface {v1}, Lorg/ebookdroid/core/codec/CodecDocument;->getBookAuthor()Ljava/lang/String;

    move-result-object v2

    .line 42
    invoke-static {v2}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 43
    const-string v3, " &"

    const-string v4, ","

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    .line 45
    :cond_1
    new-instance v3, Lcom/foobnix/ext/EbookMeta;

    invoke-interface {v1}, Lorg/ebookdroid/core/codec/CodecDocument;->getBookTitle()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4, v2}, Lcom/foobnix/ext/EbookMeta;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 46
    invoke-interface {v1}, Lorg/ebookdroid/core/codec/CodecDocument;->getPageCount()I

    move-result v2

    invoke-virtual {v3, v2}, Lcom/foobnix/ext/EbookMeta;->setPagesCount(I)V

    .line 47
    const-string v2, "info:Keywords"

    invoke-interface {v1, v2}, Lorg/ebookdroid/core/codec/CodecDocument;->getMeta(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcom/foobnix/ext/EbookMeta;->setKeywords(Ljava/lang/String;)V

    .line 48
    const-string v2, "info:Subject"

    invoke-interface {v1, v2}, Lorg/ebookdroid/core/codec/CodecDocument;->getMeta(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 49
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    goto :goto_0

    :cond_2
    const/4 v4, 0x0

    :goto_0
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v2, v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v5, "subjectLikeGenre"

    invoke-static {v5, v4}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    if-eqz v2, :cond_4

    .line 50
    const-string v4, ";"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_3

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    sget v5, Lcom/foobnix/ext/PdfExtract;->SUBJECT_LIMIT:I

    if-gt v4, v5, :cond_4

    .line 51
    :cond_3
    invoke-virtual {v3, v2}, Lcom/foobnix/ext/EbookMeta;->setGenre(Ljava/lang/String;)V

    .line 53
    :cond_4
    const-string v2, "info:CreationDate"

    invoke-interface {v1, v2}, Lorg/ebookdroid/core/codec/CodecDocument;->getMeta(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcom/foobnix/ext/EbookMeta;->setYear(Ljava/lang/String;)V

    .line 54
    const-string v2, "info:Publisher"

    invoke-interface {v1, v2}, Lorg/ebookdroid/core/codec/CodecDocument;->getMeta(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/foobnix/ext/EbookMeta;->setPublisher(Ljava/lang/String;)V

    .line 55
    const-string v4, "info:ISBN"

    invoke-interface {v1, v4}, Lorg/ebookdroid/core/codec/CodecDocument;->getMeta(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/foobnix/ext/EbookMeta;->setIsbn(Ljava/lang/String;)V

    .line 56
    invoke-interface {v1, v2}, Lorg/ebookdroid/core/codec/CodecDocument;->getMeta(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "info:EBX_PUBLISHER"

    invoke-interface {v1, v4}, Lorg/ebookdroid/core/codec/CodecDocument;->getMeta(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    filled-new-array {v2, v4}, [Ljava/lang/Object;

    move-result-object v2

    const-string v4, " "

    invoke-static {v4, v2}, Lcom/foobnix/android/utils/TxtUtils;->joinTrim(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcom/foobnix/ext/EbookMeta;->setPublisher(Ljava/lang/String;)V

    .line 57
    const-string v2, "info:Sequence"

    invoke-interface {v1, v2}, Lorg/ebookdroid/core/codec/CodecDocument;->getMeta(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "info:Seria"

    invoke-interface {v1, v5}, Lorg/ebookdroid/core/codec/CodecDocument;->getMeta(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    filled-new-array {v2, v5}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v4, v2}, Lcom/foobnix/android/utils/TxtUtils;->joinTrim(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcom/foobnix/ext/EbookMeta;->setSequence(Ljava/lang/String;)V

    .line 59
    const-string v2, "untitled"

    invoke-virtual {v3}, Lcom/foobnix/ext/EbookMeta;->getTitle()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 60
    invoke-virtual {v3, v0}, Lcom/foobnix/ext/EbookMeta;->setTitle(Ljava/lang/String;)V

    .line 63
    :cond_5
    const-string v0, "info:Edition"

    invoke-interface {v1, v0}, Lorg/ebookdroid/core/codec/CodecDocument;->getMeta(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 64
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 65
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3}, Lcom/foobnix/ext/EbookMeta;->getTitle()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " - "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " ed."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/foobnix/ext/EbookMeta;->setTitle(Ljava/lang/String;)V

    .line 68
    :cond_6
    invoke-virtual {v3}, Lcom/foobnix/ext/EbookMeta;->getAuthor()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3}, Lcom/foobnix/ext/EbookMeta;->getTitle()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v0, v2, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "PdfExtract"

    invoke-static {v0, p0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 69
    invoke-interface {v1}, Lorg/ebookdroid/core/codec/CodecDocument;->recycle()V

    return-object v3

    :catch_0
    move-exception v0

    .line 35
    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 36
    invoke-static {}, Lcom/foobnix/ext/EbookMeta;->Empty()Lcom/foobnix/ext/EbookMeta;

    move-result-object p0

    return-object p0
.end method

.method public static getBookOverview(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 14
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 15
    new-instance v1, Lorg/ebookdroid/droids/mupdf/codec/PdfContext;

    invoke-direct {v1}, Lorg/ebookdroid/droids/mupdf/codec/PdfContext;-><init>()V

    .line 16
    const-string v2, ""

    invoke-virtual {v1, p0, v2}, Lorg/ebookdroid/droids/mupdf/codec/PdfContext;->openDocument(Ljava/lang/String;Ljava/lang/String;)Lorg/ebookdroid/core/codec/CodecDocument;

    move-result-object p0

    .line 18
    const-string v1, "info:Annotation"

    invoke-interface {p0, v1}, Lorg/ebookdroid/core/codec/CodecDocument;->getMeta(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 19
    const-string v1, "info:Description"

    invoke-interface {p0, v1}, Lorg/ebookdroid/core/codec/CodecDocument;->getMeta(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 21
    const-string v1, "info:Subject"

    invoke-interface {p0, v1}, Lorg/ebookdroid/core/codec/CodecDocument;->getMeta(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 22
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    sget v2, Lcom/foobnix/ext/PdfExtract;->SUBJECT_LIMIT:I

    if-le v1, v2, :cond_0

    .line 23
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 26
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
