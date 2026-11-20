.class public Lat/stefl/commons/codec/Base64Settings;
.super Ljava/lang/Object;
.source "Base64Settings.java"


# static fields
.field private static final DECODE_TABLE:[B

.field private static final ENCODE_TABLE:[C

.field public static final FILENAME:Lat/stefl/commons/codec/Base64Settings;

.field public static final ORIGINAL:Lat/stefl/commons/codec/Base64Settings;

.field public static final PADDING_CHAR:C = '='

.field public static final URL:Lat/stefl/commons/codec/Base64Settings;


# instance fields
.field final decodeTable:[B

.field final encodeTable:[C

.field final padding:Z


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/16 v0, 0x40

    .line 6
    new-array v0, v0, [C

    fill-array-data v0, :array_0

    sput-object v0, Lat/stefl/commons/codec/Base64Settings;->ENCODE_TABLE:[C

    const/16 v0, 0x7b

    .line 13
    new-array v0, v0, [B

    fill-array-data v0, :array_1

    sput-object v0, Lat/stefl/commons/codec/Base64Settings;->DECODE_TABLE:[B

    .line 24
    new-instance v0, Lat/stefl/commons/codec/Base64Settings;

    const/16 v1, 0x2b

    const/16 v2, 0x2f

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lat/stefl/commons/codec/Base64Settings;-><init>(CCZ)V

    sput-object v0, Lat/stefl/commons/codec/Base64Settings;->ORIGINAL:Lat/stefl/commons/codec/Base64Settings;

    .line 26
    new-instance v0, Lat/stefl/commons/codec/Base64Settings;

    const/16 v2, 0x2d

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Lat/stefl/commons/codec/Base64Settings;-><init>(CCZ)V

    sput-object v0, Lat/stefl/commons/codec/Base64Settings;->FILENAME:Lat/stefl/commons/codec/Base64Settings;

    .line 28
    new-instance v0, Lat/stefl/commons/codec/Base64Settings;

    const/16 v1, 0x5f

    invoke-direct {v0, v2, v1, v3}, Lat/stefl/commons/codec/Base64Settings;-><init>(CCZ)V

    sput-object v0, Lat/stefl/commons/codec/Base64Settings;->URL:Lat/stefl/commons/codec/Base64Settings;

    return-void

    :array_0
    .array-data 2
        0x41s
        0x42s
        0x43s
        0x44s
        0x45s
        0x46s
        0x47s
        0x48s
        0x49s
        0x4as
        0x4bs
        0x4cs
        0x4ds
        0x4es
        0x4fs
        0x50s
        0x51s
        0x52s
        0x53s
        0x54s
        0x55s
        0x56s
        0x57s
        0x58s
        0x59s
        0x5as
        0x61s
        0x62s
        0x63s
        0x64s
        0x65s
        0x66s
        0x67s
        0x68s
        0x69s
        0x6as
        0x6bs
        0x6cs
        0x6ds
        0x6es
        0x6fs
        0x70s
        0x71s
        0x72s
        0x73s
        0x74s
        0x75s
        0x76s
        0x77s
        0x78s
        0x79s
        0x7as
        0x30s
        0x31s
        0x32s
        0x33s
        0x34s
        0x35s
        0x36s
        0x37s
        0x38s
        0x39s
        0x0s
        0x0s
    .end array-data

    :array_1
    .array-data 1
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        0x34t
        0x35t
        0x36t
        0x37t
        0x38t
        0x39t
        0x3at
        0x3bt
        0x3ct
        0x3dt
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        0x0t
        0x1t
        0x2t
        0x3t
        0x4t
        0x5t
        0x6t
        0x7t
        0x8t
        0x9t
        0xat
        0xbt
        0xct
        0xdt
        0xet
        0xft
        0x10t
        0x11t
        0x12t
        0x13t
        0x14t
        0x15t
        0x16t
        0x17t
        0x18t
        0x19t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        0x1at
        0x1bt
        0x1ct
        0x1dt
        0x1et
        0x1ft
        0x20t
        0x21t
        0x22t
        0x23t
        0x24t
        0x25t
        0x26t
        0x27t
        0x28t
        0x29t
        0x2at
        0x2bt
        0x2ct
        0x2dt
        0x2et
        0x2ft
        0x30t
        0x31t
        0x32t
        0x33t
    .end array-data
.end method

.method public constructor <init>(CCZ)V
    .locals 4

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    sget-object v0, Lat/stefl/commons/codec/Base64Settings;->ENCODE_TABLE:[C

    invoke-virtual {v0}, [C->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [C

    iput-object v0, p0, Lat/stefl/commons/codec/Base64Settings;->encodeTable:[C

    .line 36
    sget-object v1, Lat/stefl/commons/codec/Base64Settings;->DECODE_TABLE:[B

    invoke-virtual {v1}, [B->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    iput-object v1, p0, Lat/stefl/commons/codec/Base64Settings;->decodeTable:[B

    const/16 v2, 0x3e

    .line 38
    aput-char p1, v0, v2

    const/16 v3, 0x3f

    .line 39
    aput-char p2, v0, v3

    .line 40
    aput-byte v2, v1, p1

    .line 41
    aput-byte v3, v1, p2

    .line 43
    iput-boolean p3, p0, Lat/stefl/commons/codec/Base64Settings;->padding:Z

    return-void
.end method


# virtual methods
.method public canDecode(C)Z
    .locals 1

    .line 63
    iget-object v0, p0, Lat/stefl/commons/codec/Base64Settings;->decodeTable:[B

    aget-byte p1, v0, p1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public canEncode(B)Z
    .locals 4

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-ltz p1, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    const/16 v3, 0x40

    if-ge p1, v3, :cond_1

    goto :goto_1

    :cond_1
    move v0, v1

    :goto_1
    and-int p1, v2, v0

    return p1
.end method

.method public decode(C)B
    .locals 3

    .line 73
    invoke-virtual {p0, p1}, Lat/stefl/commons/codec/Base64Settings;->canDecode(C)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 75
    iget-object v0, p0, Lat/stefl/commons/codec/Base64Settings;->decodeTable:[B

    aget-byte p1, v0, p1

    return p1

    .line 73
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "unmapped char: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public decodedSize(ICC)I
    .locals 2

    .line 103
    div-int/lit8 v0, p1, 0x4

    mul-int/lit8 v0, v0, 0x3

    .line 104
    rem-int/lit8 p1, p1, 0x4

    if-lez p1, :cond_1

    .line 106
    iget-boolean v1, p0, Lat/stefl/commons/codec/Base64Settings;->padding:Z

    if-nez v1, :cond_0

    const/4 v1, 0x1

    if-eq p1, v1, :cond_0

    sub-int/2addr p1, v1

    add-int/2addr v0, p1

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "illegal length"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 110
    :cond_1
    :goto_0
    iget-boolean p1, p0, Lat/stefl/commons/codec/Base64Settings;->padding:Z

    if-eqz p1, :cond_3

    const/16 p1, 0x3d

    if-ne p3, p1, :cond_3

    add-int/lit8 p3, v0, -0x1

    if-ne p2, p1, :cond_2

    add-int/lit8 v0, v0, -0x2

    return v0

    :cond_2
    return p3

    :cond_3
    return v0
.end method

.method public decodedSize(Ljava/lang/CharSequence;)I
    .locals 2

    const/4 v0, 0x0

    .line 94
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    invoke-virtual {p0, p1, v0, v1}, Lat/stefl/commons/codec/Base64Settings;->decodedSize(Ljava/lang/CharSequence;II)I

    move-result p1

    return p1
.end method

.method public decodedSize(Ljava/lang/CharSequence;II)I
    .locals 1

    sub-int p2, p3, p2

    add-int/lit8 v0, p3, -0x2

    .line 99
    invoke-interface {p1, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    add-int/lit8 p3, p3, -0x1

    invoke-interface {p1, p3}, Ljava/lang/CharSequence;->charAt(I)C

    move-result p1

    invoke-virtual {p0, p2, v0, p1}, Lat/stefl/commons/codec/Base64Settings;->decodedSize(ICC)I

    move-result p1

    return p1
.end method

.method public decodedSize([C)I
    .locals 2

    const/4 v0, 0x0

    .line 85
    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lat/stefl/commons/codec/Base64Settings;->decodedSize([CII)I

    move-result p1

    return p1
.end method

.method public decodedSize([CII)I
    .locals 1

    add-int/2addr p2, p3

    add-int/lit8 v0, p2, -0x2

    .line 90
    aget-char v0, p1, v0

    add-int/lit8 p2, p2, -0x1

    aget-char p1, p1, p2

    invoke-virtual {p0, p3, v0, p1}, Lat/stefl/commons/codec/Base64Settings;->decodedSize(ICC)I

    move-result p1

    return p1
.end method

.method public encode(B)C
    .locals 3

    .line 67
    invoke-virtual {p0, p1}, Lat/stefl/commons/codec/Base64Settings;->canEncode(B)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 69
    iget-object v0, p0, Lat/stefl/commons/codec/Base64Settings;->encodeTable:[C

    aget-char p1, v0, p1

    return p1

    .line 67
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "unmapped byte: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public encodedSize(I)I
    .locals 3

    .line 79
    div-int/lit8 v0, p1, 0x3

    const/4 v1, 0x4

    mul-int/2addr v0, v1

    .line 80
    rem-int/lit8 p1, p1, 0x3

    if-lez p1, :cond_1

    iget-boolean v2, p0, Lat/stefl/commons/codec/Base64Settings;->padding:Z

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    add-int/lit8 v1, p1, 0x1

    :goto_0
    add-int/2addr v0, v1

    :cond_1
    return v0
.end method

.method public getDecodeTable()[B
    .locals 1

    .line 51
    iget-object v0, p0, Lat/stefl/commons/codec/Base64Settings;->decodeTable:[B

    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    return-object v0
.end method

.method public getEncodeTable()[C
    .locals 1

    .line 47
    iget-object v0, p0, Lat/stefl/commons/codec/Base64Settings;->encodeTable:[C

    invoke-virtual {v0}, [C->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [C

    return-object v0
.end method

.method public isPadding()Z
    .locals 1

    .line 55
    iget-boolean v0, p0, Lat/stefl/commons/codec/Base64Settings;->padding:Z

    return v0
.end method
