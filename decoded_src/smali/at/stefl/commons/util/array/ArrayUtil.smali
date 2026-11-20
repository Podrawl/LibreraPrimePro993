.class public Lat/stefl/commons/util/array/ArrayUtil;
.super Ljava/lang/Object;
.source "ArrayUtil.java"


# static fields
.field private static final EMPTY_ARRAY_MAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "*>;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public static final EMPTY_BOOLEAN_ARRAY:[Z

.field public static final EMPTY_BYTE_ARRAY:[B

.field public static final EMPTY_CHAR_ARRAY:[C

.field public static final EMPTY_DOUBLE_ARRAY:[D

.field public static final EMPTY_FLOAT_ARRAY:[F

.field public static final EMPTY_INT_ARRAY:[I

.field public static final EMPTY_LONG_ARRAY:[J

.field public static final EMPTY_OBJECT_ARRAY:[Ljava/lang/Object;

.field public static final EMPTY_SHORT_ARRAY:[S

.field private static final HEX_ARRAY:[C


# direct methods
.method static constructor <clinit>()V
    .locals 11

    const/4 v0, 0x0

    .line 20
    new-array v1, v0, [Z

    sput-object v1, Lat/stefl/commons/util/array/ArrayUtil;->EMPTY_BOOLEAN_ARRAY:[Z

    .line 21
    new-array v2, v0, [B

    sput-object v2, Lat/stefl/commons/util/array/ArrayUtil;->EMPTY_BYTE_ARRAY:[B

    .line 22
    new-array v3, v0, [C

    sput-object v3, Lat/stefl/commons/util/array/ArrayUtil;->EMPTY_CHAR_ARRAY:[C

    .line 23
    new-array v4, v0, [S

    sput-object v4, Lat/stefl/commons/util/array/ArrayUtil;->EMPTY_SHORT_ARRAY:[S

    .line 24
    new-array v5, v0, [I

    sput-object v5, Lat/stefl/commons/util/array/ArrayUtil;->EMPTY_INT_ARRAY:[I

    .line 25
    new-array v6, v0, [J

    sput-object v6, Lat/stefl/commons/util/array/ArrayUtil;->EMPTY_LONG_ARRAY:[J

    .line 26
    new-array v7, v0, [F

    sput-object v7, Lat/stefl/commons/util/array/ArrayUtil;->EMPTY_FLOAT_ARRAY:[F

    .line 27
    new-array v8, v0, [D

    sput-object v8, Lat/stefl/commons/util/array/ArrayUtil;->EMPTY_DOUBLE_ARRAY:[D

    .line 28
    new-array v0, v0, [Ljava/lang/Object;

    sput-object v0, Lat/stefl/commons/util/array/ArrayUtil;->EMPTY_OBJECT_ARRAY:[Ljava/lang/Object;

    .line 30
    new-instance v9, Ljava/util/HashMap;

    invoke-direct {v9}, Ljava/util/HashMap;-><init>()V

    sput-object v9, Lat/stefl/commons/util/array/ArrayUtil;->EMPTY_ARRAY_MAP:Ljava/util/Map;

    const/16 v10, 0x10

    .line 32
    new-array v10, v10, [C

    fill-array-data v10, :array_0

    sput-object v10, Lat/stefl/commons/util/array/ArrayUtil;->HEX_ARRAY:[C

    .line 36
    sget-object v10, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    invoke-interface {v9, v10, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 37
    sget-object v1, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    invoke-interface {v9, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 38
    sget-object v1, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    invoke-interface {v9, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    sget-object v1, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    invoke-interface {v9, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 40
    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-interface {v9, v1, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 41
    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    invoke-interface {v9, v1, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-interface {v9, v1, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 43
    sget-object v1, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    invoke-interface {v9, v1, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    const-class v1, Ljava/lang/Object;

    invoke-interface {v9, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    nop

    :array_0
    .array-data 2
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
        0x61s
        0x62s
        0x63s
        0x64s
        0x65s
        0x66s
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 2307
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static checkArguments(III)V
    .locals 1

    if-ltz p1, :cond_3

    if-ltz p2, :cond_2

    if-ge p1, p0, :cond_1

    add-int/2addr p1, p2

    if-gt p1, p0, :cond_0

    return-void

    .line 58
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "off+len out of bounds: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 57
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "off out of bounds: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 56
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "len < 0"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 55
    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "off < 0"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static copyOf(Ljava/lang/Object;I)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;I)TT;"
        }
    .end annotation

    if-ltz p1, :cond_0

    .line 1441
    invoke-static {p0}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v0

    .line 1442
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-static {v1, p1}, Lat/stefl/commons/util/array/ArrayUtil;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object v1

    .line 1443
    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {p0, v0, v1, v0, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v1

    .line 1439
    :cond_0
    new-instance p0, Ljava/lang/NegativeArraySizeException;

    invoke-direct {p0}, Ljava/lang/NegativeArraySizeException;-><init>()V

    throw p0
.end method

.method public static copyOfRange(Ljava/lang/Object;II)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;II)TT;"
        }
    .end annotation

    if-ltz p1, :cond_2

    .line 1452
    invoke-static {p0}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v0

    if-gt p1, v0, :cond_1

    sub-int/2addr p2, p1

    if-ltz p2, :cond_0

    .line 1458
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-static {v1, p2}, Lat/stefl/commons/util/array/ArrayUtil;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x0

    .line 1459
    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-static {p0, p1, v1, v2, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v1

    .line 1456
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0

    .line 1453
    :cond_1
    new-instance p0, Ljava/lang/ArrayIndexOutOfBoundsException;

    invoke-direct {p0, p1}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(I)V

    throw p0

    .line 1450
    :cond_2
    new-instance p0, Ljava/lang/ArrayIndexOutOfBoundsException;

    invoke-direct {p0, p1}, Ljava/lang/ArrayIndexOutOfBoundsException;-><init>(I)V

    throw p0
.end method

.method public static equals([BI[BII)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p2, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p0, :cond_4

    if-nez p2, :cond_1

    goto :goto_1

    :cond_1
    add-int/2addr p4, p1

    :goto_0
    if-ge p3, p4, :cond_3

    .line 859
    aget-byte v2, p0, p1

    aget-byte v3, p2, p3

    if-eq v2, v3, :cond_2

    return v1

    :cond_2
    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_3
    return v0

    :cond_4
    :goto_1
    return v1
.end method

.method public static equals([CI[CII)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p2, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p0, :cond_4

    if-nez p2, :cond_1

    goto :goto_1

    :cond_1
    add-int/2addr p4, p1

    :goto_0
    if-ge p3, p4, :cond_3

    .line 873
    aget-char v2, p0, p1

    aget-char v3, p2, p3

    if-eq v2, v3, :cond_2

    return v1

    :cond_2
    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_3
    return v0

    :cond_4
    :goto_1
    return v1
.end method

.method public static equals([DI[DII)Z
    .locals 6

    const/4 v0, 0x1

    if-ne p0, p2, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p0, :cond_4

    if-nez p2, :cond_1

    goto :goto_1

    :cond_1
    add-int/2addr p4, p1

    :goto_0
    if-ge p3, p4, :cond_3

    .line 943
    aget-wide v2, p0, p1

    aget-wide v4, p2, p3

    cmpl-double v2, v2, v4

    if-eqz v2, :cond_2

    return v1

    :cond_2
    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_3
    return v0

    :cond_4
    :goto_1
    return v1
.end method

.method public static equals([FI[FII)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p2, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p0, :cond_4

    if-nez p2, :cond_1

    goto :goto_1

    :cond_1
    add-int/2addr p4, p1

    :goto_0
    if-ge p3, p4, :cond_3

    .line 929
    aget v2, p0, p1

    aget v3, p2, p3

    cmpl-float v2, v2, v3

    if-eqz v2, :cond_2

    return v1

    :cond_2
    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_3
    return v0

    :cond_4
    :goto_1
    return v1
.end method

.method public static equals([II[III)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p2, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p0, :cond_4

    if-nez p2, :cond_1

    goto :goto_1

    :cond_1
    add-int/2addr p4, p1

    :goto_0
    if-ge p3, p4, :cond_3

    .line 901
    aget v2, p0, p1

    aget v3, p2, p3

    if-eq v2, v3, :cond_2

    return v1

    :cond_2
    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_3
    return v0

    :cond_4
    :goto_1
    return v1
.end method

.method public static equals([JI[JII)Z
    .locals 6

    const/4 v0, 0x1

    if-ne p0, p2, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p0, :cond_4

    if-nez p2, :cond_1

    goto :goto_1

    :cond_1
    add-int/2addr p4, p1

    :goto_0
    if-ge p3, p4, :cond_3

    .line 915
    aget-wide v2, p0, p1

    aget-wide v4, p2, p3

    cmp-long v2, v2, v4

    if-eqz v2, :cond_2

    return v1

    :cond_2
    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_3
    return v0

    :cond_4
    :goto_1
    return v1
.end method

.method public static equals([Ljava/lang/Object;I[Ljava/lang/Object;II)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p2, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p0, :cond_6

    if-nez p2, :cond_1

    goto :goto_2

    :cond_1
    add-int/2addr p4, p1

    :goto_0
    if-ge p3, p4, :cond_5

    .line 828
    aget-object v2, p0, p1

    .line 829
    aget-object v3, p2, p3

    if-nez v2, :cond_2

    if-nez v3, :cond_3

    goto :goto_1

    .line 831
    :cond_2
    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    :cond_3
    return v1

    :cond_4
    :goto_1
    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_5
    return v0

    :cond_6
    :goto_2
    return v1
.end method

.method public static equals([SI[SII)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p2, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p0, :cond_4

    if-nez p2, :cond_1

    goto :goto_1

    :cond_1
    add-int/2addr p4, p1

    :goto_0
    if-ge p3, p4, :cond_3

    .line 887
    aget-short v2, p0, p1

    aget-short v3, p2, p3

    if-eq v2, v3, :cond_2

    return v1

    :cond_2
    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_3
    return v0

    :cond_4
    :goto_1
    return v1
.end method

.method public static equals([ZI[ZII)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p2, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p0, :cond_4

    if-nez p2, :cond_1

    goto :goto_1

    :cond_1
    add-int/2addr p4, p1

    :goto_0
    if-ge p3, p4, :cond_3

    .line 845
    aget-boolean v2, p0, p1

    aget-boolean v3, p2, p3

    if-eq v2, v3, :cond_2

    return v1

    :cond_2
    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_3
    return v0

    :cond_4
    :goto_1
    return v1
.end method

.method public static getEmptyArray(Ljava/lang/Class;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "E:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TE;>;)TT;"
        }
    .end annotation

    .line 63
    sget-object v0, Lat/stefl/commons/util/array/ArrayUtil;->EMPTY_ARRAY_MAP:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_0

    const/4 v1, 0x0

    .line 66
    invoke-static {p0, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object v1

    .line 67
    invoke-interface {v0, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-object v1
.end method

.method public static varargs getEqualCount(Ljava/lang/Object;[Ljava/lang/Object;)I
    .locals 3

    const/4 v0, 0x0

    move v1, v0

    .line 100
    :goto_0
    array-length v2, p1

    if-ge v0, v2, :cond_1

    .line 101
    aget-object v2, p1, v0

    invoke-virtual {p0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    add-int/lit8 v1, v1, 0x1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public static getEqualCount(Ljava/lang/Object;[Ljava/lang/Object;II)I
    .locals 2

    add-int/2addr p3, p2

    const/4 v0, 0x0

    :goto_0
    if-ge p2, p3, :cond_1

    .line 113
    aget-object v1, p1, p2

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    :cond_0
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public static varargs getFirstNotNull([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">([TE;)TE;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 76
    :goto_0
    array-length v1, p0

    if-ge v0, v1, :cond_1

    .line 77
    aget-object v1, p0, v0

    if-eqz v1, :cond_0

    return-object v1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getFirstNotNull([Ljava/lang/Object;II)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">([TE;II)TE;"
        }
    .end annotation

    add-int/2addr p2, p1

    :goto_0
    if-ge p1, p2, :cond_1

    .line 89
    aget-object v0, p0, p1

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static varargs getGreatest([B)B
    .locals 3

    .line 544
    array-length v0, p0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    .line 546
    aget-byte v0, p0, v0

    const/4 v1, 0x1

    .line 549
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    .line 550
    aget-byte v2, p0, v1

    if-le v2, v0, :cond_0

    move v0, v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0

    .line 544
    :cond_2
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public static varargs getGreatest([C)C
    .locals 3

    .line 558
    array-length v0, p0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    .line 560
    aget-char v0, p0, v0

    const/4 v1, 0x1

    .line 563
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    .line 564
    aget-char v2, p0, v1

    if-le v2, v0, :cond_0

    move v0, v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0

    .line 558
    :cond_2
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public static varargs getGreatest([D)D
    .locals 6

    .line 628
    array-length v0, p0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    .line 630
    aget-wide v0, p0, v0

    const/4 v2, 0x1

    .line 633
    :goto_0
    array-length v3, p0

    if-ge v2, v3, :cond_1

    .line 634
    aget-wide v3, p0, v2

    cmpl-double v5, v3, v0

    if-lez v5, :cond_0

    move-wide v0, v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-wide v0

    .line 628
    :cond_2
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public static varargs getGreatest([F)F
    .locals 4

    .line 614
    array-length v0, p0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    .line 616
    aget v0, p0, v0

    const/4 v1, 0x1

    .line 619
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    .line 620
    aget v2, p0, v1

    cmpl-float v3, v2, v0

    if-lez v3, :cond_0

    move v0, v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0

    .line 614
    :cond_2
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public static varargs getGreatest([I)I
    .locals 3

    .line 586
    array-length v0, p0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    .line 588
    aget v0, p0, v0

    const/4 v1, 0x1

    .line 591
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    .line 592
    aget v2, p0, v1

    if-le v2, v0, :cond_0

    move v0, v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0

    .line 586
    :cond_2
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public static varargs getGreatest([J)J
    .locals 6

    .line 600
    array-length v0, p0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    .line 602
    aget-wide v0, p0, v0

    const/4 v2, 0x1

    .line 605
    :goto_0
    array-length v3, p0

    if-ge v2, v3, :cond_1

    .line 606
    aget-wide v3, p0, v2

    cmp-long v5, v3, v0

    if-lez v5, :cond_0

    move-wide v0, v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-wide v0

    .line 600
    :cond_2
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public static varargs getGreatest([Ljava/lang/Comparable;)Ljava/lang/Comparable;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E::",
            "Ljava/lang/Comparable<",
            "TE;>;>([TE;)TE;"
        }
    .end annotation

    .line 474
    array-length v0, p0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    .line 476
    aget-object v0, p0, v0

    const/4 v1, 0x1

    .line 479
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    .line 480
    aget-object v2, p0, v1

    .line 481
    invoke-interface {v2, v0}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result v3

    if-lez v3, :cond_0

    move-object v0, v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0

    .line 474
    :cond_2
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public static varargs getGreatest(Ljava/util/Comparator;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Comparator<",
            "-TE;>;[TE;)TE;"
        }
    .end annotation

    .line 489
    array-length v0, p1

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    .line 491
    aget-object v0, p1, v0

    const/4 v1, 0x1

    .line 494
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_1

    .line 495
    aget-object v2, p1, v1

    .line 496
    invoke-interface {p0, v2, v0}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v3

    if-lez v3, :cond_0

    move-object v0, v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0

    .line 489
    :cond_2
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public static varargs getGreatest([S)S
    .locals 3

    .line 572
    array-length v0, p0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    .line 574
    aget-short v0, p0, v0

    const/4 v1, 0x1

    .line 577
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    .line 578
    aget-short v2, p0, v1

    if-le v2, v0, :cond_0

    move v0, v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0

    .line 572
    :cond_2
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public static varargs getGreatest([Z)Z
    .locals 3

    .line 534
    array-length v0, p0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    move v1, v0

    .line 536
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    .line 537
    aget-boolean v2, p0, v1

    if-eqz v2, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0

    .line 534
    :cond_2
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public static varargs getGreatestNotNull([Ljava/lang/Comparable;)Ljava/lang/Comparable;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E::",
            "Ljava/lang/Comparable<",
            "TE;>;>([TE;)TE;"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 506
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_3

    .line 507
    aget-object v2, p0, v1

    if-nez v2, :cond_0

    goto :goto_1

    :cond_0
    if-eqz v0, :cond_1

    .line 509
    invoke-interface {v2, v0}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result v3

    if-lez v3, :cond_2

    :cond_1
    move-object v0, v2

    :cond_2
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    if-eqz v0, :cond_4

    return-object v0

    .line 512
    :cond_4
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public static varargs getGreatestNotNull(Ljava/util/Comparator;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Comparator<",
            "-TE;>;[TE;)TE;"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 522
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_3

    .line 523
    aget-object v2, p1, v1

    if-nez v2, :cond_0

    goto :goto_1

    :cond_0
    if-eqz v0, :cond_1

    .line 525
    invoke-interface {p0, v2, v0}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v3

    if-lez v3, :cond_2

    :cond_1
    move-object v0, v2

    :cond_2
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    if-eqz v0, :cond_4

    return-object v0

    .line 528
    :cond_4
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public static varargs getNotNullArray([Ljava/lang/Object;)[Ljava/lang/Object;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">([TE;)[TE;"
        }
    .end annotation

    .line 185
    invoke-static {p0}, Lat/stefl/commons/util/array/ArrayUtil;->getNotNullCount([Ljava/lang/Object;)I

    move-result v0

    .line 186
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    .line 187
    invoke-virtual {v1}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    move-result-object v1

    .line 186
    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    move v2, v1

    .line 190
    :goto_0
    array-length v3, p0

    if-ge v1, v3, :cond_1

    .line 191
    aget-object v3, p0, v1

    if-eqz v3, :cond_0

    add-int/lit8 v4, v2, 0x1

    .line 192
    aput-object v3, v0, v2

    move v2, v4

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public static getNotNullArray([Ljava/lang/Object;II)[Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">([TE;II)[TE;"
        }
    .end annotation

    add-int v0, p1, p2

    .line 201
    invoke-static {p0, p1, p2}, Lat/stefl/commons/util/array/ArrayUtil;->getNotNullCount([Ljava/lang/Object;II)I

    move-result p2

    .line 202
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    .line 203
    invoke-virtual {v1}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    move-result-object v1

    .line 202
    invoke-static {v1, p2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Ljava/lang/Object;

    const/4 v1, 0x0

    :goto_0
    if-ge p1, v0, :cond_1

    .line 207
    aget-object v2, p0, p1

    if-eqz v2, :cond_0

    add-int/lit8 v3, v1, 0x1

    .line 208
    aput-object v2, p2, v1

    move v1, v3

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    return-object p2
.end method

.method public static varargs getNotNullCount([Ljava/lang/Object;)I
    .locals 3

    const/4 v0, 0x0

    move v1, v0

    .line 165
    :goto_0
    array-length v2, p0

    if-ge v0, v2, :cond_1

    .line 166
    aget-object v2, p0, v0

    if-eqz v2, :cond_0

    add-int/lit8 v1, v1, 0x1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public static getNotNullCount([Ljava/lang/Object;II)I
    .locals 2

    add-int/2addr p2, p1

    const/4 v0, 0x0

    :goto_0
    if-ge p1, p2, :cond_1

    .line 177
    aget-object v1, p0, p1

    if-eqz v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public static varargs getNullCount([Ljava/lang/Object;)I
    .locals 3

    const/4 v0, 0x0

    move v1, v0

    .line 144
    :goto_0
    array-length v2, p0

    if-ge v0, v2, :cond_1

    .line 145
    aget-object v2, p0, v0

    if-nez v2, :cond_0

    add-int/lit8 v1, v1, 0x1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public static getNullCount([Ljava/lang/Object;II)I
    .locals 2

    add-int/2addr p2, p1

    const/4 v0, 0x0

    :goto_0
    if-ge p1, p2, :cond_1

    .line 156
    aget-object v1, p0, p1

    if-nez v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public static varargs getReferenceCount(Ljava/lang/Object;[Ljava/lang/Object;)I
    .locals 3

    const/4 v0, 0x0

    move v1, v0

    .line 122
    :goto_0
    array-length v2, p1

    if-ge v0, v2, :cond_1

    .line 123
    aget-object v2, p1, v0

    if-ne p0, v2, :cond_0

    add-int/lit8 v1, v1, 0x1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public static getReferenceCount(Ljava/lang/Object;[Ljava/lang/Object;II)I
    .locals 2

    add-int/2addr p3, p2

    const/4 v0, 0x0

    :goto_0
    if-ge p2, p3, :cond_1

    .line 135
    aget-object v1, p1, p2

    if-ne p0, v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    :cond_0
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public static varargs getSmallest([B)B
    .locals 4

    .line 713
    array-length v0, p0

    if-eqz v0, :cond_3

    const/4 v0, 0x0

    .line 715
    aget-byte v0, p0, v0

    const/4 v1, 0x1

    .line 718
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_2

    .line 719
    aget-byte v2, p0, v1

    const/16 v3, -0x80

    if-ne v2, v3, :cond_0

    return v3

    :cond_0
    if-ge v2, v0, :cond_1

    move v0, v2

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return v0

    .line 713
    :cond_3
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public static varargs getSmallest([C)C
    .locals 4

    .line 728
    array-length v0, p0

    if-eqz v0, :cond_3

    const/4 v0, 0x0

    .line 730
    aget-char v1, p0, v0

    const/4 v2, 0x1

    .line 733
    :goto_0
    array-length v3, p0

    if-ge v2, v3, :cond_2

    .line 734
    aget-char v3, p0, v2

    if-nez v3, :cond_0

    return v0

    :cond_0
    if-ge v3, v1, :cond_1

    move v1, v3

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return v1

    .line 728
    :cond_3
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public static varargs getSmallest([D)D
    .locals 8

    .line 803
    array-length v0, p0

    if-eqz v0, :cond_3

    const/4 v0, 0x0

    .line 805
    aget-wide v0, p0, v0

    const/4 v2, 0x1

    .line 808
    :goto_0
    array-length v3, p0

    if-ge v2, v3, :cond_2

    .line 809
    aget-wide v3, p0, v2

    const-wide/16 v5, 0x1

    cmpl-double v7, v3, v5

    if-nez v7, :cond_0

    return-wide v5

    :cond_0
    cmpg-double v5, v3, v0

    if-gez v5, :cond_1

    move-wide v0, v3

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-wide v0

    .line 803
    :cond_3
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public static varargs getSmallest([F)F
    .locals 5

    .line 788
    array-length v0, p0

    if-eqz v0, :cond_3

    const/4 v0, 0x0

    .line 790
    aget v0, p0, v0

    const/4 v1, 0x1

    .line 793
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_2

    .line 794
    aget v2, p0, v1

    const/4 v3, 0x1

    cmpl-float v4, v2, v3

    if-nez v4, :cond_0

    return v3

    :cond_0
    cmpg-float v3, v2, v0

    if-gez v3, :cond_1

    move v0, v2

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return v0

    .line 788
    :cond_3
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public static varargs getSmallest([I)I
    .locals 4

    .line 758
    array-length v0, p0

    if-eqz v0, :cond_3

    const/4 v0, 0x0

    .line 760
    aget v0, p0, v0

    const/4 v1, 0x1

    .line 763
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_2

    .line 764
    aget v2, p0, v1

    const/high16 v3, -0x80000000

    if-ne v2, v3, :cond_0

    return v3

    :cond_0
    if-ge v2, v0, :cond_1

    move v0, v2

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return v0

    .line 758
    :cond_3
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public static varargs getSmallest([J)J
    .locals 8

    .line 773
    array-length v0, p0

    if-eqz v0, :cond_3

    const/4 v0, 0x0

    .line 775
    aget-wide v0, p0, v0

    const/4 v2, 0x1

    .line 778
    :goto_0
    array-length v3, p0

    if-ge v2, v3, :cond_2

    .line 779
    aget-wide v3, p0, v2

    const-wide/high16 v5, -0x8000000000000000L

    cmp-long v7, v3, v5

    if-nez v7, :cond_0

    return-wide v5

    :cond_0
    cmp-long v5, v3, v0

    if-gez v5, :cond_1

    move-wide v0, v3

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-wide v0

    .line 773
    :cond_3
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public static varargs getSmallest([Ljava/lang/Comparable;)Ljava/lang/Comparable;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E::",
            "Ljava/lang/Comparable<",
            "-TE;>;>([TE;)TE;"
        }
    .end annotation

    .line 642
    array-length v0, p0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    .line 644
    aget-object v0, p0, v0

    const/4 v1, 0x1

    .line 647
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    .line 648
    aget-object v2, p0, v1

    .line 649
    invoke-interface {v2, v0}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result v3

    if-gez v3, :cond_0

    move-object v0, v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0

    .line 642
    :cond_2
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public static varargs getSmallest(Ljava/util/Comparator;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Comparator<",
            "-TE;>;[TE;)TE;"
        }
    .end annotation

    .line 657
    array-length v0, p1

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    .line 659
    aget-object v0, p1, v0

    const/4 v1, 0x1

    .line 662
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_1

    .line 663
    aget-object v2, p1, v1

    .line 664
    invoke-interface {p0, v2, v0}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v3

    if-gez v3, :cond_0

    move-object v0, v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0

    .line 657
    :cond_2
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public static varargs getSmallest([S)S
    .locals 4

    .line 743
    array-length v0, p0

    if-eqz v0, :cond_3

    const/4 v0, 0x0

    .line 745
    aget-short v0, p0, v0

    const/4 v1, 0x1

    .line 748
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_2

    .line 749
    aget-short v2, p0, v1

    const/16 v3, -0x8000

    if-ne v2, v3, :cond_0

    return v3

    :cond_0
    if-ge v2, v0, :cond_1

    move v0, v2

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return v0

    .line 743
    :cond_3
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public static varargs getSmallest([Z)Z
    .locals 3

    .line 703
    array-length v0, p0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    move v1, v0

    .line 705
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    .line 706
    aget-boolean v2, p0, v1

    if-nez v2, :cond_0

    return v0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x1

    return p0

    .line 703
    :cond_2
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public static varargs getSmallestNotNull([Ljava/lang/Comparable;)Ljava/lang/Comparable;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E::",
            "Ljava/lang/Comparable<",
            "-TE;>;>([TE;)TE;"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 675
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_3

    .line 676
    aget-object v2, p0, v1

    if-nez v2, :cond_0

    goto :goto_1

    :cond_0
    if-eqz v0, :cond_1

    .line 678
    invoke-interface {v2, v0}, Ljava/lang/Comparable;->compareTo(Ljava/lang/Object;)I

    move-result v3

    if-gez v3, :cond_2

    :cond_1
    move-object v0, v2

    :cond_2
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    if-eqz v0, :cond_4

    return-object v0

    .line 681
    :cond_4
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public static varargs getSmallestNotNull(Ljava/util/Comparator;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Comparator<",
            "-TE;>;[TE;)TE;"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 691
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_3

    .line 692
    aget-object v2, p1, v1

    if-nez v2, :cond_0

    goto :goto_1

    :cond_0
    if-eqz v0, :cond_1

    .line 694
    invoke-interface {p0, v2, v0}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v3

    if-gez v3, :cond_2

    :cond_1
    move-object v0, v2

    :cond_2
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    if-eqz v0, :cond_4

    return-object v0

    .line 697
    :cond_4
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method

.method public static growArithmetic(Ljava/lang/Object;II)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;II)TT;"
        }
    .end annotation

    .line 1472
    invoke-static {p0}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v0

    if-lt v0, p1, :cond_0

    return-object p0

    :cond_0
    add-int v1, v0, p2

    sub-int/2addr p1, v0

    .line 1476
    invoke-static {p1, p2}, Lat/stefl/commons/math/MathUtil;->floor(II)I

    move-result p1

    add-int/2addr v1, p1

    .line 1477
    invoke-static {p0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->copyOf(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static growDirect(Ljava/lang/Object;I)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;I)TT;"
        }
    .end annotation

    .line 1465
    invoke-static {p0}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v0

    if-lt v0, p1, :cond_0

    return-object p0

    .line 1468
    :cond_0
    invoke-static {p0, p1}, Lat/stefl/commons/util/array/ArrayUtil;->copyOf(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static growGeometric(Ljava/lang/Object;II)Ljava/lang/Object;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;II)TT;"
        }
    .end annotation

    .line 1481
    invoke-static {p0}, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I

    move-result v0

    if-lt v0, p1, :cond_0

    return-object p0

    :cond_0
    int-to-double v1, p1

    int-to-double v3, v0

    div-double/2addr v1, v3

    int-to-double p1, p2

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    div-double/2addr v5, p1

    mul-double/2addr v1, v5

    .line 1484
    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    int-to-double v0, v0

    .line 1486
    invoke-static {p1, p2, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide p1

    mul-double/2addr v3, p1

    double-to-int p1, v3

    .line 1487
    invoke-static {p0, p1}, Lat/stefl/commons/util/array/ArrayUtil;->copyOf(Ljava/lang/Object;I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static varargs hashCode([B)I
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    .line 980
    :goto_0
    array-length v2, p0

    if-ge v0, v2, :cond_1

    mul-int/lit8 v1, v1, 0x1f

    .line 981
    aget-byte v2, p0, v0

    add-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public static hashCode([BII)I
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    add-int/2addr p2, p1

    const/4 v0, 0x1

    :goto_0
    if-ge p1, p2, :cond_1

    mul-int/lit8 v0, v0, 0x1f

    .line 1099
    aget-byte v1, p0, p1

    add-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public static varargs hashCode([C)I
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    .line 992
    :goto_0
    array-length v2, p0

    if-ge v0, v2, :cond_1

    mul-int/lit8 v1, v1, 0x1f

    .line 993
    aget-char v2, p0, v0

    add-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public static hashCode([CII)I
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    add-int/2addr p2, p1

    const/4 v0, 0x1

    :goto_0
    if-ge p1, p2, :cond_1

    mul-int/lit8 v0, v0, 0x1f

    .line 1112
    aget-char v1, p0, p1

    add-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public static varargs hashCode([D)I
    .locals 6

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    .line 1055
    :goto_0
    array-length v2, p0

    if-ge v0, v2, :cond_1

    .line 1056
    aget-wide v2, p0, v0

    invoke-static {v2, v3}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v2

    mul-int/lit8 v1, v1, 0x1f

    const/16 v4, 0x20

    ushr-long v4, v2, v4

    xor-long/2addr v2, v4

    long-to-int v2, v2

    add-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public static hashCode([DII)I
    .locals 5

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    add-int/2addr p2, p1

    const/4 v0, 0x1

    :goto_0
    if-ge p1, p2, :cond_1

    .line 1180
    aget-wide v1, p0, p1

    invoke-static {v1, v2}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v1

    mul-int/lit8 v0, v0, 0x1f

    const/16 v3, 0x20

    ushr-long v3, v1, v3

    xor-long/2addr v1, v3

    long-to-int v1, v1

    add-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public static varargs hashCode([F)I
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    .line 1042
    :goto_0
    array-length v2, p0

    if-ge v0, v2, :cond_1

    mul-int/lit8 v1, v1, 0x1f

    .line 1043
    aget v2, p0, v0

    invoke-static {v2}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v2

    add-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public static hashCode([FII)I
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    add-int/2addr p2, p1

    const/4 v0, 0x1

    :goto_0
    if-ge p1, p2, :cond_1

    mul-int/lit8 v0, v0, 0x1f

    .line 1166
    aget v1, p0, p1

    invoke-static {v1}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result v1

    add-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public static varargs hashCode([I)I
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    .line 1016
    :goto_0
    array-length v2, p0

    if-ge v0, v2, :cond_1

    mul-int/lit8 v1, v1, 0x1f

    .line 1017
    aget v2, p0, v0

    add-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public static hashCode([III)I
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    add-int/2addr p2, p1

    const/4 v0, 0x1

    :goto_0
    if-ge p1, p2, :cond_1

    mul-int/lit8 v0, v0, 0x1f

    .line 1138
    aget v1, p0, p1

    add-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public static varargs hashCode([J)I
    .locals 6

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    .line 1029
    :goto_0
    array-length v2, p0

    if-ge v0, v2, :cond_1

    .line 1030
    aget-wide v2, p0, v0

    mul-int/lit8 v1, v1, 0x1f

    const/16 v4, 0x20

    ushr-long v4, v2, v4

    xor-long/2addr v2, v4

    long-to-int v2, v2

    add-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public static hashCode([JII)I
    .locals 5

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    add-int/2addr p2, p1

    const/4 v0, 0x1

    :goto_0
    if-ge p1, p2, :cond_1

    .line 1152
    aget-wide v1, p0, p1

    mul-int/lit8 v0, v0, 0x1f

    const/16 v3, 0x20

    ushr-long v3, v1, v3

    xor-long/2addr v1, v3

    long-to-int v1, v1

    add-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public static varargs hashCode([Ljava/lang/Object;)I
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    move v2, v0

    .line 955
    :goto_0
    array-length v3, p0

    if-ge v2, v3, :cond_2

    .line 956
    aget-object v3, p0, v2

    mul-int/lit8 v1, v1, 0x1f

    if-nez v3, :cond_1

    move v3, v0

    goto :goto_1

    .line 957
    :cond_1
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    :goto_1
    add-int/2addr v1, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return v1
.end method

.method public static hashCode([Ljava/lang/Object;II)I
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    add-int/2addr p2, p1

    const/4 v1, 0x1

    :goto_0
    if-ge p1, p2, :cond_2

    .line 1072
    aget-object v2, p0, p1

    mul-int/lit8 v1, v1, 0x1f

    if-nez v2, :cond_1

    move v2, v0

    goto :goto_1

    .line 1073
    :cond_1
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_1
    add-int/2addr v1, v2

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_2
    return v1
.end method

.method public static varargs hashCode([S)I
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    .line 1004
    :goto_0
    array-length v2, p0

    if-ge v0, v2, :cond_1

    mul-int/lit8 v1, v1, 0x1f

    .line 1005
    aget-short v2, p0, v0

    add-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method public static hashCode([SII)I
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    add-int/2addr p2, p1

    const/4 v0, 0x1

    :goto_0
    if-ge p1, p2, :cond_1

    mul-int/lit8 v0, v0, 0x1f

    .line 1125
    aget-short v1, p0, p1

    add-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public static varargs hashCode([Z)I
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    .line 968
    :goto_0
    array-length v2, p0

    if-ge v0, v2, :cond_2

    mul-int/lit8 v1, v1, 0x1f

    .line 969
    aget-boolean v2, p0, v0

    if-eqz v2, :cond_1

    const/16 v2, 0x4cf

    goto :goto_1

    :cond_1
    const/16 v2, 0x4d5

    :goto_1
    add-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return v1
.end method

.method public static hashCode([ZII)I
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    add-int/2addr p2, p1

    const/4 v0, 0x1

    :goto_0
    if-ge p1, p2, :cond_2

    mul-int/lit8 v0, v0, 0x1f

    .line 1086
    aget-boolean v1, p0, p1

    if-eqz v1, :cond_1

    const/16 v1, 0x4cf

    goto :goto_1

    :cond_1
    const/16 v1, 0x4d5

    :goto_1
    add-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_2
    return v0
.end method

.method public static newInstance(Ljava/lang/Class;I)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;I)TT;"
        }
    .end annotation

    .line 1432
    invoke-virtual {p0}, Ljava/lang/Class;->isArray()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1434
    invoke-virtual {p0}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    move-result-object p0

    invoke-static {p0, p1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 1432
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "not an array"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static swap([BII)V
    .locals 2

    .line 1200
    aget-byte v0, p0, p1

    .line 1201
    aget-byte v1, p0, p2

    aput-byte v1, p0, p1

    .line 1202
    aput-byte v0, p0, p2

    return-void
.end method

.method public static swap([CII)V
    .locals 2

    .line 1206
    aget-char v0, p0, p1

    .line 1207
    aget-char v1, p0, p2

    aput-char v1, p0, p1

    .line 1208
    aput-char v0, p0, p2

    return-void
.end method

.method public static swap([DII)V
    .locals 4

    .line 1236
    aget-wide v0, p0, p1

    .line 1237
    aget-wide v2, p0, p2

    aput-wide v2, p0, p1

    .line 1238
    aput-wide v0, p0, p2

    return-void
.end method

.method public static swap([FII)V
    .locals 2

    .line 1230
    aget v0, p0, p1

    .line 1231
    aget v1, p0, p2

    aput v1, p0, p1

    .line 1232
    aput v0, p0, p2

    return-void
.end method

.method public static swap([III)V
    .locals 2

    .line 1218
    aget v0, p0, p1

    .line 1219
    aget v1, p0, p2

    aput v1, p0, p1

    .line 1220
    aput v0, p0, p2

    return-void
.end method

.method public static swap([JII)V
    .locals 4

    .line 1224
    aget-wide v0, p0, p1

    .line 1225
    aget-wide v2, p0, p2

    aput-wide v2, p0, p1

    .line 1226
    aput-wide v0, p0, p2

    return-void
.end method

.method public static swap([Ljava/lang/Object;II)V
    .locals 2

    .line 1188
    aget-object v0, p0, p1

    .line 1189
    aget-object v1, p0, p2

    aput-object v1, p0, p1

    .line 1190
    aput-object v0, p0, p2

    return-void
.end method

.method public static swap([SII)V
    .locals 2

    .line 1212
    aget-short v0, p0, p1

    .line 1213
    aget-short v1, p0, p2

    aput-short v1, p0, p1

    .line 1214
    aput-short v0, p0, p2

    return-void
.end method

.method public static swap([ZII)V
    .locals 2

    .line 1194
    aget-boolean v0, p0, p1

    .line 1195
    aget-boolean v1, p0, p2

    aput-boolean v1, p0, p1

    .line 1196
    aput-boolean v0, p0, p2

    return-void
.end method

.method public static varargs toArrayList([B)Ljava/util/ArrayList;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Byte;",
            ">;"
        }
    .end annotation

    .line 404
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-static {v0, p0}, Lat/stefl/commons/util/array/ArrayUtil;->toCollection(Ljava/util/Collection;[B)Ljava/util/Collection;

    move-result-object p0

    check-cast p0, Ljava/util/ArrayList;

    return-object p0
.end method

.method public static toArrayList([BII)Ljava/util/ArrayList;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BII)",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Byte;",
            ">;"
        }
    .end annotation

    .line 442
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-static {v0, p0, p1, p2}, Lat/stefl/commons/util/array/ArrayUtil;->toCollection(Ljava/util/Collection;[BII)Ljava/util/Collection;

    move-result-object p0

    check-cast p0, Ljava/util/ArrayList;

    return-object p0
.end method

.method public static varargs toArrayList([C)Ljava/util/ArrayList;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([C)",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Character;",
            ">;"
        }
    .end annotation

    .line 408
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-static {v0, p0}, Lat/stefl/commons/util/array/ArrayUtil;->toCollection(Ljava/util/Collection;[C)Ljava/util/Collection;

    move-result-object p0

    check-cast p0, Ljava/util/ArrayList;

    return-object p0
.end method

.method public static toArrayList([CII)Ljava/util/ArrayList;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([CII)",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Character;",
            ">;"
        }
    .end annotation

    .line 447
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-static {v0, p0, p1, p2}, Lat/stefl/commons/util/array/ArrayUtil;->toCollection(Ljava/util/Collection;[CII)Ljava/util/Collection;

    move-result-object p0

    check-cast p0, Ljava/util/ArrayList;

    return-object p0
.end method

.method public static varargs toArrayList([D)Ljava/util/ArrayList;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([D)",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation

    .line 428
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-static {v0, p0}, Lat/stefl/commons/util/array/ArrayUtil;->toCollection(Ljava/util/Collection;[D)Ljava/util/Collection;

    move-result-object p0

    check-cast p0, Ljava/util/ArrayList;

    return-object p0
.end method

.method public static toArrayList([DII)Ljava/util/ArrayList;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([DII)",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation

    .line 469
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-static {v0, p0, p1, p2}, Lat/stefl/commons/util/array/ArrayUtil;->toCollection(Ljava/util/Collection;[DII)Ljava/util/Collection;

    move-result-object p0

    check-cast p0, Ljava/util/ArrayList;

    return-object p0
.end method

.method public static varargs toArrayList([F)Ljava/util/ArrayList;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([F)",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    .line 424
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-static {v0, p0}, Lat/stefl/commons/util/array/ArrayUtil;->toCollection(Ljava/util/Collection;[F)Ljava/util/Collection;

    move-result-object p0

    check-cast p0, Ljava/util/ArrayList;

    return-object p0
.end method

.method public static toArrayList([FII)Ljava/util/ArrayList;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([FII)",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    .line 465
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-static {v0, p0, p1, p2}, Lat/stefl/commons/util/array/ArrayUtil;->toCollection(Ljava/util/Collection;[FII)Ljava/util/Collection;

    move-result-object p0

    check-cast p0, Ljava/util/ArrayList;

    return-object p0
.end method

.method public static varargs toArrayList([I)Ljava/util/ArrayList;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([I)",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 416
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-static {v0, p0}, Lat/stefl/commons/util/array/ArrayUtil;->toCollection(Ljava/util/Collection;[I)Ljava/util/Collection;

    move-result-object p0

    check-cast p0, Ljava/util/ArrayList;

    return-object p0
.end method

.method public static toArrayList([III)Ljava/util/ArrayList;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([III)",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 456
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-static {v0, p0, p1, p2}, Lat/stefl/commons/util/array/ArrayUtil;->toCollection(Ljava/util/Collection;[III)Ljava/util/Collection;

    move-result-object p0

    check-cast p0, Ljava/util/ArrayList;

    return-object p0
.end method

.method public static varargs toArrayList([J)Ljava/util/ArrayList;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([J)",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 420
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-static {v0, p0}, Lat/stefl/commons/util/array/ArrayUtil;->toCollection(Ljava/util/Collection;[J)Ljava/util/Collection;

    move-result-object p0

    check-cast p0, Ljava/util/ArrayList;

    return-object p0
.end method

.method public static toArrayList([JII)Ljava/util/ArrayList;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([JII)",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 461
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-static {v0, p0, p1, p2}, Lat/stefl/commons/util/array/ArrayUtil;->toCollection(Ljava/util/Collection;[JII)Ljava/util/Collection;

    move-result-object p0

    check-cast p0, Ljava/util/ArrayList;

    return-object p0
.end method

.method public static varargs toArrayList([Ljava/lang/Object;)Ljava/util/ArrayList;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">([TE;)",
            "Ljava/util/ArrayList<",
            "TE;>;"
        }
    .end annotation

    .line 396
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-static {v0, p0}, Lat/stefl/commons/util/array/ArrayUtil;->toCollection(Ljava/util/Collection;[Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object p0

    check-cast p0, Ljava/util/ArrayList;

    return-object p0
.end method

.method public static toArrayList([Ljava/lang/Object;II)Ljava/util/ArrayList;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">([TE;II)",
            "Ljava/util/ArrayList<",
            "TE;>;"
        }
    .end annotation

    .line 432
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-static {v0, p0, p1, p2}, Lat/stefl/commons/util/array/ArrayUtil;->toCollection(Ljava/util/Collection;[Ljava/lang/Object;II)Ljava/util/Collection;

    move-result-object p0

    check-cast p0, Ljava/util/ArrayList;

    return-object p0
.end method

.method public static varargs toArrayList([S)Ljava/util/ArrayList;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([S)",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Short;",
            ">;"
        }
    .end annotation

    .line 412
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-static {v0, p0}, Lat/stefl/commons/util/array/ArrayUtil;->toCollection(Ljava/util/Collection;[S)Ljava/util/Collection;

    move-result-object p0

    check-cast p0, Ljava/util/ArrayList;

    return-object p0
.end method

.method public static toArrayList([SII)Ljava/util/ArrayList;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([SII)",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Short;",
            ">;"
        }
    .end annotation

    .line 452
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-static {v0, p0, p1, p2}, Lat/stefl/commons/util/array/ArrayUtil;->toCollection(Ljava/util/Collection;[SII)Ljava/util/Collection;

    move-result-object p0

    check-cast p0, Ljava/util/ArrayList;

    return-object p0
.end method

.method public static varargs toArrayList([Z)Ljava/util/ArrayList;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([Z)",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 400
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-static {v0, p0}, Lat/stefl/commons/util/array/ArrayUtil;->toCollection(Ljava/util/Collection;[Z)Ljava/util/Collection;

    move-result-object p0

    check-cast p0, Ljava/util/ArrayList;

    return-object p0
.end method

.method public static toArrayList([ZII)Ljava/util/ArrayList;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([ZII)",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 437
    new-instance v0, Ljava/util/ArrayList;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-static {v0, p0, p1, p2}, Lat/stefl/commons/util/array/ArrayUtil;->toCollection(Ljava/util/Collection;[ZII)Ljava/util/Collection;

    move-result-object p0

    check-cast p0, Ljava/util/ArrayList;

    return-object p0
.end method

.method public static toByteArray([C)[B
    .locals 2

    const/4 v0, 0x0

    .line 1510
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toByteArray([CII)[B

    move-result-object p0

    return-object p0
.end method

.method public static toByteArray([CII)[B
    .locals 2

    .line 1514
    new-array v0, p2, [B

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toByteArray([CII[BI)[B

    move-result-object p0

    return-object p0
.end method

.method public static toByteArray([CII[BI)[B
    .locals 1

    add-int/2addr p2, p1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 1522
    aget-char v0, p0, p1

    int-to-byte v0, v0

    aput-byte v0, p3, p4

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_0
    return-object p3
.end method

.method public static toByteArray([D)[B
    .locals 2

    const/4 v0, 0x0

    .line 1605
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toByteArray([DII)[B

    move-result-object p0

    return-object p0
.end method

.method public static toByteArray([DII)[B
    .locals 2

    .line 1609
    new-array v0, p2, [B

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toByteArray([DII[BI)[B

    move-result-object p0

    return-object p0
.end method

.method public static toByteArray([DII[BI)[B
    .locals 2

    add-int/2addr p2, p1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 1617
    aget-wide v0, p0, p1

    double-to-int v0, v0

    int-to-byte v0, v0

    aput-byte v0, p3, p4

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_0
    return-object p3
.end method

.method public static toByteArray([F)[B
    .locals 2

    const/4 v0, 0x0

    .line 1586
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toByteArray([FII)[B

    move-result-object p0

    return-object p0
.end method

.method public static toByteArray([FII)[B
    .locals 2

    .line 1590
    new-array v0, p2, [B

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toByteArray([FII[BI)[B

    move-result-object p0

    return-object p0
.end method

.method public static toByteArray([FII[BI)[B
    .locals 1

    add-int/2addr p2, p1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 1598
    aget v0, p0, p1

    float-to-int v0, v0

    int-to-byte v0, v0

    aput-byte v0, p3, p4

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_0
    return-object p3
.end method

.method public static toByteArray([I)[B
    .locals 2

    const/4 v0, 0x0

    .line 1548
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toByteArray([III)[B

    move-result-object p0

    return-object p0
.end method

.method public static toByteArray([III)[B
    .locals 2

    .line 1552
    new-array v0, p2, [B

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toByteArray([III[BI)[B

    move-result-object p0

    return-object p0
.end method

.method public static toByteArray([III[BI)[B
    .locals 1

    add-int/2addr p2, p1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 1560
    aget v0, p0, p1

    int-to-byte v0, v0

    aput-byte v0, p3, p4

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_0
    return-object p3
.end method

.method public static toByteArray([J)[B
    .locals 2

    const/4 v0, 0x0

    .line 1567
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toByteArray([JII)[B

    move-result-object p0

    return-object p0
.end method

.method public static toByteArray([JII)[B
    .locals 2

    .line 1571
    new-array v0, p2, [B

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toByteArray([JII[BI)[B

    move-result-object p0

    return-object p0
.end method

.method public static toByteArray([JII[BI)[B
    .locals 2

    add-int/2addr p2, p1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 1579
    aget-wide v0, p0, p1

    long-to-int v0, v0

    int-to-byte v0, v0

    aput-byte v0, p3, p4

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_0
    return-object p3
.end method

.method public static toByteArray([S)[B
    .locals 2

    const/4 v0, 0x0

    .line 1529
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toByteArray([SII)[B

    move-result-object p0

    return-object p0
.end method

.method public static toByteArray([SII)[B
    .locals 2

    .line 1533
    new-array v0, p2, [B

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toByteArray([SII[BI)[B

    move-result-object p0

    return-object p0
.end method

.method public static toByteArray([SII[BI)[B
    .locals 1

    add-int/2addr p2, p1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 1541
    aget-short v0, p0, p1

    int-to-byte v0, v0

    aput-byte v0, p3, p4

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_0
    return-object p3
.end method

.method public static toCharArray([B)[C
    .locals 2

    const/4 v0, 0x0

    .line 1624
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toCharArray([BII)[C

    move-result-object p0

    return-object p0
.end method

.method public static toCharArray([BII)[C
    .locals 2

    .line 1628
    new-array v0, p2, [C

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toCharArray([BII[CI)[C

    move-result-object p0

    return-object p0
.end method

.method public static toCharArray([BII[CI)[C
    .locals 1

    add-int/2addr p2, p1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 1636
    aget-byte v0, p0, p1

    int-to-char v0, v0

    aput-char v0, p3, p4

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_0
    return-object p3
.end method

.method public static toCharArray([D)[C
    .locals 2

    const/4 v0, 0x0

    .line 1719
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toCharArray([DII)[C

    move-result-object p0

    return-object p0
.end method

.method public static toCharArray([DII)[C
    .locals 2

    .line 1723
    new-array v0, p2, [C

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toCharArray([DII[CI)[C

    move-result-object p0

    return-object p0
.end method

.method public static toCharArray([DII[CI)[C
    .locals 2

    add-int/2addr p2, p1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 1731
    aget-wide v0, p0, p1

    double-to-int v0, v0

    int-to-char v0, v0

    aput-char v0, p3, p4

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_0
    return-object p3
.end method

.method public static toCharArray([F)[C
    .locals 2

    const/4 v0, 0x0

    .line 1700
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toCharArray([FII)[C

    move-result-object p0

    return-object p0
.end method

.method public static toCharArray([FII)[C
    .locals 2

    .line 1704
    new-array v0, p2, [C

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toCharArray([FII[CI)[C

    move-result-object p0

    return-object p0
.end method

.method public static toCharArray([FII[CI)[C
    .locals 1

    add-int/2addr p2, p1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 1712
    aget v0, p0, p1

    float-to-int v0, v0

    int-to-char v0, v0

    aput-char v0, p3, p4

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_0
    return-object p3
.end method

.method public static toCharArray([I)[C
    .locals 2

    const/4 v0, 0x0

    .line 1662
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toCharArray([III)[C

    move-result-object p0

    return-object p0
.end method

.method public static toCharArray([III)[C
    .locals 2

    .line 1666
    new-array v0, p2, [C

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toCharArray([III[CI)[C

    move-result-object p0

    return-object p0
.end method

.method public static toCharArray([III[CI)[C
    .locals 1

    add-int/2addr p2, p1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 1674
    aget v0, p0, p1

    int-to-char v0, v0

    aput-char v0, p3, p4

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_0
    return-object p3
.end method

.method public static toCharArray([J)[C
    .locals 2

    const/4 v0, 0x0

    .line 1681
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toCharArray([JII)[C

    move-result-object p0

    return-object p0
.end method

.method public static toCharArray([JII)[C
    .locals 2

    .line 1685
    new-array v0, p2, [C

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toCharArray([JII[CI)[C

    move-result-object p0

    return-object p0
.end method

.method public static toCharArray([JII[CI)[C
    .locals 2

    add-int/2addr p2, p1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 1693
    aget-wide v0, p0, p1

    long-to-int v0, v0

    int-to-char v0, v0

    aput-char v0, p3, p4

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_0
    return-object p3
.end method

.method public static toCharArray([S)[C
    .locals 2

    const/4 v0, 0x0

    .line 1643
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toCharArray([SII)[C

    move-result-object p0

    return-object p0
.end method

.method public static toCharArray([SII)[C
    .locals 2

    .line 1647
    new-array v0, p2, [C

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toCharArray([SII[CI)[C

    move-result-object p0

    return-object p0
.end method

.method public static toCharArray([SII[CI)[C
    .locals 1

    add-int/2addr p2, p1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 1655
    aget-short v0, p0, p1

    int-to-char v0, v0

    aput-char v0, p3, p4

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_0
    return-object p3
.end method

.method public static varargs toCollection(Ljava/util/Collection;[B)Ljava/util/Collection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/util/Collection<",
            "-",
            "Ljava/lang/Byte;",
            ">;E:",
            "Ljava/lang/Object;",
            ">(TT;[B)TT;"
        }
    .end annotation

    .line 228
    invoke-static {p0, p1}, Lat/stefl/commons/util/collection/CollectionUtil;->addAll(Ljava/util/Collection;[B)Z

    return-object p0
.end method

.method public static toCollection(Ljava/util/Collection;[BII)Ljava/util/Collection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/util/Collection<",
            "-",
            "Ljava/lang/Byte;",
            ">;E:",
            "Ljava/lang/Object;",
            ">(TT;[BII)TT;"
        }
    .end annotation

    .line 282
    invoke-static {p0, p1, p2, p3}, Lat/stefl/commons/util/collection/CollectionUtil;->addAll(Ljava/util/Collection;[BII)Z

    return-object p0
.end method

.method public static varargs toCollection(Ljava/util/Collection;[C)Ljava/util/Collection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/util/Collection<",
            "-",
            "Ljava/lang/Character;",
            ">;E:",
            "Ljava/lang/Object;",
            ">(TT;[C)TT;"
        }
    .end annotation

    .line 234
    invoke-static {p0, p1}, Lat/stefl/commons/util/collection/CollectionUtil;->addAll(Ljava/util/Collection;[C)Z

    return-object p0
.end method

.method public static toCollection(Ljava/util/Collection;[CII)Ljava/util/Collection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/util/Collection<",
            "-",
            "Ljava/lang/Character;",
            ">;E:",
            "Ljava/lang/Object;",
            ">(TT;[CII)TT;"
        }
    .end annotation

    .line 288
    invoke-static {p0, p1, p2, p3}, Lat/stefl/commons/util/collection/CollectionUtil;->addAll(Ljava/util/Collection;[CII)Z

    return-object p0
.end method

.method public static varargs toCollection(Ljava/util/Collection;[D)Ljava/util/Collection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/util/Collection<",
            "-",
            "Ljava/lang/Double;",
            ">;E:",
            "Ljava/lang/Object;",
            ">(TT;[D)TT;"
        }
    .end annotation

    .line 264
    invoke-static {p0, p1}, Lat/stefl/commons/util/collection/CollectionUtil;->addAll(Ljava/util/Collection;[D)Z

    return-object p0
.end method

.method public static toCollection(Ljava/util/Collection;[DII)Ljava/util/Collection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/util/Collection<",
            "-",
            "Ljava/lang/Double;",
            ">;E:",
            "Ljava/lang/Object;",
            ">(TT;[DII)TT;"
        }
    .end annotation

    .line 318
    invoke-static {p0, p1, p2, p3}, Lat/stefl/commons/util/collection/CollectionUtil;->addAll(Ljava/util/Collection;[DII)Z

    return-object p0
.end method

.method public static varargs toCollection(Ljava/util/Collection;[F)Ljava/util/Collection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/util/Collection<",
            "-",
            "Ljava/lang/Float;",
            ">;E:",
            "Ljava/lang/Object;",
            ">(TT;[F)TT;"
        }
    .end annotation

    .line 258
    invoke-static {p0, p1}, Lat/stefl/commons/util/collection/CollectionUtil;->addAll(Ljava/util/Collection;[F)Z

    return-object p0
.end method

.method public static toCollection(Ljava/util/Collection;[FII)Ljava/util/Collection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/util/Collection<",
            "-",
            "Ljava/lang/Float;",
            ">;E:",
            "Ljava/lang/Object;",
            ">(TT;[FII)TT;"
        }
    .end annotation

    .line 312
    invoke-static {p0, p1, p2, p3}, Lat/stefl/commons/util/collection/CollectionUtil;->addAll(Ljava/util/Collection;[FII)Z

    return-object p0
.end method

.method public static varargs toCollection(Ljava/util/Collection;[I)Ljava/util/Collection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/util/Collection<",
            "-",
            "Ljava/lang/Integer;",
            ">;E:",
            "Ljava/lang/Object;",
            ">(TT;[I)TT;"
        }
    .end annotation

    .line 246
    invoke-static {p0, p1}, Lat/stefl/commons/util/collection/CollectionUtil;->addAll(Ljava/util/Collection;[I)Z

    return-object p0
.end method

.method public static toCollection(Ljava/util/Collection;[III)Ljava/util/Collection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/util/Collection<",
            "-",
            "Ljava/lang/Integer;",
            ">;E:",
            "Ljava/lang/Object;",
            ">(TT;[III)TT;"
        }
    .end annotation

    .line 300
    invoke-static {p0, p1, p2, p3}, Lat/stefl/commons/util/collection/CollectionUtil;->addAll(Ljava/util/Collection;[III)Z

    return-object p0
.end method

.method public static varargs toCollection(Ljava/util/Collection;[J)Ljava/util/Collection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/util/Collection<",
            "-",
            "Ljava/lang/Long;",
            ">;E:",
            "Ljava/lang/Object;",
            ">(TT;[J)TT;"
        }
    .end annotation

    .line 252
    invoke-static {p0, p1}, Lat/stefl/commons/util/collection/CollectionUtil;->addAll(Ljava/util/Collection;[J)Z

    return-object p0
.end method

.method public static toCollection(Ljava/util/Collection;[JII)Ljava/util/Collection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/util/Collection<",
            "-",
            "Ljava/lang/Long;",
            ">;E:",
            "Ljava/lang/Object;",
            ">(TT;[JII)TT;"
        }
    .end annotation

    .line 306
    invoke-static {p0, p1, p2, p3}, Lat/stefl/commons/util/collection/CollectionUtil;->addAll(Ljava/util/Collection;[JII)Z

    return-object p0
.end method

.method public static varargs toCollection(Ljava/util/Collection;[Ljava/lang/Object;)Ljava/util/Collection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/util/Collection<",
            "-TE;>;E:",
            "Ljava/lang/Object;",
            ">(TT;[TE;)TT;"
        }
    .end annotation

    .line 216
    invoke-static {p0, p1}, Lat/stefl/commons/util/collection/CollectionUtil;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    return-object p0
.end method

.method public static toCollection(Ljava/util/Collection;[Ljava/lang/Object;II)Ljava/util/Collection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/util/Collection<",
            "-TE;>;E:",
            "Ljava/lang/Object;",
            ">(TT;[TE;II)TT;"
        }
    .end annotation

    .line 270
    invoke-static {p0, p1, p2, p3}, Lat/stefl/commons/util/collection/CollectionUtil;->addAll(Ljava/util/Collection;[Ljava/lang/Object;II)Z

    return-object p0
.end method

.method public static varargs toCollection(Ljava/util/Collection;[S)Ljava/util/Collection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/util/Collection<",
            "-",
            "Ljava/lang/Short;",
            ">;E:",
            "Ljava/lang/Object;",
            ">(TT;[S)TT;"
        }
    .end annotation

    .line 240
    invoke-static {p0, p1}, Lat/stefl/commons/util/collection/CollectionUtil;->addAll(Ljava/util/Collection;[S)Z

    return-object p0
.end method

.method public static toCollection(Ljava/util/Collection;[SII)Ljava/util/Collection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/util/Collection<",
            "-",
            "Ljava/lang/Short;",
            ">;E:",
            "Ljava/lang/Object;",
            ">(TT;[SII)TT;"
        }
    .end annotation

    .line 294
    invoke-static {p0, p1, p2, p3}, Lat/stefl/commons/util/collection/CollectionUtil;->addAll(Ljava/util/Collection;[SII)Z

    return-object p0
.end method

.method public static varargs toCollection(Ljava/util/Collection;[Z)Ljava/util/Collection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/util/Collection<",
            "-",
            "Ljava/lang/Boolean;",
            ">;E:",
            "Ljava/lang/Object;",
            ">(TT;[Z)TT;"
        }
    .end annotation

    .line 222
    invoke-static {p0, p1}, Lat/stefl/commons/util/collection/CollectionUtil;->addAll(Ljava/util/Collection;[Z)Z

    return-object p0
.end method

.method public static toCollection(Ljava/util/Collection;[ZII)Ljava/util/Collection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Ljava/util/Collection<",
            "-",
            "Ljava/lang/Boolean;",
            ">;E:",
            "Ljava/lang/Object;",
            ">(TT;[ZII)TT;"
        }
    .end annotation

    .line 276
    invoke-static {p0, p1, p2, p3}, Lat/stefl/commons/util/collection/CollectionUtil;->addAll(Ljava/util/Collection;[ZII)Z

    return-object p0
.end method

.method public static toDoubleArray([B)[D
    .locals 2

    const/4 v0, 0x0

    .line 2194
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toDoubleArray([BII)[D

    move-result-object p0

    return-object p0
.end method

.method public static toDoubleArray([BII)[D
    .locals 2

    .line 2198
    new-array v0, p2, [D

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toDoubleArray([BII[DI)[D

    move-result-object p0

    return-object p0
.end method

.method public static toDoubleArray([BII[DI)[D
    .locals 2

    add-int/2addr p2, p1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 2206
    aget-byte v0, p0, p1

    int-to-double v0, v0

    aput-wide v0, p3, p4

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_0
    return-object p3
.end method

.method public static toDoubleArray([C)[D
    .locals 2

    const/4 v0, 0x0

    .line 2213
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toDoubleArray([CII)[D

    move-result-object p0

    return-object p0
.end method

.method public static toDoubleArray([CII)[D
    .locals 2

    .line 2217
    new-array v0, p2, [D

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toDoubleArray([CII[DI)[D

    move-result-object p0

    return-object p0
.end method

.method public static toDoubleArray([CII[DI)[D
    .locals 2

    add-int/2addr p2, p1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 2225
    aget-char v0, p0, p1

    int-to-double v0, v0

    aput-wide v0, p3, p4

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_0
    return-object p3
.end method

.method public static toDoubleArray([F)[D
    .locals 2

    const/4 v0, 0x0

    .line 2289
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toDoubleArray([FII)[D

    move-result-object p0

    return-object p0
.end method

.method public static toDoubleArray([FII)[D
    .locals 2

    .line 2293
    new-array v0, p2, [D

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toDoubleArray([FII[DI)[D

    move-result-object p0

    return-object p0
.end method

.method public static toDoubleArray([FII[DI)[D
    .locals 2

    add-int/2addr p2, p1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 2301
    aget v0, p0, p1

    float-to-double v0, v0

    aput-wide v0, p3, p4

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_0
    return-object p3
.end method

.method public static toDoubleArray([I)[D
    .locals 2

    const/4 v0, 0x0

    .line 2251
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toDoubleArray([III)[D

    move-result-object p0

    return-object p0
.end method

.method public static toDoubleArray([III)[D
    .locals 2

    .line 2255
    new-array v0, p2, [D

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toDoubleArray([III[DI)[D

    move-result-object p0

    return-object p0
.end method

.method public static toDoubleArray([III[DI)[D
    .locals 2

    add-int/2addr p2, p1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 2263
    aget v0, p0, p1

    int-to-double v0, v0

    aput-wide v0, p3, p4

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_0
    return-object p3
.end method

.method public static toDoubleArray([J)[D
    .locals 2

    const/4 v0, 0x0

    .line 2270
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toDoubleArray([JII)[D

    move-result-object p0

    return-object p0
.end method

.method public static toDoubleArray([JII)[D
    .locals 2

    .line 2274
    new-array v0, p2, [D

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toDoubleArray([JII[DI)[D

    move-result-object p0

    return-object p0
.end method

.method public static toDoubleArray([JII[DI)[D
    .locals 2

    add-int/2addr p2, p1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 2282
    aget-wide v0, p0, p1

    long-to-double v0, v0

    aput-wide v0, p3, p4

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_0
    return-object p3
.end method

.method public static toDoubleArray([S)[D
    .locals 2

    const/4 v0, 0x0

    .line 2232
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toDoubleArray([SII)[D

    move-result-object p0

    return-object p0
.end method

.method public static toDoubleArray([SII)[D
    .locals 2

    .line 2236
    new-array v0, p2, [D

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toDoubleArray([SII[DI)[D

    move-result-object p0

    return-object p0
.end method

.method public static toDoubleArray([SII[DI)[D
    .locals 2

    add-int/2addr p2, p1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 2244
    aget-short v0, p0, p1

    int-to-double v0, v0

    aput-wide v0, p3, p4

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_0
    return-object p3
.end method

.method public static toFloatArray([B)[F
    .locals 2

    const/4 v0, 0x0

    .line 2080
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toFloatArray([BII)[F

    move-result-object p0

    return-object p0
.end method

.method public static toFloatArray([BII)[F
    .locals 2

    .line 2084
    new-array v0, p2, [F

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toFloatArray([BII[FI)[F

    move-result-object p0

    return-object p0
.end method

.method public static toFloatArray([BII[FI)[F
    .locals 1

    add-int/2addr p2, p1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 2092
    aget-byte v0, p0, p1

    int-to-float v0, v0

    aput v0, p3, p4

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_0
    return-object p3
.end method

.method public static toFloatArray([C)[F
    .locals 2

    const/4 v0, 0x0

    .line 2099
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toFloatArray([CII)[F

    move-result-object p0

    return-object p0
.end method

.method public static toFloatArray([CII)[F
    .locals 2

    .line 2103
    new-array v0, p2, [F

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toFloatArray([CII[FI)[F

    move-result-object p0

    return-object p0
.end method

.method public static toFloatArray([CII[FI)[F
    .locals 1

    add-int/2addr p2, p1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 2111
    aget-char v0, p0, p1

    int-to-float v0, v0

    aput v0, p3, p4

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_0
    return-object p3
.end method

.method public static toFloatArray([D)[F
    .locals 2

    const/4 v0, 0x0

    .line 2175
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toFloatArray([DII)[F

    move-result-object p0

    return-object p0
.end method

.method public static toFloatArray([DII)[F
    .locals 2

    .line 2179
    new-array v0, p2, [F

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toFloatArray([DII[FI)[F

    move-result-object p0

    return-object p0
.end method

.method public static toFloatArray([DII[FI)[F
    .locals 2

    add-int/2addr p2, p1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 2187
    aget-wide v0, p0, p1

    double-to-float v0, v0

    aput v0, p3, p4

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_0
    return-object p3
.end method

.method public static toFloatArray([I)[F
    .locals 2

    const/4 v0, 0x0

    .line 2137
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toFloatArray([III)[F

    move-result-object p0

    return-object p0
.end method

.method public static toFloatArray([III)[F
    .locals 2

    .line 2141
    new-array v0, p2, [F

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toFloatArray([III[FI)[F

    move-result-object p0

    return-object p0
.end method

.method public static toFloatArray([III[FI)[F
    .locals 1

    add-int/2addr p2, p1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 2149
    aget v0, p0, p1

    int-to-float v0, v0

    aput v0, p3, p4

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_0
    return-object p3
.end method

.method public static toFloatArray([J)[F
    .locals 2

    const/4 v0, 0x0

    .line 2156
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toFloatArray([JII)[F

    move-result-object p0

    return-object p0
.end method

.method public static toFloatArray([JII)[F
    .locals 2

    .line 2160
    new-array v0, p2, [F

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toFloatArray([JII[FI)[F

    move-result-object p0

    return-object p0
.end method

.method public static toFloatArray([JII[FI)[F
    .locals 2

    add-int/2addr p2, p1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 2168
    aget-wide v0, p0, p1

    long-to-float v0, v0

    aput v0, p3, p4

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_0
    return-object p3
.end method

.method public static toFloatArray([S)[F
    .locals 2

    const/4 v0, 0x0

    .line 2118
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toFloatArray([SII)[F

    move-result-object p0

    return-object p0
.end method

.method public static toFloatArray([SII)[F
    .locals 2

    .line 2122
    new-array v0, p2, [F

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toFloatArray([SII[FI)[F

    move-result-object p0

    return-object p0
.end method

.method public static toFloatArray([SII[FI)[F
    .locals 1

    add-int/2addr p2, p1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 2130
    aget-short v0, p0, p1

    int-to-float v0, v0

    aput v0, p3, p4

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_0
    return-object p3
.end method

.method public static varargs toHashSet([B)Ljava/util/HashSet;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Ljava/util/HashSet<",
            "Ljava/lang/Byte;",
            ">;"
        }
    .end annotation

    .line 331
    new-instance v0, Ljava/util/HashSet;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(I)V

    invoke-static {v0, p0}, Lat/stefl/commons/util/array/ArrayUtil;->toCollection(Ljava/util/Collection;[B)Ljava/util/Collection;

    move-result-object p0

    check-cast p0, Ljava/util/HashSet;

    return-object p0
.end method

.method public static toHashSet([BII)Ljava/util/HashSet;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BII)",
            "Ljava/util/HashSet<",
            "Ljava/lang/Byte;",
            ">;"
        }
    .end annotation

    .line 367
    new-instance v0, Ljava/util/HashSet;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(I)V

    invoke-static {v0, p0, p1, p2}, Lat/stefl/commons/util/array/ArrayUtil;->toCollection(Ljava/util/Collection;[BII)Ljava/util/Collection;

    move-result-object p0

    check-cast p0, Ljava/util/HashSet;

    return-object p0
.end method

.method public static varargs toHashSet([C)Ljava/util/HashSet;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([C)",
            "Ljava/util/HashSet<",
            "Ljava/lang/Character;",
            ">;"
        }
    .end annotation

    .line 335
    new-instance v0, Ljava/util/HashSet;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(I)V

    invoke-static {v0, p0}, Lat/stefl/commons/util/array/ArrayUtil;->toCollection(Ljava/util/Collection;[C)Ljava/util/Collection;

    move-result-object p0

    check-cast p0, Ljava/util/HashSet;

    return-object p0
.end method

.method public static toHashSet([CII)Ljava/util/HashSet;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([CII)",
            "Ljava/util/HashSet<",
            "Ljava/lang/Character;",
            ">;"
        }
    .end annotation

    .line 371
    new-instance v0, Ljava/util/HashSet;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(I)V

    invoke-static {v0, p0, p1, p2}, Lat/stefl/commons/util/array/ArrayUtil;->toCollection(Ljava/util/Collection;[CII)Ljava/util/Collection;

    move-result-object p0

    check-cast p0, Ljava/util/HashSet;

    return-object p0
.end method

.method public static varargs toHashSet([D)Ljava/util/HashSet;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([D)",
            "Ljava/util/HashSet<",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation

    .line 355
    new-instance v0, Ljava/util/HashSet;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(I)V

    invoke-static {v0, p0}, Lat/stefl/commons/util/array/ArrayUtil;->toCollection(Ljava/util/Collection;[D)Ljava/util/Collection;

    move-result-object p0

    check-cast p0, Ljava/util/HashSet;

    return-object p0
.end method

.method public static toHashSet([DII)Ljava/util/HashSet;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([DII)",
            "Ljava/util/HashSet<",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation

    .line 392
    new-instance v0, Ljava/util/HashSet;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(I)V

    invoke-static {v0, p0, p1, p2}, Lat/stefl/commons/util/array/ArrayUtil;->toCollection(Ljava/util/Collection;[DII)Ljava/util/Collection;

    move-result-object p0

    check-cast p0, Ljava/util/HashSet;

    return-object p0
.end method

.method public static varargs toHashSet([F)Ljava/util/HashSet;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([F)",
            "Ljava/util/HashSet<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    .line 351
    new-instance v0, Ljava/util/HashSet;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(I)V

    invoke-static {v0, p0}, Lat/stefl/commons/util/array/ArrayUtil;->toCollection(Ljava/util/Collection;[F)Ljava/util/Collection;

    move-result-object p0

    check-cast p0, Ljava/util/HashSet;

    return-object p0
.end method

.method public static toHashSet([FII)Ljava/util/HashSet;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([FII)",
            "Ljava/util/HashSet<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    .line 388
    new-instance v0, Ljava/util/HashSet;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(I)V

    invoke-static {v0, p0, p1, p2}, Lat/stefl/commons/util/array/ArrayUtil;->toCollection(Ljava/util/Collection;[FII)Ljava/util/Collection;

    move-result-object p0

    check-cast p0, Ljava/util/HashSet;

    return-object p0
.end method

.method public static varargs toHashSet([I)Ljava/util/HashSet;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([I)",
            "Ljava/util/HashSet<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 343
    new-instance v0, Ljava/util/HashSet;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(I)V

    invoke-static {v0, p0}, Lat/stefl/commons/util/array/ArrayUtil;->toCollection(Ljava/util/Collection;[I)Ljava/util/Collection;

    move-result-object p0

    check-cast p0, Ljava/util/HashSet;

    return-object p0
.end method

.method public static toHashSet([III)Ljava/util/HashSet;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([III)",
            "Ljava/util/HashSet<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 380
    new-instance v0, Ljava/util/HashSet;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(I)V

    invoke-static {v0, p0, p1, p2}, Lat/stefl/commons/util/array/ArrayUtil;->toCollection(Ljava/util/Collection;[III)Ljava/util/Collection;

    move-result-object p0

    check-cast p0, Ljava/util/HashSet;

    return-object p0
.end method

.method public static varargs toHashSet([J)Ljava/util/HashSet;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([J)",
            "Ljava/util/HashSet<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 347
    new-instance v0, Ljava/util/HashSet;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(I)V

    invoke-static {v0, p0}, Lat/stefl/commons/util/array/ArrayUtil;->toCollection(Ljava/util/Collection;[J)Ljava/util/Collection;

    move-result-object p0

    check-cast p0, Ljava/util/HashSet;

    return-object p0
.end method

.method public static toHashSet([JII)Ljava/util/HashSet;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([JII)",
            "Ljava/util/HashSet<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 384
    new-instance v0, Ljava/util/HashSet;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(I)V

    invoke-static {v0, p0, p1, p2}, Lat/stefl/commons/util/array/ArrayUtil;->toCollection(Ljava/util/Collection;[JII)Ljava/util/Collection;

    move-result-object p0

    check-cast p0, Ljava/util/HashSet;

    return-object p0
.end method

.method public static varargs toHashSet([Ljava/lang/Object;)Ljava/util/HashSet;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">([TE;)",
            "Ljava/util/HashSet<",
            "TE;>;"
        }
    .end annotation

    .line 323
    new-instance v0, Ljava/util/HashSet;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(I)V

    invoke-static {v0, p0}, Lat/stefl/commons/util/array/ArrayUtil;->toCollection(Ljava/util/Collection;[Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object p0

    check-cast p0, Ljava/util/HashSet;

    return-object p0
.end method

.method public static toHashSet([Ljava/lang/Object;II)Ljava/util/HashSet;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">([TE;II)",
            "Ljava/util/HashSet<",
            "TE;>;"
        }
    .end annotation

    .line 359
    new-instance v0, Ljava/util/HashSet;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(I)V

    invoke-static {v0, p0, p1, p2}, Lat/stefl/commons/util/array/ArrayUtil;->toCollection(Ljava/util/Collection;[Ljava/lang/Object;II)Ljava/util/Collection;

    move-result-object p0

    check-cast p0, Ljava/util/HashSet;

    return-object p0
.end method

.method public static varargs toHashSet([S)Ljava/util/HashSet;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([S)",
            "Ljava/util/HashSet<",
            "Ljava/lang/Short;",
            ">;"
        }
    .end annotation

    .line 339
    new-instance v0, Ljava/util/HashSet;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(I)V

    invoke-static {v0, p0}, Lat/stefl/commons/util/array/ArrayUtil;->toCollection(Ljava/util/Collection;[S)Ljava/util/Collection;

    move-result-object p0

    check-cast p0, Ljava/util/HashSet;

    return-object p0
.end method

.method public static toHashSet([SII)Ljava/util/HashSet;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([SII)",
            "Ljava/util/HashSet<",
            "Ljava/lang/Short;",
            ">;"
        }
    .end annotation

    .line 376
    new-instance v0, Ljava/util/HashSet;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(I)V

    invoke-static {v0, p0, p1, p2}, Lat/stefl/commons/util/array/ArrayUtil;->toCollection(Ljava/util/Collection;[SII)Ljava/util/Collection;

    move-result-object p0

    check-cast p0, Ljava/util/HashSet;

    return-object p0
.end method

.method public static varargs toHashSet([Z)Ljava/util/HashSet;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([Z)",
            "Ljava/util/HashSet<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 327
    new-instance v0, Ljava/util/HashSet;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(I)V

    invoke-static {v0, p0}, Lat/stefl/commons/util/array/ArrayUtil;->toCollection(Ljava/util/Collection;[Z)Ljava/util/Collection;

    move-result-object p0

    check-cast p0, Ljava/util/HashSet;

    return-object p0
.end method

.method public static toHashSet([ZII)Ljava/util/HashSet;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([ZII)",
            "Ljava/util/HashSet<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 363
    new-instance v0, Ljava/util/HashSet;

    array-length v1, p0

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(I)V

    invoke-static {v0, p0, p1, p2}, Lat/stefl/commons/util/array/ArrayUtil;->toCollection(Ljava/util/Collection;[ZII)Ljava/util/Collection;

    move-result-object p0

    check-cast p0, Ljava/util/HashSet;

    return-object p0
.end method

.method public static toHexString([B)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x0

    .line 1493
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toStringHex([BII)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static toIntArray([B)[I
    .locals 2

    const/4 v0, 0x0

    .line 1852
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toIntArray([BII)[I

    move-result-object p0

    return-object p0
.end method

.method public static toIntArray([BII)[I
    .locals 2

    .line 1856
    new-array v0, p2, [I

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toIntArray([BII[II)[I

    move-result-object p0

    return-object p0
.end method

.method public static toIntArray([BII[II)[I
    .locals 1

    add-int/2addr p2, p1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 1864
    aget-byte v0, p0, p1

    aput v0, p3, p4

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_0
    return-object p3
.end method

.method public static toIntArray([C)[I
    .locals 2

    const/4 v0, 0x0

    .line 1871
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toIntArray([CII)[I

    move-result-object p0

    return-object p0
.end method

.method public static toIntArray([CII)[I
    .locals 2

    .line 1875
    new-array v0, p2, [I

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toIntArray([CII[II)[I

    move-result-object p0

    return-object p0
.end method

.method public static toIntArray([CII[II)[I
    .locals 1

    add-int/2addr p2, p1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 1883
    aget-char v0, p0, p1

    aput v0, p3, p4

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_0
    return-object p3
.end method

.method public static toIntArray([D)[I
    .locals 2

    const/4 v0, 0x0

    .line 1947
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toIntArray([DII)[I

    move-result-object p0

    return-object p0
.end method

.method public static toIntArray([DII)[I
    .locals 2

    .line 1951
    new-array v0, p2, [I

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toIntArray([DII[II)[I

    move-result-object p0

    return-object p0
.end method

.method public static toIntArray([DII[II)[I
    .locals 2

    add-int/2addr p2, p1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 1959
    aget-wide v0, p0, p1

    double-to-int v0, v0

    aput v0, p3, p4

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_0
    return-object p3
.end method

.method public static toIntArray([F)[I
    .locals 2

    const/4 v0, 0x0

    .line 1928
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toIntArray([FII)[I

    move-result-object p0

    return-object p0
.end method

.method public static toIntArray([FII)[I
    .locals 2

    .line 1932
    new-array v0, p2, [I

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toIntArray([FII[II)[I

    move-result-object p0

    return-object p0
.end method

.method public static toIntArray([FII[II)[I
    .locals 1

    add-int/2addr p2, p1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 1940
    aget v0, p0, p1

    float-to-int v0, v0

    aput v0, p3, p4

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_0
    return-object p3
.end method

.method public static toIntArray([J)[I
    .locals 2

    const/4 v0, 0x0

    .line 1909
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toIntArray([JII)[I

    move-result-object p0

    return-object p0
.end method

.method public static toIntArray([JII)[I
    .locals 2

    .line 1913
    new-array v0, p2, [I

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toIntArray([JII[II)[I

    move-result-object p0

    return-object p0
.end method

.method public static toIntArray([JII[II)[I
    .locals 2

    add-int/2addr p2, p1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 1921
    aget-wide v0, p0, p1

    long-to-int v0, v0

    aput v0, p3, p4

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_0
    return-object p3
.end method

.method public static toIntArray([S)[I
    .locals 2

    const/4 v0, 0x0

    .line 1890
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toIntArray([SII)[I

    move-result-object p0

    return-object p0
.end method

.method public static toIntArray([SII)[I
    .locals 2

    .line 1894
    new-array v0, p2, [I

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toIntArray([SII[II)[I

    move-result-object p0

    return-object p0
.end method

.method public static toIntArray([SII[II)[I
    .locals 1

    add-int/2addr p2, p1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 1902
    aget-short v0, p0, p1

    aput v0, p3, p4

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_0
    return-object p3
.end method

.method public static toLongArray([B)[J
    .locals 2

    const/4 v0, 0x0

    .line 1966
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toLongArray([BII)[J

    move-result-object p0

    return-object p0
.end method

.method public static toLongArray([BII)[J
    .locals 2

    .line 1970
    new-array v0, p2, [J

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toLongArray([BII[JI)[J

    move-result-object p0

    return-object p0
.end method

.method public static toLongArray([BII[JI)[J
    .locals 2

    add-int/2addr p2, p1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 1978
    aget-byte v0, p0, p1

    int-to-long v0, v0

    aput-wide v0, p3, p4

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_0
    return-object p3
.end method

.method public static toLongArray([C)[J
    .locals 2

    const/4 v0, 0x0

    .line 1985
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toLongArray([CII)[J

    move-result-object p0

    return-object p0
.end method

.method public static toLongArray([CII)[J
    .locals 2

    .line 1989
    new-array v0, p2, [J

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toLongArray([CII[JI)[J

    move-result-object p0

    return-object p0
.end method

.method public static toLongArray([CII[JI)[J
    .locals 2

    add-int/2addr p2, p1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 1997
    aget-char v0, p0, p1

    int-to-long v0, v0

    aput-wide v0, p3, p4

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_0
    return-object p3
.end method

.method public static toLongArray([D)[J
    .locals 2

    const/4 v0, 0x0

    .line 2061
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toLongArray([DII)[J

    move-result-object p0

    return-object p0
.end method

.method public static toLongArray([DII)[J
    .locals 2

    .line 2065
    new-array v0, p2, [J

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toLongArray([DII[JI)[J

    move-result-object p0

    return-object p0
.end method

.method public static toLongArray([DII[JI)[J
    .locals 2

    add-int/2addr p2, p1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 2073
    aget-wide v0, p0, p1

    double-to-long v0, v0

    aput-wide v0, p3, p4

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_0
    return-object p3
.end method

.method public static toLongArray([F)[J
    .locals 2

    const/4 v0, 0x0

    .line 2042
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toLongArray([FII)[J

    move-result-object p0

    return-object p0
.end method

.method public static toLongArray([FII)[J
    .locals 2

    .line 2046
    new-array v0, p2, [J

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toLongArray([FII[JI)[J

    move-result-object p0

    return-object p0
.end method

.method public static toLongArray([FII[JI)[J
    .locals 2

    add-int/2addr p2, p1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 2054
    aget v0, p0, p1

    float-to-long v0, v0

    aput-wide v0, p3, p4

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_0
    return-object p3
.end method

.method public static toLongArray([I)[J
    .locals 2

    const/4 v0, 0x0

    .line 2023
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toLongArray([III)[J

    move-result-object p0

    return-object p0
.end method

.method public static toLongArray([III)[J
    .locals 2

    .line 2027
    new-array v0, p2, [J

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toLongArray([III[JI)[J

    move-result-object p0

    return-object p0
.end method

.method public static toLongArray([III[JI)[J
    .locals 2

    add-int/2addr p2, p1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 2035
    aget v0, p0, p1

    int-to-long v0, v0

    aput-wide v0, p3, p4

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_0
    return-object p3
.end method

.method public static toLongArray([S)[J
    .locals 2

    const/4 v0, 0x0

    .line 2004
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toLongArray([SII)[J

    move-result-object p0

    return-object p0
.end method

.method public static toLongArray([SII)[J
    .locals 2

    .line 2008
    new-array v0, p2, [J

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toLongArray([SII[JI)[J

    move-result-object p0

    return-object p0
.end method

.method public static toLongArray([SII[JI)[J
    .locals 2

    add-int/2addr p2, p1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 2016
    aget-short v0, p0, p1

    int-to-long v0, v0

    aput-wide v0, p3, p4

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_0
    return-object p3
.end method

.method public static toShortArray([B)[S
    .locals 2

    const/4 v0, 0x0

    .line 1738
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toShortArray([BII)[S

    move-result-object p0

    return-object p0
.end method

.method public static toShortArray([BII)[S
    .locals 2

    .line 1742
    new-array v0, p2, [S

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toShortArray([BII[SI)[S

    move-result-object p0

    return-object p0
.end method

.method public static toShortArray([BII[SI)[S
    .locals 1

    add-int/2addr p2, p1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 1750
    aget-byte v0, p0, p1

    int-to-short v0, v0

    aput-short v0, p3, p4

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_0
    return-object p3
.end method

.method public static toShortArray([C)[S
    .locals 2

    const/4 v0, 0x0

    .line 1757
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toShortArray([CII)[S

    move-result-object p0

    return-object p0
.end method

.method public static toShortArray([CII)[S
    .locals 2

    .line 1761
    new-array v0, p2, [S

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toShortArray([CII[SI)[S

    move-result-object p0

    return-object p0
.end method

.method public static toShortArray([CII[SI)[S
    .locals 1

    add-int/2addr p2, p1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 1769
    aget-char v0, p0, p1

    int-to-short v0, v0

    aput-short v0, p3, p4

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_0
    return-object p3
.end method

.method public static toShortArray([D)[S
    .locals 2

    const/4 v0, 0x0

    .line 1833
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toShortArray([DII)[S

    move-result-object p0

    return-object p0
.end method

.method public static toShortArray([DII)[S
    .locals 2

    .line 1837
    new-array v0, p2, [S

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toShortArray([DII[SI)[S

    move-result-object p0

    return-object p0
.end method

.method public static toShortArray([DII[SI)[S
    .locals 2

    add-int/2addr p2, p1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 1845
    aget-wide v0, p0, p1

    double-to-int v0, v0

    int-to-short v0, v0

    aput-short v0, p3, p4

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_0
    return-object p3
.end method

.method public static toShortArray([F)[S
    .locals 2

    const/4 v0, 0x0

    .line 1814
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toShortArray([FII)[S

    move-result-object p0

    return-object p0
.end method

.method public static toShortArray([FII)[S
    .locals 2

    .line 1818
    new-array v0, p2, [S

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toShortArray([FII[SI)[S

    move-result-object p0

    return-object p0
.end method

.method public static toShortArray([FII[SI)[S
    .locals 1

    add-int/2addr p2, p1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 1826
    aget v0, p0, p1

    float-to-int v0, v0

    int-to-short v0, v0

    aput-short v0, p3, p4

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_0
    return-object p3
.end method

.method public static toShortArray([I)[S
    .locals 2

    const/4 v0, 0x0

    .line 1776
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toShortArray([III)[S

    move-result-object p0

    return-object p0
.end method

.method public static toShortArray([III)[S
    .locals 2

    .line 1780
    new-array v0, p2, [S

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toShortArray([III[SI)[S

    move-result-object p0

    return-object p0
.end method

.method public static toShortArray([III[SI)[S
    .locals 1

    add-int/2addr p2, p1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 1788
    aget v0, p0, p1

    int-to-short v0, v0

    aput-short v0, p3, p4

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_0
    return-object p3
.end method

.method public static toShortArray([J)[S
    .locals 2

    const/4 v0, 0x0

    .line 1795
    array-length v1, p0

    invoke-static {p0, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toShortArray([JII)[S

    move-result-object p0

    return-object p0
.end method

.method public static toShortArray([JII)[S
    .locals 2

    .line 1799
    new-array v0, p2, [S

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toShortArray([JII[SI)[S

    move-result-object p0

    return-object p0
.end method

.method public static toShortArray([JII[SI)[S
    .locals 2

    add-int/2addr p2, p1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 1807
    aget-wide v0, p0, p1

    long-to-int v0, v0

    int-to-short v0, v0

    aput-short v0, p3, p4

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_0
    return-object p3
.end method

.method public static toStringHex([BII)Ljava/lang/String;
    .locals 6

    shl-int/lit8 v0, p2, 0x1

    .line 1497
    new-array v0, v0, [C

    add-int/2addr p2, p1

    const/4 v1, 0x0

    :goto_0
    if-ge p1, p2, :cond_0

    .line 1501
    aget-byte v2, p0, p1

    and-int/lit16 v3, v2, 0xff

    add-int/lit8 v4, v1, 0x1

    .line 1502
    sget-object v5, Lat/stefl/commons/util/array/ArrayUtil;->HEX_ARRAY:[C

    shr-int/lit8 v3, v3, 0x4

    aget-char v3, v5, v3

    aput-char v3, v0, v1

    add-int/lit8 v1, v1, 0x2

    and-int/lit8 v2, v2, 0xf

    .line 1503
    aget-char v2, v5, v2

    aput-char v2, v0, v4

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 1506
    :cond_0
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v0}, Ljava/lang/String;-><init>([C)V

    return-object p0
.end method

.method public static turn([B)V
    .locals 4

    .line 1264
    array-length v0, p0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 1265
    aget-byte v2, p0, v1

    .line 1266
    aget-byte v3, p0, v0

    aput-byte v3, p0, v1

    .line 1267
    aput-byte v2, p0, v0

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static turn([BII)V
    .locals 2

    add-int/2addr p2, p1

    add-int/lit8 p2, p2, -0x1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 1358
    aget-byte v0, p0, p1

    .line 1359
    aget-byte v1, p0, p2

    aput-byte v1, p0, p1

    .line 1360
    aput-byte v0, p0, p2

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p2, p2, -0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static turn([C)V
    .locals 4

    .line 1274
    array-length v0, p0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 1275
    aget-char v2, p0, v1

    .line 1276
    aget-char v3, p0, v0

    aput-char v3, p0, v1

    .line 1277
    aput-char v2, p0, v0

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static turn([CII)V
    .locals 2

    add-int/2addr p2, p1

    add-int/lit8 p2, p2, -0x1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 1369
    aget-char v0, p0, p1

    .line 1370
    aget-char v1, p0, p2

    aput-char v1, p0, p1

    .line 1371
    aput-char v0, p0, p2

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p2, p2, -0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static turn([D)V
    .locals 6

    .line 1324
    array-length v0, p0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 1325
    aget-wide v2, p0, v1

    .line 1326
    aget-wide v4, p0, v0

    aput-wide v4, p0, v1

    .line 1327
    aput-wide v2, p0, v0

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static turn([DII)V
    .locals 4

    add-int/2addr p2, p1

    add-int/lit8 p2, p2, -0x1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 1424
    aget-wide v0, p0, p1

    .line 1425
    aget-wide v2, p0, p2

    aput-wide v2, p0, p1

    .line 1426
    aput-wide v0, p0, p2

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p2, p2, -0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static turn([F)V
    .locals 4

    .line 1314
    array-length v0, p0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 1315
    aget v2, p0, v1

    .line 1316
    aget v3, p0, v0

    aput v3, p0, v1

    .line 1317
    aput v2, p0, v0

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static turn([FII)V
    .locals 2

    add-int/2addr p2, p1

    add-int/lit8 p2, p2, -0x1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 1413
    aget v0, p0, p1

    .line 1414
    aget v1, p0, p2

    aput v1, p0, p1

    .line 1415
    aput v0, p0, p2

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p2, p2, -0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static turn([I)V
    .locals 4

    .line 1294
    array-length v0, p0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 1295
    aget v2, p0, v1

    .line 1296
    aget v3, p0, v0

    aput v3, p0, v1

    .line 1297
    aput v2, p0, v0

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static turn([III)V
    .locals 2

    add-int/2addr p2, p1

    add-int/lit8 p2, p2, -0x1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 1391
    aget v0, p0, p1

    .line 1392
    aget v1, p0, p2

    aput v1, p0, p1

    .line 1393
    aput v0, p0, p2

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p2, p2, -0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static turn([J)V
    .locals 6

    .line 1304
    array-length v0, p0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 1305
    aget-wide v2, p0, v1

    .line 1306
    aget-wide v4, p0, v0

    aput-wide v4, p0, v1

    .line 1307
    aput-wide v2, p0, v0

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static turn([JII)V
    .locals 4

    add-int/2addr p2, p1

    add-int/lit8 p2, p2, -0x1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 1402
    aget-wide v0, p0, p1

    .line 1403
    aget-wide v2, p0, p2

    aput-wide v2, p0, p1

    .line 1404
    aput-wide v0, p0, p2

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p2, p2, -0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static turn([Ljava/lang/Object;)V
    .locals 4

    .line 1244
    array-length v0, p0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 1245
    aget-object v2, p0, v1

    .line 1246
    aget-object v3, p0, v0

    aput-object v3, p0, v1

    .line 1247
    aput-object v2, p0, v0

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static turn([Ljava/lang/Object;II)V
    .locals 2

    add-int/2addr p2, p1

    add-int/lit8 p2, p2, -0x1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 1336
    aget-object v0, p0, p1

    .line 1337
    aget-object v1, p0, p2

    aput-object v1, p0, p1

    .line 1338
    aput-object v0, p0, p2

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p2, p2, -0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static turn([S)V
    .locals 4

    .line 1284
    array-length v0, p0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 1285
    aget-short v2, p0, v1

    .line 1286
    aget-short v3, p0, v0

    aput-short v3, p0, v1

    .line 1287
    aput-short v2, p0, v0

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static turn([SII)V
    .locals 2

    add-int/2addr p2, p1

    add-int/lit8 p2, p2, -0x1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 1380
    aget-short v0, p0, p1

    .line 1381
    aget-short v1, p0, p2

    aput-short v1, p0, p1

    .line 1382
    aput-short v0, p0, p2

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p2, p2, -0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static turn([Z)V
    .locals 4

    .line 1254
    array-length v0, p0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 1255
    aget-boolean v2, p0, v1

    .line 1256
    aget-boolean v3, p0, v0

    aput-boolean v3, p0, v1

    .line 1257
    aput-boolean v2, p0, v0

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static turn([ZII)V
    .locals 2

    add-int/2addr p2, p1

    add-int/lit8 p2, p2, -0x1

    :goto_0
    if-ge p1, p2, :cond_0

    .line 1347
    aget-boolean v0, p0, p1

    .line 1348
    aget-boolean v1, p0, p2

    aput-boolean v1, p0, p1

    .line 1349
    aput-boolean v0, p0, p2

    add-int/lit8 p1, p1, 0x1

    add-int/lit8 p2, p2, -0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static validateArguments(III)Z
    .locals 1

    const/4 v0, 0x0

    if-gez p1, :cond_0

    return v0

    :cond_0
    if-gez p2, :cond_1

    return v0

    :cond_1
    add-int/2addr p1, p2

    if-le p1, p0, :cond_2

    return v0

    :cond_2
    const/4 p0, 0x1

    return p0
.end method
