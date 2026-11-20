.class public Lcom/foobnix/sys/ZipArchiveInputStream;
.super Ljava/io/InputStream;
.source "ZipArchiveInputStream.java"


# instance fields
.field private current:Lnet/lingala/zip4j/model/FileHeader;

.field private inputStream:Lnet/lingala/zip4j/io/inputstream/ZipInputStream;

.field public isValid:Z

.field private iterator:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "Lnet/lingala/zip4j/model/FileHeader;",
            ">;"
        }
    .end annotation
.end field

.field private tempFile:Ljava/io/File;

.field zis:Lnet/lingala/zip4j/io/inputstream/ZipInputStream;

.field private zp:Lnet/lingala/zip4j/ZipFile;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 2

    .line 33
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 38
    :try_start_0
    new-instance v0, Lnet/lingala/zip4j/ZipFile;

    invoke-direct {v0, p1}, Lnet/lingala/zip4j/ZipFile;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/foobnix/sys/ZipArchiveInputStream;->zp:Lnet/lingala/zip4j/ZipFile;

    .line 39
    invoke-virtual {v0}, Lnet/lingala/zip4j/ZipFile;->getCharset()Ljava/nio/charset/Charset;

    move-result-object v1

    invoke-virtual {v0, v1}, Lnet/lingala/zip4j/ZipFile;->setCharset(Ljava/nio/charset/Charset;)V

    .line 49
    iget-object v0, p0, Lcom/foobnix/sys/ZipArchiveInputStream;->zp:Lnet/lingala/zip4j/ZipFile;

    invoke-virtual {v0}, Lnet/lingala/zip4j/ZipFile;->getFileHeaders()Ljava/util/List;

    move-result-object v0

    .line 52
    new-instance v1, Lcom/foobnix/sys/ZipArchiveInputStream$1;

    invoke-direct {v1, p0}, Lcom/foobnix/sys/ZipArchiveInputStream$1;-><init>(Lcom/foobnix/sys/ZipArchiveInputStream;)V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 64
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/sys/ZipArchiveInputStream;->iterator:Ljava/util/Iterator;

    .line 65
    const-string v0, "ZipArchiveInputStream"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 68
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method private closeStream()V
    .locals 2

    .line 89
    iget-object v0, p0, Lcom/foobnix/sys/ZipArchiveInputStream;->zis:Lnet/lingala/zip4j/io/inputstream/ZipInputStream;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 91
    :try_start_0
    invoke-virtual {v0}, Lnet/lingala/zip4j/io/inputstream/ZipInputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 93
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 95
    :goto_0
    iput-object v1, p0, Lcom/foobnix/sys/ZipArchiveInputStream;->zis:Lnet/lingala/zip4j/io/inputstream/ZipInputStream;

    .line 98
    :cond_0
    iget-object v0, p0, Lcom/foobnix/sys/ZipArchiveInputStream;->inputStream:Lnet/lingala/zip4j/io/inputstream/ZipInputStream;

    if-eqz v0, :cond_1

    .line 100
    :try_start_1
    invoke-virtual {v0}, Lnet/lingala/zip4j/io/inputstream/ZipInputStream;->close()V

    .line 101
    iput-object v1, p0, Lcom/foobnix/sys/ZipArchiveInputStream;->inputStream:Lnet/lingala/zip4j/io/inputstream/ZipInputStream;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    const/4 v1, 0x0

    .line 103
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :cond_1
    :goto_1
    return-void
.end method

.method private openStream()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 128
    iget-object v0, p0, Lcom/foobnix/sys/ZipArchiveInputStream;->zis:Lnet/lingala/zip4j/io/inputstream/ZipInputStream;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 132
    :cond_0
    iget-object v0, p0, Lcom/foobnix/sys/ZipArchiveInputStream;->inputStream:Lnet/lingala/zip4j/io/inputstream/ZipInputStream;

    if-nez v0, :cond_1

    .line 133
    iget-object v0, p0, Lcom/foobnix/sys/ZipArchiveInputStream;->zp:Lnet/lingala/zip4j/ZipFile;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "openStream"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 135
    :try_start_0
    iget-object v0, p0, Lcom/foobnix/sys/ZipArchiveInputStream;->zp:Lnet/lingala/zip4j/ZipFile;

    iget-object v1, p0, Lcom/foobnix/sys/ZipArchiveInputStream;->current:Lnet/lingala/zip4j/model/FileHeader;

    invoke-virtual {v0, v1}, Lnet/lingala/zip4j/ZipFile;->getInputStream(Lnet/lingala/zip4j/model/FileHeader;)Lnet/lingala/zip4j/io/inputstream/ZipInputStream;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/sys/ZipArchiveInputStream;->inputStream:Lnet/lingala/zip4j/io/inputstream/ZipInputStream;
    :try_end_0
    .catch Lnet/lingala/zip4j/exception/ZipException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 137
    :catch_0
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    throw v0

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public close()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 75
    invoke-direct {p0}, Lcom/foobnix/sys/ZipArchiveInputStream;->closeStream()V

    return-void
.end method

.method public getNextEntry()Lcom/foobnix/sys/ArchiveEntry;
    .locals 3

    .line 109
    iget-object v0, p0, Lcom/foobnix/sys/ZipArchiveInputStream;->zis:Lnet/lingala/zip4j/io/inputstream/ZipInputStream;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 111
    :try_start_0
    invoke-virtual {v0}, Lnet/lingala/zip4j/io/inputstream/ZipInputStream;->getNextEntry()Lnet/lingala/zip4j/model/LocalFileHeader;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 112
    new-instance v2, Lcom/foobnix/sys/ArchiveEntry;

    invoke-direct {v2, v0}, Lcom/foobnix/sys/ArchiveEntry;-><init>(Lnet/lingala/zip4j/model/AbstractFileHeader;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    :catch_0
    :cond_0
    return-object v1

    .line 119
    :cond_1
    iget-object v0, p0, Lcom/foobnix/sys/ZipArchiveInputStream;->iterator:Ljava/util/Iterator;

    if-eqz v0, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    .line 122
    :cond_2
    invoke-direct {p0}, Lcom/foobnix/sys/ZipArchiveInputStream;->closeStream()V

    .line 123
    iget-object v0, p0, Lcom/foobnix/sys/ZipArchiveInputStream;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/lingala/zip4j/model/FileHeader;

    iput-object v0, p0, Lcom/foobnix/sys/ZipArchiveInputStream;->current:Lnet/lingala/zip4j/model/FileHeader;

    if-eqz v0, :cond_3

    .line 124
    new-instance v0, Lcom/foobnix/sys/ArchiveEntry;

    iget-object v1, p0, Lcom/foobnix/sys/ZipArchiveInputStream;->current:Lnet/lingala/zip4j/model/FileHeader;

    invoke-direct {v0, v1}, Lcom/foobnix/sys/ArchiveEntry;-><init>(Lnet/lingala/zip4j/model/AbstractFileHeader;)V

    return-object v0

    :cond_3
    :goto_0
    return-object v1
.end method

.method public read()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 144
    iget-object v0, p0, Lcom/foobnix/sys/ZipArchiveInputStream;->zis:Lnet/lingala/zip4j/io/inputstream/ZipInputStream;

    if-eqz v0, :cond_0

    .line 145
    invoke-virtual {v0}, Lnet/lingala/zip4j/io/inputstream/ZipInputStream;->read()I

    move-result v0

    return v0

    .line 147
    :cond_0
    invoke-direct {p0}, Lcom/foobnix/sys/ZipArchiveInputStream;->openStream()V

    .line 148
    iget-object v0, p0, Lcom/foobnix/sys/ZipArchiveInputStream;->inputStream:Lnet/lingala/zip4j/io/inputstream/ZipInputStream;

    invoke-virtual {v0}, Lnet/lingala/zip4j/io/inputstream/ZipInputStream;->read()I

    move-result v0

    return v0
.end method

.method public read([B)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 153
    iget-object v0, p0, Lcom/foobnix/sys/ZipArchiveInputStream;->zis:Lnet/lingala/zip4j/io/inputstream/ZipInputStream;

    if-eqz v0, :cond_0

    .line 154
    invoke-virtual {v0, p1}, Lnet/lingala/zip4j/io/inputstream/ZipInputStream;->read([B)I

    move-result p1

    return p1

    .line 156
    :cond_0
    invoke-direct {p0}, Lcom/foobnix/sys/ZipArchiveInputStream;->openStream()V

    .line 157
    iget-object v0, p0, Lcom/foobnix/sys/ZipArchiveInputStream;->inputStream:Lnet/lingala/zip4j/io/inputstream/ZipInputStream;

    invoke-virtual {v0, p1}, Lnet/lingala/zip4j/io/inputstream/ZipInputStream;->read([B)I

    move-result p1

    return p1
.end method

.method public read([BII)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 162
    iget-object v0, p0, Lcom/foobnix/sys/ZipArchiveInputStream;->zis:Lnet/lingala/zip4j/io/inputstream/ZipInputStream;

    if-eqz v0, :cond_0

    .line 163
    invoke-virtual {v0, p1, p2, p3}, Lnet/lingala/zip4j/io/inputstream/ZipInputStream;->read([BII)I

    move-result p1

    return p1

    .line 165
    :cond_0
    invoke-direct {p0}, Lcom/foobnix/sys/ZipArchiveInputStream;->openStream()V

    .line 166
    iget-object v0, p0, Lcom/foobnix/sys/ZipArchiveInputStream;->inputStream:Lnet/lingala/zip4j/io/inputstream/ZipInputStream;

    invoke-virtual {v0, p1, p2, p3}, Lnet/lingala/zip4j/io/inputstream/ZipInputStream;->read([BII)I

    move-result p1

    return p1
.end method

.method public release()V
    .locals 1

    .line 79
    iget-object v0, p0, Lcom/foobnix/sys/ZipArchiveInputStream;->tempFile:Ljava/io/File;

    if-eqz v0, :cond_0

    .line 80
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 82
    :cond_0
    invoke-direct {p0}, Lcom/foobnix/sys/ZipArchiveInputStream;->closeStream()V

    .line 83
    iget-object v0, p0, Lcom/foobnix/sys/ZipArchiveInputStream;->zp:Lnet/lingala/zip4j/ZipFile;

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 84
    iput-object v0, p0, Lcom/foobnix/sys/ZipArchiveInputStream;->zp:Lnet/lingala/zip4j/ZipFile;

    :cond_1
    return-void
.end method
