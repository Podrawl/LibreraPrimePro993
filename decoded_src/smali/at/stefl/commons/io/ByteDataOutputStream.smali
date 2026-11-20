.class public Lat/stefl/commons/io/ByteDataOutputStream;
.super Lat/stefl/commons/io/DelegationOutputStream;
.source "ByteDataOutputStream.java"


# instance fields
.field private endianness:Lat/stefl/commons/io/Endianness;

.field private final maxUnit:[B


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;)V
    .locals 1

    .line 14
    invoke-static {}, Lat/stefl/commons/io/Endianness;->getNative()Lat/stefl/commons/io/Endianness;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lat/stefl/commons/io/ByteDataOutputStream;-><init>(Ljava/io/OutputStream;Lat/stefl/commons/io/Endianness;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/OutputStream;Lat/stefl/commons/io/Endianness;)V
    .locals 0

    .line 18
    invoke-direct {p0, p1}, Lat/stefl/commons/io/DelegationOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 9
    invoke-static {}, Lat/stefl/commons/io/Endianness;->getMaxUnitBuffer()[B

    move-result-object p1

    iput-object p1, p0, Lat/stefl/commons/io/ByteDataOutputStream;->maxUnit:[B

    .line 20
    iput-object p2, p0, Lat/stefl/commons/io/ByteDataOutputStream;->endianness:Lat/stefl/commons/io/Endianness;

    return-void
.end method

.method private writeUnit(I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 47
    iget-object v0, p0, Lat/stefl/commons/io/ByteDataOutputStream;->out:Ljava/io/OutputStream;

    iget-object v1, p0, Lat/stefl/commons/io/ByteDataOutputStream;->maxUnit:[B

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, p1}, Ljava/io/OutputStream;->write([BII)V

    return-void
.end method


# virtual methods
.method public getEndianness()Lat/stefl/commons/io/Endianness;
    .locals 1

    .line 24
    iget-object v0, p0, Lat/stefl/commons/io/ByteDataOutputStream;->endianness:Lat/stefl/commons/io/Endianness;

    return-object v0
.end method

.method public setEndianness(Lat/stefl/commons/io/Endianness;)V
    .locals 0

    .line 28
    iput-object p1, p0, Lat/stefl/commons/io/ByteDataOutputStream;->endianness:Lat/stefl/commons/io/Endianness;

    return-void
.end method

.method public writeBoolean(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 51
    iget-object v0, p0, Lat/stefl/commons/io/ByteDataOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write(I)V

    return-void
.end method

.method public writeByte(B)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 55
    iget-object v0, p0, Lat/stefl/commons/io/ByteDataOutputStream;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, p1}, Ljava/io/OutputStream;->write(I)V

    return-void
.end method

.method public writeChar(C)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 63
    iget-object v0, p0, Lat/stefl/commons/io/ByteDataOutputStream;->endianness:Lat/stefl/commons/io/Endianness;

    iget-object v1, p0, Lat/stefl/commons/io/ByteDataOutputStream;->maxUnit:[B

    invoke-virtual {v0, p1, v1}, Lat/stefl/commons/io/Endianness;->getBytes(C[B)V

    const/4 p1, 0x2

    .line 64
    invoke-direct {p0, p1}, Lat/stefl/commons/io/ByteDataOutputStream;->writeUnit(I)V

    return-void
.end method

.method public writeInt(I)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 77
    iget-object v0, p0, Lat/stefl/commons/io/ByteDataOutputStream;->endianness:Lat/stefl/commons/io/Endianness;

    iget-object v1, p0, Lat/stefl/commons/io/ByteDataOutputStream;->maxUnit:[B

    invoke-virtual {v0, p1, v1}, Lat/stefl/commons/io/Endianness;->getBytes(I[B)V

    const/4 p1, 0x4

    .line 78
    invoke-direct {p0, p1}, Lat/stefl/commons/io/ByteDataOutputStream;->writeUnit(I)V

    return-void
.end method

.method public writeLong(J)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 86
    iget-object v0, p0, Lat/stefl/commons/io/ByteDataOutputStream;->endianness:Lat/stefl/commons/io/Endianness;

    iget-object v1, p0, Lat/stefl/commons/io/ByteDataOutputStream;->maxUnit:[B

    invoke-virtual {v0, p1, p2, v1}, Lat/stefl/commons/io/Endianness;->getBytes(J[B)V

    const/16 p1, 0x8

    .line 87
    invoke-direct {p0, p1}, Lat/stefl/commons/io/ByteDataOutputStream;->writeUnit(I)V

    return-void
.end method

.method public writeShort(S)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 68
    iget-object v0, p0, Lat/stefl/commons/io/ByteDataOutputStream;->endianness:Lat/stefl/commons/io/Endianness;

    iget-object v1, p0, Lat/stefl/commons/io/ByteDataOutputStream;->maxUnit:[B

    invoke-virtual {v0, p1, v1}, Lat/stefl/commons/io/Endianness;->getBytes(S[B)V

    const/4 p1, 0x2

    .line 69
    invoke-direct {p0, p1}, Lat/stefl/commons/io/ByteDataOutputStream;->writeUnit(I)V

    return-void
.end method

.method public writeUnits(I[B)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 33
    invoke-virtual {p2}, [B->clone()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [B

    .line 34
    invoke-static {p1, p2}, Lat/stefl/commons/io/Endianness;->swap(I[B)V

    .line 35
    invoke-virtual {p0, p2}, Lat/stefl/commons/io/ByteDataOutputStream;->write([B)V

    return-void
.end method

.method public writeUnits(I[BII)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    add-int/2addr p4, p3

    .line 41
    invoke-static {p2, p3, p4}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p2

    .line 42
    invoke-static {p1, p2}, Lat/stefl/commons/io/Endianness;->swap(I[B)V

    .line 43
    invoke-virtual {p0, p2}, Lat/stefl/commons/io/ByteDataOutputStream;->write([B)V

    return-void
.end method

.method public writeUnsignedByte(S)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    int-to-byte p1, p1

    .line 59
    invoke-virtual {p0, p1}, Lat/stefl/commons/io/ByteDataOutputStream;->writeByte(B)V

    return-void
.end method

.method public writeUnsignedInt(J)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    long-to-int p1, p1

    .line 82
    invoke-virtual {p0, p1}, Lat/stefl/commons/io/ByteDataOutputStream;->writeInt(I)V

    return-void
.end method

.method public writeUnsignedShort(I)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    int-to-short p1, p1

    .line 73
    invoke-virtual {p0, p1}, Lat/stefl/commons/io/ByteDataOutputStream;->writeShort(S)V

    return-void
.end method
