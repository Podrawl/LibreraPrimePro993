.class public Lat/stefl/opendocument/java/translator/content/ImageTranslator;
.super Lat/stefl/opendocument/java/translator/content/DefaultElementTranslator;
.source "ImageTranslator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lat/stefl/opendocument/java/translator/content/DefaultElementTranslator<",
        "Lat/stefl/opendocument/java/translator/context/TranslationContext;",
        ">;"
    }
.end annotation


# static fields
.field private static final ALT_FAILED:Ljava/lang/String; = "Image not found or unsupported: "

.field private static final PATH_ATTRIBUTE_NAME:Ljava/lang/String; = "xlink:href"


# instance fields
.field private imageConverterMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lat/stefl/opendocument/java/translator/image/ImageConverter;",
            ">;"
        }
    .end annotation
.end field

.field private final streamUtil:Lat/stefl/commons/io/ByteStreamUtil;

.field private supportedMimetypes:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 41
    const-string v0, "img"

    invoke-direct {p0, v0}, Lat/stefl/opendocument/java/translator/content/DefaultElementTranslator;-><init>(Ljava/lang/String;)V

    .line 34
    new-instance v0, Lat/stefl/commons/io/ByteStreamUtil;

    invoke-direct {v0}, Lat/stefl/commons/io/ByteStreamUtil;-><init>()V

    iput-object v0, p0, Lat/stefl/opendocument/java/translator/content/ImageTranslator;->streamUtil:Lat/stefl/commons/io/ByteStreamUtil;

    .line 37
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lat/stefl/opendocument/java/translator/content/ImageTranslator;->supportedMimetypes:Ljava/util/Set;

    .line 38
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lat/stefl/opendocument/java/translator/content/ImageTranslator;->imageConverterMap:Ljava/util/Map;

    .line 44
    const-string v0, "image/gif"

    invoke-virtual {p0, v0}, Lat/stefl/opendocument/java/translator/content/ImageTranslator;->addSupportedMimetype(Ljava/lang/String;)V

    .line 45
    const-string v0, "image/jpeg"

    invoke-virtual {p0, v0}, Lat/stefl/opendocument/java/translator/content/ImageTranslator;->addSupportedMimetype(Ljava/lang/String;)V

    .line 46
    const-string v0, "image/png"

    invoke-virtual {p0, v0}, Lat/stefl/opendocument/java/translator/content/ImageTranslator;->addSupportedMimetype(Ljava/lang/String;)V

    .line 47
    const-string v0, "image/svg+xml"

    invoke-virtual {p0, v0}, Lat/stefl/opendocument/java/translator/content/ImageTranslator;->addSupportedMimetype(Ljava/lang/String;)V

    .line 49
    new-instance v0, Lat/stefl/opendocument/java/translator/image/SVM2SVGConverter;

    invoke-direct {v0}, Lat/stefl/opendocument/java/translator/image/SVM2SVGConverter;-><init>()V

    invoke-virtual {p0, v0}, Lat/stefl/opendocument/java/translator/content/ImageTranslator;->addImageConverter(Lat/stefl/opendocument/java/translator/image/ImageConverter;)V

    return-void
.end method

.method private writeSource(Ljava/lang/String;Ljava/io/Writer;Lat/stefl/opendocument/java/translator/context/TranslationContext;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 107
    invoke-virtual {p3}, Lat/stefl/opendocument/java/translator/context/TranslationContext;->getDocumentFile()Lat/stefl/opendocument/java/odf/OpenDocumentFile;

    move-result-object v0

    invoke-virtual {v0, p1}, Lat/stefl/opendocument/java/odf/OpenDocumentFile;->getFileMimetype(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 109
    iget-object v1, p0, Lat/stefl/opendocument/java/translator/content/ImageTranslator;->imageConverterMap:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lat/stefl/opendocument/java/translator/image/ImageConverter;

    if-nez v1, :cond_0

    .line 111
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    .line 113
    :cond_0
    invoke-interface {v1}, Lat/stefl/opendocument/java/translator/image/ImageConverter;->getToMimetype()Ljava/lang/String;

    move-result-object v0

    .line 114
    invoke-interface {v1, p1}, Lat/stefl/opendocument/java/translator/image/ImageConverter;->convertName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 117
    :goto_0
    sget-object v3, Lat/stefl/opendocument/java/translator/content/ImageTranslator$1;->$SwitchMap$at$stefl$opendocument$java$translator$settings$ImageStoreMode:[I

    invoke-virtual {p3}, Lat/stefl/opendocument/java/translator/context/TranslationContext;->getSettings()Lat/stefl/opendocument/java/translator/settings/TranslationSettings;

    move-result-object v4

    invoke-virtual {v4}, Lat/stefl/opendocument/java/translator/settings/TranslationSettings;->getImageStoreMode()Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;

    move-result-object v4

    invoke-virtual {v4}, Lat/stefl/opendocument/java/translator/settings/ImageStoreMode;->ordinal()I

    move-result v4

    aget v3, v3, v4

    const/4 v4, 0x1

    if-eq v3, v4, :cond_2

    const/4 v2, 0x2

    if-ne v3, v2, :cond_1

    .line 122
    invoke-direct {p0, v0, p2}, Lat/stefl/opendocument/java/translator/content/ImageTranslator;->writeSourceInline(Ljava/lang/String;Ljava/io/Writer;)Ljava/io/OutputStream;

    move-result-object p2

    goto :goto_1

    .line 125
    :cond_1
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1

    .line 119
    :cond_2
    invoke-direct {p0, v2, p2, p3}, Lat/stefl/opendocument/java/translator/content/ImageTranslator;->writeSourceCached(Ljava/lang/String;Ljava/io/Writer;Lat/stefl/opendocument/java/translator/context/TranslationContext;)Ljava/io/OutputStream;

    move-result-object p2

    :goto_1
    if-nez p2, :cond_3

    return-void

    .line 129
    :cond_3
    invoke-virtual {p3}, Lat/stefl/opendocument/java/translator/context/TranslationContext;->getDocumentFile()Lat/stefl/opendocument/java/odf/OpenDocumentFile;

    move-result-object p3

    invoke-virtual {p3, p1}, Lat/stefl/opendocument/java/odf/OpenDocumentFile;->getFileStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    if-nez v1, :cond_4

    .line 132
    :try_start_0
    iget-object p3, p0, Lat/stefl/opendocument/java/translator/content/ImageTranslator;->streamUtil:Lat/stefl/commons/io/ByteStreamUtil;

    invoke-virtual {p3, p1, p2}, Lat/stefl/commons/io/ByteStreamUtil;->writeStream(Ljava/io/InputStream;Ljava/io/OutputStream;)I

    goto :goto_2

    .line 133
    :cond_4
    invoke-interface {v1, p1, p2}, Lat/stefl/opendocument/java/translator/image/ImageConverter;->convert(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 138
    :catch_0
    :goto_2
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 139
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V

    return-void

    :catchall_0
    move-exception p3

    .line 138
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 139
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V

    .line 140
    throw p3
.end method

.method private writeSourceCached(Ljava/lang/String;Ljava/io/Writer;Lat/stefl/opendocument/java/translator/context/TranslationContext;)Ljava/io/OutputStream;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 147
    invoke-virtual {p3}, Lat/stefl/opendocument/java/translator/context/TranslationContext;->getSettings()Lat/stefl/opendocument/java/translator/settings/TranslationSettings;

    move-result-object p3

    invoke-virtual {p3}, Lat/stefl/opendocument/java/translator/settings/TranslationSettings;->getCache()Lat/stefl/opendocument/java/util/FileCache;

    move-result-object p3

    .line 148
    invoke-interface {p3, p1}, Lat/stefl/opendocument/java/util/FileCache;->exists(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/io/FileOutputStream;

    .line 149
    invoke-interface {p3, p1}, Lat/stefl/opendocument/java/util/FileCache;->create(Ljava/lang/String;)Ljava/io/File;

    move-result-object p3

    invoke-direct {v0, p3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 151
    :goto_0
    invoke-virtual {p2, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    return-object v0
.end method

.method private writeSourceInline(Ljava/lang/String;Ljava/io/Writer;)Ljava/io/OutputStream;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p1, :cond_0

    .line 161
    const-string p1, "null"

    invoke-virtual {p2, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1

    .line 165
    :cond_0
    const-string v0, "data:"

    invoke-virtual {p2, v0}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 166
    invoke-virtual {p2, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 167
    const-string p1, ";base64,"

    invoke-virtual {p2, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    .line 169
    new-instance p1, Lat/stefl/commons/codec/Base64OutputStream;

    new-instance v0, Lat/stefl/commons/io/CloseableWriter;

    invoke-direct {v0, p2}, Lat/stefl/commons/io/CloseableWriter;-><init>(Ljava/io/Writer;)V

    sget-object p2, Lat/stefl/commons/codec/Base64Settings;->ORIGINAL:Lat/stefl/commons/codec/Base64Settings;

    invoke-direct {p1, v0, p2}, Lat/stefl/commons/codec/Base64OutputStream;-><init>(Ljava/io/Writer;Lat/stefl/commons/codec/Base64Settings;)V

    return-object p1
.end method


# virtual methods
.method public addImageConverter(Lat/stefl/opendocument/java/translator/image/ImageConverter;)V
    .locals 2

    .line 61
    invoke-interface {p1}, Lat/stefl/opendocument/java/translator/image/ImageConverter;->getToMimetype()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lat/stefl/opendocument/java/translator/content/ImageTranslator;->isMimetypeSupported(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 64
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/content/ImageTranslator;->imageConverterMap:Ljava/util/Map;

    invoke-interface {p1}, Lat/stefl/opendocument/java/translator/image/ImageConverter;->getFromMimetype()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 61
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "destination mimetype not supported"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public addSupportedMimetype(Ljava/lang/String;)V
    .locals 1

    .line 57
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/content/ImageTranslator;->supportedMimetypes:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public isMimetypeSupported(Ljava/lang/String;)Z
    .locals 1

    .line 53
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/content/ImageTranslator;->supportedMimetypes:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public translateAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/TranslationContext;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 70
    const-string/jumbo v0, "xlink:href"

    invoke-static {p1, v0}, Lat/stefl/commons/lwxml/LWXMLUtil;->parseSingleAttribute(Lat/stefl/commons/lwxml/reader/LWXMLReader;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 75
    :cond_0
    const-string v0, "\\./"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 80
    const-string v0, "src"

    invoke-virtual {p2, v0, v1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 81
    invoke-virtual {p3}, Lat/stefl/opendocument/java/translator/context/TranslationContext;->getDocumentFile()Lat/stefl/opendocument/java/odf/OpenDocumentFile;

    move-result-object v0

    invoke-virtual {v0, p1}, Lat/stefl/opendocument/java/odf/OpenDocumentFile;->isFile(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 82
    invoke-direct {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/ImageTranslator;->writeSource(Ljava/lang/String;Ljava/io/Writer;Lat/stefl/opendocument/java/translator/context/TranslationContext;)V

    return-void

    .line 84
    :cond_1
    invoke-virtual {p2, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->write(Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic translateAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 27
    check-cast p3, Lat/stefl/opendocument/java/translator/context/TranslationContext;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/ImageTranslator;->translateAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/TranslationContext;)V

    return-void
.end method

.method public bridge synthetic translateAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 27
    check-cast p1, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;

    check-cast p3, Lat/stefl/opendocument/java/translator/context/TranslationContext;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/ImageTranslator;->translateAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/TranslationContext;)V

    return-void
.end method

.method public translateChildren(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/TranslationContext;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 91
    invoke-static {p1}, Lat/stefl/commons/lwxml/LWXMLUtil;->flushBranch(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V

    .line 93
    invoke-virtual {p2}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeEndEmptyElement()V

    return-void
.end method

.method public bridge synthetic translateChildren(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 27
    check-cast p3, Lat/stefl/opendocument/java/translator/context/TranslationContext;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/ImageTranslator;->translateChildren(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/TranslationContext;)V

    return-void
.end method

.method public bridge synthetic translateChildren(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 27
    check-cast p1, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;

    check-cast p3, Lat/stefl/opendocument/java/translator/context/TranslationContext;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/ImageTranslator;->translateChildren(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/TranslationContext;)V

    return-void
.end method

.method public translateEndElement(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/TranslationContext;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public bridge synthetic translateEndElement(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 27
    check-cast p3, Lat/stefl/opendocument/java/translator/context/TranslationContext;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/ImageTranslator;->translateEndElement(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/TranslationContext;)V

    return-void
.end method

.method public bridge synthetic translateEndElement(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 27
    check-cast p1, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;

    check-cast p3, Lat/stefl/opendocument/java/translator/context/TranslationContext;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/ImageTranslator;->translateEndElement(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/TranslationContext;)V

    return-void
.end method
