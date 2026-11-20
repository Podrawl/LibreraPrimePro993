.class public Lcom/github/junrar/unpack/ComprDataIO;
.super Ljava/lang/Object;
.source "ComprDataIO.java"


# instance fields
.field private final archive:Lcom/github/junrar/Archive;

.field private curPackRead:J

.field private curPackWrite:J

.field private curUnpRead:J

.field private curUnpWrite:J

.field private decryption:I

.field private encryption:I

.field private nextVolumeMissing:Z

.field private outputStream:Ljava/io/OutputStream;

.field private packCrc32:Ljava/util/zip/CRC32;

.field private packFileCRC:J

.field private packVolume:Z

.field private packedCRC:J

.field private processedArcSize:J

.field private skipUnpCRC:Z

.field private subHead:Lcom/github/junrar/rarfile/FileHeader;

.field private testMode:Z

.field private totalArcSize:J

.field private totalPackRead:J

.field private underlyingDataIo:Lcom/github/junrar/io/RawDataIo;

.field private unpArcSize:J

.field private unpCrc32:Ljava/util/zip/CRC32;

.field private unpFileCRC:J

.field private unpPackedSize:J

.field private unpVolume:Z


# direct methods
.method public constructor <init>(Lcom/github/junrar/Archive;)V
    .locals 0

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 84
    iput-object p1, p0, Lcom/github/junrar/unpack/ComprDataIO;->archive:Lcom/github/junrar/Archive;

    return-void
.end method


# virtual methods
.method public getCurPackRead()J
    .locals 2

    .line 224
    iget-wide v0, p0, Lcom/github/junrar/unpack/ComprDataIO;->curPackRead:J

    return-wide v0
.end method

.method public getCurPackWrite()J
    .locals 2

    .line 232
    iget-wide v0, p0, Lcom/github/junrar/unpack/ComprDataIO;->curPackWrite:J

    return-wide v0
.end method

.method public getCurUnpRead()J
    .locals 2

    .line 240
    iget-wide v0, p0, Lcom/github/junrar/unpack/ComprDataIO;->curUnpRead:J

    return-wide v0
.end method

.method public getCurUnpWrite()J
    .locals 2

    .line 248
    iget-wide v0, p0, Lcom/github/junrar/unpack/ComprDataIO;->curUnpWrite:J

    return-wide v0
.end method

.method public getDecryption()I
    .locals 1

    .line 256
    iget v0, p0, Lcom/github/junrar/unpack/ComprDataIO;->decryption:I

    return v0
.end method

.method public getEncryption()I
    .locals 1

    .line 264
    iget v0, p0, Lcom/github/junrar/unpack/ComprDataIO;->encryption:I

    return v0
.end method

.method public getPackFileCRC()J
    .locals 2

    .line 288
    iget-wide v0, p0, Lcom/github/junrar/unpack/ComprDataIO;->packFileCRC:J

    return-wide v0
.end method

.method public getPackedCRC()J
    .locals 2

    .line 280
    iget-wide v0, p0, Lcom/github/junrar/unpack/ComprDataIO;->packedCRC:J

    return-wide v0
.end method

.method public getProcessedArcSize()J
    .locals 2

    .line 304
    iget-wide v0, p0, Lcom/github/junrar/unpack/ComprDataIO;->processedArcSize:J

    return-wide v0
.end method

.method public getSubHeader()Lcom/github/junrar/rarfile/FileHeader;
    .locals 1

    .line 352
    iget-object v0, p0, Lcom/github/junrar/unpack/ComprDataIO;->subHead:Lcom/github/junrar/rarfile/FileHeader;

    return-object v0
.end method

.method public getTotalArcSize()J
    .locals 2

    .line 312
    iget-wide v0, p0, Lcom/github/junrar/unpack/ComprDataIO;->totalArcSize:J

    return-wide v0
.end method

.method public getTotalPackRead()J
    .locals 2

    .line 320
    iget-wide v0, p0, Lcom/github/junrar/unpack/ComprDataIO;->totalPackRead:J

    return-wide v0
.end method

.method public getUnpArcSize()J
    .locals 2

    .line 328
    iget-wide v0, p0, Lcom/github/junrar/unpack/ComprDataIO;->unpArcSize:J

    return-wide v0
.end method

.method public getUnpFileCRC()J
    .locals 2

    .line 336
    iget-wide v0, p0, Lcom/github/junrar/unpack/ComprDataIO;->unpFileCRC:J

    return-wide v0
.end method

.method public init(Lcom/github/junrar/rarfile/FileHeader;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/github/junrar/exception/RarException;
        }
    .end annotation

    .line 108
    invoke-virtual {p1}, Lcom/github/junrar/rarfile/FileHeader;->getPositionInFile()J

    move-result-wide v0

    iget-object v2, p0, Lcom/github/junrar/unpack/ComprDataIO;->archive:Lcom/github/junrar/Archive;

    invoke-virtual {v2}, Lcom/github/junrar/Archive;->isEncrypted()Z

    move-result v2

    invoke-virtual {p1, v2}, Lcom/github/junrar/rarfile/FileHeader;->getHeaderSize(Z)S

    move-result v2

    int-to-long v2, v2

    add-long/2addr v0, v2

    .line 109
    invoke-virtual {p1}, Lcom/github/junrar/rarfile/FileHeader;->getFullPackSize()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/github/junrar/unpack/ComprDataIO;->unpPackedSize:J

    .line 110
    iget-object v2, p0, Lcom/github/junrar/unpack/ComprDataIO;->archive:Lcom/github/junrar/Archive;

    invoke-virtual {v2}, Lcom/github/junrar/Archive;->getChannel()Lcom/github/junrar/io/SeekableReadOnlyByteChannel;

    move-result-object v2

    invoke-interface {v2, v0, v1}, Lcom/github/junrar/io/SeekableReadOnlyByteChannel;->setPosition(J)V

    .line 111
    new-instance v0, Lcom/github/junrar/io/RawDataIo;

    iget-object v1, p0, Lcom/github/junrar/unpack/ComprDataIO;->archive:Lcom/github/junrar/Archive;

    invoke-virtual {v1}, Lcom/github/junrar/Archive;->getChannel()Lcom/github/junrar/io/SeekableReadOnlyByteChannel;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/github/junrar/io/RawDataIo;-><init>(Lcom/github/junrar/io/SeekableReadOnlyByteChannel;)V

    iput-object v0, p0, Lcom/github/junrar/unpack/ComprDataIO;->underlyingDataIo:Lcom/github/junrar/io/RawDataIo;

    .line 112
    iput-object p1, p0, Lcom/github/junrar/unpack/ComprDataIO;->subHead:Lcom/github/junrar/rarfile/FileHeader;

    const-wide/16 v0, 0x0

    .line 113
    iput-wide v0, p0, Lcom/github/junrar/unpack/ComprDataIO;->curUnpRead:J

    .line 114
    iput-wide v0, p0, Lcom/github/junrar/unpack/ComprDataIO;->curPackWrite:J

    const-wide/16 v0, -0x1

    .line 115
    iput-wide v0, p0, Lcom/github/junrar/unpack/ComprDataIO;->packedCRC:J

    .line 116
    iget-object v0, p0, Lcom/github/junrar/unpack/ComprDataIO;->unpCrc32:Ljava/util/zip/CRC32;

    invoke-virtual {v0}, Ljava/util/zip/CRC32;->reset()V

    .line 117
    iget-object v0, p0, Lcom/github/junrar/unpack/ComprDataIO;->packCrc32:Ljava/util/zip/CRC32;

    invoke-virtual {v0}, Ljava/util/zip/CRC32;->reset()V

    .line 119
    invoke-virtual {p1}, Lcom/github/junrar/rarfile/FileHeader;->isEncrypted()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 121
    :try_start_0
    iget-object v0, p0, Lcom/github/junrar/unpack/ComprDataIO;->archive:Lcom/github/junrar/Archive;

    invoke-virtual {v0}, Lcom/github/junrar/Archive;->getPassword()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/github/junrar/rarfile/FileHeader;->getSalt()[B

    move-result-object p1

    invoke-static {v0, p1}, Lcom/github/junrar/crypt/Rijndael;->buildDecipherer(Ljava/lang/String;[B)Ljavax/crypto/Cipher;

    move-result-object p1

    .line 122
    iget-object v0, p0, Lcom/github/junrar/unpack/ComprDataIO;->underlyingDataIo:Lcom/github/junrar/io/RawDataIo;

    invoke-virtual {v0, p1}, Lcom/github/junrar/io/RawDataIo;->setCipher(Ljavax/crypto/Cipher;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 124
    new-instance v0, Lcom/github/junrar/exception/InitDeciphererFailedException;

    invoke-direct {v0, p1}, Lcom/github/junrar/exception/InitDeciphererFailedException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :cond_0
    return-void
.end method

.method public init(Ljava/io/OutputStream;)V
    .locals 4

    .line 88
    iput-object p1, p0, Lcom/github/junrar/unpack/ComprDataIO;->outputStream:Ljava/io/OutputStream;

    const-wide/16 v0, 0x0

    .line 89
    iput-wide v0, p0, Lcom/github/junrar/unpack/ComprDataIO;->unpPackedSize:J

    const/4 p1, 0x0

    .line 90
    iput-boolean p1, p0, Lcom/github/junrar/unpack/ComprDataIO;->testMode:Z

    .line 91
    iput-boolean p1, p0, Lcom/github/junrar/unpack/ComprDataIO;->skipUnpCRC:Z

    .line 92
    iput-boolean p1, p0, Lcom/github/junrar/unpack/ComprDataIO;->packVolume:Z

    .line 93
    iput-boolean p1, p0, Lcom/github/junrar/unpack/ComprDataIO;->unpVolume:Z

    .line 94
    iput-boolean p1, p0, Lcom/github/junrar/unpack/ComprDataIO;->nextVolumeMissing:Z

    .line 96
    iput p1, p0, Lcom/github/junrar/unpack/ComprDataIO;->encryption:I

    .line 97
    iput p1, p0, Lcom/github/junrar/unpack/ComprDataIO;->decryption:I

    .line 98
    iput-wide v0, p0, Lcom/github/junrar/unpack/ComprDataIO;->totalPackRead:J

    .line 99
    iput-wide v0, p0, Lcom/github/junrar/unpack/ComprDataIO;->curUnpWrite:J

    iput-wide v0, p0, Lcom/github/junrar/unpack/ComprDataIO;->curUnpRead:J

    iput-wide v0, p0, Lcom/github/junrar/unpack/ComprDataIO;->curPackWrite:J

    iput-wide v0, p0, Lcom/github/junrar/unpack/ComprDataIO;->curPackRead:J

    const-wide/16 v2, -0x1

    .line 100
    iput-wide v2, p0, Lcom/github/junrar/unpack/ComprDataIO;->packedCRC:J

    iput-wide v2, p0, Lcom/github/junrar/unpack/ComprDataIO;->unpFileCRC:J

    iput-wide v2, p0, Lcom/github/junrar/unpack/ComprDataIO;->packFileCRC:J

    const/4 p1, 0x0

    .line 101
    iput-object p1, p0, Lcom/github/junrar/unpack/ComprDataIO;->subHead:Lcom/github/junrar/rarfile/FileHeader;

    .line 102
    iput-wide v0, p0, Lcom/github/junrar/unpack/ComprDataIO;->totalArcSize:J

    iput-wide v0, p0, Lcom/github/junrar/unpack/ComprDataIO;->processedArcSize:J

    .line 103
    new-instance p1, Ljava/util/zip/CRC32;

    invoke-direct {p1}, Ljava/util/zip/CRC32;-><init>()V

    iput-object p1, p0, Lcom/github/junrar/unpack/ComprDataIO;->unpCrc32:Ljava/util/zip/CRC32;

    .line 104
    new-instance p1, Ljava/util/zip/CRC32;

    invoke-direct {p1}, Ljava/util/zip/CRC32;-><init>()V

    iput-object p1, p0, Lcom/github/junrar/unpack/ComprDataIO;->packCrc32:Ljava/util/zip/CRC32;

    return-void
.end method

.method public isNextVolumeMissing()Z
    .locals 1

    .line 272
    iget-boolean v0, p0, Lcom/github/junrar/unpack/ComprDataIO;->nextVolumeMissing:Z

    return v0
.end method

.method public isPackVolume()Z
    .locals 1

    .line 296
    iget-boolean v0, p0, Lcom/github/junrar/unpack/ComprDataIO;->packVolume:Z

    return v0
.end method

.method public isUnpVolume()Z
    .locals 1

    .line 344
    iget-boolean v0, p0, Lcom/github/junrar/unpack/ComprDataIO;->unpVolume:Z

    return v0
.end method

.method public setCurPackRead(J)V
    .locals 0

    .line 228
    iput-wide p1, p0, Lcom/github/junrar/unpack/ComprDataIO;->curPackRead:J

    return-void
.end method

.method public setCurPackWrite(J)V
    .locals 0

    .line 236
    iput-wide p1, p0, Lcom/github/junrar/unpack/ComprDataIO;->curPackWrite:J

    return-void
.end method

.method public setCurUnpRead(J)V
    .locals 0

    .line 244
    iput-wide p1, p0, Lcom/github/junrar/unpack/ComprDataIO;->curUnpRead:J

    return-void
.end method

.method public setCurUnpWrite(J)V
    .locals 0

    .line 252
    iput-wide p1, p0, Lcom/github/junrar/unpack/ComprDataIO;->curUnpWrite:J

    return-void
.end method

.method public setDecryption(I)V
    .locals 0

    .line 260
    iput p1, p0, Lcom/github/junrar/unpack/ComprDataIO;->decryption:I

    return-void
.end method

.method public setEncryption(I)V
    .locals 0

    .line 268
    iput p1, p0, Lcom/github/junrar/unpack/ComprDataIO;->encryption:I

    return-void
.end method

.method public setNextVolumeMissing(Z)V
    .locals 0

    .line 276
    iput-boolean p1, p0, Lcom/github/junrar/unpack/ComprDataIO;->nextVolumeMissing:Z

    return-void
.end method

.method public setPackFileCRC(J)V
    .locals 0

    .line 292
    iput-wide p1, p0, Lcom/github/junrar/unpack/ComprDataIO;->packFileCRC:J

    return-void
.end method

.method public setPackVolume(Z)V
    .locals 0

    .line 300
    iput-boolean p1, p0, Lcom/github/junrar/unpack/ComprDataIO;->packVolume:Z

    return-void
.end method

.method public setPackedCRC(J)V
    .locals 0

    .line 284
    iput-wide p1, p0, Lcom/github/junrar/unpack/ComprDataIO;->packedCRC:J

    return-void
.end method

.method public setPackedSizeToRead(J)V
    .locals 0

    .line 207
    iput-wide p1, p0, Lcom/github/junrar/unpack/ComprDataIO;->unpPackedSize:J

    return-void
.end method

.method public setProcessedArcSize(J)V
    .locals 0

    .line 308
    iput-wide p1, p0, Lcom/github/junrar/unpack/ComprDataIO;->processedArcSize:J

    return-void
.end method

.method public setSkipUnpCRC(Z)V
    .locals 0

    .line 215
    iput-boolean p1, p0, Lcom/github/junrar/unpack/ComprDataIO;->skipUnpCRC:Z

    return-void
.end method

.method public setSubHeader(Lcom/github/junrar/rarfile/FileHeader;)V
    .locals 0

    .line 219
    iput-object p1, p0, Lcom/github/junrar/unpack/ComprDataIO;->subHead:Lcom/github/junrar/rarfile/FileHeader;

    return-void
.end method

.method public setTestMode(Z)V
    .locals 0

    .line 211
    iput-boolean p1, p0, Lcom/github/junrar/unpack/ComprDataIO;->testMode:Z

    return-void
.end method

.method public setTotalArcSize(J)V
    .locals 0

    .line 316
    iput-wide p1, p0, Lcom/github/junrar/unpack/ComprDataIO;->totalArcSize:J

    return-void
.end method

.method public setTotalPackRead(J)V
    .locals 0

    .line 324
    iput-wide p1, p0, Lcom/github/junrar/unpack/ComprDataIO;->totalPackRead:J

    return-void
.end method

.method public setUnpArcSize(J)V
    .locals 0

    .line 332
    iput-wide p1, p0, Lcom/github/junrar/unpack/ComprDataIO;->unpArcSize:J

    return-void
.end method

.method public setUnpFileCRC(J)V
    .locals 0

    .line 340
    iput-wide p1, p0, Lcom/github/junrar/unpack/ComprDataIO;->unpFileCRC:J

    return-void
.end method

.method public setUnpVolume(Z)V
    .locals 0

    .line 348
    iput-boolean p1, p0, Lcom/github/junrar/unpack/ComprDataIO;->unpVolume:Z

    return-void
.end method

.method public unpRead([BII)I
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/github/junrar/exception/RarException;
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v2, -0x1

    if-lez p3, :cond_8

    int-to-long v3, p3

    .line 132
    iget-wide v5, p0, Lcom/github/junrar/unpack/ComprDataIO;->unpPackedSize:J

    cmp-long v1, v3, v5

    if-lez v1, :cond_0

    long-to-int v1, v5

    goto :goto_1

    :cond_0
    move v1, p3

    .line 133
    :goto_1
    iget-object v3, p0, Lcom/github/junrar/unpack/ComprDataIO;->underlyingDataIo:Lcom/github/junrar/io/RawDataIo;

    invoke-virtual {v3, p1, p2, v1}, Lcom/github/junrar/io/RawDataIo;->read([BII)I

    move-result v1

    if-ltz v1, :cond_7

    .line 138
    iget-object v3, p0, Lcom/github/junrar/unpack/ComprDataIO;->subHead:Lcom/github/junrar/rarfile/FileHeader;

    invoke-virtual {v3}, Lcom/github/junrar/rarfile/FileHeader;->isSplitAfter()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 139
    iget-object v3, p0, Lcom/github/junrar/unpack/ComprDataIO;->packCrc32:Ljava/util/zip/CRC32;

    invoke-virtual {v3, p1, p2, v1}, Ljava/util/zip/CRC32;->update([BII)V

    .line 140
    iget-object v3, p0, Lcom/github/junrar/unpack/ComprDataIO;->packCrc32:Ljava/util/zip/CRC32;

    invoke-virtual {v3}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v3

    not-long v3, v3

    long-to-int v3, v3

    int-to-long v3, v3

    iput-wide v3, p0, Lcom/github/junrar/unpack/ComprDataIO;->packedCRC:J

    :cond_1
    add-int/2addr v0, v1

    sub-int/2addr p3, v1

    add-int/2addr p2, v1

    .line 146
    iget-wide v3, p0, Lcom/github/junrar/unpack/ComprDataIO;->unpPackedSize:J

    int-to-long v5, v1

    sub-long/2addr v3, v5

    iput-wide v3, p0, Lcom/github/junrar/unpack/ComprDataIO;->unpPackedSize:J

    .line 147
    iget-wide v3, p0, Lcom/github/junrar/unpack/ComprDataIO;->curUnpRead:J

    add-long/2addr v3, v5

    iput-wide v3, p0, Lcom/github/junrar/unpack/ComprDataIO;->curUnpRead:J

    .line 149
    iget-object v3, p0, Lcom/github/junrar/unpack/ComprDataIO;->archive:Lcom/github/junrar/Archive;

    invoke-virtual {v3, v1}, Lcom/github/junrar/Archive;->bytesReadRead(I)V

    .line 151
    iget-wide v3, p0, Lcom/github/junrar/unpack/ComprDataIO;->unpPackedSize:J

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-nez v3, :cond_8

    iget-object v3, p0, Lcom/github/junrar/unpack/ComprDataIO;->subHead:Lcom/github/junrar/rarfile/FileHeader;

    invoke-virtual {v3}, Lcom/github/junrar/rarfile/FileHeader;->isSplitAfter()Z

    move-result v3

    if-eqz v3, :cond_8

    .line 152
    iget-object v3, p0, Lcom/github/junrar/unpack/ComprDataIO;->archive:Lcom/github/junrar/Archive;

    invoke-virtual {v3}, Lcom/github/junrar/Archive;->getVolumeManager()Lcom/github/junrar/volume/VolumeManager;

    move-result-object v3

    iget-object v4, p0, Lcom/github/junrar/unpack/ComprDataIO;->archive:Lcom/github/junrar/Archive;

    invoke-virtual {v4}, Lcom/github/junrar/Archive;->getVolume()Lcom/github/junrar/volume/Volume;

    move-result-object v5

    invoke-interface {v3, v4, v5}, Lcom/github/junrar/volume/VolumeManager;->nextVolume(Lcom/github/junrar/Archive;Lcom/github/junrar/volume/Volume;)Lcom/github/junrar/volume/Volume;

    move-result-object v3

    if-nez v3, :cond_2

    const/4 p1, 0x1

    .line 154
    iput-boolean p1, p0, Lcom/github/junrar/unpack/ComprDataIO;->nextVolumeMissing:Z

    return v2

    .line 158
    :cond_2
    invoke-virtual {p0}, Lcom/github/junrar/unpack/ComprDataIO;->getSubHeader()Lcom/github/junrar/rarfile/FileHeader;

    move-result-object v4

    .line 159
    invoke-virtual {v4}, Lcom/github/junrar/rarfile/FileHeader;->getUnpVersion()B

    move-result v5

    const/16 v6, 0x14

    if-lt v5, v6, :cond_4

    invoke-virtual {v4}, Lcom/github/junrar/rarfile/FileHeader;->getFileCRC()I

    move-result v5

    if-eq v5, v2, :cond_4

    .line 160
    invoke-virtual {p0}, Lcom/github/junrar/unpack/ComprDataIO;->getPackedCRC()J

    move-result-wide v5

    invoke-virtual {v4}, Lcom/github/junrar/rarfile/FileHeader;->getFileCRC()I

    move-result v4

    not-int v4, v4

    int-to-long v7, v4

    cmp-long v4, v5, v7

    if-nez v4, :cond_3

    goto :goto_2

    .line 161
    :cond_3
    new-instance p1, Lcom/github/junrar/exception/CrcErrorException;

    invoke-direct {p1}, Lcom/github/junrar/exception/CrcErrorException;-><init>()V

    throw p1

    .line 163
    :cond_4
    :goto_2
    iget-object v4, p0, Lcom/github/junrar/unpack/ComprDataIO;->archive:Lcom/github/junrar/Archive;

    invoke-virtual {v4}, Lcom/github/junrar/Archive;->getUnrarCallback()Lcom/github/junrar/UnrarCallback;

    move-result-object v4

    if-eqz v4, :cond_5

    .line 164
    invoke-interface {v4, v3}, Lcom/github/junrar/UnrarCallback;->isNextVolumeReady(Lcom/github/junrar/volume/Volume;)Z

    move-result v4

    if-nez v4, :cond_5

    return v2

    .line 167
    :cond_5
    iget-object v4, p0, Lcom/github/junrar/unpack/ComprDataIO;->archive:Lcom/github/junrar/Archive;

    invoke-virtual {v4, v3}, Lcom/github/junrar/Archive;->setVolume(Lcom/github/junrar/volume/Volume;)V

    .line 168
    iget-object v3, p0, Lcom/github/junrar/unpack/ComprDataIO;->archive:Lcom/github/junrar/Archive;

    invoke-virtual {v3}, Lcom/github/junrar/Archive;->nextFileHeader()Lcom/github/junrar/rarfile/FileHeader;

    move-result-object v3

    if-nez v3, :cond_6

    return v2

    .line 172
    :cond_6
    invoke-virtual {p0, v3}, Lcom/github/junrar/unpack/ComprDataIO;->init(Lcom/github/junrar/rarfile/FileHeader;)V

    goto/16 :goto_0

    .line 135
    :cond_7
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1

    :cond_8
    if-eq v1, v2, :cond_9

    return v0

    :cond_9
    return v1
.end method

.method public unpWrite([BII)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 186
    iget-boolean v0, p0, Lcom/github/junrar/unpack/ComprDataIO;->testMode:Z

    if-nez v0, :cond_0

    .line 188
    iget-object v0, p0, Lcom/github/junrar/unpack/ComprDataIO;->outputStream:Ljava/io/OutputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/OutputStream;->write([BII)V

    .line 191
    :cond_0
    iget-wide v0, p0, Lcom/github/junrar/unpack/ComprDataIO;->curUnpWrite:J

    int-to-long v2, p3

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/github/junrar/unpack/ComprDataIO;->curUnpWrite:J

    .line 193
    iget-boolean v0, p0, Lcom/github/junrar/unpack/ComprDataIO;->skipUnpCRC:Z

    if-nez v0, :cond_2

    .line 194
    iget-object v0, p0, Lcom/github/junrar/unpack/ComprDataIO;->archive:Lcom/github/junrar/Archive;

    invoke-virtual {v0}, Lcom/github/junrar/Archive;->isOldFormat()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 195
    iget-wide v0, p0, Lcom/github/junrar/unpack/ComprDataIO;->unpFileCRC:J

    long-to-int p2, v0

    int-to-short p2, p2

    invoke-static {p2, p1, p3}, Lcom/github/junrar/crc/RarCRC;->checkOldCrc(S[BI)S

    move-result p1

    int-to-long p1, p1

    iput-wide p1, p0, Lcom/github/junrar/unpack/ComprDataIO;->unpFileCRC:J

    return-void

    .line 197
    :cond_1
    iget-object v0, p0, Lcom/github/junrar/unpack/ComprDataIO;->unpCrc32:Ljava/util/zip/CRC32;

    invoke-virtual {v0, p1, p2, p3}, Ljava/util/zip/CRC32;->update([BII)V

    .line 198
    iget-object p1, p0, Lcom/github/junrar/unpack/ComprDataIO;->unpCrc32:Ljava/util/zip/CRC32;

    invoke-virtual {p1}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide p1

    not-long p1, p1

    long-to-int p1, p1

    int-to-long p1, p1

    iput-wide p1, p0, Lcom/github/junrar/unpack/ComprDataIO;->unpFileCRC:J

    :cond_2
    return-void
.end method
