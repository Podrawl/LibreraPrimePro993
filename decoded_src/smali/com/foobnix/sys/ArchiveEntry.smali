.class public Lcom/foobnix/sys/ArchiveEntry;
.super Ljava/lang/Object;
.source "ArchiveEntry.java"


# instance fields
.field private header:Lnet/lingala/zip4j/model/AbstractFileHeader;


# direct methods
.method public constructor <init>(Lnet/lingala/zip4j/model/AbstractFileHeader;)V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    iput-object p1, p0, Lcom/foobnix/sys/ArchiveEntry;->header:Lnet/lingala/zip4j/model/AbstractFileHeader;

    return-void
.end method


# virtual methods
.method public getCompressedSize()J
    .locals 2

    .line 21
    iget-object v0, p0, Lcom/foobnix/sys/ArchiveEntry;->header:Lnet/lingala/zip4j/model/AbstractFileHeader;

    invoke-virtual {v0}, Lnet/lingala/zip4j/model/AbstractFileHeader;->getCompressedSize()J

    move-result-wide v0

    return-wide v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 29
    iget-object v0, p0, Lcom/foobnix/sys/ArchiveEntry;->header:Lnet/lingala/zip4j/model/AbstractFileHeader;

    invoke-virtual {v0}, Lnet/lingala/zip4j/model/AbstractFileHeader;->isFileNameUTF8Encoded()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 30
    iget-object v0, p0, Lcom/foobnix/sys/ArchiveEntry;->header:Lnet/lingala/zip4j/model/AbstractFileHeader;

    invoke-virtual {v0}, Lnet/lingala/zip4j/model/AbstractFileHeader;->getFileName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 32
    :cond_0
    iget-object v0, p0, Lcom/foobnix/sys/ArchiveEntry;->header:Lnet/lingala/zip4j/model/AbstractFileHeader;

    invoke-virtual {v0}, Lnet/lingala/zip4j/model/AbstractFileHeader;->getFileName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->encode1251(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSize()J
    .locals 2

    .line 17
    iget-object v0, p0, Lcom/foobnix/sys/ArchiveEntry;->header:Lnet/lingala/zip4j/model/AbstractFileHeader;

    invoke-virtual {v0}, Lnet/lingala/zip4j/model/AbstractFileHeader;->getUncompressedSize()J

    move-result-wide v0

    return-wide v0
.end method

.method public isDirectory()Z
    .locals 1

    .line 25
    iget-object v0, p0, Lcom/foobnix/sys/ArchiveEntry;->header:Lnet/lingala/zip4j/model/AbstractFileHeader;

    invoke-virtual {v0}, Lnet/lingala/zip4j/model/AbstractFileHeader;->isDirectory()Z

    move-result v0

    return v0
.end method
