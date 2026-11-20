.class public Lat/stefl/commons/io/FluidInputStreamReader;
.super Ljava/io/Reader;
.source "FluidInputStreamReader.java"


# instance fields
.field private final charset:Ljava/nio/charset/Charset;

.field private closed:Z

.field private final decoder:Ljava/nio/charset/CharsetDecoder;

.field private final in:Ljava/io/InputStream;

.field private inBuffer:Ljava/nio/ByteBuffer;

.field private final outBuffer:Ljava/nio/CharBuffer;


# direct methods
.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 1

    .line 26
    invoke-static {}, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lat/stefl/commons/io/FluidInputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;Ljava/lang/String;)V
    .locals 0

    .line 42
    invoke-static {p2}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lat/stefl/commons/io/FluidInputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V
    .locals 2

    .line 29
    invoke-direct {p0}, Ljava/io/Reader;-><init>()V

    .line 30
    iput-object p1, p0, Lat/stefl/commons/io/FluidInputStreamReader;->in:Ljava/io/InputStream;

    .line 32
    iput-object p2, p0, Lat/stefl/commons/io/FluidInputStreamReader;->charset:Ljava/nio/charset/Charset;

    .line 33
    invoke-virtual {p2}, Ljava/nio/charset/Charset;->newDecoder()Ljava/nio/charset/CharsetDecoder;

    move-result-object p1

    iput-object p1, p0, Lat/stefl/commons/io/FluidInputStreamReader;->decoder:Ljava/nio/charset/CharsetDecoder;

    .line 35
    invoke-virtual {p2}, Ljava/nio/charset/Charset;->newEncoder()Ljava/nio/charset/CharsetEncoder;

    move-result-object p2

    .line 36
    invoke-virtual {p2}, Ljava/nio/charset/CharsetEncoder;->maxBytesPerChar()F

    move-result p2

    float-to-double v0, p2

    .line 35
    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int p2, v0

    invoke-static {p2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object p2

    iput-object p2, p0, Lat/stefl/commons/io/FluidInputStreamReader;->inBuffer:Ljava/nio/ByteBuffer;

    .line 38
    invoke-virtual {p1}, Ljava/nio/charset/CharsetDecoder;->maxCharsPerByte()F

    move-result p1

    float-to-double p1, p1

    .line 37
    invoke-static {p1, p2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide p1

    double-to-int p1, p1

    invoke-static {p1}, Ljava/nio/CharBuffer;->allocate(I)Ljava/nio/CharBuffer;

    move-result-object p1

    iput-object p1, p0, Lat/stefl/commons/io/FluidInputStreamReader;->outBuffer:Ljava/nio/CharBuffer;

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 120
    iget-boolean v0, p0, Lat/stefl/commons/io/FluidInputStreamReader;->closed:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 122
    iput-boolean v0, p0, Lat/stefl/commons/io/FluidInputStreamReader;->closed:Z

    .line 123
    iget-object v0, p0, Lat/stefl/commons/io/FluidInputStreamReader;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-void
.end method

.method public getCharset()Ljava/nio/charset/Charset;
    .locals 1

    .line 46
    iget-object v0, p0, Lat/stefl/commons/io/FluidInputStreamReader;->charset:Ljava/nio/charset/Charset;

    return-object v0
.end method

.method public isClosed()Z
    .locals 1

    .line 50
    iget-boolean v0, p0, Lat/stefl/commons/io/FluidInputStreamReader;->closed:Z

    return v0
.end method

.method public read()I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 55
    iget-boolean v0, p0, Lat/stefl/commons/io/FluidInputStreamReader;->closed:Z

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    return v1

    .line 57
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/io/FluidInputStreamReader;->outBuffer:Ljava/nio/CharBuffer;

    invoke-virtual {v0}, Ljava/nio/CharBuffer;->hasRemaining()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lat/stefl/commons/io/FluidInputStreamReader;->outBuffer:Ljava/nio/CharBuffer;

    invoke-virtual {v0}, Ljava/nio/CharBuffer;->position()I

    move-result v0

    if-nez v0, :cond_5

    .line 58
    :cond_1
    iget-object v0, p0, Lat/stefl/commons/io/FluidInputStreamReader;->decoder:Ljava/nio/charset/CharsetDecoder;

    invoke-virtual {v0}, Ljava/nio/charset/CharsetDecoder;->reset()Ljava/nio/charset/CharsetDecoder;

    .line 59
    iget-object v0, p0, Lat/stefl/commons/io/FluidInputStreamReader;->outBuffer:Ljava/nio/CharBuffer;

    invoke-virtual {v0}, Ljava/nio/CharBuffer;->clear()Ljava/nio/Buffer;

    .line 65
    :goto_0
    iget-object v0, p0, Lat/stefl/commons/io/FluidInputStreamReader;->in:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0

    if-ne v0, v1, :cond_2

    const/4 v0, 0x1

    .line 68
    iput-boolean v0, p0, Lat/stefl/commons/io/FluidInputStreamReader;->closed:Z

    goto :goto_1

    .line 70
    :cond_2
    iget-object v2, p0, Lat/stefl/commons/io/FluidInputStreamReader;->inBuffer:Ljava/nio/ByteBuffer;

    int-to-byte v0, v0

    invoke-virtual {v2, v0}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 73
    :goto_1
    iget-object v0, p0, Lat/stefl/commons/io/FluidInputStreamReader;->inBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 75
    iget-object v0, p0, Lat/stefl/commons/io/FluidInputStreamReader;->decoder:Ljava/nio/charset/CharsetDecoder;

    iget-object v2, p0, Lat/stefl/commons/io/FluidInputStreamReader;->inBuffer:Ljava/nio/ByteBuffer;

    iget-object v3, p0, Lat/stefl/commons/io/FluidInputStreamReader;->outBuffer:Ljava/nio/CharBuffer;

    iget-boolean v4, p0, Lat/stefl/commons/io/FluidInputStreamReader;->closed:Z

    invoke-virtual {v0, v2, v3, v4}, Ljava/nio/charset/CharsetDecoder;->decode(Ljava/nio/ByteBuffer;Ljava/nio/CharBuffer;Z)Ljava/nio/charset/CoderResult;

    move-result-object v0

    .line 77
    invoke-virtual {v0}, Ljava/nio/charset/CoderResult;->isUnderflow()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 78
    iget-boolean v0, p0, Lat/stefl/commons/io/FluidInputStreamReader;->closed:Z

    if-eqz v0, :cond_3

    goto :goto_2

    .line 79
    :cond_3
    iget-object v0, p0, Lat/stefl/commons/io/FluidInputStreamReader;->outBuffer:Ljava/nio/CharBuffer;

    invoke-virtual {v0}, Ljava/nio/CharBuffer;->position()I

    move-result v0

    if-lez v0, :cond_8

    goto :goto_2

    .line 80
    :cond_4
    invoke-virtual {v0}, Ljava/nio/charset/CoderResult;->isOverflow()Z

    move-result v2

    if-eqz v2, :cond_7

    .line 91
    :goto_2
    iget-object v0, p0, Lat/stefl/commons/io/FluidInputStreamReader;->inBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 92
    iget-object v0, p0, Lat/stefl/commons/io/FluidInputStreamReader;->outBuffer:Ljava/nio/CharBuffer;

    invoke-virtual {v0}, Ljava/nio/CharBuffer;->flip()Ljava/nio/Buffer;

    .line 95
    :cond_5
    iget-object v0, p0, Lat/stefl/commons/io/FluidInputStreamReader;->outBuffer:Ljava/nio/CharBuffer;

    invoke-virtual {v0}, Ljava/nio/CharBuffer;->hasRemaining()Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lat/stefl/commons/io/FluidInputStreamReader;->outBuffer:Ljava/nio/CharBuffer;

    invoke-virtual {v0}, Ljava/nio/CharBuffer;->get()C

    move-result v0

    return v0

    :cond_6
    return v1

    .line 83
    :cond_7
    iget-object v2, p0, Lat/stefl/commons/io/FluidInputStreamReader;->inBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->limit()I

    move-result v2

    iget-object v3, p0, Lat/stefl/commons/io/FluidInputStreamReader;->inBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v3

    if-ne v2, v3, :cond_8

    .line 84
    invoke-virtual {v0}, Ljava/nio/charset/CoderResult;->throwException()V

    .line 87
    :cond_8
    iget-object v0, p0, Lat/stefl/commons/io/FluidInputStreamReader;->inBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 88
    iget-object v0, p0, Lat/stefl/commons/io/FluidInputStreamReader;->inBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    goto :goto_0
.end method

.method public read(Ljava/nio/CharBuffer;)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 110
    invoke-static {p0, p1}, Lat/stefl/commons/io/CharStreamUtil;->readCharwise(Ljava/io/Reader;Ljava/nio/CharBuffer;)I

    move-result p1

    return p1
.end method

.method public read([C)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 100
    invoke-static {p0, p1}, Lat/stefl/commons/io/CharStreamUtil;->readCharwise(Ljava/io/Reader;[C)I

    move-result p1

    return p1
.end method

.method public read([CII)I
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 105
    invoke-static {p0, p1, p2, p3}, Lat/stefl/commons/io/CharStreamUtil;->readCharwise(Ljava/io/Reader;[CII)I

    move-result p1

    return p1
.end method

.method public skip(J)J
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 115
    invoke-static {p0, p1, p2}, Lat/stefl/commons/io/CharStreamUtil;->skipCharwise(Ljava/io/Reader;J)J

    move-result-wide p1

    return-wide p1
.end method
