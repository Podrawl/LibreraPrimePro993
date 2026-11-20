.class public Lat/stefl/commons/codec/Base64InputStream;
.super Ljava/io/InputStream;
.source "Base64InputStream.java"


# static fields
.field private static final DEFAULT_BUFFER_SIZE:I = 0x2000


# instance fields
.field private closed:Z

.field private final in:Ljava/io/Reader;

.field private final inBuffer:[C

.field private final outBuffer:[B

.field private outBuffered:I

.field private outIndex:I

.field private final settings:Lat/stefl/commons/codec/Base64Settings;


# direct methods
.method public constructor <init>(Ljava/io/Reader;ILat/stefl/commons/codec/Base64Settings;)V
    .locals 1

    .line 28
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    const/4 v0, 0x3

    .line 20
    new-array v0, v0, [B

    iput-object v0, p0, Lat/stefl/commons/codec/Base64InputStream;->outBuffer:[B

    const/4 v0, 0x0

    .line 21
    iput v0, p0, Lat/stefl/commons/codec/Base64InputStream;->outIndex:I

    .line 22
    iput v0, p0, Lat/stefl/commons/codec/Base64InputStream;->outBuffered:I

    .line 29
    iput-object p1, p0, Lat/stefl/commons/codec/Base64InputStream;->in:Ljava/io/Reader;

    .line 30
    new-array p1, p2, [C

    iput-object p1, p0, Lat/stefl/commons/codec/Base64InputStream;->inBuffer:[C

    .line 31
    iput-object p3, p0, Lat/stefl/commons/codec/Base64InputStream;->settings:Lat/stefl/commons/codec/Base64Settings;

    return-void
.end method

.method public constructor <init>(Ljava/io/Reader;Lat/stefl/commons/codec/Base64Settings;)V
    .locals 1

    const/16 v0, 0x2000

    .line 25
    invoke-direct {p0, p1, v0, p2}, Lat/stefl/commons/codec/Base64InputStream;-><init>(Ljava/io/Reader;ILat/stefl/commons/codec/Base64Settings;)V

    return-void
.end method


# virtual methods
.method public available()I
    .locals 2

    .line 89
    iget v0, p0, Lat/stefl/commons/codec/Base64InputStream;->outBuffered:I

    iget v1, p0, Lat/stefl/commons/codec/Base64InputStream;->outIndex:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 94
    iget-boolean v0, p0, Lat/stefl/commons/codec/Base64InputStream;->closed:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 95
    iput-boolean v0, p0, Lat/stefl/commons/codec/Base64InputStream;->closed:Z

    .line 96
    iget-object v0, p0, Lat/stefl/commons/codec/Base64InputStream;->in:Ljava/io/Reader;

    invoke-virtual {v0}, Ljava/io/Reader;->close()V

    return-void
.end method

.method public read()I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 36
    iget-boolean v0, p0, Lat/stefl/commons/codec/Base64InputStream;->closed:Z

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    return v1

    .line 38
    :cond_0
    iget v0, p0, Lat/stefl/commons/codec/Base64InputStream;->outIndex:I

    iget v2, p0, Lat/stefl/commons/codec/Base64InputStream;->outBuffered:I

    if-lt v0, v2, :cond_2

    .line 39
    iget-object v0, p0, Lat/stefl/commons/codec/Base64InputStream;->in:Ljava/io/Reader;

    iget-object v2, p0, Lat/stefl/commons/codec/Base64InputStream;->inBuffer:[C

    const/4 v3, 0x4

    const/4 v4, 0x0

    invoke-static {v0, v2, v4, v3}, Lat/stefl/commons/io/CharStreamUtil;->readTireless(Ljava/io/Reader;[CII)I

    move-result v0

    if-ne v0, v1, :cond_1

    const/4 v0, 0x1

    .line 41
    iput-boolean v0, p0, Lat/stefl/commons/codec/Base64InputStream;->closed:Z

    return v1

    .line 45
    :cond_1
    iput v4, p0, Lat/stefl/commons/codec/Base64InputStream;->outIndex:I

    .line 46
    iget-object v0, p0, Lat/stefl/commons/codec/Base64InputStream;->inBuffer:[C

    iget-object v1, p0, Lat/stefl/commons/codec/Base64InputStream;->outBuffer:[B

    iget-object v2, p0, Lat/stefl/commons/codec/Base64InputStream;->settings:Lat/stefl/commons/codec/Base64Settings;

    invoke-static {v0, v1, v2}, Lat/stefl/commons/codec/Base64;->decode3Byte([C[BLat/stefl/commons/codec/Base64Settings;)I

    move-result v0

    iput v0, p0, Lat/stefl/commons/codec/Base64InputStream;->outBuffered:I

    .line 49
    :cond_2
    iget-object v0, p0, Lat/stefl/commons/codec/Base64InputStream;->outBuffer:[B

    iget v1, p0, Lat/stefl/commons/codec/Base64InputStream;->outIndex:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lat/stefl/commons/codec/Base64InputStream;->outIndex:I

    aget-byte v0, v0, v1

    return v0
.end method

.method public read([BII)I
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 54
    iget-boolean v0, p0, Lat/stefl/commons/codec/Base64InputStream;->closed:Z

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    if-nez p3, :cond_1

    return v0

    .line 59
    :cond_1
    iget v2, p0, Lat/stefl/commons/codec/Base64InputStream;->outBuffered:I

    iget v3, p0, Lat/stefl/commons/codec/Base64InputStream;->outIndex:I

    sub-int/2addr v2, v3

    invoke-static {v2, p3}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 60
    iget-object v3, p0, Lat/stefl/commons/codec/Base64InputStream;->outBuffer:[B

    iget v4, p0, Lat/stefl/commons/codec/Base64InputStream;->outIndex:I

    invoke-static {v3, v4, p1, p2, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 61
    iget v3, p0, Lat/stefl/commons/codec/Base64InputStream;->outIndex:I

    add-int/2addr v3, v2

    iput v3, p0, Lat/stefl/commons/codec/Base64InputStream;->outIndex:I

    add-int/2addr p2, v2

    sub-int/2addr p3, v2

    move v7, p2

    :goto_0
    if-lez p3, :cond_5

    .line 67
    rem-int/lit8 p2, p3, 0x3

    const/4 v3, 0x3

    if-eqz p2, :cond_2

    move p2, v3

    goto :goto_1

    :cond_2
    move p2, v0

    :goto_1
    add-int/2addr p2, p3

    .line 68
    div-int/2addr p2, v3

    mul-int/lit8 p2, p2, 0x4

    .line 69
    iget-object v3, p0, Lat/stefl/commons/codec/Base64InputStream;->inBuffer:[C

    array-length v3, v3

    invoke-static {v3, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 70
    iget-object v3, p0, Lat/stefl/commons/codec/Base64InputStream;->in:Ljava/io/Reader;

    iget-object v4, p0, Lat/stefl/commons/codec/Base64InputStream;->inBuffer:[C

    invoke-static {v3, v4, v0, p2}, Lat/stefl/commons/io/CharStreamUtil;->readTireless(Ljava/io/Reader;[CII)I

    move-result v5

    if-ne v5, v1, :cond_3

    const/4 p1, 0x1

    .line 72
    iput-boolean p1, p0, Lat/stefl/commons/codec/Base64InputStream;->closed:Z

    return v1

    .line 75
    :cond_3
    iget-object v3, p0, Lat/stefl/commons/codec/Base64InputStream;->inBuffer:[C

    const/4 v4, 0x0

    iget-object v8, p0, Lat/stefl/commons/codec/Base64InputStream;->settings:Lat/stefl/commons/codec/Base64Settings;

    move-object v6, p1

    invoke-static/range {v3 .. v8}, Lat/stefl/commons/codec/Base64;->decodeChars([CII[BILat/stefl/commons/codec/Base64Settings;)V

    .line 76
    iget-object p1, p0, Lat/stefl/commons/codec/Base64InputStream;->settings:Lat/stefl/commons/codec/Base64Settings;

    iget-object v3, p0, Lat/stefl/commons/codec/Base64InputStream;->inBuffer:[C

    invoke-virtual {p1, v3}, Lat/stefl/commons/codec/Base64Settings;->decodedSize([C)I

    move-result p1

    add-int/2addr v2, p1

    if-ge v5, p2, :cond_4

    goto :goto_2

    :cond_4
    add-int/2addr v7, p1

    sub-int/2addr p3, p1

    move-object p1, v6

    goto :goto_0

    :cond_5
    :goto_2
    if-nez v2, :cond_6

    return v1

    :cond_6
    return v2
.end method
