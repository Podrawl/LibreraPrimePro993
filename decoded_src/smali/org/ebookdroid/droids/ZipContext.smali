.class public Lorg/ebookdroid/droids/ZipContext;
.super Lorg/ebookdroid/droids/mupdf/codec/PdfContext;
.source "ZipContext.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Lorg/ebookdroid/droids/mupdf/codec/PdfContext;-><init>()V

    return-void
.end method


# virtual methods
.method public openDocumentInner(Ljava/lang/String;Ljava/lang/String;)Lorg/ebookdroid/core/codec/CodecDocument;
    .locals 7

    .line 21
    const-string v0, "ZipContext begin"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 24
    invoke-static {p1}, Lcom/foobnix/ext/CacheZipUtils;->isSingleAndSupportEntry(Ljava/lang/String;)Landroidx/core/util/Pair;

    move-result-object v0

    .line 25
    iget-object v1, v0, Landroidx/core/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const-string v2, "ZipContext"

    if-eqz v1, :cond_0

    .line 26
    const-string v1, "Singe archive entry"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 27
    new-instance v1, Lorg/ebookdroid/droids/Fb2Context;

    invoke-direct {v1}, Lorg/ebookdroid/droids/Fb2Context;-><init>()V

    .line 28
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Lorg/ebookdroid/droids/ZipContext;->getFileNameSalt(Ljava/lang/String;)J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v0, v0, Landroidx/core/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 29
    new-instance v3, Ljava/io/File;

    sget-object v4, Lcom/foobnix/ext/CacheZipUtils$CacheDir;->ZipApp:Lcom/foobnix/ext/CacheZipUtils$CacheDir;

    invoke-virtual {v4}, Lcom/foobnix/ext/CacheZipUtils$CacheDir;->getDir()Ljava/io/File;

    move-result-object v4

    invoke-direct {v3, v4, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    .line 31
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v3}, Lorg/ebookdroid/droids/ZipContext;->getFileNameSalt(Ljava/lang/String;)J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lorg/ebookdroid/droids/Fb2Context;->getCacheFileName(Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    .line 32
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    filled-new-array {v0, v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 33
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 34
    const-string p1, "FB2 cache exists"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v2, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 35
    invoke-virtual {v1, v0, p2}, Lorg/ebookdroid/droids/Fb2Context;->openDocumentInner(Ljava/lang/String;Ljava/lang/String;)Lorg/ebookdroid/core/codec/CodecDocument;

    move-result-object p1

    return-object p1

    .line 40
    :cond_0
    sget-object v0, Lcom/foobnix/ext/CacheZipUtils$CacheDir;->ZipApp:Lcom/foobnix/ext/CacheZipUtils$CacheDir;

    invoke-static {p1}, Lorg/ebookdroid/droids/ZipContext;->getFileNameSalt(Ljava/lang/String;)J

    move-result-wide v3

    invoke-static {p1, v0, v3, v4}, Lcom/foobnix/ext/CacheZipUtils;->extracIfNeed(Ljava/lang/String;Lcom/foobnix/ext/CacheZipUtils$CacheDir;J)Lcom/foobnix/ext/CacheZipUtils$UnZipRes;

    move-result-object p1

    iget-object p1, p1, Lcom/foobnix/ext/CacheZipUtils$UnZipRes;->unZipPath:Ljava/lang/String;

    .line 41
    invoke-static {p1}, Lcom/foobnix/pdf/info/ExtUtils;->isZip(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p1, 0x0

    return-object p1

    .line 45
    :cond_1
    invoke-static {p1}, Lorg/ebookdroid/BookType;->getCodecContextByPath(Ljava/lang/String;)Lorg/ebookdroid/core/codec/CodecContext;

    move-result-object v0

    .line 46
    const-string v1, "open"

    filled-new-array {v1, p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 47
    invoke-interface {v0, p1, p2}, Lorg/ebookdroid/core/codec/CodecContext;->openDocument(Ljava/lang/String;Ljava/lang/String;)Lorg/ebookdroid/core/codec/CodecDocument;

    move-result-object p1

    return-object p1
.end method
