.class public abstract Lat/stefl/opendocument/java/odf/OpenDocumentFile;
.super Ljava/lang/Object;
.source "OpenDocumentFile.java"

# interfaces
.implements Ljava/io/Closeable;


# static fields
.field private static final MANIFEST_PATH:Ljava/lang/String; = "META-INF/manifest.xml"

.field private static final MIMETYPE_PATH:Ljava/lang/String; = "mimetype"

.field private static final UNENCRYPTED_FILES:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private encryptionParameterMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lat/stefl/opendocument/java/odf/EncryptionParameter;",
            ">;"
        }
    .end annotation
.end field

.field private mimetype:Ljava/lang/String;

.field private mimetypeMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private password:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x2

    .line 27
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "mimetype"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "META-INF/manifest.xml"

    aput-object v2, v0, v1

    .line 28
    invoke-static {v0}, Lat/stefl/commons/util/array/ArrayUtil;->toHashSet([Ljava/lang/Object;)Ljava/util/HashSet;

    move-result-object v0

    sput-object v0, Lat/stefl/opendocument/java/odf/OpenDocumentFile;->UNENCRYPTED_FILES:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private getFileMimetypeImpl()Ljava/util/Map;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 122
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 124
    invoke-virtual {p0}, Lat/stefl/opendocument/java/odf/OpenDocumentFile;->getFileNames()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 125
    invoke-direct {p0, v2}, Lat/stefl/opendocument/java/odf/OpenDocumentFile;->mimetypeFromExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 128
    :cond_0
    :try_start_0
    new-instance v1, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;

    invoke-virtual {p0}, Lat/stefl/opendocument/java/odf/OpenDocumentFile;->getManifest()Ljava/io/InputStream;

    move-result-object v2

    invoke-direct {v1, v2}, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;-><init>(Ljava/io/InputStream;)V

    const/4 v2, 0x0

    :cond_1
    :goto_1
    move-object v3, v2

    move-object v4, v3

    .line 134
    :cond_2
    :goto_2
    invoke-virtual {v1}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v5

    .line 135
    sget-object v6, Lat/stefl/commons/lwxml/LWXMLEvent;->END_DOCUMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    if-ne v5, v6, :cond_3

    .line 162
    invoke-virtual {v1}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->close()V

    return-object v0

    .line 137
    :cond_3
    sget-object v6, Lat/stefl/opendocument/java/odf/OpenDocumentFile$1;->$SwitchMap$at$stefl$commons$lwxml$LWXMLEvent:[I

    invoke-virtual {v5}, Lat/stefl/commons/lwxml/LWXMLEvent;->ordinal()I

    move-result v5

    aget v5, v6, v5

    const/4 v6, 0x1

    if-eq v5, v6, :cond_5

    const/4 v6, 0x2

    if-eq v5, v6, :cond_4

    goto :goto_2

    :cond_4
    if-eqz v3, :cond_1

    .line 151
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-eqz v5, :cond_1

    .line 152
    invoke-interface {v0, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 139
    :cond_5
    invoke-virtual {v1}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readValue()Ljava/lang/String;

    move-result-object v5

    .line 141
    const-string v6, "manifest:media-type"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6

    .line 142
    invoke-virtual {v1}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readFollowingValue()Ljava/lang/String;

    move-result-object v3

    .line 144
    const-string v5, "&quot;"

    const-string v6, "\""

    invoke-virtual {v3, v5, v6}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    .line 145
    :cond_6
    const-string v6, "manifest:full-path"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 146
    invoke-virtual {v1}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readFollowingValue()Ljava/lang/String;

    move-result-object v4
    :try_end_0
    .catch Lat/stefl/opendocument/java/odf/ZipEntryNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    return-object v0
.end method

.method private getMimetypeImpl()Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 177
    const-string v0, "mimetype"

    invoke-virtual {p0, v0}, Lat/stefl/opendocument/java/odf/OpenDocumentFile;->isFile(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 178
    invoke-virtual {p0, v0}, Lat/stefl/opendocument/java/odf/OpenDocumentFile;->getRawFileStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 179
    new-instance v1, Ljava/io/InputStreamReader;

    const-string v2, "UTF-8"

    .line 180
    invoke-static {v2}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    .line 179
    invoke-static {v1}, Lat/stefl/commons/io/CharStreamUtil;->readString(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 182
    :cond_0
    const-string v0, "/"

    invoke-virtual {p0, v0}, Lat/stefl/opendocument/java/odf/OpenDocumentFile;->getFileMimetype(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private mimetypeFromExtension(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 106
    const-string v0, ".xml"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "text/xml"

    return-object p1

    .line 107
    :cond_0
    const-string v0, ".gif"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p1, "image/gif"

    return-object p1

    .line 108
    :cond_1
    const-string v0, ".jpg"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_b

    const-string v0, ".jpeg"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_b

    const-string v0, ".jpe"

    .line 109
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_b

    const-string v0, ".jif"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_b

    const-string v0, ".jfif"

    .line 110
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_b

    const-string v0, ".jfi"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_3

    .line 111
    :cond_2
    const-string v0, ".png"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string p1, "image/png"

    return-object p1

    .line 112
    :cond_3
    const-string v0, ".svg"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_a

    const-string v0, ".svgz"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_2

    .line 113
    :cond_4
    const-string v0, ".tiff"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_9

    const-string v0, ".tif"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_1

    .line 114
    :cond_5
    const-string v0, ".wmf"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_8

    const-string v0, ".wmz"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_8

    const-string v0, ".emf"

    .line 115
    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_8

    const-string v0, ".emz"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    goto :goto_0

    .line 117
    :cond_6
    const-string v0, "ObjectReplacement"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_7

    const-string p1, "application/x-openoffice-gdimetafile;windows_formatname=\"GDIMetaFile\""

    return-object p1

    :cond_7
    const/4 p1, 0x0

    return-object p1

    .line 115
    :cond_8
    :goto_0
    const-string p1, "image/x-wmf"

    return-object p1

    .line 113
    :cond_9
    :goto_1
    const-string p1, "image/tiff"

    return-object p1

    .line 112
    :cond_a
    :goto_2
    const-string p1, "image/svg+xml"

    return-object p1

    .line 110
    :cond_b
    :goto_3
    const-string p1, "image/jpeg"

    return-object p1
.end method


# virtual methods
.method public getAsDocument()Lat/stefl/opendocument/java/odf/OpenDocument;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 191
    invoke-static {p0}, Lat/stefl/opendocument/java/odf/OpenDocumentType;->getSuitableDocument(Lat/stefl/opendocument/java/odf/OpenDocumentFile;)Lat/stefl/opendocument/java/odf/OpenDocument;

    move-result-object v0

    return-object v0
.end method

.method public getEncryptionParameter(Ljava/lang/String;)Lat/stefl/opendocument/java/odf/EncryptionParameter;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 63
    invoke-virtual {p0}, Lat/stefl/opendocument/java/odf/OpenDocumentFile;->isEncrypted()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 65
    :cond_0
    iget-object v0, p0, Lat/stefl/opendocument/java/odf/OpenDocumentFile;->encryptionParameterMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lat/stefl/opendocument/java/odf/EncryptionParameter;

    return-object p1
.end method

.method public getEncryptionParameterMap()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lat/stefl/opendocument/java/odf/EncryptionParameter;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 70
    invoke-virtual {p0}, Lat/stefl/opendocument/java/odf/OpenDocumentFile;->isEncrypted()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 72
    :cond_0
    iget-object v0, p0, Lat/stefl/opendocument/java/odf/OpenDocumentFile;->encryptionParameterMap:Ljava/util/Map;

    return-object v0
.end method

.method public getFileMimetype(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 96
    iget-object v0, p0, Lat/stefl/opendocument/java/odf/OpenDocumentFile;->mimetypeMap:Ljava/util/Map;

    if-nez v0, :cond_0

    invoke-direct {p0}, Lat/stefl/opendocument/java/odf/OpenDocumentFile;->getFileMimetypeImpl()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lat/stefl/opendocument/java/odf/OpenDocumentFile;->mimetypeMap:Ljava/util/Map;

    .line 98
    :cond_0
    iget-object v0, p0, Lat/stefl/opendocument/java/odf/OpenDocumentFile;->mimetypeMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public abstract getFileNames()Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract getFileSize(Ljava/lang/String;)J
.end method

.method public getFileStream(Ljava/lang/String;)Ljava/io/InputStream;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 83
    invoke-virtual {p0, p1}, Lat/stefl/opendocument/java/odf/OpenDocumentFile;->getRawFileStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 84
    invoke-virtual {p0, p1}, Lat/stefl/opendocument/java/odf/OpenDocumentFile;->isFileEncrypted(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    return-object v0

    .line 86
    :cond_0
    iget-object v1, p0, Lat/stefl/opendocument/java/odf/OpenDocumentFile;->password:Ljava/lang/String;

    if-eqz v1, :cond_1

    .line 88
    invoke-virtual {p0, p1}, Lat/stefl/opendocument/java/odf/OpenDocumentFile;->getEncryptionParameter(Ljava/lang/String;)Lat/stefl/opendocument/java/odf/EncryptionParameter;

    move-result-object p1

    .line 89
    iget-object v1, p0, Lat/stefl/opendocument/java/odf/OpenDocumentFile;->password:Ljava/lang/String;

    invoke-static {v0, p1, v1}, Lat/stefl/opendocument/java/odf/OpenDocumentCryptoUtil;->getDecryptedInputStream(Ljava/io/InputStream;Lat/stefl/opendocument/java/odf/EncryptionParameter;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    .line 91
    new-instance v0, Ljava/util/zip/InflaterInputStream;

    new-instance v1, Ljava/util/zip/Inflater;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Ljava/util/zip/Inflater;-><init>(Z)V

    invoke-direct {v0, p1, v1}, Ljava/util/zip/InflaterInputStream;-><init>(Ljava/io/InputStream;Ljava/util/zip/Inflater;)V

    return-object v0

    .line 86
    :cond_1
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "password cannot be null"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public getManifest()Ljava/io/InputStream;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 187
    const-string v0, "META-INF/manifest.xml"

    invoke-virtual {p0, v0}, Lat/stefl/opendocument/java/odf/OpenDocumentFile;->getRawFileStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    return-object v0
.end method

.method public getMimetype()Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 171
    iget-object v0, p0, Lat/stefl/opendocument/java/odf/OpenDocumentFile;->mimetype:Ljava/lang/String;

    if-nez v0, :cond_0

    invoke-direct {p0}, Lat/stefl/opendocument/java/odf/OpenDocumentFile;->getMimetypeImpl()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lat/stefl/opendocument/java/odf/OpenDocumentFile;->mimetype:Ljava/lang/String;

    .line 173
    :cond_0
    iget-object v0, p0, Lat/stefl/opendocument/java/odf/OpenDocumentFile;->mimetype:Ljava/lang/String;

    return-object v0
.end method

.method protected abstract getRawFileStream(Ljava/lang/String;)Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public isEncrypted()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 37
    iget-object v0, p0, Lat/stefl/opendocument/java/odf/OpenDocumentFile;->encryptionParameterMap:Ljava/util/Map;

    if-nez v0, :cond_0

    .line 39
    invoke-static {p0}, Lat/stefl/opendocument/java/odf/EncryptionParameter;->parseEncryptionParameters(Lat/stefl/opendocument/java/odf/OpenDocumentFile;)Ljava/util/Map;

    move-result-object v0

    .line 38
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lat/stefl/opendocument/java/odf/OpenDocumentFile;->encryptionParameterMap:Ljava/util/Map;

    .line 41
    :cond_0
    iget-object v0, p0, Lat/stefl/opendocument/java/odf/OpenDocumentFile;->encryptionParameterMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public abstract isFile(Ljava/lang/String;)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public isFileEncrypted(Ljava/lang/String;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 45
    sget-object v0, Lat/stefl/opendocument/java/odf/OpenDocumentFile;->UNENCRYPTED_FILES:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 46
    :cond_0
    invoke-virtual {p0}, Lat/stefl/opendocument/java/odf/OpenDocumentFile;->isEncrypted()Z

    move-result v0

    if-nez v0, :cond_1

    return v1

    .line 48
    :cond_1
    iget-object v0, p0, Lat/stefl/opendocument/java/odf/OpenDocumentFile;->encryptionParameterMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public isPasswordValid()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 56
    invoke-virtual {p0}, Lat/stefl/opendocument/java/odf/OpenDocumentFile;->isEncrypted()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    .line 58
    :cond_0
    iget-object v0, p0, Lat/stefl/opendocument/java/odf/OpenDocumentFile;->password:Ljava/lang/String;

    invoke-static {v0, p0}, Lat/stefl/opendocument/java/odf/OpenDocumentCryptoUtil;->validatePassword(Ljava/lang/String;Lat/stefl/opendocument/java/odf/OpenDocumentFile;)Z

    move-result v0

    return v0
.end method

.method public setPassword(Ljava/lang/String;)V
    .locals 0

    .line 52
    iput-object p1, p0, Lat/stefl/opendocument/java/odf/OpenDocumentFile;->password:Ljava/lang/String;

    return-void
.end method
