.class public Lnet/arnx/wmf2svg/io/DataInput;
.super Ljava/lang/Object;
.source "DataInput.java"


# instance fields
.field private buf:[B

.field private count:I

.field private endian:Ljava/nio/ByteOrder;

.field private in:Ljava/io/InputStream;


# direct methods
.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    .line 30
    new-array v0, v0, [B

    iput-object v0, p0, Lnet/arnx/wmf2svg/io/DataInput;->buf:[B

    const/4 v0, 0x0

    .line 31
    iput v0, p0, Lnet/arnx/wmf2svg/io/DataInput;->count:I

    .line 39
    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v0

    iput-object v0, p0, Lnet/arnx/wmf2svg/io/DataInput;->endian:Ljava/nio/ByteOrder;

    .line 40
    iput-object p1, p0, Lnet/arnx/wmf2svg/io/DataInput;->in:Ljava/io/InputStream;

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;Ljava/nio/ByteOrder;)V
    .locals 1

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    .line 30
    new-array v0, v0, [B

    iput-object v0, p0, Lnet/arnx/wmf2svg/io/DataInput;->buf:[B

    const/4 v0, 0x0

    .line 31
    iput v0, p0, Lnet/arnx/wmf2svg/io/DataInput;->count:I

    .line 50
    sget-object v0, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    if-eq p2, v0, :cond_1

    sget-object v0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    if-ne p2, v0, :cond_0

    goto :goto_0

    .line 51
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1

    .line 53
    :cond_1
    :goto_0
    iput-object p1, p0, Lnet/arnx/wmf2svg/io/DataInput;->in:Ljava/io/InputStream;

    .line 54
    iput-object p2, p0, Lnet/arnx/wmf2svg/io/DataInput;->endian:Ljava/nio/ByteOrder;

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1

    .line 191
    :try_start_0
    iget-object v0, p0, Lnet/arnx/wmf2svg/io/DataInput;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 193
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    return-void
.end method

.method public getCount()I
    .locals 1

    .line 186
    iget v0, p0, Lnet/arnx/wmf2svg/io/DataInput;->count:I

    return v0
.end method

.method public readByte()I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/io/EOFException;
        }
    .end annotation

    .line 65
    iget-object v0, p0, Lnet/arnx/wmf2svg/io/DataInput;->in:Ljava/io/InputStream;

    iget-object v1, p0, Lnet/arnx/wmf2svg/io/DataInput;->buf:[B

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Ljava/io/InputStream;->read([BII)I

    move-result v0

    if-ne v0, v3, :cond_0

    .line 66
    iget v0, p0, Lnet/arnx/wmf2svg/io/DataInput;->count:I

    add-int/2addr v0, v3

    iput v0, p0, Lnet/arnx/wmf2svg/io/DataInput;->count:I

    .line 67
    iget-object v0, p0, Lnet/arnx/wmf2svg/io/DataInput;->buf:[B

    aget-byte v0, v0, v2

    and-int/lit16 v0, v0, 0xff

    return v0

    .line 69
    :cond_0
    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0
.end method

.method public readBytes(I)[B
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/io/EOFException;
        }
    .end annotation

    .line 173
    new-array v0, p1, [B

    .line 174
    iget-object v1, p0, Lnet/arnx/wmf2svg/io/DataInput;->in:Ljava/io/InputStream;

    invoke-virtual {v1, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-ne v1, p1, :cond_0

    .line 175
    iget v1, p0, Lnet/arnx/wmf2svg/io/DataInput;->count:I

    add-int/2addr v1, p1

    iput v1, p0, Lnet/arnx/wmf2svg/io/DataInput;->count:I

    return-object v0

    .line 178
    :cond_0
    new-instance p1, Ljava/io/EOFException;

    invoke-direct {p1}, Ljava/io/EOFException;-><init>()V

    throw p1
.end method

.method public readInt16()I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/io/EOFException;
        }
    .end annotation

    .line 80
    iget-object v0, p0, Lnet/arnx/wmf2svg/io/DataInput;->in:Ljava/io/InputStream;

    iget-object v1, p0, Lnet/arnx/wmf2svg/io/DataInput;->buf:[B

    const/4 v2, 0x0

    const/4 v3, 0x2

    invoke-virtual {v0, v1, v2, v3}, Ljava/io/InputStream;->read([BII)I

    move-result v0

    if-ne v0, v3, :cond_1

    .line 82
    iget-object v0, p0, Lnet/arnx/wmf2svg/io/DataInput;->endian:Ljava/nio/ByteOrder;

    sget-object v1, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    const/4 v4, 0x1

    if-ne v0, v1, :cond_0

    .line 83
    iget-object v0, p0, Lnet/arnx/wmf2svg/io/DataInput;->buf:[B

    aget-byte v1, v0, v4

    and-int/lit16 v1, v1, 0xff

    int-to-short v1, v1

    .line 84
    aget-byte v0, v0, v2

    goto :goto_0

    .line 86
    :cond_0
    iget-object v0, p0, Lnet/arnx/wmf2svg/io/DataInput;->buf:[B

    aget-byte v1, v0, v2

    and-int/lit16 v1, v1, 0xff

    int-to-short v1, v1

    .line 87
    aget-byte v0, v0, v4

    :goto_0
    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    or-int/2addr v0, v1

    int-to-short v0, v0

    .line 89
    iget v1, p0, Lnet/arnx/wmf2svg/io/DataInput;->count:I

    add-int/2addr v1, v3

    iput v1, p0, Lnet/arnx/wmf2svg/io/DataInput;->count:I

    return v0

    .line 92
    :cond_1
    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0
.end method

.method public readInt32()I
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/io/EOFException;
        }
    .end annotation

    .line 103
    iget-object v0, p0, Lnet/arnx/wmf2svg/io/DataInput;->in:Ljava/io/InputStream;

    iget-object v1, p0, Lnet/arnx/wmf2svg/io/DataInput;->buf:[B

    const/4 v2, 0x0

    const/4 v3, 0x4

    invoke-virtual {v0, v1, v2, v3}, Ljava/io/InputStream;->read([BII)I

    move-result v0

    if-ne v0, v3, :cond_1

    .line 105
    iget-object v0, p0, Lnet/arnx/wmf2svg/io/DataInput;->endian:Ljava/nio/ByteOrder;

    sget-object v1, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-ne v0, v1, :cond_0

    .line 106
    iget-object v0, p0, Lnet/arnx/wmf2svg/io/DataInput;->buf:[B

    aget-byte v1, v0, v4

    and-int/lit16 v1, v1, 0xff

    .line 107
    aget-byte v4, v0, v5

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x8

    or-int/2addr v1, v4

    .line 108
    aget-byte v4, v0, v6

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x10

    or-int/2addr v1, v4

    .line 109
    aget-byte v0, v0, v2

    goto :goto_0

    .line 111
    :cond_0
    iget-object v0, p0, Lnet/arnx/wmf2svg/io/DataInput;->buf:[B

    aget-byte v1, v0, v2

    and-int/lit16 v1, v1, 0xff

    .line 112
    aget-byte v2, v0, v6

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x8

    or-int/2addr v1, v2

    .line 113
    aget-byte v2, v0, v5

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x10

    or-int/2addr v1, v2

    .line 114
    aget-byte v0, v0, v4

    :goto_0
    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x18

    or-int/2addr v0, v1

    .line 116
    iget v1, p0, Lnet/arnx/wmf2svg/io/DataInput;->count:I

    add-int/2addr v1, v3

    iput v1, p0, Lnet/arnx/wmf2svg/io/DataInput;->count:I

    return v0

    .line 119
    :cond_1
    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0
.end method

.method public readUint16()I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/io/EOFException;
        }
    .end annotation

    .line 130
    iget-object v0, p0, Lnet/arnx/wmf2svg/io/DataInput;->in:Ljava/io/InputStream;

    iget-object v1, p0, Lnet/arnx/wmf2svg/io/DataInput;->buf:[B

    const/4 v2, 0x0

    const/4 v3, 0x2

    invoke-virtual {v0, v1, v2, v3}, Ljava/io/InputStream;->read([BII)I

    move-result v0

    if-ne v0, v3, :cond_1

    .line 132
    iget-object v0, p0, Lnet/arnx/wmf2svg/io/DataInput;->endian:Ljava/nio/ByteOrder;

    sget-object v1, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    const/4 v4, 0x1

    if-ne v0, v1, :cond_0

    .line 133
    iget-object v0, p0, Lnet/arnx/wmf2svg/io/DataInput;->buf:[B

    aget-byte v1, v0, v4

    and-int/lit16 v1, v1, 0xff

    .line 134
    aget-byte v0, v0, v2

    goto :goto_0

    .line 136
    :cond_0
    iget-object v0, p0, Lnet/arnx/wmf2svg/io/DataInput;->buf:[B

    aget-byte v1, v0, v2

    and-int/lit16 v1, v1, 0xff

    .line 137
    aget-byte v0, v0, v4

    :goto_0
    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    or-int/2addr v0, v1

    .line 139
    iget v1, p0, Lnet/arnx/wmf2svg/io/DataInput;->count:I

    add-int/2addr v1, v3

    iput v1, p0, Lnet/arnx/wmf2svg/io/DataInput;->count:I

    return v0

    .line 142
    :cond_1
    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0
.end method

.method public readUint32()J
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/io/EOFException;
        }
    .end annotation

    .line 153
    iget-object v0, p0, Lnet/arnx/wmf2svg/io/DataInput;->in:Ljava/io/InputStream;

    iget-object v1, p0, Lnet/arnx/wmf2svg/io/DataInput;->buf:[B

    const/4 v2, 0x0

    const/4 v3, 0x4

    invoke-virtual {v0, v1, v2, v3}, Ljava/io/InputStream;->read([BII)I

    move-result v0

    if-ne v0, v3, :cond_1

    .line 155
    iget-object v0, p0, Lnet/arnx/wmf2svg/io/DataInput;->endian:Ljava/nio/ByteOrder;

    sget-object v1, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-ne v0, v1, :cond_0

    .line 156
    iget-object v0, p0, Lnet/arnx/wmf2svg/io/DataInput;->buf:[B

    aget-byte v1, v0, v4

    and-int/lit16 v1, v1, 0xff

    int-to-long v7, v1

    .line 157
    aget-byte v1, v0, v5

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    int-to-long v4, v1

    or-long/2addr v4, v7

    .line 158
    aget-byte v1, v0, v6

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    int-to-long v6, v1

    or-long/2addr v4, v6

    .line 159
    aget-byte v0, v0, v2

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x18

    int-to-long v0, v0

    or-long/2addr v0, v4

    goto :goto_0

    .line 161
    :cond_0
    iget-object v0, p0, Lnet/arnx/wmf2svg/io/DataInput;->buf:[B

    aget-byte v1, v0, v2

    and-int/lit16 v1, v1, 0xff

    int-to-long v1, v1

    .line 162
    aget-byte v6, v0, v6

    and-int/lit16 v6, v6, 0xff

    shl-int/lit8 v6, v6, 0x8

    int-to-long v6, v6

    or-long/2addr v1, v6

    .line 163
    aget-byte v5, v0, v5

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x10

    int-to-long v5, v5

    or-long/2addr v1, v5

    .line 164
    aget-byte v0, v0, v4

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x18

    int-to-long v4, v0

    or-long v0, v1, v4

    .line 166
    :goto_0
    iget v2, p0, Lnet/arnx/wmf2svg/io/DataInput;->count:I

    add-int/2addr v2, v3

    iput v2, p0, Lnet/arnx/wmf2svg/io/DataInput;->count:I

    return-wide v0

    .line 169
    :cond_1
    new-instance v0, Ljava/io/EOFException;

    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    throw v0
.end method

.method public setCount(I)V
    .locals 0

    .line 182
    iput p1, p0, Lnet/arnx/wmf2svg/io/DataInput;->count:I

    return-void
.end method
