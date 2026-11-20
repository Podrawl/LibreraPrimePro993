.class public Lcom/github/junrar/Archive;
.super Ljava/lang/Object;
.source "Archive.java"

# interfaces
.implements Ljava/io/Closeable;
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/github/junrar/Archive$NullOutputStream;,
        Lcom/github/junrar/Archive$EmptyInputStream;,
        Lcom/github/junrar/Archive$ExtractorExecutorHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/io/Closeable;",
        "Ljava/lang/Iterable<",
        "Lcom/github/junrar/rarfile/FileHeader;",
        ">;"
    }
.end annotation


# static fields
.field private static final MAX_HEADER_SIZE:I = 0x1400000

.field private static final PIPE_BUFFER_SIZE:I

.field private static final USE_EXECUTOR:Z

.field private static final logger:Lorg/slf4j/Logger;


# instance fields
.field private channel:Lcom/github/junrar/io/SeekableReadOnlyByteChannel;

.field private currentHeaderIndex:I

.field private final dataIO:Lcom/github/junrar/unpack/ComprDataIO;

.field private final headers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/github/junrar/rarfile/BaseBlock;",
            ">;"
        }
    .end annotation
.end field

.field private lastProcessedFileIndex:I

.field private markHead:Lcom/github/junrar/rarfile/MarkHeader;

.field private newMhd:Lcom/github/junrar/rarfile/MainHeader;

.field private nextFileHeader:Lcom/github/junrar/rarfile/FileHeader;

.field private password:Ljava/lang/String;

.field private totalPackedRead:J

.field private totalPackedSize:J

.field private unpack:Lcom/github/junrar/unpack/Unpack;

.field private final unrarCallback:Lcom/github/junrar/UnrarCallback;

.field private volume:Lcom/github/junrar/volume/Volume;

.field private volumeManager:Lcom/github/junrar/volume/VolumeManager;


# direct methods
.method public static synthetic $r8$lambda$Gb4qhS10xS6H6HxYFDzmazOxJL0(Ljava/lang/String;)Z
    .locals 0

    invoke-static {p0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$jsO3Te_kvmFiXtuTBfaZD5H5OKc(Ljava/lang/String;)I
    .locals 0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 90
    const-class v0, Lcom/github/junrar/Archive;

    invoke-static {v0}, Lorg/slf4j/LoggerFactory;->getLogger(Ljava/lang/Class;)Lorg/slf4j/Logger;

    move-result-object v0

    sput-object v0, Lcom/github/junrar/Archive;->logger:Lorg/slf4j/Logger;

    .line 94
    new-instance v0, Lcom/github/junrar/Archive$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/github/junrar/Archive$$ExternalSyntheticLambda0;-><init>()V

    const v1, 0x8000

    .line 97
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 94
    const-string v2, "junrar.extractor.buffer-size"

    invoke-static {v2, v0, v1}, Lcom/github/junrar/Archive;->getPropertyAs(Ljava/lang/String;Ljava/util/function/Function;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    sput v0, Lcom/github/junrar/Archive;->PIPE_BUFFER_SIZE:I

    .line 100
    new-instance v0, Lcom/github/junrar/Archive$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/github/junrar/Archive$$ExternalSyntheticLambda1;-><init>()V

    const/4 v1, 0x1

    .line 103
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    .line 100
    const-string v2, "junrar.extractor.use-executor"

    invoke-static {v2, v0, v1}, Lcom/github/junrar/Archive;->getPropertyAs(Ljava/lang/String;Ljava/util/function/Function;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    sput-boolean v0, Lcom/github/junrar/Archive;->USE_EXECUTOR:Z

    return-void
.end method

.method public constructor <init>(Lcom/github/junrar/volume/VolumeManager;Lcom/github/junrar/UnrarCallback;Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/github/junrar/exception/RarException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 147
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 112
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/github/junrar/Archive;->headers:Ljava/util/List;

    const/4 v0, 0x0

    .line 114
    iput-object v0, p0, Lcom/github/junrar/Archive;->markHead:Lcom/github/junrar/rarfile/MarkHeader;

    .line 116
    iput-object v0, p0, Lcom/github/junrar/Archive;->newMhd:Lcom/github/junrar/rarfile/MainHeader;

    const/4 v1, -0x1

    .line 125
    iput v1, p0, Lcom/github/junrar/Archive;->lastProcessedFileIndex:I

    const-wide/16 v1, 0x0

    .line 130
    iput-wide v1, p0, Lcom/github/junrar/Archive;->totalPackedSize:J

    .line 135
    iput-wide v1, p0, Lcom/github/junrar/Archive;->totalPackedRead:J

    .line 149
    iput-object p1, p0, Lcom/github/junrar/Archive;->volumeManager:Lcom/github/junrar/volume/VolumeManager;

    .line 150
    iput-object p2, p0, Lcom/github/junrar/Archive;->unrarCallback:Lcom/github/junrar/UnrarCallback;

    .line 151
    iput-object p3, p0, Lcom/github/junrar/Archive;->password:Ljava/lang/String;

    .line 154
    :try_start_0
    invoke-interface {p1, p0, v0}, Lcom/github/junrar/volume/VolumeManager;->nextVolume(Lcom/github/junrar/Archive;Lcom/github/junrar/volume/Volume;)Lcom/github/junrar/volume/Volume;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/github/junrar/Archive;->setVolume(Lcom/github/junrar/volume/Volume;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lcom/github/junrar/exception/RarException; {:try_start_0 .. :try_end_0} :catch_0

    .line 163
    new-instance p1, Lcom/github/junrar/unpack/ComprDataIO;

    invoke-direct {p1, p0}, Lcom/github/junrar/unpack/ComprDataIO;-><init>(Lcom/github/junrar/Archive;)V

    iput-object p1, p0, Lcom/github/junrar/Archive;->dataIO:Lcom/github/junrar/unpack/ComprDataIO;

    return-void

    :catch_0
    move-exception p1

    goto :goto_0

    :catch_1
    move-exception p1

    .line 157
    :goto_0
    :try_start_1
    invoke-virtual {p0}, Lcom/github/junrar/Archive;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2

    goto :goto_1

    .line 159
    :catch_2
    sget-object p2, Lcom/github/junrar/Archive;->logger:Lorg/slf4j/Logger;

    const-string p3, "Failed to close the archive after an internal error!"

    invoke-interface {p2, p3}, Lorg/slf4j/Logger;->error(Ljava/lang/String;)V

    .line 161
    :goto_1
    throw p1
.end method

.method public constructor <init>(Ljava/io/File;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/github/junrar/exception/RarException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 167
    new-instance v0, Lcom/github/junrar/volume/FileVolumeManager;

    invoke-direct {v0, p1}, Lcom/github/junrar/volume/FileVolumeManager;-><init>(Ljava/io/File;)V

    const/4 p1, 0x0

    invoke-direct {p0, v0, p1, p1}, Lcom/github/junrar/Archive;-><init>(Lcom/github/junrar/volume/VolumeManager;Lcom/github/junrar/UnrarCallback;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/File;Lcom/github/junrar/UnrarCallback;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/github/junrar/exception/RarException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 171
    new-instance v0, Lcom/github/junrar/volume/FileVolumeManager;

    invoke-direct {v0, p1}, Lcom/github/junrar/volume/FileVolumeManager;-><init>(Ljava/io/File;)V

    const/4 p1, 0x0

    invoke-direct {p0, v0, p2, p1}, Lcom/github/junrar/Archive;-><init>(Lcom/github/junrar/volume/VolumeManager;Lcom/github/junrar/UnrarCallback;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/File;Lcom/github/junrar/UnrarCallback;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/github/junrar/exception/RarException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 179
    new-instance v0, Lcom/github/junrar/volume/FileVolumeManager;

    invoke-direct {v0, p1}, Lcom/github/junrar/volume/FileVolumeManager;-><init>(Ljava/io/File;)V

    invoke-direct {p0, v0, p2, p3}, Lcom/github/junrar/Archive;-><init>(Lcom/github/junrar/volume/VolumeManager;Lcom/github/junrar/UnrarCallback;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/File;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/github/junrar/exception/RarException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 175
    new-instance v0, Lcom/github/junrar/volume/FileVolumeManager;

    invoke-direct {v0, p1}, Lcom/github/junrar/volume/FileVolumeManager;-><init>(Ljava/io/File;)V

    const/4 p1, 0x0

    invoke-direct {p0, v0, p1, p2}, Lcom/github/junrar/Archive;-><init>(Lcom/github/junrar/volume/VolumeManager;Lcom/github/junrar/UnrarCallback;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/github/junrar/exception/RarException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 183
    new-instance v0, Lcom/github/junrar/volume/InputStreamVolumeManager;

    invoke-direct {v0, p1}, Lcom/github/junrar/volume/InputStreamVolumeManager;-><init>(Ljava/io/InputStream;)V

    const/4 p1, 0x0

    invoke-direct {p0, v0, p1, p1}, Lcom/github/junrar/Archive;-><init>(Lcom/github/junrar/volume/VolumeManager;Lcom/github/junrar/UnrarCallback;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;Lcom/github/junrar/UnrarCallback;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/github/junrar/exception/RarException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 187
    new-instance v0, Lcom/github/junrar/volume/InputStreamVolumeManager;

    invoke-direct {v0, p1}, Lcom/github/junrar/volume/InputStreamVolumeManager;-><init>(Ljava/io/InputStream;)V

    const/4 p1, 0x0

    invoke-direct {p0, v0, p2, p1}, Lcom/github/junrar/Archive;-><init>(Lcom/github/junrar/volume/VolumeManager;Lcom/github/junrar/UnrarCallback;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;Lcom/github/junrar/UnrarCallback;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/github/junrar/exception/RarException;
        }
    .end annotation

    .line 195
    new-instance v0, Lcom/github/junrar/volume/InputStreamVolumeManager;

    invoke-direct {v0, p1}, Lcom/github/junrar/volume/InputStreamVolumeManager;-><init>(Ljava/io/InputStream;)V

    invoke-direct {p0, v0, p2, p3}, Lcom/github/junrar/Archive;-><init>(Lcom/github/junrar/volume/VolumeManager;Lcom/github/junrar/UnrarCallback;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/github/junrar/exception/RarException;
        }
    .end annotation

    .line 191
    new-instance v0, Lcom/github/junrar/volume/InputStreamVolumeManager;

    invoke-direct {v0, p1}, Lcom/github/junrar/volume/InputStreamVolumeManager;-><init>(Ljava/io/InputStream;)V

    const/4 p1, 0x0

    invoke-direct {p0, v0, p1, p2}, Lcom/github/junrar/Archive;-><init>(Lcom/github/junrar/volume/VolumeManager;Lcom/github/junrar/UnrarCallback;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$100(Ljava/lang/String;Ljava/util/function/Function;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 88
    invoke-static {p0, p1, p2}, Lcom/github/junrar/Archive;->getPropertyAs(Ljava/lang/String;Ljava/util/function/Function;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400(Lcom/github/junrar/Archive;)Lcom/github/junrar/rarfile/FileHeader;
    .locals 0

    .line 88
    iget-object p0, p0, Lcom/github/junrar/Archive;->nextFileHeader:Lcom/github/junrar/rarfile/FileHeader;

    return-object p0
.end method

.method static synthetic access$402(Lcom/github/junrar/Archive;Lcom/github/junrar/rarfile/FileHeader;)Lcom/github/junrar/rarfile/FileHeader;
    .locals 0

    .line 88
    iput-object p1, p0, Lcom/github/junrar/Archive;->nextFileHeader:Lcom/github/junrar/rarfile/FileHeader;

    return-object p1
.end method

.method private doExtractFile(Lcom/github/junrar/rarfile/FileHeader;Ljava/io/OutputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/github/junrar/exception/RarException;,
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 763
    invoke-direct {p0, p1, p2, v0}, Lcom/github/junrar/Archive;->doExtractFile(Lcom/github/junrar/rarfile/FileHeader;Ljava/io/OutputStream;Z)V

    return-void
.end method

.method private doExtractFile(Lcom/github/junrar/rarfile/FileHeader;Ljava/io/OutputStream;Z)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/github/junrar/exception/RarException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 768
    iget-object v0, p0, Lcom/github/junrar/Archive;->dataIO:Lcom/github/junrar/unpack/ComprDataIO;

    invoke-virtual {v0, p2}, Lcom/github/junrar/unpack/ComprDataIO;->init(Ljava/io/OutputStream;)V

    .line 769
    iget-object p2, p0, Lcom/github/junrar/Archive;->dataIO:Lcom/github/junrar/unpack/ComprDataIO;

    invoke-virtual {p2, p1}, Lcom/github/junrar/unpack/ComprDataIO;->init(Lcom/github/junrar/rarfile/FileHeader;)V

    .line 770
    iget-object p2, p0, Lcom/github/junrar/Archive;->dataIO:Lcom/github/junrar/unpack/ComprDataIO;

    invoke-virtual {p0}, Lcom/github/junrar/Archive;->isOldFormat()Z

    move-result v0

    if-eqz v0, :cond_0

    const-wide/16 v0, 0x0

    goto :goto_0

    :cond_0
    const-wide/16 v0, -0x1

    :goto_0
    invoke-virtual {p2, v0, v1}, Lcom/github/junrar/unpack/ComprDataIO;->setUnpFileCRC(J)V

    .line 771
    iget-object p2, p0, Lcom/github/junrar/Archive;->unpack:Lcom/github/junrar/unpack/Unpack;

    if-nez p2, :cond_1

    .line 772
    new-instance p2, Lcom/github/junrar/unpack/Unpack;

    iget-object v0, p0, Lcom/github/junrar/Archive;->dataIO:Lcom/github/junrar/unpack/ComprDataIO;

    invoke-direct {p2, v0}, Lcom/github/junrar/unpack/Unpack;-><init>(Lcom/github/junrar/unpack/ComprDataIO;)V

    iput-object p2, p0, Lcom/github/junrar/Archive;->unpack:Lcom/github/junrar/unpack/Unpack;

    .line 774
    :cond_1
    invoke-virtual {p1}, Lcom/github/junrar/rarfile/FileHeader;->isSolid()Z

    move-result p2

    if-nez p2, :cond_2

    .line 775
    iget-object p2, p0, Lcom/github/junrar/Archive;->unpack:Lcom/github/junrar/unpack/Unpack;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Lcom/github/junrar/unpack/Unpack;->init([B)V

    .line 777
    :cond_2
    iget-object p2, p0, Lcom/github/junrar/Archive;->unpack:Lcom/github/junrar/unpack/Unpack;

    invoke-virtual {p1}, Lcom/github/junrar/rarfile/FileHeader;->getFullUnpackSize()J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Lcom/github/junrar/unpack/Unpack;->setDestSize(J)V

    .line 779
    :try_start_0
    iget-object p2, p0, Lcom/github/junrar/Archive;->unpack:Lcom/github/junrar/unpack/Unpack;

    invoke-virtual {p1}, Lcom/github/junrar/rarfile/FileHeader;->getUnpVersion()B

    move-result v0

    invoke-virtual {p1}, Lcom/github/junrar/rarfile/FileHeader;->isSolid()Z

    move-result p1

    invoke-virtual {p2, v0, p1}, Lcom/github/junrar/unpack/Unpack;->doUnpack(IZ)V

    if-nez p3, :cond_5

    .line 782
    iget-object p1, p0, Lcom/github/junrar/Archive;->dataIO:Lcom/github/junrar/unpack/ComprDataIO;

    invoke-virtual {p1}, Lcom/github/junrar/unpack/ComprDataIO;->getSubHeader()Lcom/github/junrar/rarfile/FileHeader;

    move-result-object p1

    .line 783
    invoke-virtual {p1}, Lcom/github/junrar/rarfile/FileHeader;->isSplitAfter()Z

    move-result p2

    if-eqz p2, :cond_3

    iget-object p2, p0, Lcom/github/junrar/Archive;->dataIO:Lcom/github/junrar/unpack/ComprDataIO;

    invoke-virtual {p2}, Lcom/github/junrar/unpack/ComprDataIO;->getPackedCRC()J

    move-result-wide p2

    goto :goto_1

    .line 784
    :cond_3
    iget-object p2, p0, Lcom/github/junrar/Archive;->dataIO:Lcom/github/junrar/unpack/ComprDataIO;

    invoke-virtual {p2}, Lcom/github/junrar/unpack/ComprDataIO;->getUnpFileCRC()J

    move-result-wide p2

    :goto_1
    not-long p2, p2

    .line 785
    invoke-virtual {p1}, Lcom/github/junrar/rarfile/FileHeader;->getFileCRC()I

    move-result p1

    int-to-long v0, p1

    cmp-long p1, p2, v0

    if-nez p1, :cond_4

    goto :goto_2

    .line 787
    :cond_4
    new-instance p1, Lcom/github/junrar/exception/CrcErrorException;

    invoke-direct {p1}, Lcom/github/junrar/exception/CrcErrorException;-><init>()V

    throw p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_5
    :goto_2
    return-void

    :catch_0
    move-exception p1

    .line 797
    iget-object p2, p0, Lcom/github/junrar/Archive;->unpack:Lcom/github/junrar/unpack/Unpack;

    invoke-virtual {p2}, Lcom/github/junrar/unpack/Unpack;->cleanUp()V

    .line 798
    instance-of p2, p1, Lcom/github/junrar/exception/RarException;

    if-eqz p2, :cond_6

    .line 799
    check-cast p1, Lcom/github/junrar/exception/RarException;

    throw p1

    .line 801
    :cond_6
    new-instance p2, Lcom/github/junrar/exception/RarException;

    invoke-direct {p2, p1}, Lcom/github/junrar/exception/RarException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method

.method private static getPropertyAs(Ljava/lang/String;Ljava/util/function/Function;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            "Ljava/util/function/Function<",
            "Ljava/lang/String;",
            "TT;>;TT;)TT;"
        }
    .end annotation

    .line 674
    const-string v0, "default value must not be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 676
    :try_start_0
    invoke-static {p0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 677
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 678
    invoke-interface {p1, v0}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :cond_0
    return-object p2

    :catch_0
    move-exception p1

    goto :goto_0

    :catch_1
    move-exception p1

    .line 681
    :goto_0
    sget-object v0, Lcom/github/junrar/Archive;->logger:Lorg/slf4j/Logger;

    .line 684
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getTypeName()Ljava/lang/String;

    move-result-object v1

    filled-new-array {p0, v1, p2, p1}, [Ljava/lang/Object;

    move-result-object p0

    .line 681
    const-string p1, "Could not parse the System Property \'{}\' into an \'{}\'. Defaulting to \'{}\'"

    invoke-interface {v0, p1, p0}, Lorg/slf4j/Logger;->error(Ljava/lang/String;[Ljava/lang/Object;)V

    return-object p2
.end method

.method private readHeaders(J)V
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/github/junrar/exception/RarException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 303
    iput-object v0, p0, Lcom/github/junrar/Archive;->markHead:Lcom/github/junrar/rarfile/MarkHeader;

    .line 304
    iput-object v0, p0, Lcom/github/junrar/Archive;->newMhd:Lcom/github/junrar/rarfile/MainHeader;

    .line 305
    iget-object v1, p0, Lcom/github/junrar/Archive;->headers:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    const/4 v1, 0x0

    .line 306
    iput v1, p0, Lcom/github/junrar/Archive;->currentHeaderIndex:I

    .line 311
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 315
    :goto_0
    new-instance v3, Lcom/github/junrar/io/RawDataIo;

    iget-object v4, p0, Lcom/github/junrar/Archive;->channel:Lcom/github/junrar/io/SeekableReadOnlyByteChannel;

    invoke-direct {v3, v4}, Lcom/github/junrar/io/RawDataIo;-><init>(Lcom/github/junrar/io/SeekableReadOnlyByteChannel;)V

    const-wide/16 v4, 0x7

    const/high16 v6, 0x1400000

    .line 316
    invoke-static {v4, v5, v6}, Lcom/github/junrar/Archive;->safelyAllocate(JI)[B

    move-result-object v4

    .line 319
    iget-object v5, p0, Lcom/github/junrar/Archive;->newMhd:Lcom/github/junrar/rarfile/MainHeader;

    const/16 v7, 0x8

    if-eqz v5, :cond_0

    invoke-virtual {v5}, Lcom/github/junrar/rarfile/MainHeader;->isEncrypted()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 320
    new-array v5, v7, [B

    .line 321
    invoke-virtual {v3, v5, v7}, Lcom/github/junrar/io/RawDataIo;->readFully([BI)I

    .line 323
    :try_start_0
    iget-object v8, p0, Lcom/github/junrar/Archive;->password:Ljava/lang/String;

    invoke-static {v8, v5}, Lcom/github/junrar/crypt/Rijndael;->buildDecipherer(Ljava/lang/String;[B)Ljavax/crypto/Cipher;

    move-result-object v5

    .line 324
    invoke-virtual {v3, v5}, Lcom/github/junrar/io/RawDataIo;->setCipher(Ljavax/crypto/Cipher;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 326
    new-instance p2, Lcom/github/junrar/exception/InitDeciphererFailedException;

    invoke-direct {p2, p1}, Lcom/github/junrar/exception/InitDeciphererFailedException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    .line 330
    :cond_0
    :goto_1
    iget-object v5, p0, Lcom/github/junrar/Archive;->channel:Lcom/github/junrar/io/SeekableReadOnlyByteChannel;

    invoke-interface {v5}, Lcom/github/junrar/io/SeekableReadOnlyByteChannel;->getPosition()J

    move-result-wide v8

    cmp-long v5, v8, p1

    if-ltz v5, :cond_1

    goto :goto_2

    .line 338
    :cond_1
    array-length v5, v4

    invoke-virtual {v3, v4, v5}, Lcom/github/junrar/io/RawDataIo;->readFully([BI)I

    move-result v5

    if-nez v5, :cond_2

    :goto_2
    return-void

    .line 343
    :cond_2
    new-instance v5, Lcom/github/junrar/rarfile/BaseBlock;

    invoke-direct {v5, v4}, Lcom/github/junrar/rarfile/BaseBlock;-><init>([B)V

    .line 345
    invoke-virtual {v5, v8, v9}, Lcom/github/junrar/rarfile/BaseBlock;->setPositionInFile(J)V

    .line 347
    invoke-virtual {v5}, Lcom/github/junrar/rarfile/BaseBlock;->getHeaderType()Lcom/github/junrar/rarfile/UnrarHeadertype;

    move-result-object v4

    if-eqz v4, :cond_17

    .line 352
    sget-object v8, Lcom/github/junrar/Archive$2;->$SwitchMap$com$github$junrar$rarfile$UnrarHeadertype:[I

    invoke-virtual {v4}, Lcom/github/junrar/rarfile/UnrarHeadertype;->ordinal()I

    move-result v4

    aget v4, v8, v4

    const/4 v8, 0x4

    const/4 v9, 0x7

    const/4 v10, 0x6

    packed-switch v4, :pswitch_data_0

    const-wide/16 v11, 0x4

    .line 437
    invoke-static {v11, v12, v6}, Lcom/github/junrar/Archive;->safelyAllocate(JI)[B

    move-result-object v4

    .line 438
    array-length v7, v4

    invoke-virtual {v3, v4, v7}, Lcom/github/junrar/io/RawDataIo;->readFully([BI)I

    .line 439
    new-instance v7, Lcom/github/junrar/rarfile/BlockHeader;

    invoke-direct {v7, v5, v4}, Lcom/github/junrar/rarfile/BlockHeader;-><init>(Lcom/github/junrar/rarfile/BaseBlock;[B)V

    .line 442
    sget-object v4, Lcom/github/junrar/Archive$2;->$SwitchMap$com$github$junrar$rarfile$UnrarHeadertype:[I

    invoke-virtual {v7}, Lcom/github/junrar/rarfile/BlockHeader;->getHeaderType()Lcom/github/junrar/rarfile/UnrarHeadertype;

    move-result-object v5

    invoke-virtual {v5}, Lcom/github/junrar/rarfile/UnrarHeadertype;->ordinal()I

    move-result v5

    aget v4, v4, v5

    const/4 v5, 0x1

    if-eq v4, v5, :cond_15

    const/4 v9, 0x2

    if-eq v4, v9, :cond_15

    const/4 v9, 0x3

    if-eq v4, v9, :cond_13

    if-ne v4, v8, :cond_12

    const-wide/16 v11, 0x3

    .line 483
    invoke-static {v11, v12, v6}, Lcom/github/junrar/Archive;->safelyAllocate(JI)[B

    move-result-object v4

    .line 484
    array-length v8, v4

    invoke-virtual {v3, v4, v8}, Lcom/github/junrar/io/RawDataIo;->readFully([BI)I

    .line 485
    new-instance v8, Lcom/github/junrar/rarfile/SubBlockHeader;

    invoke-direct {v8, v7, v4}, Lcom/github/junrar/rarfile/SubBlockHeader;-><init>(Lcom/github/junrar/rarfile/BlockHeader;[B)V

    .line 487
    invoke-virtual {v8}, Lcom/github/junrar/rarfile/SubBlockHeader;->print()V

    .line 488
    invoke-virtual {v8}, Lcom/github/junrar/rarfile/SubBlockHeader;->getSubType()Lcom/github/junrar/rarfile/SubBlockHeaderType;

    move-result-object v4

    if-nez v4, :cond_d

    goto/16 :goto_0

    .line 416
    :pswitch_0
    invoke-virtual {v5}, Lcom/github/junrar/rarfile/BaseBlock;->hasArchiveDataCRC()Z

    move-result p1

    if-eqz p1, :cond_3

    move v1, v8

    .line 419
    :cond_3
    invoke-virtual {v5}, Lcom/github/junrar/rarfile/BaseBlock;->hasVolumeNumber()Z

    move-result p1

    if-eqz p1, :cond_4

    add-int/lit8 v1, v1, 0x2

    :cond_4
    if-lez v1, :cond_5

    int-to-long p1, v1

    .line 424
    invoke-static {p1, p2, v6}, Lcom/github/junrar/Archive;->safelyAllocate(JI)[B

    move-result-object p1

    .line 425
    array-length p2, p1

    invoke-virtual {v3, p1, p2}, Lcom/github/junrar/io/RawDataIo;->readFully([BI)I

    .line 426
    new-instance p2, Lcom/github/junrar/rarfile/EndArcHeader;

    invoke-direct {p2, v5, p1}, Lcom/github/junrar/rarfile/EndArcHeader;-><init>(Lcom/github/junrar/rarfile/BaseBlock;[B)V

    goto :goto_3

    .line 428
    :cond_5
    new-instance p2, Lcom/github/junrar/rarfile/EndArcHeader;

    invoke-direct {p2, v5, v0}, Lcom/github/junrar/rarfile/EndArcHeader;-><init>(Lcom/github/junrar/rarfile/BaseBlock;[B)V

    .line 430
    :goto_3
    iget-object p1, p0, Lcom/github/junrar/Archive;->newMhd:Lcom/github/junrar/rarfile/MainHeader;

    invoke-virtual {p1}, Lcom/github/junrar/rarfile/MainHeader;->isMultiVolume()Z

    move-result p1

    if-nez p1, :cond_7

    invoke-virtual {p2}, Lcom/github/junrar/rarfile/EndArcHeader;->isValid()Z

    move-result p1

    if-eqz p1, :cond_6

    goto :goto_4

    .line 431
    :cond_6
    new-instance p1, Lcom/github/junrar/exception/CorruptHeaderException;

    const-string p2, "Invalid End Archive Header"

    invoke-direct {p1, p2}, Lcom/github/junrar/exception/CorruptHeaderException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 433
    :cond_7
    :goto_4
    iget-object p1, p0, Lcom/github/junrar/Archive;->headers:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    :pswitch_1
    int-to-long v7, v10

    .line 399
    invoke-static {v7, v8, v6}, Lcom/github/junrar/Archive;->safelyAllocate(JI)[B

    move-result-object v4

    .line 400
    array-length v6, v4

    invoke-virtual {v3, v4, v6}, Lcom/github/junrar/io/RawDataIo;->readFully([BI)I

    .line 401
    new-instance v3, Lcom/github/junrar/rarfile/CommentHeader;

    invoke-direct {v3, v5, v4}, Lcom/github/junrar/rarfile/CommentHeader;-><init>(Lcom/github/junrar/rarfile/BaseBlock;[B)V

    .line 402
    iget-object v4, p0, Lcom/github/junrar/Archive;->headers:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 404
    invoke-virtual {v3}, Lcom/github/junrar/rarfile/CommentHeader;->getPositionInFile()J

    move-result-wide v4

    invoke-virtual {p0}, Lcom/github/junrar/Archive;->isEncrypted()Z

    move-result v6

    invoke-virtual {v3, v6}, Lcom/github/junrar/rarfile/CommentHeader;->getHeaderSize(Z)S

    move-result v3

    int-to-long v6, v3

    add-long/2addr v4, v6

    .line 405
    iget-object v3, p0, Lcom/github/junrar/Archive;->channel:Lcom/github/junrar/io/SeekableReadOnlyByteChannel;

    invoke-interface {v3, v4, v5}, Lcom/github/junrar/io/SeekableReadOnlyByteChannel;->setPosition(J)V

    .line 407
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8

    .line 410
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 408
    :cond_8
    new-instance p1, Lcom/github/junrar/exception/BadRarArchiveException;

    invoke-direct {p1}, Lcom/github/junrar/exception/BadRarArchiveException;-><init>()V

    throw p1

    :pswitch_2
    int-to-long v7, v9

    .line 391
    invoke-static {v7, v8, v6}, Lcom/github/junrar/Archive;->safelyAllocate(JI)[B

    move-result-object v4

    .line 392
    array-length v6, v4

    invoke-virtual {v3, v4, v6}, Lcom/github/junrar/io/RawDataIo;->readFully([BI)I

    .line 393
    new-instance v3, Lcom/github/junrar/rarfile/AVHeader;

    invoke-direct {v3, v5, v4}, Lcom/github/junrar/rarfile/AVHeader;-><init>(Lcom/github/junrar/rarfile/BaseBlock;[B)V

    .line 394
    iget-object v4, p0, Lcom/github/junrar/Archive;->headers:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :pswitch_3
    int-to-long v7, v7

    .line 383
    invoke-static {v7, v8, v6}, Lcom/github/junrar/Archive;->safelyAllocate(JI)[B

    move-result-object v4

    .line 384
    array-length v6, v4

    invoke-virtual {v3, v4, v6}, Lcom/github/junrar/io/RawDataIo;->readFully([BI)I

    .line 385
    new-instance v3, Lcom/github/junrar/rarfile/SignHeader;

    invoke-direct {v3, v5, v4}, Lcom/github/junrar/rarfile/SignHeader;-><init>(Lcom/github/junrar/rarfile/BaseBlock;[B)V

    .line 386
    iget-object v4, p0, Lcom/github/junrar/Archive;->headers:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 372
    :pswitch_4
    invoke-virtual {v5}, Lcom/github/junrar/rarfile/BaseBlock;->hasEncryptVersion()Z

    move-result v4

    if-eqz v4, :cond_9

    goto :goto_5

    :cond_9
    move v9, v10

    :goto_5
    int-to-long v7, v9

    .line 374
    invoke-static {v7, v8, v6}, Lcom/github/junrar/Archive;->safelyAllocate(JI)[B

    move-result-object v4

    .line 375
    array-length v6, v4

    invoke-virtual {v3, v4, v6}, Lcom/github/junrar/io/RawDataIo;->readFully([BI)I

    .line 376
    new-instance v3, Lcom/github/junrar/rarfile/MainHeader;

    invoke-direct {v3, v5, v4}, Lcom/github/junrar/rarfile/MainHeader;-><init>(Lcom/github/junrar/rarfile/BaseBlock;[B)V

    .line 377
    iget-object v4, p0, Lcom/github/junrar/Archive;->headers:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 378
    iput-object v3, p0, Lcom/github/junrar/Archive;->newMhd:Lcom/github/junrar/rarfile/MainHeader;

    goto/16 :goto_0

    .line 355
    :pswitch_5
    new-instance v3, Lcom/github/junrar/rarfile/MarkHeader;

    invoke-direct {v3, v5}, Lcom/github/junrar/rarfile/MarkHeader;-><init>(Lcom/github/junrar/rarfile/BaseBlock;)V

    iput-object v3, p0, Lcom/github/junrar/Archive;->markHead:Lcom/github/junrar/rarfile/MarkHeader;

    .line 356
    invoke-virtual {v3}, Lcom/github/junrar/rarfile/MarkHeader;->isSignature()Z

    move-result v3

    if-nez v3, :cond_b

    .line 357
    iget-object p1, p0, Lcom/github/junrar/Archive;->markHead:Lcom/github/junrar/rarfile/MarkHeader;

    invoke-virtual {p1}, Lcom/github/junrar/rarfile/MarkHeader;->getVersion()Lcom/github/junrar/rarfile/RARVersion;

    move-result-object p1

    sget-object p2, Lcom/github/junrar/rarfile/RARVersion;->V5:Lcom/github/junrar/rarfile/RARVersion;

    if-ne p1, p2, :cond_a

    .line 358
    sget-object p1, Lcom/github/junrar/Archive;->logger:Lorg/slf4j/Logger;

    const-string p2, "Support for rar version 5 is not yet implemented!"

    invoke-interface {p1, p2}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;)V

    .line 359
    new-instance p1, Lcom/github/junrar/exception/UnsupportedRarV5Exception;

    invoke-direct {p1}, Lcom/github/junrar/exception/UnsupportedRarV5Exception;-><init>()V

    throw p1

    .line 361
    :cond_a
    new-instance p1, Lcom/github/junrar/exception/BadRarArchiveException;

    invoke-direct {p1}, Lcom/github/junrar/exception/BadRarArchiveException;-><init>()V

    throw p1

    .line 364
    :cond_b
    iget-object v3, p0, Lcom/github/junrar/Archive;->markHead:Lcom/github/junrar/rarfile/MarkHeader;

    invoke-virtual {v3}, Lcom/github/junrar/rarfile/MarkHeader;->isValid()Z

    move-result v3

    if-eqz v3, :cond_c

    .line 367
    iget-object v3, p0, Lcom/github/junrar/Archive;->headers:Ljava/util/List;

    iget-object v4, p0, Lcom/github/junrar/Archive;->markHead:Lcom/github/junrar/rarfile/MarkHeader;

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 365
    :cond_c
    new-instance p1, Lcom/github/junrar/exception/CorruptHeaderException;

    const-string p2, "Invalid Mark Header"

    invoke-direct {p1, p2}, Lcom/github/junrar/exception/CorruptHeaderException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 490
    :cond_d
    sget-object v7, Lcom/github/junrar/Archive$2;->$SwitchMap$com$github$junrar$rarfile$SubBlockHeaderType:[I

    invoke-virtual {v4}, Lcom/github/junrar/rarfile/SubBlockHeaderType;->ordinal()I

    move-result v4

    aget v4, v7, v4

    if-eq v4, v5, :cond_10

    if-eq v4, v9, :cond_f

    if-eq v4, v10, :cond_e

    goto :goto_6

    .line 519
    :cond_e
    invoke-virtual {v8, v1}, Lcom/github/junrar/rarfile/SubBlockHeader;->getHeaderSize(Z)S

    move-result v4

    add-int/lit8 v4, v4, -0xe

    int-to-long v4, v4

    .line 523
    invoke-static {v4, v5, v6}, Lcom/github/junrar/Archive;->safelyAllocate(JI)[B

    move-result-object v4

    .line 524
    array-length v5, v4

    invoke-virtual {v3, v4, v5}, Lcom/github/junrar/io/RawDataIo;->readFully([BI)I

    .line 525
    new-instance v3, Lcom/github/junrar/rarfile/UnixOwnersHeader;

    invoke-direct {v3, v8, v4}, Lcom/github/junrar/rarfile/UnixOwnersHeader;-><init>(Lcom/github/junrar/rarfile/SubBlockHeader;[B)V

    .line 527
    invoke-virtual {v3}, Lcom/github/junrar/rarfile/UnixOwnersHeader;->print()V

    .line 528
    iget-object v4, p0, Lcom/github/junrar/Archive;->headers:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_f
    const-wide/16 v4, 0xa

    .line 505
    invoke-static {v4, v5, v6}, Lcom/github/junrar/Archive;->safelyAllocate(JI)[B

    move-result-object v4

    .line 506
    array-length v5, v4

    invoke-virtual {v3, v4, v5}, Lcom/github/junrar/io/RawDataIo;->readFully([BI)I

    .line 507
    new-instance v3, Lcom/github/junrar/rarfile/EAHeader;

    invoke-direct {v3, v8, v4}, Lcom/github/junrar/rarfile/EAHeader;-><init>(Lcom/github/junrar/rarfile/SubBlockHeader;[B)V

    .line 509
    invoke-virtual {v3}, Lcom/github/junrar/rarfile/EAHeader;->print()V

    .line 510
    iget-object v4, p0, Lcom/github/junrar/Archive;->headers:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_10
    const-wide/16 v4, 0x8

    .line 492
    invoke-static {v4, v5, v6}, Lcom/github/junrar/Archive;->safelyAllocate(JI)[B

    move-result-object v4

    .line 493
    array-length v5, v4

    invoke-virtual {v3, v4, v5}, Lcom/github/junrar/io/RawDataIo;->readFully([BI)I

    .line 494
    new-instance v3, Lcom/github/junrar/rarfile/MacInfoHeader;

    invoke-direct {v3, v8, v4}, Lcom/github/junrar/rarfile/MacInfoHeader;-><init>(Lcom/github/junrar/rarfile/SubBlockHeader;[B)V

    .line 496
    invoke-virtual {v3}, Lcom/github/junrar/rarfile/MacInfoHeader;->print()V

    .line 497
    iget-object v4, p0, Lcom/github/junrar/Archive;->headers:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 537
    :goto_6
    invoke-virtual {v8}, Lcom/github/junrar/rarfile/SubBlockHeader;->getPositionInFile()J

    move-result-wide v3

    invoke-virtual {p0}, Lcom/github/junrar/Archive;->isEncrypted()Z

    move-result v5

    invoke-virtual {v8, v5}, Lcom/github/junrar/rarfile/SubBlockHeader;->getHeaderSize(Z)S

    move-result v5

    int-to-long v5, v5

    add-long/2addr v3, v5

    invoke-virtual {v8}, Lcom/github/junrar/rarfile/SubBlockHeader;->getDataSize()J

    move-result-wide v5

    add-long/2addr v3, v5

    .line 538
    iget-object v5, p0, Lcom/github/junrar/Archive;->channel:Lcom/github/junrar/io/SeekableReadOnlyByteChannel;

    invoke-interface {v5, v3, v4}, Lcom/github/junrar/io/SeekableReadOnlyByteChannel;->setPosition(J)V

    .line 540
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_11

    .line 543
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 541
    :cond_11
    new-instance p1, Lcom/github/junrar/exception/BadRarArchiveException;

    invoke-direct {p1}, Lcom/github/junrar/exception/BadRarArchiveException;-><init>()V

    throw p1

    .line 548
    :cond_12
    sget-object p1, Lcom/github/junrar/Archive;->logger:Lorg/slf4j/Logger;

    const-string p2, "Unknown Header"

    invoke-interface {p1, p2}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;)V

    .line 549
    new-instance p1, Lcom/github/junrar/exception/NotRarArchiveException;

    invoke-direct {p1}, Lcom/github/junrar/exception/NotRarArchiveException;-><init>()V

    throw p1

    .line 467
    :cond_13
    invoke-virtual {v7, v1}, Lcom/github/junrar/rarfile/BlockHeader;->getHeaderSize(Z)S

    move-result v4

    add-int/lit8 v4, v4, -0xb

    int-to-long v4, v4

    .line 470
    invoke-static {v4, v5, v6}, Lcom/github/junrar/Archive;->safelyAllocate(JI)[B

    move-result-object v4

    .line 471
    array-length v5, v4

    invoke-virtual {v3, v4, v5}, Lcom/github/junrar/io/RawDataIo;->readFully([BI)I

    .line 472
    new-instance v3, Lcom/github/junrar/rarfile/ProtectHeader;

    invoke-direct {v3, v7, v4}, Lcom/github/junrar/rarfile/ProtectHeader;-><init>(Lcom/github/junrar/rarfile/BlockHeader;[B)V

    .line 473
    invoke-virtual {v3}, Lcom/github/junrar/rarfile/ProtectHeader;->getPositionInFile()J

    move-result-wide v4

    invoke-virtual {p0}, Lcom/github/junrar/Archive;->isEncrypted()Z

    move-result v6

    invoke-virtual {v3, v6}, Lcom/github/junrar/rarfile/ProtectHeader;->getHeaderSize(Z)S

    move-result v6

    int-to-long v6, v6

    add-long/2addr v4, v6

    invoke-virtual {v3}, Lcom/github/junrar/rarfile/ProtectHeader;->getDataSize()J

    move-result-wide v6

    add-long/2addr v4, v6

    .line 474
    iget-object v3, p0, Lcom/github/junrar/Archive;->channel:Lcom/github/junrar/io/SeekableReadOnlyByteChannel;

    invoke-interface {v3, v4, v5}, Lcom/github/junrar/io/SeekableReadOnlyByteChannel;->setPosition(J)V

    .line 476
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_14

    .line 479
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 477
    :cond_14
    new-instance p1, Lcom/github/junrar/exception/BadRarArchiveException;

    invoke-direct {p1}, Lcom/github/junrar/exception/BadRarArchiveException;-><init>()V

    throw p1

    .line 445
    :cond_15
    invoke-virtual {v7, v1}, Lcom/github/junrar/rarfile/BlockHeader;->getHeaderSize(Z)S

    move-result v4

    add-int/lit8 v4, v4, -0xb

    int-to-long v4, v4

    .line 448
    invoke-static {v4, v5, v6}, Lcom/github/junrar/Archive;->safelyAllocate(JI)[B

    move-result-object v4

    .line 450
    :try_start_1
    array-length v5, v4

    invoke-virtual {v3, v4, v5}, Lcom/github/junrar/io/RawDataIo;->readFully([BI)I
    :try_end_1
    .catch Ljava/io/EOFException; {:try_start_1 .. :try_end_1} :catch_1

    .line 455
    new-instance v3, Lcom/github/junrar/rarfile/FileHeader;

    invoke-direct {v3, v7, v4}, Lcom/github/junrar/rarfile/FileHeader;-><init>(Lcom/github/junrar/rarfile/BlockHeader;[B)V

    .line 456
    iget-object v4, p0, Lcom/github/junrar/Archive;->headers:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 457
    invoke-virtual {v3}, Lcom/github/junrar/rarfile/FileHeader;->getPositionInFile()J

    move-result-wide v4

    invoke-virtual {p0}, Lcom/github/junrar/Archive;->isEncrypted()Z

    move-result v6

    invoke-virtual {v3, v6}, Lcom/github/junrar/rarfile/FileHeader;->getHeaderSize(Z)S

    move-result v6

    int-to-long v6, v6

    add-long/2addr v4, v6

    invoke-virtual {v3}, Lcom/github/junrar/rarfile/FileHeader;->getFullPackSize()J

    move-result-wide v6

    add-long/2addr v4, v6

    .line 458
    iget-object v3, p0, Lcom/github/junrar/Archive;->channel:Lcom/github/junrar/io/SeekableReadOnlyByteChannel;

    invoke-interface {v3, v4, v5}, Lcom/github/junrar/io/SeekableReadOnlyByteChannel;->setPosition(J)V

    .line 460
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_16

    .line 463
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    .line 461
    :cond_16
    new-instance p1, Lcom/github/junrar/exception/BadRarArchiveException;

    invoke-direct {p1}, Lcom/github/junrar/exception/BadRarArchiveException;-><init>()V

    throw p1

    .line 452
    :catch_1
    new-instance p1, Lcom/github/junrar/exception/CorruptHeaderException;

    const-string p2, "Unexpected end of file"

    invoke-direct {p1, p2}, Lcom/github/junrar/exception/CorruptHeaderException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 349
    :cond_17
    sget-object p1, Lcom/github/junrar/Archive;->logger:Lorg/slf4j/Logger;

    const-string p2, "unknown block header!"

    invoke-interface {p1, p2}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;)V

    .line 350
    new-instance p1, Lcom/github/junrar/exception/CorruptHeaderException;

    invoke-direct {p1}, Lcom/github/junrar/exception/CorruptHeaderException;-><init>()V

    throw p1

    :pswitch_data_0
    .packed-switch 0x5
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static safelyAllocate(JI)[B
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/github/junrar/exception/RarException;
        }
    .end annotation

    if-ltz p2, :cond_1

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-ltz v0, :cond_0

    int-to-long v0, p2

    cmp-long p2, p0, v0

    if-gtz p2, :cond_0

    long-to-int p0, p0

    .line 564
    new-array p0, p0, [B

    return-object p0

    .line 562
    :cond_0
    new-instance p0, Lcom/github/junrar/exception/BadRarArchiveException;

    invoke-direct {p0}, Lcom/github/junrar/exception/BadRarArchiveException;-><init>()V

    throw p0

    .line 559
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "maxsize must be >= 0"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private setChannel(Lcom/github/junrar/io/SeekableReadOnlyByteChannel;J)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/github/junrar/exception/RarException;
        }
    .end annotation

    .line 199
    const-string v0, "exception in archive constructor maybe file is encrypted, corrupt or support not yet implemented"

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/github/junrar/Archive;->totalPackedSize:J

    .line 200
    iput-wide v1, p0, Lcom/github/junrar/Archive;->totalPackedRead:J

    .line 201
    invoke-virtual {p0}, Lcom/github/junrar/Archive;->close()V

    .line 202
    iput-object p1, p0, Lcom/github/junrar/Archive;->channel:Lcom/github/junrar/io/SeekableReadOnlyByteChannel;

    .line 204
    :try_start_0
    invoke-direct {p0, p2, p3}, Lcom/github/junrar/Archive;->readHeaders(J)V
    :try_end_0
    .catch Lcom/github/junrar/exception/UnsupportedRarEncryptedException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Lcom/github/junrar/exception/UnsupportedRarV5Exception; {:try_start_0 .. :try_end_0} :catch_3
    .catch Lcom/github/junrar/exception/CorruptHeaderException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Lcom/github/junrar/exception/BadRarArchiveException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 209
    sget-object p2, Lcom/github/junrar/Archive;->logger:Lorg/slf4j/Logger;

    invoke-interface {p2, v0, p1}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 213
    :goto_0
    iget-object p1, p0, Lcom/github/junrar/Archive;->headers:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/github/junrar/rarfile/BaseBlock;

    .line 214
    invoke-virtual {p2}, Lcom/github/junrar/rarfile/BaseBlock;->getHeaderType()Lcom/github/junrar/rarfile/UnrarHeadertype;

    move-result-object p3

    sget-object v0, Lcom/github/junrar/rarfile/UnrarHeadertype;->FileHeader:Lcom/github/junrar/rarfile/UnrarHeadertype;

    if-ne p3, v0, :cond_0

    .line 215
    iget-wide v0, p0, Lcom/github/junrar/Archive;->totalPackedSize:J

    check-cast p2, Lcom/github/junrar/rarfile/FileHeader;

    invoke-virtual {p2}, Lcom/github/junrar/rarfile/FileHeader;->getFullPackSize()J

    move-result-wide p2

    add-long/2addr v0, p2

    iput-wide v0, p0, Lcom/github/junrar/Archive;->totalPackedSize:J

    goto :goto_1

    .line 218
    :cond_1
    iget-object p1, p0, Lcom/github/junrar/Archive;->unrarCallback:Lcom/github/junrar/UnrarCallback;

    if-eqz p1, :cond_2

    .line 219
    iget-wide p2, p0, Lcom/github/junrar/Archive;->totalPackedRead:J

    iget-wide v0, p0, Lcom/github/junrar/Archive;->totalPackedSize:J

    invoke-interface {p1, p2, p3, v0, v1}, Lcom/github/junrar/UnrarCallback;->volumeProgressChanged(JJ)V

    :cond_2
    return-void

    :catch_1
    move-exception p1

    goto :goto_2

    :catch_2
    move-exception p1

    goto :goto_2

    :catch_3
    move-exception p1

    goto :goto_2

    :catch_4
    move-exception p1

    .line 206
    :goto_2
    sget-object p2, Lcom/github/junrar/Archive;->logger:Lorg/slf4j/Logger;

    invoke-interface {p2, v0, p1}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 207
    throw p1
.end method

.method private skipFile(Lcom/github/junrar/rarfile/FileHeader;)V
    .locals 4

    .line 609
    invoke-virtual {p1}, Lcom/github/junrar/rarfile/FileHeader;->getFullUnpackSize()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_0

    goto :goto_0

    .line 613
    :cond_0
    :try_start_0
    new-instance v0, Lcom/github/junrar/Archive$NullOutputStream;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/github/junrar/Archive$NullOutputStream;-><init>(Lcom/github/junrar/Archive$1;)V

    const/4 v1, 0x1

    invoke-direct {p0, p1, v0, v1}, Lcom/github/junrar/Archive;->doExtractFile(Lcom/github/junrar/rarfile/FileHeader;Ljava/io/OutputStream;Z)V
    :try_end_0
    .catch Lcom/github/junrar/exception/RarException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 617
    sget-object v1, Lcom/github/junrar/Archive;->logger:Lorg/slf4j/Logger;

    invoke-virtual {p1}, Lcom/github/junrar/rarfile/FileHeader;->getFileName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    const-string v2, "IO error skipping file {}: {}"

    invoke-interface {v1, v2, p1, v0}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_0

    :catch_1
    move-exception v0

    .line 615
    sget-object v1, Lcom/github/junrar/Archive;->logger:Lorg/slf4j/Logger;

    invoke-virtual {p1}, Lcom/github/junrar/rarfile/FileHeader;->getFileName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0}, Lcom/github/junrar/exception/RarException;->getMessage()Ljava/lang/String;

    move-result-object v0

    const-string v2, "Error skipping file {}: {}"

    invoke-interface {v1, v2, p1, v0}, Lorg/slf4j/Logger;->warn(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_0
    return-void
.end method


# virtual methods
.method public bytesReadRead(I)V
    .locals 4

    if-lez p1, :cond_0

    .line 226
    iget-wide v0, p0, Lcom/github/junrar/Archive;->totalPackedRead:J

    int-to-long v2, p1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/github/junrar/Archive;->totalPackedRead:J

    .line 227
    iget-object p1, p0, Lcom/github/junrar/Archive;->unrarCallback:Lcom/github/junrar/UnrarCallback;

    if-eqz p1, :cond_0

    .line 228
    iget-wide v2, p0, Lcom/github/junrar/Archive;->totalPackedSize:J

    invoke-interface {p1, v0, v1, v2, v3}, Lcom/github/junrar/UnrarCallback;->volumeProgressChanged(JJ)V

    :cond_0
    return-void
.end method

.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 825
    iget-object v0, p0, Lcom/github/junrar/Archive;->channel:Lcom/github/junrar/io/SeekableReadOnlyByteChannel;

    if-eqz v0, :cond_0

    .line 826
    invoke-interface {v0}, Lcom/github/junrar/io/SeekableReadOnlyByteChannel;->close()V

    const/4 v0, 0x0

    .line 827
    iput-object v0, p0, Lcom/github/junrar/Archive;->channel:Lcom/github/junrar/io/SeekableReadOnlyByteChannel;

    .line 829
    :cond_0
    iget-object v0, p0, Lcom/github/junrar/Archive;->unpack:Lcom/github/junrar/unpack/Unpack;

    if-eqz v0, :cond_1

    .line 830
    invoke-virtual {v0}, Lcom/github/junrar/unpack/Unpack;->cleanUp()V

    :cond_1
    return-void
.end method

.method public extractFile(Lcom/github/junrar/rarfile/FileHeader;Ljava/io/OutputStream;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/github/junrar/exception/RarException;
        }
    .end annotation

    .line 576
    invoke-virtual {p0}, Lcom/github/junrar/Archive;->getFileHeaders()Ljava/util/List;

    move-result-object v0

    .line 577
    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v1

    if-ltz v1, :cond_5

    .line 582
    :try_start_0
    iget-object v2, p0, Lcom/github/junrar/Archive;->newMhd:Lcom/github/junrar/rarfile/MainHeader;

    invoke-virtual {v2}, Lcom/github/junrar/rarfile/MainHeader;->isSolid()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {p1}, Lcom/github/junrar/rarfile/FileHeader;->isSolid()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 585
    :cond_0
    iget v2, p0, Lcom/github/junrar/Archive;->lastProcessedFileIndex:I

    if-ge v1, v2, :cond_2

    .line 588
    iget-object v2, p0, Lcom/github/junrar/Archive;->unpack:Lcom/github/junrar/unpack/Unpack;

    if-eqz v2, :cond_1

    const/4 v3, 0x0

    .line 589
    invoke-virtual {v2, v3}, Lcom/github/junrar/unpack/Unpack;->init([B)V

    :cond_1
    const/4 v2, -0x1

    .line 591
    iput v2, p0, Lcom/github/junrar/Archive;->lastProcessedFileIndex:I

    .line 593
    :cond_2
    iget v2, p0, Lcom/github/junrar/Archive;->lastProcessedFileIndex:I

    :goto_0
    add-int/lit8 v2, v2, 0x1

    if-ge v2, v1, :cond_3

    .line 594
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/github/junrar/rarfile/FileHeader;

    invoke-direct {p0, v3}, Lcom/github/junrar/Archive;->skipFile(Lcom/github/junrar/rarfile/FileHeader;)V

    goto :goto_0

    .line 597
    :cond_3
    invoke-direct {p0, p1, p2}, Lcom/github/junrar/Archive;->doExtractFile(Lcom/github/junrar/rarfile/FileHeader;Ljava/io/OutputStream;)V

    .line 598
    iput v1, p0, Lcom/github/junrar/Archive;->lastProcessedFileIndex:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 600
    instance-of p2, p1, Lcom/github/junrar/exception/RarException;

    if-eqz p2, :cond_4

    .line 601
    check-cast p1, Lcom/github/junrar/exception/RarException;

    throw p1

    .line 603
    :cond_4
    new-instance p2, Lcom/github/junrar/exception/RarException;

    invoke-direct {p2, p1}, Lcom/github/junrar/exception/RarException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    .line 579
    :cond_5
    new-instance p1, Lcom/github/junrar/exception/HeaderNotInArchiveException;

    invoke-direct {p1}, Lcom/github/junrar/exception/HeaderNotInArchiveException;-><init>()V

    throw p1
.end method

.method public getChannel()Lcom/github/junrar/io/SeekableReadOnlyByteChannel;
    .locals 1

    .line 235
    iget-object v0, p0, Lcom/github/junrar/Archive;->channel:Lcom/github/junrar/io/SeekableReadOnlyByteChannel;

    return-object v0
.end method

.method public getFileHeaders()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/github/junrar/rarfile/FileHeader;",
            ">;"
        }
    .end annotation

    .line 251
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 252
    iget-object v1, p0, Lcom/github/junrar/Archive;->headers:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/github/junrar/rarfile/BaseBlock;

    .line 253
    invoke-virtual {v2}, Lcom/github/junrar/rarfile/BaseBlock;->getHeaderType()Lcom/github/junrar/rarfile/UnrarHeadertype;

    move-result-object v3

    sget-object v4, Lcom/github/junrar/rarfile/UnrarHeadertype;->FileHeader:Lcom/github/junrar/rarfile/UnrarHeadertype;

    invoke-virtual {v3, v4}, Lcom/github/junrar/rarfile/UnrarHeadertype;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 254
    check-cast v2, Lcom/github/junrar/rarfile/FileHeader;

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public getHeaders()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/github/junrar/rarfile/BaseBlock;",
            ">;"
        }
    .end annotation

    .line 244
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/github/junrar/Archive;->headers:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public getInputStream(Lcom/github/junrar/rarfile/FileHeader;)Ljava/io/InputStream;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 728
    invoke-virtual {p1}, Lcom/github/junrar/rarfile/FileHeader;->getFullUnpackSize()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_0

    .line 729
    new-instance p1, Lcom/github/junrar/Archive$EmptyInputStream;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Lcom/github/junrar/Archive$EmptyInputStream;-><init>(Lcom/github/junrar/Archive$1;)V

    return-object p1

    .line 734
    :cond_0
    invoke-virtual {p1}, Lcom/github/junrar/rarfile/FileHeader;->getFullUnpackSize()J

    move-result-wide v0

    sget v2, Lcom/github/junrar/Archive;->PIPE_BUFFER_SIZE:I

    int-to-long v2, v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    const-wide/16 v2, 0x1

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    .line 736
    new-instance v1, Ljava/io/PipedInputStream;

    invoke-direct {v1, v0}, Ljava/io/PipedInputStream;-><init>(I)V

    .line 737
    new-instance v0, Ljava/io/PipedOutputStream;

    invoke-direct {v0, v1}, Ljava/io/PipedOutputStream;-><init>(Ljava/io/PipedInputStream;)V

    .line 741
    new-instance v2, Lcom/github/junrar/Archive$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, p1, v0}, Lcom/github/junrar/Archive$$ExternalSyntheticLambda3;-><init>(Lcom/github/junrar/Archive;Lcom/github/junrar/rarfile/FileHeader;Ljava/io/PipedOutputStream;)V

    .line 752
    sget-boolean p1, Lcom/github/junrar/Archive;->USE_EXECUTOR:Z

    if-eqz p1, :cond_1

    .line 753
    invoke-static {}, Lcom/github/junrar/Archive$ExtractorExecutorHolder;->access$300()Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    invoke-interface {p1, v2}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-object v1

    .line 755
    :cond_1
    new-instance p1, Ljava/lang/Thread;

    invoke-direct {p1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-object v1
.end method

.method public getMainHeader()Lcom/github/junrar/rarfile/MainHeader;
    .locals 1

    .line 810
    iget-object v0, p0, Lcom/github/junrar/Archive;->newMhd:Lcom/github/junrar/rarfile/MainHeader;

    return-object v0
.end method

.method public getPassword()Ljava/lang/String;
    .locals 1

    .line 856
    iget-object v0, p0, Lcom/github/junrar/Archive;->password:Ljava/lang/String;

    return-object v0
.end method

.method public getUnrarCallback()Lcom/github/junrar/UnrarCallback;
    .locals 1

    .line 272
    iget-object v0, p0, Lcom/github/junrar/Archive;->unrarCallback:Lcom/github/junrar/UnrarCallback;

    return-object v0
.end method

.method public getVolume()Lcom/github/junrar/volume/Volume;
    .locals 1

    .line 852
    iget-object v0, p0, Lcom/github/junrar/Archive;->volume:Lcom/github/junrar/volume/Volume;

    return-object v0
.end method

.method public getVolumeManager()Lcom/github/junrar/volume/VolumeManager;
    .locals 1

    .line 838
    iget-object v0, p0, Lcom/github/junrar/Archive;->volumeManager:Lcom/github/junrar/volume/VolumeManager;

    return-object v0
.end method

.method public isEncrypted()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/github/junrar/exception/RarException;
        }
    .end annotation

    .line 280
    iget-object v0, p0, Lcom/github/junrar/Archive;->newMhd:Lcom/github/junrar/rarfile/MainHeader;

    if-eqz v0, :cond_0

    .line 281
    invoke-virtual {v0}, Lcom/github/junrar/rarfile/MainHeader;->isEncrypted()Z

    move-result v0

    return v0

    .line 283
    :cond_0
    new-instance v0, Lcom/github/junrar/exception/MainHeaderNullException;

    invoke-direct {v0}, Lcom/github/junrar/exception/MainHeaderNullException;-><init>()V

    throw v0
.end method

.method public isOldFormat()Z
    .locals 1

    .line 817
    iget-object v0, p0, Lcom/github/junrar/Archive;->markHead:Lcom/github/junrar/rarfile/MarkHeader;

    invoke-virtual {v0}, Lcom/github/junrar/rarfile/MarkHeader;->isOldFormat()Z

    move-result v0

    return v0
.end method

.method public isPasswordProtected()Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/github/junrar/exception/RarException;
        }
    .end annotation

    .line 292
    invoke-virtual {p0}, Lcom/github/junrar/Archive;->isEncrypted()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    .line 293
    :cond_0
    invoke-virtual {p0}, Lcom/github/junrar/Archive;->getFileHeaders()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/github/junrar/Archive$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lcom/github/junrar/Archive$$ExternalSyntheticLambda2;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/github/junrar/rarfile/FileHeader;",
            ">;"
        }
    .end annotation

    .line 876
    new-instance v0, Lcom/github/junrar/Archive$1;

    invoke-direct {v0, p0}, Lcom/github/junrar/Archive$1;-><init>(Lcom/github/junrar/Archive;)V

    return-object v0
.end method

.method synthetic lambda$getInputStream$0$com-github-junrar-Archive(Lcom/github/junrar/rarfile/FileHeader;Ljava/io/PipedOutputStream;)V
    .locals 0

    .line 743
    :try_start_0
    invoke-virtual {p0, p1, p2}, Lcom/github/junrar/Archive;->extractFile(Lcom/github/junrar/rarfile/FileHeader;Ljava/io/OutputStream;)V
    :try_end_0
    .catch Lcom/github/junrar/exception/RarException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 747
    :try_start_1
    invoke-virtual {p2}, Ljava/io/PipedOutputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2

    return-void

    :catchall_0
    move-exception p1

    :try_start_2
    invoke-virtual {p2}, Ljava/io/PipedOutputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 750
    :catch_0
    throw p1

    .line 747
    :catch_1
    :try_start_3
    invoke-virtual {p2}, Ljava/io/PipedOutputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2

    :catch_2
    return-void
.end method

.method public nextFileHeader()Lcom/github/junrar/rarfile/FileHeader;
    .locals 4

    .line 261
    iget-object v0, p0, Lcom/github/junrar/Archive;->headers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 262
    :cond_0
    iget v1, p0, Lcom/github/junrar/Archive;->currentHeaderIndex:I

    if-ge v1, v0, :cond_1

    .line 263
    iget-object v2, p0, Lcom/github/junrar/Archive;->headers:Ljava/util/List;

    add-int/lit8 v3, v1, 0x1

    iput v3, p0, Lcom/github/junrar/Archive;->currentHeaderIndex:I

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/github/junrar/rarfile/BaseBlock;

    .line 264
    invoke-virtual {v1}, Lcom/github/junrar/rarfile/BaseBlock;->getHeaderType()Lcom/github/junrar/rarfile/UnrarHeadertype;

    move-result-object v2

    sget-object v3, Lcom/github/junrar/rarfile/UnrarHeadertype;->FileHeader:Lcom/github/junrar/rarfile/UnrarHeadertype;

    if-ne v2, v3, :cond_0

    .line 265
    check-cast v1, Lcom/github/junrar/rarfile/FileHeader;

    return-object v1

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public setPassword(Ljava/lang/String;)V
    .locals 0

    .line 860
    iput-object p1, p0, Lcom/github/junrar/Archive;->password:Ljava/lang/String;

    return-void
.end method

.method public setVolume(Lcom/github/junrar/volume/Volume;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/github/junrar/exception/RarException;
        }
    .end annotation

    .line 870
    iput-object p1, p0, Lcom/github/junrar/Archive;->volume:Lcom/github/junrar/volume/Volume;

    .line 871
    invoke-interface {p1}, Lcom/github/junrar/volume/Volume;->getChannel()Lcom/github/junrar/io/SeekableReadOnlyByteChannel;

    move-result-object v0

    invoke-interface {p1}, Lcom/github/junrar/volume/Volume;->getLength()J

    move-result-wide v1

    invoke-direct {p0, v0, v1, v2}, Lcom/github/junrar/Archive;->setChannel(Lcom/github/junrar/io/SeekableReadOnlyByteChannel;J)V

    return-void
.end method

.method public setVolumeManager(Lcom/github/junrar/volume/VolumeManager;)V
    .locals 0

    .line 845
    iput-object p1, p0, Lcom/github/junrar/Archive;->volumeManager:Lcom/github/junrar/volume/VolumeManager;

    return-void
.end method
