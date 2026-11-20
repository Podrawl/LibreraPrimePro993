.class public Lorg/ebookdroid/droids/OdtContext;
.super Lorg/ebookdroid/droids/mupdf/codec/PdfContext;
.source "OdtContext.java"


# instance fields
.field cacheFile:Ljava/io/File;

.field fileNameCache:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Lorg/ebookdroid/droids/mupdf/codec/PdfContext;-><init>()V

    return-void
.end method


# virtual methods
.method public getCacheFileName(Ljava/lang/String;)Ljava/io/File;
    .locals 3

    .line 39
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

    iput-object p1, p0, Lorg/ebookdroid/droids/OdtContext;->fileNameCache:Ljava/lang/String;

    .line 40
    new-instance p1, Ljava/io/File;

    sget-object v0, Lcom/foobnix/ext/CacheZipUtils;->CACHE_BOOK_DIR:Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lorg/ebookdroid/droids/OdtContext;->fileNameCache:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "-0.html"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object p1, p0, Lorg/ebookdroid/droids/OdtContext;->cacheFile:Ljava/io/File;

    return-object p1
.end method

.method public openDocumentInner(Ljava/lang/String;Ljava/lang/String;)Lorg/ebookdroid/core/codec/CodecDocument;
    .locals 12

    const/4 v1, 0x0

    .line 48
    :try_start_0
    iget-object v0, p0, Lorg/ebookdroid/droids/OdtContext;->cacheFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 49
    const-string p1, "OdtContext cache"

    iget-object v0, p0, Lorg/ebookdroid/droids/OdtContext;->cacheFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 50
    new-instance p1, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;

    iget-object v0, p0, Lorg/ebookdroid/droids/OdtContext;->cacheFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, p0, v1, v0, p2}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;-><init>(Lorg/ebookdroid/droids/mupdf/codec/MuPdfContext;ILjava/lang/String;Ljava/lang/String;)V

    return-object p1

    .line 54
    :cond_0
    sget-object v0, Lcom/foobnix/ext/CacheZipUtils;->CACHE_BOOK_DIR:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/ext/CacheZipUtils;->removeFiles([Ljava/io/File;)Z

    .line 56
    new-instance v0, Lat/stefl/opendocument/java/odf/LocatedOpenDocumentFile;

    invoke-direct {v0, p1}, Lat/stefl/opendocument/java/odf/LocatedOpenDocumentFile;-><init>(Ljava/lang/String;)V

    .line 58
    invoke-virtual {v0}, Lat/stefl/opendocument/java/odf/LocatedOpenDocumentFile;->getAsDocument()Lat/stefl/opendocument/java/odf/OpenDocument;

    move-result-object p1

    .line 60
    new-instance v2, Lat/stefl/opendocument/java/translator/document/TextTranslator;

    invoke-direct {v2}, Lat/stefl/opendocument/java/translator/document/TextTranslator;-><init>()V

    .line 62
    new-instance v3, Lat/stefl/opendocument/java/translator/settings/TranslationSettings;

    invoke-direct {v3}, Lat/stefl/opendocument/java/translator/settings/TranslationSettings;-><init>()V

    .line 64
    sget-object v4, Lcom/foobnix/ext/CacheZipUtils;->CACHE_BOOK_DIR:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    .line 65
    new-instance v5, Lat/stefl/opendocument/java/util/DefaultFileCache;

    invoke-direct {v5, v4}, Lat/stefl/opendocument/java/util/DefaultFileCache;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v5}, Lat/stefl/opendocument/java/translator/settings/TranslationSettings;->setCache(Lat/stefl/opendocument/java/util/FileCache;)V

    .line 66
    sget-object v5, Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;->CACHE:Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;

    invoke-virtual {v3, v5}, Lat/stefl/opendocument/java/translator/settings/TranslationSettings;->setImageStoreMode(Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;)V

    .line 68
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Lorg/ebookdroid/droids/OdtContext;->fileNameCache:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->hashCode()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ".tmp"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 70
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "-"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, ".html"

    invoke-static {p1, v3, v6, v7}, Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil;->provideOutput(Lat/stefl/opendocument/java/odf/OpenDocument;Lat/stefl/opendocument/java/translator/settings/TranslationSettings;Ljava/lang/String;Ljava/lang/String;)Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;

    move-result-object v6
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 75
    :try_start_1
    invoke-virtual {v6}, Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;->getWriter()Lat/stefl/commons/lwxml/writer/LWXMLMultiWriter;

    move-result-object v7

    invoke-virtual {v2, p1, v7, v3}, Lat/stefl/opendocument/java/translator/document/TextTranslator;->translate(Lat/stefl/opendocument/java/odf/OpenDocument;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/settings/TranslationSettings;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 77
    :try_start_2
    invoke-virtual {v6}, Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;->getWriter()Lat/stefl/commons/lwxml/writer/LWXMLMultiWriter;

    move-result-object p1

    invoke-virtual {p1}, Lat/stefl/commons/lwxml/writer/LWXMLMultiWriter;->close()V

    .line 79
    invoke-virtual {v0}, Lat/stefl/opendocument/java/odf/LocatedOpenDocumentFile;->close()V

    .line 81
    const-string p1, "OdtContext create"

    iget-object v0, p0, Lorg/ebookdroid/droids/OdtContext;->cacheFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 85
    :try_start_3
    new-instance p1, Ljava/io/FileInputStream;

    new-instance v0, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "-0.html"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v4, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p1, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 86
    new-instance v7, Ljava/io/BufferedOutputStream;

    new-instance v0, Ljava/io/FileOutputStream;

    iget-object v2, p0, Lorg/ebookdroid/droids/OdtContext;->cacheFile:Ljava/io/File;

    invoke-direct {v0, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v7, v0}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 88
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppSP;->hypenLang:Ljava/lang/String;

    invoke-static {v0}, Lcom/foobnix/hypen/HypenUtils;->applyLanguage(Ljava/lang/String;)V

    .line 89
    new-instance v5, Ljava/io/InputStreamReader;

    invoke-direct {v5, p1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static/range {v5 .. v11}, Lcom/foobnix/ext/Fb2Extractor;->generateHyphenFileEpub(Ljava/io/InputStreamReader;Ljava/util/Map;Ljava/io/OutputStream;Ljava/lang/String;Ljava/util/Map;ILjava/util/List;)V

    .line 90
    invoke-virtual {v7}, Ljava/io/OutputStream;->close()V

    .line 91
    invoke-virtual {p1}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    move-object p1, v0

    .line 94
    :try_start_4
    new-array v0, v1, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object p1, v0

    .line 77
    invoke-virtual {v6}, Lat/stefl/opendocument/java/translator/document/DocumentTranslatorUtil$Output;->getWriter()Lat/stefl/commons/lwxml/writer/LWXMLMultiWriter;

    move-result-object v0

    invoke-virtual {v0}, Lat/stefl/commons/lwxml/writer/LWXMLMultiWriter;->close()V

    .line 78
    throw p1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    :catch_1
    move-exception v0

    move-object p1, v0

    .line 98
    new-array v0, v1, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 101
    :goto_0
    new-instance p1, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;

    iget-object v0, p0, Lorg/ebookdroid/droids/OdtContext;->cacheFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, p0, v1, v0, p2}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfDocument;-><init>(Lorg/ebookdroid/droids/mupdf/codec/MuPdfContext;ILjava/lang/String;Ljava/lang/String;)V

    return-object p1
.end method
