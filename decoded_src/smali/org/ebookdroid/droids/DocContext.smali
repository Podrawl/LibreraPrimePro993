.class public Lorg/ebookdroid/droids/DocContext;
.super Lorg/ebookdroid/droids/mupdf/codec/PdfContext;
.source "DocContext.java"


# static fields
.field public static EXT_DOC_HTML:Ljava/lang/String; = ".doc.html"


# instance fields
.field cacheFile:Ljava/io/File;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Lorg/ebookdroid/droids/mupdf/codec/PdfContext;-><init>()V

    return-void
.end method


# virtual methods
.method public getCacheFileName(Ljava/lang/String;)Ljava/io/File;
    .locals 3

    .line 33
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

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppSP;->isDouble:Z

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isAccurateFontSize:Z

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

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

    sget-object v2, Lorg/ebookdroid/droids/DocContext;->EXT_DOC_HTML:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lorg/ebookdroid/droids/DocContext;->cacheFile:Ljava/io/File;

    return-object v0
.end method

.method public openDocumentInner(Ljava/lang/String;Ljava/lang/String;)Lorg/ebookdroid/core/codec/CodecDocument;
    .locals 9

    .line 40
    invoke-static {p1}, Lcom/foobnix/ext/CbzCbrExtractor;->isDoc(Ljava/lang/String;)Z

    move-result v0

    .line 41
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "isDOC"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    if-nez v0, :cond_0

    .line 43
    new-instance v0, Lorg/ebookdroid/droids/TxtContext;

    invoke-direct {v0}, Lorg/ebookdroid/droids/TxtContext;-><init>()V

    invoke-virtual {v0, p1, p2}, Lorg/ebookdroid/droids/TxtContext;->openDocumentInner(Ljava/lang/String;Ljava/lang/String;)Lorg/ebookdroid/core/codec/CodecDocument;

    move-result-object p1

    return-object p1

    .line 46
    :cond_0
    iget-object v0, p0, Lorg/ebookdroid/droids/DocContext;->cacheFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2

    .line 47
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lorg/ebookdroid/droids/DocContext;->cacheFile:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ".tmp"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 48
    invoke-static {p1, v0}, Lcom/foobnix/libmobi/LibMobi;->convertDocToHtml(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 49
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "convertDocToHtml"

    invoke-static {v4, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    if-nez v2, :cond_1

    .line 51
    new-instance v0, Lorg/ebookdroid/droids/RtfContext;

    invoke-direct {v0}, Lorg/ebookdroid/droids/RtfContext;-><init>()V

    invoke-virtual {v0, p1, p2}, Lorg/ebookdroid/droids/RtfContext;->openDocumentInner(Ljava/lang/String;Ljava/lang/String;)Lorg/ebookdroid/core/codec/CodecDocument;

    move-result-object p1

    return-object p1

    .line 56
    :cond_1
    :try_start_0
    new-instance p1, Ljava/io/FileInputStream;

    invoke-direct {p1, v0}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 57
    new-instance v4, Ljava/io/BufferedOutputStream;

    new-instance v0, Ljava/io/FileOutputStream;

    iget-object v2, p0, Lorg/ebookdroid/droids/DocContext;->cacheFile:Ljava/io/File;

    invoke-direct {v0, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v4, v0}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 59
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppSP;->hypenLang:Ljava/lang/String;

    invoke-static {v0}, Lcom/foobnix/hypen/HypenUtils;->applyLanguage(Ljava/lang/String;)V

    .line 60
    new-instance v2, Ljava/io/InputStreamReader;

    invoke-direct {v2, p1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v2 .. v8}, Lcom/foobnix/ext/Fb2Extractor;->generateHyphenFileEpub(Ljava/io/InputStreamReader;Ljava/util/Map;Ljava/io/OutputStream;Ljava/lang/String;Ljava/util/Map;ILjava/util/List;)V

    .line 61
    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V

    .line 62
    invoke-virtual {p1}, Ljava/io/FileInputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    move-object p1, v0

    .line 65
    new-array v0, v1, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 71
    :cond_2
    :goto_0
    new-instance p1, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;

    iget-object v0, p0, Lorg/ebookdroid/droids/DocContext;->cacheFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, p0, v1, v0, p2}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;-><init>(Lorg/ebookdroid/droids/mupdf/codec/MuPdfContext;ILjava/lang/String;Ljava/lang/String;)V

    return-object p1
.end method
