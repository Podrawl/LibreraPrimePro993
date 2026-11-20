.class public Lcom/foobnix/sys/Zips;
.super Ljava/lang/Object;
.source "Zips.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static buildZipArchiveInputStream(Ljava/lang/String;)Lcom/foobnix/sys/ZipArchiveInputStream;
    .locals 1

    .line 19
    new-instance v0, Lcom/foobnix/sys/ZipArchiveInputStream;

    invoke-direct {v0, p0}, Lcom/foobnix/sys/ZipArchiveInputStream;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public static test(Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 28
    const-string v0, "Zip-1"

    :try_start_0
    new-instance v1, Lnet/lingala/zip4j/io/inputstream/ZipInputStream;

    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Lnet/lingala/zip4j/io/inputstream/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    .line 29
    invoke-virtual {v1}, Lnet/lingala/zip4j/io/inputstream/ZipInputStream;->getNextEntry()Lnet/lingala/zip4j/model/LocalFileHeader;

    move-result-object v2

    :goto_0
    if-eqz v2, :cond_0

    .line 31
    invoke-virtual {v2}, Lnet/lingala/zip4j/model/LocalFileHeader;->getFileName()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 32
    invoke-virtual {v1}, Lnet/lingala/zip4j/io/inputstream/ZipInputStream;->getNextEntry()Lnet/lingala/zip4j/model/LocalFileHeader;

    move-result-object v2

    goto :goto_0

    .line 34
    :cond_0
    invoke-virtual {v1}, Lnet/lingala/zip4j/io/inputstream/ZipInputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 36
    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 39
    :goto_1
    new-instance v0, Lnet/lingala/zip4j/ZipFile;

    invoke-direct {v0, p0}, Lnet/lingala/zip4j/ZipFile;-><init>(Ljava/io/File;)V

    .line 40
    invoke-virtual {v0}, Lnet/lingala/zip4j/ZipFile;->getFileHeaders()Ljava/util/List;

    move-result-object p0

    .line 41
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/lingala/zip4j/model/FileHeader;

    .line 42
    invoke-virtual {v0}, Lnet/lingala/zip4j/model/FileHeader;->getFileName()Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Zip-2"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    goto :goto_2

    :cond_1
    return-void
.end method
