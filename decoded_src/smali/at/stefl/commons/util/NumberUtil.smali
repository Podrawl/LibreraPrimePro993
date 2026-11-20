.class public Lat/stefl/commons/util/NumberUtil;
.super Ljava/lang/Object;
.source "NumberUtil.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 129
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isPowerOf2(I)Z
    .locals 1

    if-eqz p0, :cond_0

    add-int/lit8 v0, p0, -0x1

    and-int/2addr p0, v0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isPowerOf2(J)Z
    .locals 4

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-eqz v2, :cond_0

    const-wide/16 v2, 0x1

    sub-long v2, p0, v2

    and-long/2addr p0, v2

    cmp-long p0, p0, v0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isValidUnsignedByte(I)Z
    .locals 1

    const v0, 0xff00

    and-int/2addr p0, v0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isValidUnsignedInt(J)Z
    .locals 2

    const-wide v0, -0x100000000L

    and-long/2addr p0, v0

    const-wide/16 v0, 0x0

    cmp-long p0, p0, v0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static isValidUnsignedShort(I)Z
    .locals 1

    const/high16 v0, -0x10000

    and-int/2addr p0, v0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static mapByteToDouble(B)D
    .locals 4

    if-lez p0, :cond_0

    const-wide v0, 0x405fc00000000000L    # 127.0

    goto :goto_0

    :cond_0
    const-wide/high16 v0, 0x4060000000000000L    # 128.0

    :goto_0
    int-to-double v2, p0

    div-double/2addr v2, v0

    return-wide v2
.end method

.method public static mapDoubleToInteger(D[B)V
    .locals 2

    const/4 v0, 0x0

    .line 62
    array-length v1, p2

    invoke-static {p0, p1, p2, v0, v1}, Lat/stefl/commons/util/NumberUtil;->mapDoubleToInteger(D[BII)V

    return-void
.end method

.method public static mapDoubleToInteger(D[BII)V
    .locals 6

    .line 66
    sget-object v0, Ljava/math/BigInteger;->ZERO:Ljava/math/BigInteger;

    mul-int/lit8 v1, p4, 0x8

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/math/BigInteger;->setBit(I)Ljava/math/BigInteger;

    move-result-object v0

    const-wide/16 v1, 0x0

    cmpl-double v3, p0, v1

    if-lez v3, :cond_0

    .line 69
    sget-object v3, Ljava/math/BigInteger;->ONE:Ljava/math/BigInteger;

    invoke-virtual {v0, v3}, Ljava/math/BigInteger;->subtract(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v0

    .line 72
    :cond_0
    invoke-static {p0, p1}, Ljava/math/BigDecimal;->valueOf(D)Ljava/math/BigDecimal;

    move-result-object v3

    new-instance v4, Ljava/math/BigDecimal;

    invoke-direct {v4, v0}, Ljava/math/BigDecimal;-><init>(Ljava/math/BigInteger;)V

    .line 73
    invoke-virtual {v3, v4}, Ljava/math/BigDecimal;->multiply(Ljava/math/BigDecimal;)Ljava/math/BigDecimal;

    move-result-object v0

    invoke-virtual {v0}, Ljava/math/BigDecimal;->toBigInteger()Ljava/math/BigInteger;

    move-result-object v0

    .line 74
    invoke-virtual {v0}, Ljava/math/BigInteger;->toByteArray()[B

    move-result-object v0

    .line 75
    array-length v3, v0

    add-int/2addr v3, p3

    add-int/2addr p3, p4

    const/4 p4, 0x0

    move v4, p4

    :goto_0
    if-ge v4, p3, :cond_3

    if-ge v4, v3, :cond_1

    sub-int v5, v3, v4

    add-int/lit8 v5, v5, -0x1

    .line 79
    aget-byte v5, v0, v5

    aput-byte v5, p2, v4

    goto :goto_2

    :cond_1
    cmpg-double v5, p0, v1

    if-gez v5, :cond_2

    const/4 v5, -0x1

    goto :goto_1

    :cond_2
    move v5, p4

    .line 81
    :goto_1
    aput-byte v5, p2, v4

    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method public static mapDoubleToInteger(DI)[B
    .locals 2

    .line 56
    new-array v0, p2, [B

    const/4 v1, 0x0

    .line 57
    invoke-static {p0, p1, v0, v1, p2}, Lat/stefl/commons/util/NumberUtil;->mapDoubleToInteger(D[BII)V

    return-object v0
.end method

.method public static mapIntToDouble(I)D
    .locals 4

    if-lez p0, :cond_0

    const-wide v0, 0x41dfffffffc00000L    # 2.147483647E9

    goto :goto_0

    :cond_0
    const-wide/high16 v0, -0x3e20000000000000L    # -2.147483648E9

    :goto_0
    int-to-double v2, p0

    div-double/2addr v2, v0

    return-wide v2
.end method

.method public static mapIntegerToDouble([B)D
    .locals 4

    .line 87
    array-length v0, p0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_4

    const/4 v2, 0x2

    if-eq v0, v2, :cond_3

    const/4 v2, 0x4

    if-eq v0, v2, :cond_2

    const/16 v2, 0x8

    if-eq v0, v2, :cond_1

    .line 97
    sget-object v0, Ljava/math/BigInteger;->ZERO:Ljava/math/BigInteger;

    array-length v3, p0

    mul-int/2addr v3, v2

    sub-int/2addr v3, v1

    invoke-virtual {v0, v3}, Ljava/math/BigInteger;->setBit(I)Ljava/math/BigInteger;

    move-result-object v0

    .line 98
    new-instance v2, Ljava/math/BigInteger;

    invoke-direct {v2, p0}, Ljava/math/BigInteger;-><init>([B)V

    .line 100
    invoke-virtual {v2}, Ljava/math/BigInteger;->signum()I

    move-result p0

    if-ne p0, v1, :cond_0

    .line 101
    sget-object p0, Ljava/math/BigInteger;->ONE:Ljava/math/BigInteger;

    invoke-virtual {v0, p0}, Ljava/math/BigInteger;->subtract(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v0

    .line 104
    :cond_0
    new-instance p0, Ljava/math/BigDecimal;

    invoke-direct {p0, v2}, Ljava/math/BigDecimal;-><init>(Ljava/math/BigInteger;)V

    new-instance v1, Ljava/math/BigDecimal;

    invoke-direct {v1, v0}, Ljava/math/BigDecimal;-><init>(Ljava/math/BigInteger;)V

    sget-object v0, Ljava/math/MathContext;->DECIMAL64:Ljava/math/MathContext;

    invoke-virtual {p0, v1, v0}, Ljava/math/BigDecimal;->divide(Ljava/math/BigDecimal;Ljava/math/MathContext;)Ljava/math/BigDecimal;

    move-result-object p0

    .line 105
    invoke-virtual {p0}, Ljava/math/BigDecimal;->doubleValue()D

    move-result-wide v0

    return-wide v0

    .line 95
    :cond_1
    sget-object v0, Lat/stefl/commons/io/Endianness;->BIG:Lat/stefl/commons/io/Endianness;

    invoke-virtual {v0, p0}, Lat/stefl/commons/io/Endianness;->getAsLong([B)J

    move-result-wide v0

    invoke-static {v0, v1}, Lat/stefl/commons/util/NumberUtil;->mapLongToDouble(J)D

    move-result-wide v0

    return-wide v0

    .line 93
    :cond_2
    sget-object v0, Lat/stefl/commons/io/Endianness;->BIG:Lat/stefl/commons/io/Endianness;

    invoke-virtual {v0, p0}, Lat/stefl/commons/io/Endianness;->getAsInt([B)I

    move-result p0

    invoke-static {p0}, Lat/stefl/commons/util/NumberUtil;->mapIntToDouble(I)D

    move-result-wide v0

    return-wide v0

    .line 91
    :cond_3
    sget-object v0, Lat/stefl/commons/io/Endianness;->BIG:Lat/stefl/commons/io/Endianness;

    invoke-virtual {v0, p0}, Lat/stefl/commons/io/Endianness;->getAsShort([B)S

    move-result p0

    invoke-static {p0}, Lat/stefl/commons/util/NumberUtil;->mapShortToDouble(S)D

    move-result-wide v0

    return-wide v0

    :cond_4
    const/4 v0, 0x0

    .line 89
    aget-byte p0, p0, v0

    invoke-static {p0}, Lat/stefl/commons/util/NumberUtil;->mapByteToDouble(B)D

    move-result-wide v0

    return-wide v0
.end method

.method public static mapLongToDouble(J)D
    .locals 2

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-lez v0, :cond_0

    const-wide/high16 v0, 0x43e0000000000000L    # 9.223372036854776E18

    goto :goto_0

    :cond_0
    const-wide/high16 v0, -0x3c20000000000000L    # -9.223372036854776E18

    :goto_0
    long-to-double p0, p0

    div-double/2addr p0, v0

    return-wide p0
.end method

.method public static mapShortToDouble(S)D
    .locals 4

    if-lez p0, :cond_0

    const-wide v0, 0x40dfffc000000000L    # 32767.0

    goto :goto_0

    :cond_0
    const-wide/high16 v0, 0x40e0000000000000L    # 32768.0

    :goto_0
    int-to-double v2, p0

    div-double/2addr v2, v0

    return-wide v2
.end method

.method public static parseByte(Ljava/lang/String;B)B
    .locals 0

    if-nez p0, :cond_0

    return p1

    .line 12
    :cond_0
    invoke-static {p0}, Ljava/lang/Byte;->parseByte(Ljava/lang/String;)B

    move-result p0

    return p0
.end method

.method public static parseDouble(Ljava/lang/String;D)D
    .locals 0

    if-nez p0, :cond_0

    return-wide p1

    .line 32
    :cond_0
    invoke-static {p0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide p0

    return-wide p0
.end method

.method public static parseFloat(Ljava/lang/String;F)F
    .locals 0

    if-nez p0, :cond_0

    return p1

    .line 28
    :cond_0
    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0

    return p0
.end method

.method public static parseInt(Ljava/lang/String;I)I
    .locals 0

    if-nez p0, :cond_0

    return p1

    .line 20
    :cond_0
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static parseLong(Ljava/lang/String;J)J
    .locals 0

    if-nez p0, :cond_0

    return-wide p1

    .line 24
    :cond_0
    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide p0

    return-wide p0
.end method

.method public static parseShort(Ljava/lang/String;S)S
    .locals 0

    if-nez p0, :cond_0

    return p1

    .line 16
    :cond_0
    invoke-static {p0}, Ljava/lang/Short;->parseShort(Ljava/lang/String;)S

    move-result p0

    return p0
.end method
