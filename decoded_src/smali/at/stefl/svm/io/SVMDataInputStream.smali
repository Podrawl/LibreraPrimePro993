.class public Lat/stefl/svm/io/SVMDataInputStream;
.super Lat/stefl/commons/io/ByteDataInputStream;
.source "SVMDataInputStream.java"


# instance fields
.field private defaultEncoding:Lat/stefl/svm/enumeration/TextEncoding;


# direct methods
.method public constructor <init>(Ljava/io/InputStream;)V
    .locals 1

    .line 21
    sget-object v0, Lat/stefl/svm/enumeration/SVMConstants;->ENDIANNESS:Lat/stefl/commons/io/Endianness;

    invoke-direct {p0, p1, v0}, Lat/stefl/commons/io/ByteDataInputStream;-><init>(Ljava/io/InputStream;Lat/stefl/commons/io/Endianness;)V

    .line 18
    sget-object p1, Lat/stefl/svm/enumeration/TextEncoding;->ASCII_US:Lat/stefl/svm/enumeration/TextEncoding;

    iput-object p1, p0, Lat/stefl/svm/io/SVMDataInputStream;->defaultEncoding:Lat/stefl/svm/enumeration/TextEncoding;

    return-void
.end method

.method public constructor <init>(Ljava/io/InputStream;Lat/stefl/svm/io/SVMDataInputStream;)V
    .locals 0

    .line 25
    invoke-direct {p0, p1}, Lat/stefl/svm/io/SVMDataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 27
    iget-object p1, p2, Lat/stefl/svm/io/SVMDataInputStream;->defaultEncoding:Lat/stefl/svm/enumeration/TextEncoding;

    iput-object p1, p0, Lat/stefl/svm/io/SVMDataInputStream;->defaultEncoding:Lat/stefl/svm/enumeration/TextEncoding;

    return-void
.end method

.method private readVector2i()Lat/stefl/commons/math/vector/Vector2i;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 39
    new-instance v0, Lat/stefl/commons/math/vector/Vector2i;

    invoke-virtual {p0}, Lat/stefl/svm/io/SVMDataInputStream;->readInt()I

    move-result v1

    invoke-virtual {p0}, Lat/stefl/svm/io/SVMDataInputStream;->readInt()I

    move-result v2

    invoke-direct {v0, v1, v2}, Lat/stefl/commons/math/vector/Vector2i;-><init>(II)V

    return-object v0
.end method


# virtual methods
.method public getDefaultEncoding()Lat/stefl/svm/enumeration/TextEncoding;
    .locals 1

    .line 31
    iget-object v0, p0, Lat/stefl/svm/io/SVMDataInputStream;->defaultEncoding:Lat/stefl/svm/enumeration/TextEncoding;

    return-object v0
.end method

.method public readColor()Lat/stefl/svm/object/Color;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 88
    invoke-virtual {p0}, Lat/stefl/svm/io/SVMDataInputStream;->readUnsignedShort()I

    move-result v0

    const v1, 0x8000

    and-int/2addr v0, v1

    if-nez v0, :cond_0

    .line 91
    invoke-virtual {p0}, Lat/stefl/svm/io/SVMDataInputStream;->readUnsignedShort()I

    move-result v0

    shr-int/lit8 v0, v0, 0x8

    .line 92
    invoke-virtual {p0}, Lat/stefl/svm/io/SVMDataInputStream;->readUnsignedShort()I

    move-result v1

    shr-int/lit8 v1, v1, 0x8

    .line 93
    invoke-virtual {p0}, Lat/stefl/svm/io/SVMDataInputStream;->readUnsignedShort()I

    move-result v2

    shr-int/lit8 v2, v2, 0x8

    .line 95
    new-instance v3, Lat/stefl/svm/object/Color;

    invoke-direct {v3, v0, v1, v2}, Lat/stefl/svm/object/Color;-><init>(III)V

    return-object v3

    .line 89
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method public readColorInt()Lat/stefl/svm/object/Color;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 99
    new-instance v0, Lat/stefl/svm/object/Color;

    invoke-virtual {p0}, Lat/stefl/svm/io/SVMDataInputStream;->readInt()I

    move-result v1

    invoke-direct {v0, v1}, Lat/stefl/svm/object/Color;-><init>(I)V

    return-object v0
.end method

.method public readFraction()Lat/stefl/svm/object/Fraction;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 75
    new-instance v0, Lat/stefl/svm/object/Fraction;

    invoke-direct {v0}, Lat/stefl/svm/object/Fraction;-><init>()V

    .line 77
    invoke-virtual {p0}, Lat/stefl/svm/io/SVMDataInputStream;->readInt()I

    move-result v1

    invoke-virtual {v0, v1}, Lat/stefl/svm/object/Fraction;->setNumeratior(I)V

    .line 78
    invoke-virtual {p0}, Lat/stefl/svm/io/SVMDataInputStream;->readInt()I

    move-result v1

    invoke-virtual {v0, v1}, Lat/stefl/svm/object/Fraction;->setDenominator(I)V

    return-object v0
.end method

.method public readIntPrefixedUTF16String()Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 110
    invoke-virtual {p0}, Lat/stefl/svm/io/SVMDataInputStream;->readInt()I

    move-result v0

    const/4 v1, 0x2

    mul-int/2addr v0, v1

    .line 111
    new-array v0, v0, [B

    .line 112
    invoke-virtual {p0, v1, v0}, Lat/stefl/svm/io/SVMDataInputStream;->readUnits(I[B)V

    .line 113
    new-instance v1, Ljava/lang/String;

    const-string v2, "UTF-16"

    invoke-direct {v1, v0, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    return-object v1
.end method

.method public readPoint()Lat/stefl/commons/math/vector/Vector2i;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 43
    invoke-direct {p0}, Lat/stefl/svm/io/SVMDataInputStream;->readVector2i()Lat/stefl/commons/math/vector/Vector2i;

    move-result-object v0

    return-object v0
.end method

.method public readPolyPolygon()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Lat/stefl/commons/math/vector/Vector2i;",
            ">;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 63
    invoke-virtual {p0}, Lat/stefl/svm/io/SVMDataInputStream;->readUnsignedShort()I

    move-result v0

    .line 64
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 67
    invoke-virtual {p0}, Lat/stefl/svm/io/SVMDataInputStream;->readPolygon()Ljava/util/List;

    move-result-object v3

    .line 68
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public readPolygon()Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lat/stefl/commons/math/vector/Vector2i;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 51
    invoke-virtual {p0}, Lat/stefl/svm/io/SVMDataInputStream;->readUnsignedShort()I

    move-result v0

    .line 52
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    .line 55
    invoke-virtual {p0}, Lat/stefl/svm/io/SVMDataInputStream;->readPoint()Lat/stefl/commons/math/vector/Vector2i;

    move-result-object v3

    .line 56
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public readRectangleI()Lat/stefl/commons/math/RectangleI;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 47
    new-instance v0, Lat/stefl/commons/math/RectangleI;

    invoke-virtual {p0}, Lat/stefl/svm/io/SVMDataInputStream;->readInt()I

    move-result v1

    invoke-virtual {p0}, Lat/stefl/svm/io/SVMDataInputStream;->readInt()I

    move-result v2

    invoke-virtual {p0}, Lat/stefl/svm/io/SVMDataInputStream;->readInt()I

    move-result v3

    invoke-virtual {p0}, Lat/stefl/svm/io/SVMDataInputStream;->readInt()I

    move-result v4

    invoke-direct {v0, v1, v2, v3, v4}, Lat/stefl/commons/math/RectangleI;-><init>(IIII)V

    return-object v0
.end method

.method public readSize()Lat/stefl/commons/math/vector/Vector2i;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 84
    invoke-direct {p0}, Lat/stefl/svm/io/SVMDataInputStream;->readVector2i()Lat/stefl/commons/math/vector/Vector2i;

    move-result-object v0

    return-object v0
.end method

.method public readUnicodeOrAsciiString()Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 124
    iget-object v0, p0, Lat/stefl/svm/io/SVMDataInputStream;->defaultEncoding:Lat/stefl/svm/enumeration/TextEncoding;

    sget-object v1, Lat/stefl/svm/enumeration/TextEncoding;->UCS2:Lat/stefl/svm/enumeration/TextEncoding;

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lat/stefl/svm/io/SVMDataInputStream;->readIntPrefixedUTF16String()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 125
    :cond_0
    invoke-virtual {p0}, Lat/stefl/svm/io/SVMDataInputStream;->readUnsignedShortPrefixedAsciiString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public readUnsignedShortPrefixedAsciiString()Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 103
    invoke-virtual {p0}, Lat/stefl/svm/io/SVMDataInputStream;->readUnsignedShort()I

    move-result v0

    .line 104
    new-array v0, v0, [B

    .line 105
    invoke-virtual {p0, v0}, Lat/stefl/svm/io/SVMDataInputStream;->readFully([B)V

    .line 106
    new-instance v1, Ljava/lang/String;

    const-string v2, "US-ASCII"

    invoke-direct {v1, v0, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    return-object v1
.end method

.method public readUnsignedShortPrefixedUTF16String()Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 117
    invoke-virtual {p0}, Lat/stefl/svm/io/SVMDataInputStream;->readUnsignedShort()I

    move-result v0

    const/4 v1, 0x2

    mul-int/2addr v0, v1

    .line 118
    new-array v0, v0, [B

    .line 119
    invoke-virtual {p0, v1, v0}, Lat/stefl/svm/io/SVMDataInputStream;->readUnits(I[B)V

    .line 120
    new-instance v1, Ljava/lang/String;

    const-string v2, "UTF-16"

    invoke-direct {v1, v0, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    return-object v1
.end method

.method public setDefaultEncoding(Lat/stefl/svm/enumeration/TextEncoding;)V
    .locals 0

    .line 35
    iput-object p1, p0, Lat/stefl/svm/io/SVMDataInputStream;->defaultEncoding:Lat/stefl/svm/enumeration/TextEncoding;

    return-void
.end method
