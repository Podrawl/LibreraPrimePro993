.class public Lat/stefl/commons/codec/Base64;
.super Ljava/lang/Object;
.source "Base64.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 216
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static decode3Byte(Ljava/lang/CharSequence;II[BILat/stefl/commons/codec/Base64Settings;)I
    .locals 4

    sub-int/2addr p2, p1

    const/4 v0, 0x2

    const/4 v1, 0x0

    if-eq p2, v0, :cond_4

    const/16 v0, 0x3d

    const/4 v2, 0x3

    if-eq p2, v2, :cond_2

    const/4 v3, 0x4

    if-ne p2, v3, :cond_1

    .line 138
    iget-boolean v3, p5, Lat/stefl/commons/codec/Base64Settings;->padding:Z

    if-eqz v3, :cond_0

    add-int/lit8 v3, p1, 0x3

    .line 139
    invoke-interface {p0, v3}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    if-ne v3, v0, :cond_0

    add-int/lit8 p2, p2, -0x1

    goto :goto_0

    :cond_0
    add-int/lit8 v1, p1, 0x3

    .line 140
    invoke-interface {p0, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    invoke-virtual {p5, v1}, Lat/stefl/commons/codec/Base64Settings;->decode(C)B

    move-result v1

    and-int/lit8 v1, v1, 0x3f

    goto :goto_0

    .line 150
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "len = "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 142
    :cond_2
    :goto_0
    iget-boolean v3, p5, Lat/stefl/commons/codec/Base64Settings;->padding:Z

    if-eqz v3, :cond_3

    if-ne p2, v2, :cond_3

    add-int/lit8 v2, p1, 0x2

    .line 143
    invoke-interface {p0, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    if-ne v2, v0, :cond_3

    add-int/lit8 p2, p2, -0x1

    goto :goto_1

    :cond_3
    add-int/lit8 v0, p1, 0x2

    .line 144
    invoke-interface {p0, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    invoke-virtual {p5, v0}, Lat/stefl/commons/codec/Base64Settings;->decode(C)B

    move-result v0

    and-int/lit8 v0, v0, 0x3f

    shl-int/lit8 v0, v0, 0x6

    or-int/2addr v1, v0

    :cond_4
    :goto_1
    add-int/lit8 v0, p1, 0x1

    .line 146
    invoke-interface {p0, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    invoke-virtual {p5, v0}, Lat/stefl/commons/codec/Base64Settings;->decode(C)B

    move-result v0

    and-int/lit8 v0, v0, 0x3f

    shl-int/lit8 v0, v0, 0xc

    or-int/2addr v0, v1

    .line 147
    invoke-interface {p0, p1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result p0

    invoke-virtual {p5, p0}, Lat/stefl/commons/codec/Base64Settings;->decode(C)B

    move-result p0

    and-int/lit8 p0, p0, 0x3f

    shl-int/lit8 p0, p0, 0x12

    or-int/2addr p0, v0

    .line 153
    invoke-static {p0, p2, p3, p4, p5}, Lat/stefl/commons/codec/Base64;->decodeInt(II[BILat/stefl/commons/codec/Base64Settings;)I

    move-result p0

    return p0
.end method

.method public static decode3Byte(Ljava/lang/CharSequence;I[BLat/stefl/commons/codec/Base64Settings;)I
    .locals 6

    const/4 v1, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move v2, p1

    move-object v3, p2

    move-object v5, p3

    .line 128
    invoke-static/range {v0 .. v5}, Lat/stefl/commons/codec/Base64;->decode3Byte(Ljava/lang/CharSequence;II[BILat/stefl/commons/codec/Base64Settings;)I

    move-result p0

    return p0
.end method

.method public static decode3Byte(Ljava/lang/CharSequence;[BLat/stefl/commons/codec/Base64Settings;)I
    .locals 1

    .line 123
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    invoke-static {p0, v0, p1, p2}, Lat/stefl/commons/codec/Base64;->decode3Byte(Ljava/lang/CharSequence;I[BLat/stefl/commons/codec/Base64Settings;)I

    move-result p0

    return p0
.end method

.method public static decode3Byte([CII[BILat/stefl/commons/codec/Base64Settings;)I
    .locals 6

    const/4 v0, 0x2

    const/4 v1, 0x0

    if-eq p2, v0, :cond_6

    const/16 v0, 0x3d

    const/4 v2, 0x3

    if-eq p2, v2, :cond_2

    const/4 v3, 0x4

    if-ne p2, v3, :cond_1

    add-int/lit8 v3, p1, 0x3

    .line 105
    aget-char v3, p0, v3

    if-ne v3, v0, :cond_0

    add-int/lit8 p2, p2, -0x1

    goto :goto_0

    .line 106
    :cond_0
    invoke-virtual {p5, v3}, Lat/stefl/commons/codec/Base64Settings;->decode(C)B

    move-result v3

    and-int/lit8 v3, v3, 0x3f

    goto :goto_1

    .line 115
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "len = "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    :goto_0
    move v3, v1

    :goto_1
    const/4 v4, 0x1

    if-ne p2, v2, :cond_3

    move v2, v4

    goto :goto_2

    :cond_3
    move v2, v1

    :goto_2
    add-int/lit8 v5, p1, 0x2

    .line 108
    aget-char v5, p0, v5

    if-ne v5, v0, :cond_4

    move v1, v4

    :cond_4
    and-int v0, v2, v1

    if-eqz v0, :cond_5

    add-int/lit8 p2, p2, -0x1

    move v1, v3

    goto :goto_3

    .line 109
    :cond_5
    invoke-virtual {p5, v5}, Lat/stefl/commons/codec/Base64Settings;->decode(C)B

    move-result v0

    and-int/lit8 v0, v0, 0x3f

    shl-int/lit8 v0, v0, 0x6

    or-int v1, v3, v0

    :cond_6
    :goto_3
    add-int/lit8 v0, p1, 0x1

    .line 111
    aget-char v0, p0, v0

    invoke-virtual {p5, v0}, Lat/stefl/commons/codec/Base64Settings;->decode(C)B

    move-result v0

    and-int/lit8 v0, v0, 0x3f

    shl-int/lit8 v0, v0, 0xc

    or-int/2addr v0, v1

    .line 112
    aget-char p0, p0, p1

    invoke-virtual {p5, p0}, Lat/stefl/commons/codec/Base64Settings;->decode(C)B

    move-result p0

    and-int/lit8 p0, p0, 0x3f

    shl-int/lit8 p0, p0, 0x12

    or-int/2addr p0, v0

    .line 118
    invoke-static {p0, p2, p3, p4, p5}, Lat/stefl/commons/codec/Base64;->decodeInt(II[BILat/stefl/commons/codec/Base64Settings;)I

    move-result p0

    return p0
.end method

.method public static decode3Byte([CI[BLat/stefl/commons/codec/Base64Settings;)I
    .locals 6

    const/4 v1, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move v2, p1

    move-object v3, p2

    move-object v5, p3

    .line 96
    invoke-static/range {v0 .. v5}, Lat/stefl/commons/codec/Base64;->decode3Byte([CII[BILat/stefl/commons/codec/Base64Settings;)I

    move-result p0

    return p0
.end method

.method public static decode3Byte([C[BLat/stefl/commons/codec/Base64Settings;)I
    .locals 1

    .line 91
    array-length v0, p0

    invoke-static {p0, v0, p1, p2}, Lat/stefl/commons/codec/Base64;->decode3Byte([CI[BLat/stefl/commons/codec/Base64Settings;)I

    move-result p0

    return p0
.end method

.method public static decodeChars(Ljava/lang/CharSequence;II[BILat/stefl/commons/codec/Base64Settings;)V
    .locals 6

    move v4, p4

    :goto_0
    move v1, p1

    if-ge v1, p2, :cond_0

    add-int/lit8 p1, v1, 0x4

    .line 212
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result v2

    move-object v0, p0

    move-object v3, p3

    move-object v5, p5

    invoke-static/range {v0 .. v5}, Lat/stefl/commons/codec/Base64;->decode3Byte(Ljava/lang/CharSequence;II[BILat/stefl/commons/codec/Base64Settings;)I

    add-int/lit8 v4, v4, 0x3

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static decodeChars([CII[BILat/stefl/commons/codec/Base64Settings;)V
    .locals 6

    add-int/2addr p2, p1

    move v1, p1

    move v4, p4

    :goto_0
    if-ge v1, p2, :cond_0

    sub-int p1, p2, v1

    const/4 p4, 0x4

    .line 191
    invoke-static {p4, p1}, Ljava/lang/Math;->min(II)I

    move-result v2

    move-object v0, p0

    move-object v3, p3

    move-object v5, p5

    invoke-static/range {v0 .. v5}, Lat/stefl/commons/codec/Base64;->decode3Byte([CII[BILat/stefl/commons/codec/Base64Settings;)I

    add-int/lit8 v1, v1, 0x4

    add-int/lit8 v4, v4, 0x3

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static decodeChars(Ljava/lang/CharSequence;IILat/stefl/commons/codec/Base64Settings;)[B
    .locals 7

    sub-int v0, p2, p1

    add-int/lit8 v1, p2, -0x2

    .line 202
    invoke-interface {p0, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v1

    add-int/lit8 p2, p2, -0x1

    .line 203
    invoke-interface {p0, p2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result p2

    .line 202
    invoke-virtual {p3, v0, v1, p2}, Lat/stefl/commons/codec/Base64Settings;->decodedSize(ICC)I

    move-result p2

    .line 204
    new-array v4, p2, [B

    add-int v3, p1, v0

    const/4 v5, 0x0

    move-object v1, p0

    move v2, p1

    move-object v6, p3

    .line 205
    invoke-static/range {v1 .. v6}, Lat/stefl/commons/codec/Base64;->decodeChars(Ljava/lang/CharSequence;II[BILat/stefl/commons/codec/Base64Settings;)V

    return-object v4
.end method

.method public static decodeChars(Ljava/lang/CharSequence;Lat/stefl/commons/codec/Base64Settings;)[B
    .locals 2

    const/4 v0, 0x0

    .line 196
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    invoke-static {p0, v0, v1, p1}, Lat/stefl/commons/codec/Base64;->decodeChars(Ljava/lang/CharSequence;IILat/stefl/commons/codec/Base64Settings;)[B

    move-result-object p0

    return-object p0
.end method

.method public static decodeChars([CIILat/stefl/commons/codec/Base64Settings;)[B
    .locals 7

    add-int v0, p1, p2

    add-int/lit8 v1, v0, -0x2

    .line 180
    aget-char v1, p0, v1

    add-int/lit8 v0, v0, -0x1

    aget-char v0, p0, v0

    invoke-virtual {p3, p2, v1, v0}, Lat/stefl/commons/codec/Base64Settings;->decodedSize(ICC)I

    move-result v0

    .line 181
    new-array v4, v0, [B

    const/4 v5, 0x0

    move-object v1, p0

    move v2, p1

    move v3, p2

    move-object v6, p3

    .line 182
    invoke-static/range {v1 .. v6}, Lat/stefl/commons/codec/Base64;->decodeChars([CII[BILat/stefl/commons/codec/Base64Settings;)V

    return-object v4
.end method

.method public static decodeChars([CLat/stefl/commons/codec/Base64Settings;)[B
    .locals 2

    const/4 v0, 0x0

    .line 174
    array-length v1, p0

    invoke-static {p0, v0, v1, p1}, Lat/stefl/commons/codec/Base64;->decodeChars([CIILat/stefl/commons/codec/Base64Settings;)[B

    move-result-object p0

    return-object p0
.end method

.method public static decodeInt(II[BILat/stefl/commons/codec/Base64Settings;)I
    .locals 1

    const/4 p4, 0x2

    if-eq p1, p4, :cond_2

    const/4 p4, 0x3

    if-eq p1, p4, :cond_1

    const/4 p4, 0x4

    if-ne p1, p4, :cond_0

    add-int/lit8 p4, p3, 0x2

    and-int/lit16 v0, p0, 0xff

    int-to-byte v0, v0

    .line 160
    aput-byte v0, p2, p4

    goto :goto_0

    .line 167
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "len != 2,3,4"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    :goto_0
    add-int/lit8 p4, p3, 0x1

    shr-int/lit8 v0, p0, 0x8

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    .line 162
    aput-byte v0, p2, p4

    :cond_2
    shr-int/lit8 p0, p0, 0x10

    and-int/lit16 p0, p0, 0xff

    int-to-byte p0, p0

    .line 164
    aput-byte p0, p2, p3

    add-int/lit8 p1, p1, -0x1

    return p1
.end method

.method public static encode3Byte([BII[CILat/stefl/commons/codec/Base64Settings;)V
    .locals 2

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eq p2, v0, :cond_2

    const/4 v0, 0x2

    if-eq p2, v0, :cond_1

    const/4 v0, 0x3

    if-ne p2, v0, :cond_0

    add-int/lit8 v0, p1, 0x2

    .line 22
    aget-byte v0, p0, v0

    and-int/lit16 v1, v0, 0xff

    goto :goto_0

    .line 29
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "len = "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    :goto_0
    add-int/lit8 v0, p1, 0x1

    .line 24
    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    or-int/2addr v1, v0

    .line 26
    :cond_2
    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x10

    or-int/2addr p0, v1

    .line 32
    invoke-static {p0, p2, p3, p4, p5}, Lat/stefl/commons/codec/Base64;->encodeInt(II[CILat/stefl/commons/codec/Base64Settings;)V

    return-void
.end method

.method public static encode3Byte([BI[CLat/stefl/commons/codec/Base64Settings;)V
    .locals 6

    const/4 v1, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move v2, p1

    move-object v3, p2

    move-object v5, p3

    .line 13
    invoke-static/range {v0 .. v5}, Lat/stefl/commons/codec/Base64;->encode3Byte([BII[CILat/stefl/commons/codec/Base64Settings;)V

    return-void
.end method

.method public static encode3Byte([B[CLat/stefl/commons/codec/Base64Settings;)V
    .locals 1

    .line 8
    array-length v0, p0

    invoke-static {p0, v0, p1, p2}, Lat/stefl/commons/codec/Base64;->encode3Byte([BI[CLat/stefl/commons/codec/Base64Settings;)V

    return-void
.end method

.method public static encodeBytes([BII[CILat/stefl/commons/codec/Base64Settings;)V
    .locals 6

    add-int/2addr p2, p1

    move v1, p1

    move v4, p4

    :goto_0
    if-ge v1, p2, :cond_0

    sub-int p1, p2, v1

    const/4 p4, 0x3

    .line 86
    invoke-static {p4, p1}, Ljava/lang/Math;->min(II)I

    move-result v2

    move-object v0, p0

    move-object v3, p3

    move-object v5, p5

    invoke-static/range {v0 .. v5}, Lat/stefl/commons/codec/Base64;->encode3Byte([BII[CILat/stefl/commons/codec/Base64Settings;)V

    add-int/lit8 v1, v1, 0x3

    add-int/lit8 v4, v4, 0x4

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static encodeBytes([BIILat/stefl/commons/codec/Base64Settings;)[C
    .locals 7

    .line 75
    invoke-virtual {p3, p2}, Lat/stefl/commons/codec/Base64Settings;->encodedSize(I)I

    move-result v0

    .line 76
    new-array v4, v0, [C

    const/4 v5, 0x0

    move-object v1, p0

    move v2, p1

    move v3, p2

    move-object v6, p3

    .line 77
    invoke-static/range {v1 .. v6}, Lat/stefl/commons/codec/Base64;->encodeBytes([BII[CILat/stefl/commons/codec/Base64Settings;)V

    return-object v4
.end method

.method public static encodeBytes([BLat/stefl/commons/codec/Base64Settings;)[C
    .locals 2

    const/4 v0, 0x0

    .line 70
    array-length v1, p0

    invoke-static {p0, v0, v1, p1}, Lat/stefl/commons/codec/Base64;->encodeBytes([BIILat/stefl/commons/codec/Base64Settings;)[C

    move-result-object p0

    return-object p0
.end method

.method public static encodeBytesAsString([BIILat/stefl/commons/codec/Base64Settings;)Ljava/lang/String;
    .locals 1

    .line 66
    new-instance v0, Ljava/lang/String;

    invoke-static {p0, p1, p2, p3}, Lat/stefl/commons/codec/Base64;->encodeBytes([BIILat/stefl/commons/codec/Base64Settings;)[C

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/String;-><init>([C)V

    return-object v0
.end method

.method public static encodeBytesAsString([BLat/stefl/commons/codec/Base64Settings;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x0

    .line 61
    array-length v1, p0

    invoke-static {p0, v0, v1, p1}, Lat/stefl/commons/codec/Base64;->encodeBytesAsString([BIILat/stefl/commons/codec/Base64Settings;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static encodeInt(II[CILat/stefl/commons/codec/Base64Settings;)V
    .locals 6

    const/4 v0, 0x3

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eq p1, v2, :cond_2

    if-eq p1, v1, :cond_1

    if-ne p1, v0, :cond_0

    add-int/lit8 v3, p3, 0x3

    .line 39
    iget-object v4, p4, Lat/stefl/commons/codec/Base64Settings;->encodeTable:[C

    and-int/lit8 v5, p0, 0x3f

    aget-char v4, v4, v5

    aput-char v4, p2, v3

    goto :goto_0

    .line 47
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "len = "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    :goto_0
    add-int/lit8 v3, p3, 0x2

    .line 41
    iget-object v4, p4, Lat/stefl/commons/codec/Base64Settings;->encodeTable:[C

    shr-int/lit8 v5, p0, 0x6

    and-int/lit8 v5, v5, 0x3f

    aget-char v4, v4, v5

    aput-char v4, p2, v3

    :cond_2
    add-int/lit8 v3, p3, 0x1

    .line 43
    iget-object v4, p4, Lat/stefl/commons/codec/Base64Settings;->encodeTable:[C

    shr-int/lit8 v5, p0, 0xc

    and-int/lit8 v5, v5, 0x3f

    aget-char v4, v4, v5

    aput-char v4, p2, v3

    .line 44
    iget-object v3, p4, Lat/stefl/commons/codec/Base64Settings;->encodeTable:[C

    shr-int/lit8 p0, p0, 0x12

    and-int/lit8 p0, p0, 0x3f

    aget-char p0, v3, p0

    aput-char p0, p2, p3

    .line 50
    iget-boolean p0, p4, Lat/stefl/commons/codec/Base64Settings;->padding:Z

    if-eqz p0, :cond_5

    const/16 p0, 0x3d

    if-eq p1, v2, :cond_3

    if-eq p1, v1, :cond_4

    goto :goto_1

    :cond_3
    add-int/lit8 p1, p3, 0x2

    .line 53
    aput-char p0, p2, p1

    :cond_4
    add-int/2addr p3, v0

    .line 55
    aput-char p0, p2, p3

    :cond_5
    :goto_1
    return-void
.end method
