.class public abstract Lat/stefl/opendocument/java/util/AbstractFileCache;
.super Ljava/lang/Object;
.source "AbstractFileCache.java"

# interfaces
.implements Lat/stefl/opendocument/java/util/FileCache;


# instance fields
.field private counter:I

.field private uriTranslator:Lat/stefl/opendocument/java/translator/File2URITranslator;


# direct methods
.method public constructor <init>(Lat/stefl/opendocument/java/translator/File2URITranslator;)V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput-object p1, p0, Lat/stefl/opendocument/java/util/AbstractFileCache;->uriTranslator:Lat/stefl/opendocument/java/translator/File2URITranslator;

    return-void
.end method

.method private static iterateName(I)Ljava/lang/String;
    .locals 2

    .line 15
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public create(Ljava/lang/String;Ljava/io/InputStream;)Ljava/io/File;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 58
    invoke-virtual {p0, p1}, Lat/stefl/opendocument/java/util/AbstractFileCache;->create(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 59
    invoke-virtual {p0, p1}, Lat/stefl/opendocument/java/util/AbstractFileCache;->getOutputStream(Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object p1

    invoke-static {p2, p1}, Lat/stefl/commons/io/ByteStreamUtil;->writeStreamBuffered(Ljava/io/InputStream;Ljava/io/OutputStream;)I

    return-object v0
.end method

.method public create()Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 43
    :goto_0
    iget v0, p0, Lat/stefl/opendocument/java/util/AbstractFileCache;->counter:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lat/stefl/opendocument/java/util/AbstractFileCache;->counter:I

    invoke-static {v0}, Lat/stefl/opendocument/java/util/AbstractFileCache;->iterateName(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lat/stefl/opendocument/java/util/AbstractFileCache;->exists(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 45
    :cond_0
    invoke-virtual {p0, v0}, Lat/stefl/opendocument/java/util/AbstractFileCache;->create(Ljava/lang/String;)Ljava/io/File;

    return-object v0
.end method

.method public create(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 51
    invoke-virtual {p0}, Lat/stefl/opendocument/java/util/AbstractFileCache;->create()Ljava/lang/String;

    move-result-object v0

    .line 52
    invoke-virtual {p0, v0}, Lat/stefl/opendocument/java/util/AbstractFileCache;->getOutputStream(Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object v1

    invoke-static {p1, v1}, Lat/stefl/commons/io/ByteStreamUtil;->writeStreamBuffered(Ljava/io/InputStream;Ljava/io/OutputStream;)I

    return-object v0
.end method

.method public getURI(Ljava/lang/String;)Ljava/net/URI;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .line 32
    invoke-virtual {p0, p1}, Lat/stefl/opendocument/java/util/AbstractFileCache;->getFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    .line 33
    iget-object v0, p0, Lat/stefl/opendocument/java/util/AbstractFileCache;->uriTranslator:Lat/stefl/opendocument/java/translator/File2URITranslator;

    invoke-interface {v0, p1}, Lat/stefl/opendocument/java/translator/File2URITranslator;->translate(Ljava/io/File;)Ljava/net/URI;

    move-result-object p1

    return-object p1
.end method

.method public getURITranslator()Lat/stefl/opendocument/java/translator/File2URITranslator;
    .locals 1

    .line 27
    iget-object v0, p0, Lat/stefl/opendocument/java/util/AbstractFileCache;->uriTranslator:Lat/stefl/opendocument/java/translator/File2URITranslator;

    return-object v0
.end method

.method public setURITranslator(Lat/stefl/opendocument/java/translator/File2URITranslator;)V
    .locals 0

    .line 37
    iput-object p1, p0, Lat/stefl/opendocument/java/util/AbstractFileCache;->uriTranslator:Lat/stefl/opendocument/java/translator/File2URITranslator;

    return-void
.end method
