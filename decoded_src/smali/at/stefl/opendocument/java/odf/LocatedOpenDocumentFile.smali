.class public Lat/stefl/opendocument/java/odf/LocatedOpenDocumentFile;
.super Lat/stefl/opendocument/java/odf/OpenDocumentFile;
.source "LocatedOpenDocumentFile.java"


# instance fields
.field private entryMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/zip/ZipEntry;",
            ">;"
        }
    .end annotation
.end field

.field private file:Ljava/io/File;

.field private zipFile:Ljava/util/zip/ZipFile;


# direct methods
.method public constructor <init>(Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 21
    invoke-direct {p0}, Lat/stefl/opendocument/java/odf/OpenDocumentFile;-><init>()V

    .line 22
    invoke-virtual {p0, p1}, Lat/stefl/opendocument/java/odf/LocatedOpenDocumentFile;->init(Ljava/io/File;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 26
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lat/stefl/opendocument/java/odf/LocatedOpenDocumentFile;-><init>(Ljava/io/File;)V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 75
    iget-object v0, p0, Lat/stefl/opendocument/java/odf/LocatedOpenDocumentFile;->zipFile:Ljava/util/zip/ZipFile;

    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V

    return-void
.end method

.method public getFile()Ljava/io/File;
    .locals 1

    .line 35
    iget-object v0, p0, Lat/stefl/opendocument/java/odf/LocatedOpenDocumentFile;->file:Ljava/io/File;

    return-object v0
.end method

.method public getFileNames()Ljava/util/Set;
    .locals 4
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

    .line 51
    iget-object v0, p0, Lat/stefl/opendocument/java/odf/LocatedOpenDocumentFile;->entryMap:Ljava/util/Map;

    if-nez v0, :cond_0

    .line 52
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lat/stefl/opendocument/java/odf/LocatedOpenDocumentFile;->entryMap:Ljava/util/Map;

    .line 54
    iget-object v0, p0, Lat/stefl/opendocument/java/odf/LocatedOpenDocumentFile;->zipFile:Ljava/util/zip/ZipFile;

    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v0

    invoke-static {v0}, Lat/stefl/commons/util/EnumerationUtil;->iterable(Ljava/util/Enumeration;)Ljava/lang/Iterable;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/zip/ZipEntry;

    .line 55
    iget-object v2, p0, Lat/stefl/opendocument/java/odf/LocatedOpenDocumentFile;->entryMap:Ljava/util/Map;

    invoke-virtual {v1}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 59
    :cond_0
    iget-object v0, p0, Lat/stefl/opendocument/java/odf/LocatedOpenDocumentFile;->entryMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public getFileSize(Ljava/lang/String;)J
    .locals 2

    .line 40
    iget-object v0, p0, Lat/stefl/opendocument/java/odf/LocatedOpenDocumentFile;->zipFile:Ljava/util/zip/ZipFile;

    invoke-virtual {v0, p1}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v0

    return-wide v0
.end method

.method protected getRawFileStream(Ljava/lang/String;)Ljava/io/InputStream;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 64
    iget-object v0, p0, Lat/stefl/opendocument/java/odf/LocatedOpenDocumentFile;->entryMap:Ljava/util/Map;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lat/stefl/opendocument/java/odf/LocatedOpenDocumentFile;->getFileNames()Ljava/util/Set;

    .line 66
    :cond_0
    iget-object v0, p0, Lat/stefl/opendocument/java/odf/LocatedOpenDocumentFile;->entryMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/zip/ZipEntry;

    if-eqz v0, :cond_1

    .line 70
    iget-object p1, p0, Lat/stefl/opendocument/java/odf/LocatedOpenDocumentFile;->zipFile:Ljava/util/zip/ZipFile;

    invoke-virtual {p1, v0}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object p1

    return-object p1

    .line 67
    :cond_1
    new-instance v0, Lat/stefl/opendocument/java/odf/ZipEntryNotFoundException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "entry does not exist: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lat/stefl/opendocument/java/odf/ZipEntryNotFoundException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected init(Ljava/io/File;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 30
    iput-object p1, p0, Lat/stefl/opendocument/java/odf/LocatedOpenDocumentFile;->file:Ljava/io/File;

    .line 31
    new-instance v0, Ljava/util/zip/ZipFile;

    invoke-direct {v0, p1}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    iput-object v0, p0, Lat/stefl/opendocument/java/odf/LocatedOpenDocumentFile;->zipFile:Ljava/util/zip/ZipFile;

    return-void
.end method

.method public isFile(Ljava/lang/String;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 45
    iget-object v0, p0, Lat/stefl/opendocument/java/odf/LocatedOpenDocumentFile;->entryMap:Ljava/util/Map;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lat/stefl/opendocument/java/odf/LocatedOpenDocumentFile;->getFileNames()Ljava/util/Set;

    .line 46
    :cond_0
    iget-object v0, p0, Lat/stefl/opendocument/java/odf/LocatedOpenDocumentFile;->entryMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method
