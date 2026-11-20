.class public Lat/stefl/commons/io/ByteDataInputStream;
.super Lat/stefl/commons/io/DelegationInputStream;
.source "ByteDataInputStream.java"


# instance fields
.field private endianness:Lat/stefl/commons/io/Endianness;

.field private final maxUnit:[B


# direct methods
.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 1

    .line 14
    invoke-static {}, Lat/stefl/commons/io/Endianness;->getNative()Lat/stefl/commons/io/Endianness;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lat/stefl/commons/io/ByteDataInputStream;-><init>(Ljava/io/InputStream;Lat/stefl/commons/io/Endianness;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;Lat/stefl/commons/io/Endianness;)V
    .locals 0

    .line 18
    invoke-direct {p0, p1}, Lat/stefl/commons/io/DelegationInputStream;-><init>(Ljava/io/InputStream;)V

    .line 9
    invoke-static {}, Lat/stefl/commons/io/Endianness;->getMaxUnitBuffer()[B

    move-result-object p1

    iput-object p1, p0, Lat/stefl/commons/io/ByteDataInputStream;->maxUnit:[B

    .line 20
    iput-object p2, p0, Lat/stefl/commons/io/ByteDataInputStream;->endianness:Lat/stefl/commons/io/Endianness;

    return-void
.end method

.method private readUnit(I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
    iget-object v0, p0, Lat/stefl/commons/io/ByteDataInputStream;->in:Ljava/io/InputStream;

    iget-object v1, p0, Lat/stefl/commons/io/ByteDataInputStream;->maxUnit:[B

    const/4 v2, 0x0

    invoke-static {v0, v1, v2, p1}, Lat/stefl/commons/io/ByteStreamUtil;->readFully(Ljava/io/InputStream;[BII)I

    return-void
.end method


# virtual methods
.method public getEndianness()Lat/stefl/commons/io/Endianness;
    .locals 1

    .line 24
    iget-object v0, p0, Lat/stefl/commons/io/ByteDataInputStream;->endianness:Lat/stefl/commons/io/Endianness;

    return-object v0
.end method

.method public readBoolean()Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 65
    iget-object v0, p0, Lat/stefl/commons/io/ByteDataInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0

    .line 66
    :cond_1
    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0
.end method

.method public readByte()B
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 71
    iget-object v0, p0, Lat/stefl/commons/io/ByteDataInputStream;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    int-to-byte v0, v0

    return v0

    .line 72
    :cond_0
    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0
.end method

.method public readChar()C
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x2

    .line 81
    invoke-direct {p0, v0}, Lat/stefl/commons/io/ByteDataInputStream;->readUnit(I)V

    .line 82
    iget-object v0, p0, Lat/stefl/commons/io/ByteDataInputStream;->endianness:Lat/stefl/commons/io/Endianness;

    iget-object v1, p0, Lat/stefl/commons/io/ByteDataInputStream;->maxUnit:[B

    invoke-virtual {v0, v1}, Lat/stefl/commons/io/Endianness;->getAsChar([B)C

    move-result v0

    return v0
.end method

.method public readFully([B)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 36
    iget-object v0, p0, Lat/stefl/commons/io/ByteDataInputStream;->in:Ljava/io/InputStream;

    invoke-static {v0, p1}, Lat/stefl/commons/io/ByteStreamUtil;->readFully(Ljava/io/InputStream;[B)I

    return-void
.end method

.method public readFully([BII)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 40
    iget-object v0, p0, Lat/stefl/commons/io/ByteDataInputStream;->in:Ljava/io/InputStream;

    invoke-static {v0, p1, p2, p3}, Lat/stefl/commons/io/ByteStreamUtil;->readFully(Ljava/io/InputStream;[BII)I

    return-void
.end method

.method public readFully(I)[B
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 32
    iget-object v0, p0, Lat/stefl/commons/io/ByteDataInputStream;->in:Ljava/io/InputStream;

    invoke-static {v0, p1}, Lat/stefl/commons/io/ByteStreamUtil;->readFully(Ljava/io/InputStream;I)[B

    move-result-object p1

    return-object p1
.end method

.method public readInt()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x4

    .line 95
    invoke-direct {p0, v0}, Lat/stefl/commons/io/ByteDataInputStream;->readUnit(I)V

    .line 96
    iget-object v0, p0, Lat/stefl/commons/io/ByteDataInputStream;->endianness:Lat/stefl/commons/io/Endianness;

    iget-object v1, p0, Lat/stefl/commons/io/ByteDataInputStream;->maxUnit:[B

    invoke-virtual {v0, v1}, Lat/stefl/commons/io/Endianness;->getAsInt([B)I

    move-result v0

    return v0
.end method

.method public readLong()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x8

    .line 104
    invoke-direct {p0, v0}, Lat/stefl/commons/io/ByteDataInputStream;->readUnit(I)V

    .line 105
    iget-object v0, p0, Lat/stefl/commons/io/ByteDataInputStream;->endianness:Lat/stefl/commons/io/Endianness;

    iget-object v1, p0, Lat/stefl/commons/io/ByteDataInputStream;->maxUnit:[B

    invoke-virtual {v0, v1}, Lat/stefl/commons/io/Endianness;->getAsLong([B)J

    move-result-wide v0

    return-wide v0
.end method

.method public readShort()S
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x2

    .line 86
    invoke-direct {p0, v0}, Lat/stefl/commons/io/ByteDataInputStream;->readUnit(I)V

    .line 87
    iget-object v0, p0, Lat/stefl/commons/io/ByteDataInputStream;->endianness:Lat/stefl/commons/io/Endianness;

    iget-object v1, p0, Lat/stefl/commons/io/ByteDataInputStream;->maxUnit:[B

    invoke-virtual {v0, v1}, Lat/stefl/commons/io/Endianness;->getAsShort([B)S

    move-result v0

    return v0
.end method

.method public readUnits(I[B)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 50
    iget-object v0, p0, Lat/stefl/commons/io/ByteDataInputStream;->in:Ljava/io/InputStream;

    invoke-static {v0, p2}, Lat/stefl/commons/io/ByteStreamUtil;->readFully(Ljava/io/InputStream;[B)I

    .line 51
    invoke-static {p1, p2}, Lat/stefl/commons/io/Endianness;->swap(I[B)V

    return-void
.end method

.method public readUnits(I[BII)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 56
    iget-object v0, p0, Lat/stefl/commons/io/ByteDataInputStream;->in:Ljava/io/InputStream;

    invoke-static {v0, p2, p3, p4}, Lat/stefl/commons/io/ByteStreamUtil;->readFully(Ljava/io/InputStream;[BII)I

    .line 57
    invoke-static {p1, p2, p3, p4}, Lat/stefl/commons/io/Endianness;->swap(I[BII)V

    return-void
.end method

.method public readUnits(II)[B
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 44
    iget-object v0, p0, Lat/stefl/commons/io/ByteDataInputStream;->in:Ljava/io/InputStream;

    invoke-static {v0, p2}, Lat/stefl/commons/io/ByteStreamUtil;->readFully(Ljava/io/InputStream;I)[B

    move-result-object p2

    .line 45
    invoke-static {p1, p2}, Lat/stefl/commons/io/Endianness;->swap(I[B)V

    return-object p2
.end method

.method public readUnsignedByte()S
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 77
    invoke-virtual {p0}, Lat/stefl/commons/io/ByteDataInputStream;->readByte()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    int-to-short v0, v0

    return v0
.end method

.method public readUnsignedInt()J
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 100
    invoke-virtual {p0}, Lat/stefl/commons/io/ByteDataInputStream;->readInt()I

    move-result v0

    int-to-long v0, v0

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    return-wide v0
.end method

.method public readUnsignedShort()I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 91
    invoke-virtual {p0}, Lat/stefl/commons/io/ByteDataInputStream;->readShort()S

    move-result v0

    const v1, 0xffff

    and-int/2addr v0, v1

    return v0
.end method

.method public setEndianness(Lat/stefl/commons/io/Endianness;)V
    .locals 0

    .line 28
    iput-object p1, p0, Lat/stefl/commons/io/ByteDataInputStream;->endianness:Lat/stefl/commons/io/Endianness;

    return-void
.end method
