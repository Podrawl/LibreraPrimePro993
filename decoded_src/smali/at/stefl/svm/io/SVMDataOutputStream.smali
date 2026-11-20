.class public Lat/stefl/svm/io/SVMDataOutputStream;
.super Lat/stefl/commons/io/ByteDataOutputStream;
.source "SVMDataOutputStream.java"


# instance fields
.field private defaultEncoding:Lat/stefl/svm/enumeration/TextEncoding;


# direct methods
.method public constructor <init>(Ljava/io/OutputStream;)V
    .locals 1

    .line 22
    sget-object v0, Lat/stefl/svm/enumeration/SVMConstants;->ENDIANNESS:Lat/stefl/commons/io/Endianness;

    invoke-direct {p0, p1, v0}, Lat/stefl/commons/io/ByteDataOutputStream;-><init>(Ljava/io/OutputStream;Lat/stefl/commons/io/Endianness;)V

    .line 19
    sget-object p1, Lat/stefl/svm/enumeration/TextEncoding;->ASCII_US:Lat/stefl/svm/enumeration/TextEncoding;

    iput-object p1, p0, Lat/stefl/svm/io/SVMDataOutputStream;->defaultEncoding:Lat/stefl/svm/enumeration/TextEncoding;

    return-void
.end method

.method public constructor <init>(Ljava/io/OutputStream;Lat/stefl/svm/io/SVMDataOutputStream;)V
    .locals 0

    .line 26
    invoke-direct {p0, p1}, Lat/stefl/svm/io/SVMDataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 28
    iget-object p1, p2, Lat/stefl/svm/io/SVMDataOutputStream;->defaultEncoding:Lat/stefl/svm/enumeration/TextEncoding;

    iput-object p1, p0, Lat/stefl/svm/io/SVMDataOutputStream;->defaultEncoding:Lat/stefl/svm/enumeration/TextEncoding;

    return-void
.end method

.method private writeVector2i(Lat/stefl/commons/math/vector/Vector2i;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 40
    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector2i;->getX()I

    move-result v0

    int-to-long v0, v0

    invoke-virtual {p0, v0, v1}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnsignedInt(J)V

    .line 41
    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector2i;->getY()I

    move-result p1

    int-to-long v0, p1

    invoke-virtual {p0, v0, v1}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnsignedInt(J)V

    return-void
.end method


# virtual methods
.method public getDefaultEncoding()Lat/stefl/svm/enumeration/TextEncoding;
    .locals 1

    .line 32
    iget-object v0, p0, Lat/stefl/svm/io/SVMDataOutputStream;->defaultEncoding:Lat/stefl/svm/enumeration/TextEncoding;

    return-object v0
.end method

.method public setDefaultEncoding(Lat/stefl/svm/enumeration/TextEncoding;)V
    .locals 0

    .line 36
    iput-object p1, p0, Lat/stefl/svm/io/SVMDataOutputStream;->defaultEncoding:Lat/stefl/svm/enumeration/TextEncoding;

    return-void
.end method

.method public writeColor(Lat/stefl/svm/object/Color;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const v0, 0x8000

    .line 101
    invoke-virtual {p0, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnsignedShort(I)V

    .line 102
    invoke-virtual {p1}, Lat/stefl/svm/object/Color;->getRed()I

    move-result v0

    shl-int/lit8 v0, v0, 0x8

    invoke-virtual {p1}, Lat/stefl/svm/object/Color;->getRed()I

    move-result v1

    or-int/2addr v0, v1

    invoke-virtual {p0, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnsignedShort(I)V

    .line 103
    invoke-virtual {p1}, Lat/stefl/svm/object/Color;->getGreen()I

    move-result v0

    shl-int/lit8 v0, v0, 0x8

    invoke-virtual {p1}, Lat/stefl/svm/object/Color;->getGreen()I

    move-result v1

    or-int/2addr v0, v1

    invoke-virtual {p0, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnsignedShort(I)V

    .line 104
    invoke-virtual {p1}, Lat/stefl/svm/object/Color;->getBlue()I

    move-result v0

    shl-int/lit8 v0, v0, 0x8

    invoke-virtual {p1}, Lat/stefl/svm/object/Color;->getBlue()I

    move-result p1

    or-int/2addr p1, v0

    invoke-virtual {p0, p1}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnsignedShort(I)V

    return-void
.end method

.method public writeColorInt(Lat/stefl/svm/object/Color;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 108
    invoke-virtual {p1}, Lat/stefl/svm/object/Color;->getARGB()I

    move-result p1

    invoke-virtual {p0, p1}, Lat/stefl/svm/io/SVMDataOutputStream;->writeInt(I)V

    return-void
.end method

.method public writeFraction(Lat/stefl/svm/object/Fraction;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 92
    invoke-virtual {p1}, Lat/stefl/svm/object/Fraction;->getNumeratior()I

    move-result v0

    invoke-virtual {p0, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeInt(I)V

    .line 93
    invoke-virtual {p1}, Lat/stefl/svm/object/Fraction;->getDenominator()I

    move-result p1

    invoke-virtual {p0, p1}, Lat/stefl/svm/io/SVMDataOutputStream;->writeInt(I)V

    return-void
.end method

.method public writeIntPrefixedUTF16String(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 118
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeInt(I)V

    .line 119
    const-string v0, "UTF-16"

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    const/4 v0, 0x2

    invoke-virtual {p0, v0, p1}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnits(I[B)V

    return-void
.end method

.method public writePoint(Lat/stefl/commons/math/vector/Vector2i;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 45
    invoke-direct {p0, p1}, Lat/stefl/svm/io/SVMDataOutputStream;->writeVector2i(Lat/stefl/commons/math/vector/Vector2i;)V

    return-void
.end method

.method public writePolyPolygon(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Lat/stefl/commons/math/vector/Vector2i;",
            ">;>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 75
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    .line 76
    invoke-static {v0}, Lat/stefl/commons/util/PrimitiveUtil;->checkUnsignedShort(I)V

    .line 78
    invoke-virtual {p0, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnsignedShort(I)V

    .line 80
    instance-of v1, p1, Ljava/util/RandomAccess;

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 82
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    invoke-virtual {p0, v2}, Lat/stefl/svm/io/SVMDataOutputStream;->writePolygon(Ljava/util/List;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 85
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 86
    invoke-virtual {p0, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writePolygon(Ljava/util/List;)V

    goto :goto_1

    :cond_1
    return-void
.end method

.method public writePolygon(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lat/stefl/commons/math/vector/Vector2i;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 56
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/high16 v1, -0x10000

    and-int/2addr v1, v0

    if-nez v1, :cond_2

    .line 60
    invoke-virtual {p0, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnsignedShort(I)V

    .line 62
    instance-of v1, p1, Ljava/util/RandomAccess;

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    .line 64
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lat/stefl/commons/math/vector/Vector2i;

    invoke-virtual {p0, v2}, Lat/stefl/svm/io/SVMDataOutputStream;->writePoint(Lat/stefl/commons/math/vector/Vector2i;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 67
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lat/stefl/commons/math/vector/Vector2i;

    .line 68
    invoke-virtual {p0, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writePoint(Lat/stefl/commons/math/vector/Vector2i;)V

    goto :goto_1

    :cond_1
    return-void

    .line 57
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "too much points"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public writeRectangleI(Lat/stefl/commons/math/RectangleI;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 49
    invoke-virtual {p1}, Lat/stefl/commons/math/RectangleI;->getLeft()I

    move-result v0

    invoke-virtual {p0, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeInt(I)V

    .line 50
    invoke-virtual {p1}, Lat/stefl/commons/math/RectangleI;->getTop()I

    move-result v0

    invoke-virtual {p0, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeInt(I)V

    .line 51
    invoke-virtual {p1}, Lat/stefl/commons/math/RectangleI;->getRight()I

    move-result v0

    invoke-virtual {p0, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeInt(I)V

    .line 52
    invoke-virtual {p1}, Lat/stefl/commons/math/RectangleI;->getBottom()I

    move-result p1

    invoke-virtual {p0, p1}, Lat/stefl/svm/io/SVMDataOutputStream;->writeInt(I)V

    return-void
.end method

.method public writeSize(Lat/stefl/commons/math/vector/Vector2i;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 97
    invoke-direct {p0, p1}, Lat/stefl/svm/io/SVMDataOutputStream;->writeVector2i(Lat/stefl/commons/math/vector/Vector2i;)V

    return-void
.end method

.method public writeUnicodeOrAsciiString(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 129
    iget-object v0, p0, Lat/stefl/svm/io/SVMDataOutputStream;->defaultEncoding:Lat/stefl/svm/enumeration/TextEncoding;

    sget-object v1, Lat/stefl/svm/enumeration/TextEncoding;->UCS2:Lat/stefl/svm/enumeration/TextEncoding;

    if-ne v0, v1, :cond_0

    invoke-virtual {p0, p1}, Lat/stefl/svm/io/SVMDataOutputStream;->writeIntPrefixedUTF16String(Ljava/lang/String;)V

    return-void

    .line 130
    :cond_0
    invoke-virtual {p0, p1}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnsignedShortPrefixedAsciiString(Ljava/lang/String;)V

    return-void
.end method

.method public writeUnsignedShortPrefixedAsciiString(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 113
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnsignedShort(I)V

    .line 114
    const-string v0, "US-ASCII"

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Lat/stefl/svm/io/SVMDataOutputStream;->write([B)V

    return-void
.end method

.method public writeUnsignedShortPrefixedUTF16String(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 124
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnsignedShort(I)V

    .line 125
    const-string v0, "UTF-16"

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    const/4 v0, 0x2

    invoke-virtual {p0, v0, p1}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnits(I[B)V

    return-void
.end method
