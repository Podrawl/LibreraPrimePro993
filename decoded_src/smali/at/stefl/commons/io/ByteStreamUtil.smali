.class public Lat/stefl/commons/io/ByteStreamUtil;
.super Ljava/lang/Object;
.source "ByteStreamUtil.java"


# static fields
.field public static final DEFAULT_BUFFER_SIZE:I = 0x2000


# instance fields
.field private b:[B

.field private final bufferSize:I


# direct methods
.method public constructor <init>()V
    .locals 2

    const/16 v0, 0x2000

    const/4 v1, 0x0

    .line 261
    invoke-direct {p0, v0, v1}, Lat/stefl/commons/io/ByteStreamUtil;-><init>(IZ)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 1

    const/4 v0, 0x0

    .line 269
    invoke-direct {p0, p1, v0}, Lat/stefl/commons/io/ByteStreamUtil;-><init>(IZ)V

    return-void
.end method

.method public constructor <init>(IZ)V
    .locals 0

    .line 272
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 273
    iput p1, p0, Lat/stefl/commons/io/ByteStreamUtil;->bufferSize:I

    if-eqz p2, :cond_0

    .line 275
    invoke-direct {p0}, Lat/stefl/commons/io/ByteStreamUtil;->initBuffer()V

    :cond_0
    return-void
.end method

.method public constructor <init>(Z)V
    .locals 1

    const/16 v0, 0x2000

    .line 265
    invoke-direct {p0, v0, p1}, Lat/stefl/commons/io/ByteStreamUtil;-><init>(IZ)V

    return-void
.end method

.method public static flushBuffered(Ljava/io/InputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x2000

    .line 180
    invoke-static {p0, v0}, Lat/stefl/commons/io/ByteStreamUtil;->flushBuffered(Ljava/io/InputStream;I)V

    return-void
.end method

.method public static flushBuffered(Ljava/io/InputStream;I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 185
    new-array v0, p1, [B

    :goto_0
    const/4 v1, 0x0

    .line 186
    invoke-virtual {p0, v0, v1, p1}, Ljava/io/InputStream;->read([BII)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static flushBufferedCount(Ljava/io/InputStream;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x2000

    .line 198
    invoke-static {p0, v0}, Lat/stefl/commons/io/ByteStreamUtil;->flushBufferedCount(Ljava/io/InputStream;I)I

    move-result p0

    return p0
.end method

.method public static flushBufferedCount(Ljava/io/InputStream;I)I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 205
    new-array v0, p1, [B

    const/4 v1, 0x0

    move v2, v1

    .line 206
    :goto_0
    invoke-virtual {p0, v0, v1, p1}, Ljava/io/InputStream;->read([BII)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_0

    add-int/2addr v2, v3

    goto :goto_0

    :cond_0
    return v2
.end method

.method public static flushBytewise(Ljava/io/InputStream;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 175
    :goto_0
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static flushBytewiseCount(Ljava/io/InputStream;)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 192
    :goto_0
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return v0
.end method

.method private initBuffer()V
    .locals 1

    .line 279
    iget-object v0, p0, Lat/stefl/commons/io/ByteStreamUtil;->b:[B

    if-nez v0, :cond_0

    iget v0, p0, Lat/stefl/commons/io/ByteStreamUtil;->bufferSize:I

    new-array v0, v0, [B

    iput-object v0, p0, Lat/stefl/commons/io/ByteStreamUtil;->b:[B

    :cond_0
    return-void
.end method

.method public static matchBytes(Ljava/io/InputStream;[B)Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    .line 233
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_2

    .line 234
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v2

    .line 235
    aget-byte v3, p1, v1

    if-eq v2, v3, :cond_0

    return v0

    :cond_0
    const/4 v3, -0x1

    if-ne v2, v3, :cond_1

    return v0

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x1

    return p0
.end method

.method public static matchBytes(Ljava/io/InputStream;[BII)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    add-int/2addr p3, p2

    :goto_0
    if-ge p2, p3, :cond_2

    .line 249
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v0

    .line 250
    aget-byte v1, p1, p2

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    return v2

    :cond_0
    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    return v2

    :cond_1
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x1

    return p0
.end method

.method public static readBytes(Ljava/io/InputStream;)[B
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 102
    new-instance v0, Lat/stefl/commons/io/DividedByteArrayOutputStream;

    invoke-direct {v0}, Lat/stefl/commons/io/DividedByteArrayOutputStream;-><init>()V

    .line 103
    invoke-virtual {v0, p0}, Lat/stefl/commons/io/DividedByteArrayOutputStream;->write(Ljava/io/InputStream;)I

    .line 104
    invoke-virtual {v0}, Lat/stefl/commons/io/DividedByteArrayOutputStream;->close()V

    .line 105
    invoke-virtual {v0}, Lat/stefl/commons/io/DividedByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method public static readBytewise(Ljava/io/InputStream;[B)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 43
    array-length v0, p1

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 48
    :cond_0
    :goto_0
    array-length v0, p1

    const/4 v2, -0x1

    if-ge v1, v0, :cond_2

    .line 49
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v0

    if-ne v0, v2, :cond_1

    goto :goto_1

    :cond_1
    int-to-byte v0, v0

    .line 52
    aput-byte v0, p1, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    if-nez v1, :cond_3

    return v2

    :cond_3
    return v1
.end method

.method public static readBytewise(Ljava/io/InputStream;[BII)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p3, :cond_0

    return v0

    :cond_0
    :goto_0
    const/4 v1, -0x1

    if-ge v0, p3, :cond_2

    .line 66
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v2

    if-ne v2, v1, :cond_1

    goto :goto_1

    :cond_1
    add-int v1, p2, v0

    int-to-byte v2, v2

    .line 69
    aput-byte v2, p1, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    if-nez v0, :cond_3

    return v1

    :cond_3
    return v0
.end method

.method public static readFully(Ljava/io/InputStream;)B
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 76
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result p0

    const/4 v0, -0x1

    if-eq p0, v0, :cond_0

    int-to-byte p0, p0

    return p0

    .line 77
    :cond_0
    new-instance p0, Ljava/io/EOFException;

    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    throw p0
.end method

.method public static readFully(Ljava/io/InputStream;[B)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 89
    invoke-static {p0, p1}, Lat/stefl/commons/io/ByteStreamUtil;->readTireless(Ljava/io/InputStream;[B)I

    move-result p0

    .line 90
    array-length p1, p1

    if-lt p0, p1, :cond_0

    return p0

    :cond_0
    new-instance p0, Ljava/io/EOFException;

    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    throw p0
.end method

.method public static readFully(Ljava/io/InputStream;[BII)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 96
    invoke-static {p0, p1, p2, p3}, Lat/stefl/commons/io/ByteStreamUtil;->readTireless(Ljava/io/InputStream;[BII)I

    move-result p0

    if-lt p0, p3, :cond_0

    return p0

    .line 97
    :cond_0
    new-instance p0, Ljava/io/EOFException;

    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    throw p0
.end method

.method public static readFully(Ljava/io/InputStream;I)[B
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 82
    new-array v0, p1, [B

    .line 83
    invoke-static {p0, v0}, Lat/stefl/commons/io/ByteStreamUtil;->readFully(Ljava/io/InputStream;[B)I

    move-result p0

    if-lt p0, p1, :cond_0

    return-object v0

    .line 84
    :cond_0
    new-instance p0, Ljava/io/EOFException;

    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    throw p0
.end method

.method public static readTireless(Ljava/io/InputStream;[B)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 14
    array-length v0, p1

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 19
    :cond_0
    :goto_0
    array-length v0, p1

    const/4 v2, -0x1

    if-ge v1, v0, :cond_2

    .line 20
    array-length v0, p1

    sub-int/2addr v0, v1

    invoke-virtual {p0, p1, v1, v0}, Ljava/io/InputStream;->read([BII)I

    move-result v0

    if-ne v0, v2, :cond_1

    goto :goto_1

    :cond_1
    add-int/2addr v1, v0

    goto :goto_0

    :cond_2
    :goto_1
    if-nez v1, :cond_3

    return v2

    :cond_3
    return v1
.end method

.method public static readTireless(Ljava/io/InputStream;[BII)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p3, :cond_0

    return v0

    :cond_0
    :goto_0
    const/4 v1, -0x1

    if-ge v0, p3, :cond_2

    add-int v2, p2, v0

    sub-int v3, p3, v0

    .line 35
    invoke-virtual {p0, p1, v2, v3}, Ljava/io/InputStream;->read([BII)I

    move-result v2

    if-ne v2, v1, :cond_1

    goto :goto_1

    :cond_1
    add-int/2addr v0, v2

    goto :goto_0

    :cond_2
    :goto_1
    if-nez v0, :cond_3

    return v1

    :cond_3
    return v0
.end method

.method public static skipBytewise(Ljava/io/InputStream;J)J
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    :goto_0
    cmp-long v2, v0, p1

    if-gez v2, :cond_0

    .line 214
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    goto :goto_0

    :cond_0
    return-wide v0
.end method

.method public static skipIfByte(Ljava/io/PushbackInputStream;B)Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 222
    invoke-static {p0}, Lat/stefl/commons/io/ByteStreamUtil;->readFully(Ljava/io/InputStream;)B

    move-result v0

    const/4 v1, 0x1

    if-ne v0, p1, :cond_0

    return v1

    .line 224
    :cond_0
    invoke-virtual {p0, v0}, Ljava/io/PushbackInputStream;->unread(I)V

    return v1
.end method

.method public static writeBytewise(Ljava/io/OutputStream;[B)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 110
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_0

    .line 111
    aget-byte v1, p1, v0

    invoke-virtual {p0, v1}, Ljava/io/OutputStream;->write(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static writeBytewise(Ljava/io/OutputStream;[BI)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 117
    :goto_0
    array-length v0, p1

    if-ge p2, v0, :cond_0

    .line 118
    aget-byte v0, p1, p2

    invoke-virtual {p0, v0}, Ljava/io/OutputStream;->write(I)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static writeBytewise(Ljava/io/OutputStream;[BII)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :goto_0
    if-ge p2, p3, :cond_0

    .line 125
    aget-byte v0, p1, p2

    invoke-virtual {p0, v0}, Ljava/io/OutputStream;->write(I)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static writeStreamBuffered(Ljava/io/InputStream;Ljava/io/OutputStream;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x2000

    .line 151
    invoke-static {p0, p1, v0}, Lat/stefl/commons/io/ByteStreamUtil;->writeStreamBuffered(Ljava/io/InputStream;Ljava/io/OutputStream;I)I

    move-result p0

    return p0
.end method

.method public static writeStreamBuffered(Ljava/io/InputStream;Ljava/io/OutputStream;I)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 156
    new-array p2, p2, [B

    .line 157
    invoke-static {p0, p1, p2}, Lat/stefl/commons/io/ByteStreamUtil;->writeStreamBuffered(Ljava/io/InputStream;Ljava/io/OutputStream;[B)I

    move-result p0

    return p0
.end method

.method public static writeStreamBuffered(Ljava/io/InputStream;Ljava/io/OutputStream;[B)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    .line 166
    :goto_0
    invoke-virtual {p0, p2}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-ne v2, v3, :cond_0

    return v1

    .line 169
    :cond_0
    invoke-virtual {p1, p2, v0, v2}, Ljava/io/OutputStream;->write([BII)V

    add-int/2addr v1, v2

    goto :goto_0
.end method

.method public static writeStreamBytewise(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 131
    :goto_0
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 132
    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write(I)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static writeStreamBytewiseLimited(Ljava/io/InputStream;Ljava/io/OutputStream;I)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 p2, 0x0

    .line 141
    :goto_0
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    return p2

    .line 144
    :cond_0
    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write(I)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_0
.end method


# virtual methods
.method public flush(Ljava/io/InputStream;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 311
    invoke-direct {p0}, Lat/stefl/commons/io/ByteStreamUtil;->initBuffer()V

    .line 313
    :goto_0
    iget-object v0, p0, Lat/stefl/commons/io/ByteStreamUtil;->b:[B

    const/4 v1, 0x0

    iget v2, p0, Lat/stefl/commons/io/ByteStreamUtil;->bufferSize:I

    invoke-virtual {p1, v0, v1, v2}, Ljava/io/InputStream;->read([BII)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    return-void
.end method

.method public getBufferSize()I
    .locals 1

    .line 283
    iget v0, p0, Lat/stefl/commons/io/ByteStreamUtil;->bufferSize:I

    return v0
.end method

.method public writeStream(Ljava/io/InputStream;Ljava/io/OutputStream;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 287
    invoke-direct {p0}, Lat/stefl/commons/io/ByteStreamUtil;->initBuffer()V

    .line 289
    iget-object v0, p0, Lat/stefl/commons/io/ByteStreamUtil;->b:[B

    invoke-static {p1, p2, v0}, Lat/stefl/commons/io/ByteStreamUtil;->writeStreamBuffered(Ljava/io/InputStream;Ljava/io/OutputStream;[B)I

    move-result p1

    return p1
.end method

.method public writeStreamLimited(Ljava/io/InputStream;Ljava/io/OutputStream;I)I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 294
    invoke-direct {p0}, Lat/stefl/commons/io/ByteStreamUtil;->initBuffer()V

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, p3, :cond_1

    .line 300
    iget-object v2, p0, Lat/stefl/commons/io/ByteStreamUtil;->b:[B

    iget v3, p0, Lat/stefl/commons/io/ByteStreamUtil;->bufferSize:I

    sub-int v4, p3, v1

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-virtual {p1, v2, v0, v3}, Ljava/io/InputStream;->read([BII)I

    move-result v2

    const/4 v3, -0x1

    if-ne v2, v3, :cond_0

    goto :goto_1

    .line 303
    :cond_0
    iget-object v3, p0, Lat/stefl/commons/io/ByteStreamUtil;->b:[B

    invoke-virtual {p2, v3, v0, v2}, Ljava/io/OutputStream;->write([BII)V

    add-int/2addr v1, v2

    goto :goto_0

    :cond_1
    :goto_1
    return v1
.end method
