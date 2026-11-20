.class public Lcom/foobnix/mobi/parser/ByteArrayBuffer;
.super Ljava/io/OutputStream;
.source "ByteArrayBuffer.java"


# static fields
.field private static final CHUNK_SIZE:I = 0x1000


# instance fields
.field protected buf:[B

.field private count:I


# direct methods
.method public constructor <init>()V
    .locals 1

    const/16 v0, 0x20

    .line 14
    invoke-direct {p0, v0}, Lcom/foobnix/mobi/parser/ByteArrayBuffer;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    if-lez p1, :cond_0

    .line 21
    new-array p1, p1, [B

    iput-object p1, p0, Lcom/foobnix/mobi/parser/ByteArrayBuffer;->buf:[B

    return-void

    .line 19
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public constructor <init>([B)V
    .locals 1

    .line 26
    array-length v0, p1

    invoke-direct {p0, p1, v0}, Lcom/foobnix/mobi/parser/ByteArrayBuffer;-><init>([BI)V

    return-void
.end method

.method public constructor <init>([BI)V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/io/OutputStream;-><init>()V

    .line 30
    iput-object p1, p0, Lcom/foobnix/mobi/parser/ByteArrayBuffer;->buf:[B

    .line 31
    iput p2, p0, Lcom/foobnix/mobi/parser/ByteArrayBuffer;->count:I

    return-void
.end method

.method private ensureCapacity(I)V
    .locals 3

    .line 66
    iget-object v0, p0, Lcom/foobnix/mobi/parser/ByteArrayBuffer;->buf:[B

    array-length v1, v0

    if-le p1, v1, :cond_0

    .line 67
    array-length v0, v0

    shl-int/lit8 v0, v0, 0x1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    new-array p1, p1, [B

    .line 68
    iget-object v0, p0, Lcom/foobnix/mobi/parser/ByteArrayBuffer;->buf:[B

    iget v1, p0, Lcom/foobnix/mobi/parser/ByteArrayBuffer;->count:I

    const/4 v2, 0x0

    invoke-static {v0, v2, p1, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 69
    iput-object p1, p0, Lcom/foobnix/mobi/parser/ByteArrayBuffer;->buf:[B

    :cond_0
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

    return-void
.end method

.method public final getRawData()[B
    .locals 1

    .line 95
    iget-object v0, p0, Lcom/foobnix/mobi/parser/ByteArrayBuffer;->buf:[B

    return-object v0
.end method

.method public final newInputStream()Ljava/io/InputStream;
    .locals 4

    .line 103
    new-instance v0, Ljava/io/ByteArrayInputStream;

    iget-object v1, p0, Lcom/foobnix/mobi/parser/ByteArrayBuffer;->buf:[B

    const/4 v2, 0x0

    iget v3, p0, Lcom/foobnix/mobi/parser/ByteArrayBuffer;->count:I

    invoke-direct {v0, v1, v2, v3}, Ljava/io/ByteArrayInputStream;-><init>([BII)V

    return-object v0
.end method

.method public final newInputStream(II)Ljava/io/InputStream;
    .locals 2

    .line 107
    new-instance v0, Ljava/io/ByteArrayInputStream;

    iget-object v1, p0, Lcom/foobnix/mobi/parser/ByteArrayBuffer;->buf:[B

    invoke-direct {v0, v1, p1, p2}, Ljava/io/ByteArrayInputStream;-><init>([BII)V

    return-object v0
.end method

.method public final reset()V
    .locals 1

    const/4 v0, 0x0

    .line 87
    iput v0, p0, Lcom/foobnix/mobi/parser/ByteArrayBuffer;->count:I

    return-void
.end method

.method public final size()I
    .locals 1

    .line 91
    iget v0, p0, Lcom/foobnix/mobi/parser/ByteArrayBuffer;->count:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 113
    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lcom/foobnix/mobi/parser/ByteArrayBuffer;->buf:[B

    const/4 v2, 0x0

    iget v3, p0, Lcom/foobnix/mobi/parser/ByteArrayBuffer;->count:I

    invoke-direct {v0, v1, v2, v3}, Ljava/lang/String;-><init>([BII)V

    return-object v0
.end method

.method public final write(I)V
    .locals 3

    .line 51
    iget v0, p0, Lcom/foobnix/mobi/parser/ByteArrayBuffer;->count:I

    add-int/lit8 v0, v0, 0x1

    .line 52
    invoke-direct {p0, v0}, Lcom/foobnix/mobi/parser/ByteArrayBuffer;->ensureCapacity(I)V

    .line 53
    iget-object v1, p0, Lcom/foobnix/mobi/parser/ByteArrayBuffer;->buf:[B

    iget v2, p0, Lcom/foobnix/mobi/parser/ByteArrayBuffer;->count:I

    int-to-byte p1, p1

    aput-byte p1, v1, v2

    .line 54
    iput v0, p0, Lcom/foobnix/mobi/parser/ByteArrayBuffer;->count:I

    return-void
.end method

.method public final write(Ljava/io/InputStream;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 36
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/foobnix/mobi/parser/ByteArrayBuffer;->buf:[B

    array-length v1, v0

    iget v2, p0, Lcom/foobnix/mobi/parser/ByteArrayBuffer;->count:I

    sub-int/2addr v1, v2

    .line 37
    invoke-virtual {p1, v0, v2, v1}, Ljava/io/InputStream;->read([BII)I

    move-result v0

    if-gez v0, :cond_1

    return-void

    .line 42
    :cond_1
    iget v2, p0, Lcom/foobnix/mobi/parser/ByteArrayBuffer;->count:I

    add-int/2addr v2, v0

    iput v2, p0, Lcom/foobnix/mobi/parser/ByteArrayBuffer;->count:I

    if-ne v1, v0, :cond_0

    .line 44
    iget-object v0, p0, Lcom/foobnix/mobi/parser/ByteArrayBuffer;->buf:[B

    array-length v0, v0

    mul-int/lit8 v0, v0, 0x2

    invoke-direct {p0, v0}, Lcom/foobnix/mobi/parser/ByteArrayBuffer;->ensureCapacity(I)V

    goto :goto_0
.end method

.method public final write([BII)V
    .locals 3

    .line 59
    iget v0, p0, Lcom/foobnix/mobi/parser/ByteArrayBuffer;->count:I

    add-int/2addr v0, p3

    .line 60
    invoke-direct {p0, v0}, Lcom/foobnix/mobi/parser/ByteArrayBuffer;->ensureCapacity(I)V

    .line 61
    iget-object v1, p0, Lcom/foobnix/mobi/parser/ByteArrayBuffer;->buf:[B

    iget v2, p0, Lcom/foobnix/mobi/parser/ByteArrayBuffer;->count:I

    invoke-static {p1, p2, v1, v2, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 62
    iput v0, p0, Lcom/foobnix/mobi/parser/ByteArrayBuffer;->count:I

    return-void
.end method

.method public final writeTo(Ljava/io/OutputStream;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 75
    iget v0, p0, Lcom/foobnix/mobi/parser/ByteArrayBuffer;->count:I

    const/4 v1, 0x0

    :goto_0
    if-lez v0, :cond_1

    const/16 v2, 0x1000

    if-le v0, v2, :cond_0

    goto :goto_1

    :cond_0
    move v2, v0

    .line 80
    :goto_1
    iget-object v3, p0, Lcom/foobnix/mobi/parser/ByteArrayBuffer;->buf:[B

    invoke-virtual {p1, v3, v1, v2}, Ljava/io/OutputStream;->write([BII)V

    sub-int/2addr v0, v2

    add-int/2addr v1, v2

    goto :goto_0

    :cond_1
    return-void
.end method
