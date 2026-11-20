.class public Lat/stefl/opendocument/java/util/DefaultFileCache;
.super Lat/stefl/opendocument/java/util/AbstractFileCache;
.source "DefaultFileCache.java"


# instance fields
.field private final directory:Ljava/io/File;


# direct methods
.method public constructor <init>(Ljava/io/File;Lat/stefl/opendocument/java/translator/File2URITranslator;)V
    .locals 0

    .line 28
    invoke-direct {p0, p2}, Lat/stefl/opendocument/java/util/AbstractFileCache;-><init>(Lat/stefl/opendocument/java/translator/File2URITranslator;)V

    .line 30
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p2

    if-nez p2, :cond_1

    invoke-virtual {p1}, Ljava/io/File;->mkdir()Z

    move-result p2

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1

    .line 31
    :cond_1
    :goto_0
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result p2

    if-eqz p2, :cond_2

    .line 32
    iput-object p1, p0, Lat/stefl/opendocument/java/util/DefaultFileCache;->directory:Ljava/io/File;

    return-void

    .line 31
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 20
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sget-object p1, Lat/stefl/opendocument/java/translator/File2URITranslator;->DEFAULT:Lat/stefl/opendocument/java/translator/File2URITranslator;

    invoke-direct {p0, v0, p1}, Lat/stefl/opendocument/java/util/DefaultFileCache;-><init>(Ljava/io/File;Lat/stefl/opendocument/java/translator/File2URITranslator;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lat/stefl/opendocument/java/translator/File2URITranslator;)V
    .locals 1

    .line 24
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0, p2}, Lat/stefl/opendocument/java/util/DefaultFileCache;-><init>(Ljava/io/File;Lat/stefl/opendocument/java/translator/File2URITranslator;)V

    return-void
.end method

.method private file(Ljava/lang/String;)Ljava/io/File;
    .locals 2

    .line 40
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lat/stefl/opendocument/java/util/DefaultFileCache;->directory:Ljava/io/File;

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public clear()V
    .locals 1

    .line 101
    iget-object v0, p0, Lat/stefl/opendocument/java/util/DefaultFileCache;->directory:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    return-void
.end method

.method public create(Ljava/lang/String;)Ljava/io/File;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 80
    invoke-direct {p0, p1}, Lat/stefl/opendocument/java/util/DefaultFileCache;->file(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    .line 81
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    return-object p1
.end method

.method public delete(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .line 94
    invoke-virtual {p0, p1}, Lat/stefl/opendocument/java/util/DefaultFileCache;->getFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 96
    invoke-virtual {p0, p1}, Lat/stefl/opendocument/java/util/DefaultFileCache;->getFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    return-void

    .line 95
    :cond_0
    new-instance p1, Ljava/io/FileNotFoundException;

    invoke-direct {p1}, Ljava/io/FileNotFoundException;-><init>()V

    throw p1
.end method

.method public exists(Ljava/lang/String;)Z
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lat/stefl/opendocument/java/util/DefaultFileCache;->file(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p1

    return p1
.end method

.method public getChannel(Ljava/lang/String;Ljava/lang/String;)Ljava/nio/channels/FileChannel;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .line 75
    invoke-virtual {p0, p1, p2}, Lat/stefl/opendocument/java/util/DefaultFileCache;->getRandomAccessFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/RandomAccessFile;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object p1

    return-object p1
.end method

.method public getDirectory()Ljava/io/File;
    .locals 1

    .line 36
    iget-object v0, p0, Lat/stefl/opendocument/java/util/DefaultFileCache;->directory:Ljava/io/File;

    return-object v0
.end method

.method public getFile(Ljava/lang/String;)Ljava/io/File;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .line 50
    invoke-direct {p0, p1}, Lat/stefl/opendocument/java/util/DefaultFileCache;->file(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    .line 51
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p1

    :cond_0
    new-instance p1, Ljava/io/FileNotFoundException;

    invoke-direct {p1}, Ljava/io/FileNotFoundException;-><init>()V

    throw p1
.end method

.method public getInputStream(Ljava/lang/String;)Ljava/io/InputStream;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .line 63
    new-instance v0, Ljava/io/FileInputStream;

    invoke-virtual {p0, p1}, Lat/stefl/opendocument/java/util/DefaultFileCache;->getFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    return-object v0
.end method

.method public getOutputStream(Ljava/lang/String;)Ljava/io/OutputStream;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .line 69
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-virtual {p0, p1}, Lat/stefl/opendocument/java/util/DefaultFileCache;->getFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    return-object v0
.end method

.method public getRandomAccessFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/RandomAccessFile;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .line 58
    new-instance v0, Ljava/io/RandomAccessFile;

    invoke-virtual {p0, p1}, Lat/stefl/opendocument/java/util/DefaultFileCache;->getFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-direct {v0, p1, p2}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public move(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .line 87
    invoke-direct {p0, p2}, Lat/stefl/opendocument/java/util/DefaultFileCache;->file(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 88
    invoke-virtual {p0, p1}, Lat/stefl/opendocument/java/util/DefaultFileCache;->getFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-direct {p0, p2}, Lat/stefl/opendocument/java/util/DefaultFileCache;->file(Ljava/lang/String;)Ljava/io/File;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    return-object v0
.end method
