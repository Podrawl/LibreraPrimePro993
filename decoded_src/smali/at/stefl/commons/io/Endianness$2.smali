.class final enum Lat/stefl/commons/io/Endianness$2;
.super Lat/stefl/commons/io/Endianness;
.source "Endianness.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lat/stefl/commons/io/Endianness;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4010
    name = null
.end annotation


# direct methods
.method private constructor <init>(Ljava/lang/String;ILjava/nio/ByteOrder;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    const/4 v0, 0x0

    .line 148
    invoke-direct {p0, p1, p2, p3, v0}, Lat/stefl/commons/io/Endianness;-><init>(Ljava/lang/String;ILjava/nio/ByteOrder;Lat/stefl/commons/io/Endianness-IA;)V

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;ILjava/nio/ByteOrder;Lat/stefl/commons/io/Endianness-IA;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lat/stefl/commons/io/Endianness$2;-><init>(Ljava/lang/String;ILjava/nio/ByteOrder;)V

    return-void
.end method


# virtual methods
.method public getAsChar(BB)C
    .locals 0

    and-int/lit16 p1, p1, 0xff

    and-int/lit16 p2, p2, 0xff

    shl-int/lit8 p2, p2, 0x8

    or-int/2addr p1, p2

    int-to-char p1, p1

    return p1
.end method

.method public getAsChar([B)C
    .locals 2

    const/4 v0, 0x0

    .line 151
    aget-byte v0, p1, v0

    and-int/lit16 v0, v0, 0xff

    const/4 v1, 0x1

    aget-byte p1, p1, v1

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x8

    or-int/2addr p1, v0

    int-to-char p1, p1

    return p1
.end method

.method public getAsChar([BI)C
    .locals 1

    add-int/lit8 v0, p2, 0x1

    .line 156
    aget-byte p2, p1, p2

    and-int/lit16 p2, p2, 0xff

    aget-byte p1, p1, v0

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x8

    or-int/2addr p1, p2

    int-to-char p1, p1

    return p1
.end method

.method public getAsInt(BBBB)I
    .locals 0

    and-int/lit16 p1, p1, 0xff

    and-int/lit16 p2, p2, 0xff

    shl-int/lit8 p2, p2, 0x8

    or-int/2addr p1, p2

    and-int/lit16 p2, p3, 0xff

    shl-int/lit8 p2, p2, 0x10

    or-int/2addr p1, p2

    and-int/lit16 p2, p4, 0xff

    shl-int/lit8 p2, p2, 0x18

    or-int/2addr p1, p2

    return p1
.end method

.method public getAsInt([B)I
    .locals 2

    const/4 v0, 0x0

    .line 181
    aget-byte v0, p1, v0

    and-int/lit16 v0, v0, 0xff

    const/4 v1, 0x1

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    const/4 v1, 0x2

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    const/4 v1, 0x3

    aget-byte p1, p1, v1

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x18

    or-int/2addr p1, v0

    return p1
.end method

.method public getAsInt([BI)I
    .locals 3

    add-int/lit8 v0, p2, 0x1

    .line 187
    aget-byte v1, p1, p2

    and-int/lit16 v1, v1, 0xff

    add-int/lit8 v2, p2, 0x2

    aget-byte v0, p1, v0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    or-int/2addr v0, v1

    add-int/lit8 p2, p2, 0x3

    aget-byte v1, p1, v2

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    aget-byte p1, p1, p2

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x18

    or-int/2addr p1, v0

    return p1
.end method

.method public getAsLong(BBBBBBBB)J
    .locals 5

    int-to-long v0, p1

    const-wide/16 v2, 0xff

    and-long/2addr v0, v2

    int-to-long p1, p2

    and-long/2addr p1, v2

    const/16 v4, 0x8

    shl-long/2addr p1, v4

    or-long/2addr p1, v0

    int-to-long v0, p3

    and-long/2addr v0, v2

    const/16 p3, 0x10

    shl-long/2addr v0, p3

    or-long/2addr p1, v0

    int-to-long p3, p4

    and-long/2addr p3, v2

    const/16 v0, 0x18

    shl-long/2addr p3, v0

    or-long/2addr p1, p3

    int-to-long p3, p5

    and-long/2addr p3, v2

    const/16 p5, 0x20

    shl-long/2addr p3, p5

    or-long/2addr p1, p3

    int-to-long p3, p6

    and-long/2addr p3, v2

    const/16 p5, 0x28

    shl-long/2addr p3, p5

    or-long/2addr p1, p3

    int-to-long p3, p7

    and-long/2addr p3, v2

    const/16 p5, 0x30

    shl-long/2addr p3, p5

    or-long/2addr p1, p3

    int-to-long p3, p8

    and-long/2addr p3, v2

    const/16 p5, 0x38

    shl-long/2addr p3, p5

    or-long/2addr p1, p3

    return-wide p1
.end method

.method public getAsLong([B)J
    .locals 7

    const/4 v0, 0x0

    .line 199
    aget-byte v0, p1, v0

    int-to-long v0, v0

    const-wide/16 v2, 0xff

    and-long/2addr v0, v2

    const/4 v4, 0x1

    aget-byte v4, p1, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x8

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    const/4 v4, 0x2

    aget-byte v4, p1, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x10

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    const/4 v4, 0x3

    aget-byte v4, p1, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x18

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    const/4 v4, 0x4

    aget-byte v4, p1, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x20

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    const/4 v4, 0x5

    aget-byte v4, p1, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x28

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    const/4 v4, 0x6

    aget-byte v4, p1, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x30

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    const/4 v4, 0x7

    aget-byte p1, p1, v4

    int-to-long v4, p1

    and-long/2addr v2, v4

    const/16 p1, 0x38

    shl-long/2addr v2, p1

    or-long/2addr v0, v2

    return-wide v0
.end method

.method public getAsLong([BI)J
    .locals 8

    add-int/lit8 v0, p2, 0x1

    .line 207
    aget-byte v1, p1, p2

    int-to-long v1, v1

    const-wide/16 v3, 0xff

    and-long/2addr v1, v3

    add-int/lit8 v5, p2, 0x2

    aget-byte v0, p1, v0

    int-to-long v6, v0

    and-long/2addr v6, v3

    const/16 v0, 0x8

    shl-long/2addr v6, v0

    or-long v0, v1, v6

    add-int/lit8 v2, p2, 0x3

    aget-byte v5, p1, v5

    int-to-long v5, v5

    and-long/2addr v5, v3

    const/16 v7, 0x10

    shl-long/2addr v5, v7

    or-long/2addr v0, v5

    add-int/lit8 v5, p2, 0x4

    aget-byte v2, p1, v2

    int-to-long v6, v2

    and-long/2addr v6, v3

    const/16 v2, 0x18

    shl-long/2addr v6, v2

    or-long/2addr v0, v6

    add-int/lit8 v2, p2, 0x5

    aget-byte v5, p1, v5

    int-to-long v5, v5

    and-long/2addr v5, v3

    const/16 v7, 0x20

    shl-long/2addr v5, v7

    or-long/2addr v0, v5

    add-int/lit8 v5, p2, 0x6

    aget-byte v2, p1, v2

    int-to-long v6, v2

    and-long/2addr v6, v3

    const/16 v2, 0x28

    shl-long/2addr v6, v2

    or-long/2addr v0, v6

    add-int/lit8 p2, p2, 0x7

    aget-byte v2, p1, v5

    int-to-long v5, v2

    and-long/2addr v5, v3

    const/16 v2, 0x30

    shl-long/2addr v5, v2

    or-long/2addr v0, v5

    aget-byte p1, p1, p2

    int-to-long p1, p1

    and-long/2addr p1, v3

    const/16 v2, 0x38

    shl-long/2addr p1, v2

    or-long/2addr p1, v0

    return-wide p1
.end method

.method public getAsShort(BB)S
    .locals 0

    and-int/lit16 p1, p1, 0xff

    and-int/lit16 p2, p2, 0xff

    shl-int/lit8 p2, p2, 0x8

    or-int/2addr p1, p2

    int-to-short p1, p1

    return p1
.end method

.method public getAsShort([B)S
    .locals 2

    const/4 v0, 0x0

    .line 166
    aget-byte v0, p1, v0

    and-int/lit16 v0, v0, 0xff

    const/4 v1, 0x1

    aget-byte p1, p1, v1

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x8

    or-int/2addr p1, v0

    int-to-short p1, p1

    return p1
.end method

.method public getAsShort([BI)S
    .locals 1

    add-int/lit8 v0, p2, 0x1

    .line 171
    aget-byte p2, p1, p2

    and-int/lit16 p2, p2, 0xff

    aget-byte p1, p1, v0

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x8

    or-int/2addr p1, p2

    int-to-short p1, p1

    return p1
.end method

.method public getBytes(C[B)V
    .locals 2

    const/4 v0, 0x0

    int-to-byte v1, p1

    .line 224
    aput-byte v1, p2, v0

    shr-int/lit8 p1, p1, 0x8

    int-to-byte p1, p1

    const/4 v0, 0x1

    .line 225
    aput-byte p1, p2, v0

    return-void
.end method

.method public getBytes(C[BI)V
    .locals 2

    add-int/lit8 v0, p3, 0x1

    int-to-byte v1, p1

    .line 230
    aput-byte v1, p2, p3

    shr-int/lit8 p1, p1, 0x8

    int-to-byte p1, p1

    .line 231
    aput-byte p1, p2, v0

    return-void
.end method

.method public getBytes(I[B)V
    .locals 2

    const/4 v0, 0x0

    int-to-byte v1, p1

    .line 248
    aput-byte v1, p2, v0

    shr-int/lit8 v0, p1, 0x8

    int-to-byte v0, v0

    const/4 v1, 0x1

    .line 249
    aput-byte v0, p2, v1

    shr-int/lit8 v0, p1, 0x10

    int-to-byte v0, v0

    const/4 v1, 0x2

    .line 250
    aput-byte v0, p2, v1

    shr-int/lit8 p1, p1, 0x18

    int-to-byte p1, p1

    const/4 v0, 0x3

    .line 251
    aput-byte p1, p2, v0

    return-void
.end method

.method public getBytes(I[BI)V
    .locals 3

    add-int/lit8 v0, p3, 0x1

    int-to-byte v1, p1

    .line 256
    aput-byte v1, p2, p3

    add-int/lit8 v1, p3, 0x2

    shr-int/lit8 v2, p1, 0x8

    int-to-byte v2, v2

    .line 257
    aput-byte v2, p2, v0

    add-int/lit8 p3, p3, 0x3

    shr-int/lit8 v0, p1, 0x10

    int-to-byte v0, v0

    .line 258
    aput-byte v0, p2, v1

    shr-int/lit8 p1, p1, 0x18

    int-to-byte p1, p1

    .line 259
    aput-byte p1, p2, p3

    return-void
.end method

.method public getBytes(J[B)V
    .locals 2

    long-to-int v0, p1

    int-to-byte v0, v0

    const/4 v1, 0x0

    .line 264
    aput-byte v0, p3, v1

    const/16 v0, 0x8

    shr-long v0, p1, v0

    long-to-int v0, v0

    int-to-byte v0, v0

    const/4 v1, 0x1

    .line 265
    aput-byte v0, p3, v1

    const/16 v0, 0x10

    shr-long v0, p1, v0

    long-to-int v0, v0

    int-to-byte v0, v0

    const/4 v1, 0x2

    .line 266
    aput-byte v0, p3, v1

    const/16 v0, 0x18

    shr-long v0, p1, v0

    long-to-int v0, v0

    int-to-byte v0, v0

    const/4 v1, 0x3

    .line 267
    aput-byte v0, p3, v1

    const/16 v0, 0x20

    shr-long v0, p1, v0

    long-to-int v0, v0

    int-to-byte v0, v0

    const/4 v1, 0x4

    .line 268
    aput-byte v0, p3, v1

    const/16 v0, 0x28

    shr-long v0, p1, v0

    long-to-int v0, v0

    int-to-byte v0, v0

    const/4 v1, 0x5

    .line 269
    aput-byte v0, p3, v1

    const/16 v0, 0x30

    shr-long v0, p1, v0

    long-to-int v0, v0

    int-to-byte v0, v0

    const/4 v1, 0x6

    .line 270
    aput-byte v0, p3, v1

    const/16 v0, 0x38

    shr-long/2addr p1, v0

    long-to-int p1, p1

    int-to-byte p1, p1

    const/4 p2, 0x7

    .line 271
    aput-byte p1, p3, p2

    return-void
.end method

.method public getBytes(J[BI)V
    .locals 4

    add-int/lit8 v0, p4, 0x1

    long-to-int v1, p1

    int-to-byte v1, v1

    .line 276
    aput-byte v1, p3, p4

    add-int/lit8 v1, p4, 0x2

    const/16 v2, 0x8

    shr-long v2, p1, v2

    long-to-int v2, v2

    int-to-byte v2, v2

    .line 277
    aput-byte v2, p3, v0

    add-int/lit8 v0, p4, 0x3

    const/16 v2, 0x10

    shr-long v2, p1, v2

    long-to-int v2, v2

    int-to-byte v2, v2

    .line 278
    aput-byte v2, p3, v1

    add-int/lit8 v1, p4, 0x4

    const/16 v2, 0x18

    shr-long v2, p1, v2

    long-to-int v2, v2

    int-to-byte v2, v2

    .line 279
    aput-byte v2, p3, v0

    add-int/lit8 v0, p4, 0x5

    const/16 v2, 0x20

    shr-long v2, p1, v2

    long-to-int v2, v2

    int-to-byte v2, v2

    .line 280
    aput-byte v2, p3, v1

    add-int/lit8 v1, p4, 0x6

    const/16 v2, 0x28

    shr-long v2, p1, v2

    long-to-int v2, v2

    int-to-byte v2, v2

    .line 281
    aput-byte v2, p3, v0

    add-int/lit8 p4, p4, 0x7

    const/16 v0, 0x30

    shr-long v2, p1, v0

    long-to-int v0, v2

    int-to-byte v0, v0

    .line 282
    aput-byte v0, p3, v1

    const/16 v0, 0x38

    shr-long/2addr p1, v0

    long-to-int p1, p1

    int-to-byte p1, p1

    .line 283
    aput-byte p1, p3, p4

    return-void
.end method

.method public getBytes(S[B)V
    .locals 2

    const/4 v0, 0x0

    int-to-byte v1, p1

    .line 236
    aput-byte v1, p2, v0

    shr-int/lit8 p1, p1, 0x8

    int-to-byte p1, p1

    const/4 v0, 0x1

    .line 237
    aput-byte p1, p2, v0

    return-void
.end method

.method public getBytes(S[BI)V
    .locals 2

    add-int/lit8 v0, p3, 0x1

    int-to-byte v1, p1

    .line 242
    aput-byte v1, p2, p3

    shr-int/lit8 p1, p1, 0x8

    int-to-byte p1, p1

    .line 243
    aput-byte p1, p2, v0

    return-void
.end method
