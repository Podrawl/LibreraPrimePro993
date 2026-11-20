.class public final Lat/stefl/commons/math/BigFraction;
.super Ljava/lang/Number;
.source "BigFraction.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lat/stefl/commons/math/BigFraction$Reduced;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Number;",
        "Ljava/lang/Comparable<",
        "Ljava/lang/Number;",
        ">;"
    }
.end annotation


# static fields
.field private static final BIGINT_FIVE:Ljava/math/BigInteger;

.field private static final BIGINT_MAX_LONG:Ljava/math/BigInteger;

.field private static final BIGINT_MIN_LONG:Ljava/math/BigInteger;

.field private static final BIGINT_TWO:Ljava/math/BigInteger;

.field public static final ONE:Lat/stefl/commons/math/BigFraction;

.field public static final TEN:Lat/stefl/commons/math/BigFraction;

.field public static final ZERO:Lat/stefl/commons/math/BigFraction;

.field private static final serialVersionUID:J = 0x2L


# instance fields
.field private final denominator:Ljava/math/BigInteger;

.field private final numerator:Ljava/math/BigInteger;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 37
    new-instance v0, Lat/stefl/commons/math/BigFraction;

    sget-object v1, Ljava/math/BigInteger;->ZERO:Ljava/math/BigInteger;

    sget-object v2, Ljava/math/BigInteger;->ONE:Ljava/math/BigInteger;

    sget-object v3, Lat/stefl/commons/math/BigFraction$Reduced;->YES:Lat/stefl/commons/math/BigFraction$Reduced;

    invoke-direct {v0, v1, v2, v3}, Lat/stefl/commons/math/BigFraction;-><init>(Ljava/math/BigInteger;Ljava/math/BigInteger;Lat/stefl/commons/math/BigFraction$Reduced;)V

    sput-object v0, Lat/stefl/commons/math/BigFraction;->ZERO:Lat/stefl/commons/math/BigFraction;

    .line 40
    new-instance v0, Lat/stefl/commons/math/BigFraction;

    sget-object v1, Ljava/math/BigInteger;->ONE:Ljava/math/BigInteger;

    sget-object v2, Ljava/math/BigInteger;->ONE:Ljava/math/BigInteger;

    sget-object v3, Lat/stefl/commons/math/BigFraction$Reduced;->YES:Lat/stefl/commons/math/BigFraction$Reduced;

    invoke-direct {v0, v1, v2, v3}, Lat/stefl/commons/math/BigFraction;-><init>(Ljava/math/BigInteger;Ljava/math/BigInteger;Lat/stefl/commons/math/BigFraction$Reduced;)V

    sput-object v0, Lat/stefl/commons/math/BigFraction;->ONE:Lat/stefl/commons/math/BigFraction;

    .line 43
    new-instance v0, Lat/stefl/commons/math/BigFraction;

    sget-object v1, Ljava/math/BigInteger;->TEN:Ljava/math/BigInteger;

    sget-object v2, Ljava/math/BigInteger;->ONE:Ljava/math/BigInteger;

    sget-object v3, Lat/stefl/commons/math/BigFraction$Reduced;->YES:Lat/stefl/commons/math/BigFraction$Reduced;

    invoke-direct {v0, v1, v2, v3}, Lat/stefl/commons/math/BigFraction;-><init>(Ljava/math/BigInteger;Ljava/math/BigInteger;Lat/stefl/commons/math/BigFraction$Reduced;)V

    sput-object v0, Lat/stefl/commons/math/BigFraction;->TEN:Lat/stefl/commons/math/BigFraction;

    const-wide/16 v0, 0x2

    .line 47
    invoke-static {v0, v1}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v0

    sput-object v0, Lat/stefl/commons/math/BigFraction;->BIGINT_TWO:Ljava/math/BigInteger;

    const-wide/16 v0, 0x5

    .line 48
    invoke-static {v0, v1}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v0

    sput-object v0, Lat/stefl/commons/math/BigFraction;->BIGINT_FIVE:Ljava/math/BigInteger;

    const-wide v0, 0x7fffffffffffffffL

    .line 50
    invoke-static {v0, v1}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v0

    sput-object v0, Lat/stefl/commons/math/BigFraction;->BIGINT_MAX_LONG:Ljava/math/BigInteger;

    const-wide/high16 v0, -0x8000000000000000L

    .line 52
    invoke-static {v0, v1}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v0

    sput-object v0, Lat/stefl/commons/math/BigFraction;->BIGINT_MIN_LONG:Ljava/math/BigInteger;

    return-void
.end method

.method private constructor <init>(Ljava/math/BigInteger;Ljava/math/BigInteger;Lat/stefl/commons/math/BigFraction$Reduced;)V
    .locals 1

    .line 918
    invoke-direct {p0}, Ljava/lang/Number;-><init>()V

    if-eqz p1, :cond_4

    if-eqz p2, :cond_3

    .line 923
    sget-object v0, Ljava/math/BigInteger;->ZERO:Ljava/math/BigInteger;

    invoke-virtual {p2, v0}, Ljava/math/BigInteger;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 927
    invoke-virtual {p2}, Ljava/math/BigInteger;->signum()I

    move-result v0

    if-gez v0, :cond_0

    .line 928
    invoke-virtual {p1}, Ljava/math/BigInteger;->negate()Ljava/math/BigInteger;

    move-result-object p1

    .line 929
    invoke-virtual {p2}, Ljava/math/BigInteger;->negate()Ljava/math/BigInteger;

    move-result-object p2

    .line 932
    :cond_0
    sget-object v0, Lat/stefl/commons/math/BigFraction$Reduced;->NO:Lat/stefl/commons/math/BigFraction$Reduced;

    if-ne p3, v0, :cond_1

    .line 934
    invoke-virtual {p1, p2}, Ljava/math/BigInteger;->gcd(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p3

    .line 935
    invoke-virtual {p1, p3}, Ljava/math/BigInteger;->divide(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p1

    .line 936
    invoke-virtual {p2, p3}, Ljava/math/BigInteger;->divide(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p2

    .line 939
    :cond_1
    iput-object p1, p0, Lat/stefl/commons/math/BigFraction;->numerator:Ljava/math/BigInteger;

    .line 940
    iput-object p2, p0, Lat/stefl/commons/math/BigFraction;->denominator:Ljava/math/BigInteger;

    return-void

    .line 923
    :cond_2
    new-instance p1, Ljava/lang/ArithmeticException;

    const-string p2, "Divide by zero: fraction denominator is zero."

    invoke-direct {p1, p2}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 921
    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Denominator is null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 919
    :cond_4
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Numerator is null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static isFloat(Ljava/lang/Number;)Z
    .locals 1

    .line 967
    instance-of v0, p0, Ljava/lang/Double;

    if-nez v0, :cond_1

    instance-of p0, p0, Ljava/lang/Float;

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private static isInt(Ljava/lang/Number;)Z
    .locals 1

    .line 958
    instance-of v0, p0, Ljava/lang/Long;

    if-nez v0, :cond_1

    instance-of v0, p0, Ljava/lang/Integer;

    if-nez v0, :cond_1

    instance-of v0, p0, Ljava/lang/Short;

    if-nez v0, :cond_1

    instance-of v0, p0, Ljava/lang/Byte;

    if-nez v0, :cond_1

    instance-of v0, p0, Ljava/math/BigInteger;

    if-nez v0, :cond_1

    instance-of v0, p0, Ljava/util/concurrent/atomic/AtomicInteger;

    if-nez v0, :cond_1

    instance-of p0, p0, Ljava/util/concurrent/atomic/AtomicLong;

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private static toBigInteger(Ljava/lang/Number;)Ljava/math/BigInteger;
    .locals 2

    .line 948
    instance-of v0, p0, Ljava/math/BigInteger;

    if-eqz v0, :cond_0

    check-cast p0, Ljava/math/BigInteger;

    return-object p0

    .line 949
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object p0

    return-object p0
.end method

.method public static valueOf(Ljava/lang/Number;)Lat/stefl/commons/math/BigFraction;
    .locals 3

    if-eqz p0, :cond_3

    .line 76
    instance-of v0, p0, Lat/stefl/commons/math/BigFraction;

    if-eqz v0, :cond_0

    check-cast p0, Lat/stefl/commons/math/BigFraction;

    return-object p0

    .line 77
    :cond_0
    invoke-static {p0}, Lat/stefl/commons/math/BigFraction;->isInt(Ljava/lang/Number;)Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Lat/stefl/commons/math/BigFraction;

    invoke-static {p0}, Lat/stefl/commons/math/BigFraction;->toBigInteger(Ljava/lang/Number;)Ljava/math/BigInteger;

    move-result-object p0

    sget-object v1, Ljava/math/BigInteger;->ONE:Ljava/math/BigInteger;

    sget-object v2, Lat/stefl/commons/math/BigFraction$Reduced;->YES:Lat/stefl/commons/math/BigFraction$Reduced;

    invoke-direct {v0, p0, v1, v2}, Lat/stefl/commons/math/BigFraction;-><init>(Ljava/math/BigInteger;Ljava/math/BigInteger;Lat/stefl/commons/math/BigFraction$Reduced;)V

    return-object v0

    .line 79
    :cond_1
    instance-of v0, p0, Ljava/math/BigDecimal;

    if-eqz v0, :cond_2

    check-cast p0, Ljava/math/BigDecimal;

    invoke-static {p0}, Lat/stefl/commons/math/BigFraction;->valueOfHelper(Ljava/math/BigDecimal;)Lat/stefl/commons/math/BigFraction;

    move-result-object p0

    return-object p0

    .line 80
    :cond_2
    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    invoke-static {v0, v1}, Lat/stefl/commons/math/BigFraction;->valueOfHelper(D)Lat/stefl/commons/math/BigFraction;

    move-result-object p0

    return-object p0

    .line 74
    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Null parameter."

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static valueOf(Ljava/lang/Number;Ljava/lang/Number;)Lat/stefl/commons/math/BigFraction;
    .locals 2

    if-eqz p0, :cond_4

    if-eqz p1, :cond_3

    .line 109
    invoke-static {p0}, Lat/stefl/commons/math/BigFraction;->isInt(Ljava/lang/Number;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Lat/stefl/commons/math/BigFraction;->isInt(Ljava/lang/Number;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Lat/stefl/commons/math/BigFraction;

    .line 110
    invoke-static {p0}, Lat/stefl/commons/math/BigFraction;->toBigInteger(Ljava/lang/Number;)Ljava/math/BigInteger;

    move-result-object p0

    invoke-static {p1}, Lat/stefl/commons/math/BigFraction;->toBigInteger(Ljava/lang/Number;)Ljava/math/BigInteger;

    move-result-object p1

    sget-object v1, Lat/stefl/commons/math/BigFraction$Reduced;->NO:Lat/stefl/commons/math/BigFraction$Reduced;

    invoke-direct {v0, p0, p1, v1}, Lat/stefl/commons/math/BigFraction;-><init>(Ljava/math/BigInteger;Ljava/math/BigInteger;Lat/stefl/commons/math/BigFraction$Reduced;)V

    return-object v0

    .line 111
    :cond_0
    invoke-static {p0}, Lat/stefl/commons/math/BigFraction;->isFloat(Ljava/lang/Number;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p1}, Lat/stefl/commons/math/BigFraction;->isFloat(Ljava/lang/Number;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 112
    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide p0

    .line 111
    invoke-static {v0, v1, p0, p1}, Lat/stefl/commons/math/BigFraction;->valueOfHelper(DD)Lat/stefl/commons/math/BigFraction;

    move-result-object p0

    return-object p0

    .line 113
    :cond_1
    instance-of v0, p0, Ljava/math/BigDecimal;

    if-eqz v0, :cond_2

    instance-of v0, p1, Ljava/math/BigDecimal;

    if-eqz v0, :cond_2

    .line 114
    check-cast p0, Ljava/math/BigDecimal;

    check-cast p1, Ljava/math/BigDecimal;

    invoke-static {p0, p1}, Lat/stefl/commons/math/BigFraction;->valueOfHelper(Ljava/math/BigDecimal;Ljava/math/BigDecimal;)Lat/stefl/commons/math/BigFraction;

    move-result-object p0

    return-object p0

    .line 116
    :cond_2
    invoke-static {p0}, Lat/stefl/commons/math/BigFraction;->valueOf(Ljava/lang/Number;)Lat/stefl/commons/math/BigFraction;

    move-result-object p0

    invoke-static {p1}, Lat/stefl/commons/math/BigFraction;->valueOf(Ljava/lang/Number;)Lat/stefl/commons/math/BigFraction;

    move-result-object p1

    invoke-virtual {p0, p1}, Lat/stefl/commons/math/BigFraction;->divide(Ljava/lang/Number;)Lat/stefl/commons/math/BigFraction;

    move-result-object p0

    return-object p0

    .line 106
    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Denominator is null."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 103
    :cond_4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Numerator is null."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lat/stefl/commons/math/BigFraction;
    .locals 4

    const/16 v0, 0x2f

    .line 132
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_0

    .line 134
    new-instance v0, Ljava/math/BigDecimal;

    invoke-direct {v0, p0}, Ljava/math/BigDecimal;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lat/stefl/commons/math/BigFraction;->valueOfHelper(Ljava/math/BigDecimal;)Lat/stefl/commons/math/BigFraction;

    move-result-object p0

    return-object p0

    .line 136
    :cond_0
    new-instance v1, Ljava/math/BigDecimal;

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/math/BigDecimal;-><init>(Ljava/lang/String;)V

    .line 137
    new-instance v2, Ljava/math/BigDecimal;

    add-int/lit8 v0, v0, 0x1

    .line 138
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    .line 137
    invoke-virtual {p0, v0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v2, p0}, Ljava/math/BigDecimal;-><init>(Ljava/lang/String;)V

    .line 139
    invoke-static {v1, v2}, Lat/stefl/commons/math/BigFraction;->valueOfHelper(Ljava/math/BigDecimal;Ljava/math/BigDecimal;)Lat/stefl/commons/math/BigFraction;

    move-result-object p0

    return-object p0
.end method

.method private static valueOfHelper(D)Lat/stefl/commons/math/BigFraction;
    .locals 6

    .line 693
    invoke-static {p0, p1}, Ljava/lang/Double;->isInfinite(D)Z

    move-result v0

    if-nez v0, :cond_5

    .line 695
    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_4

    const-wide/16 v0, 0x0

    cmpl-double v0, p0, v0

    if-nez v0, :cond_0

    .line 699
    sget-object p0, Lat/stefl/commons/math/BigFraction;->ZERO:Lat/stefl/commons/math/BigFraction;

    return-object p0

    .line 702
    :cond_0
    invoke-static {p0, p1}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide p0

    const/16 v0, 0x3f

    shr-long v0, p0, v0

    long-to-int v0, v0

    and-int/lit8 v0, v0, 0x1

    const/16 v1, 0x34

    shr-long v2, p0, v1

    long-to-int v2, v2

    and-int/lit16 v2, v2, 0x7ff

    add-int/lit16 v3, v2, -0x3ff

    const-wide v4, 0xfffffffffffffL

    and-long/2addr p0, v4

    const-wide/high16 v4, 0x10000000000000L

    add-long/2addr p0, v4

    .line 720
    invoke-static {p0, p1}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object p0

    .line 721
    sget-object p1, Ljava/math/BigInteger;->ONE:Ljava/math/BigInteger;

    if-le v3, v1, :cond_1

    add-int/lit16 v2, v2, -0x433

    .line 725
    invoke-virtual {p0, v2}, Ljava/math/BigInteger;->shiftLeft(I)Ljava/math/BigInteger;

    move-result-object p0

    goto :goto_0

    :cond_1
    if-ge v3, v1, :cond_2

    .line 738
    invoke-virtual {p0}, Ljava/math/BigInteger;->getLowestSetBit()I

    move-result v2

    sub-int/2addr v1, v3

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 745
    invoke-virtual {p0, v2}, Ljava/math/BigInteger;->shiftRight(I)Ljava/math/BigInteger;

    move-result-object p0

    sub-int/2addr v1, v2

    .line 746
    invoke-virtual {p1, v1}, Ljava/math/BigInteger;->shiftLeft(I)Ljava/math/BigInteger;

    move-result-object p1

    :cond_2
    :goto_0
    if-eqz v0, :cond_3

    .line 751
    invoke-virtual {p0}, Ljava/math/BigInteger;->negate()Ljava/math/BigInteger;

    move-result-object p0

    .line 754
    :cond_3
    new-instance v0, Lat/stefl/commons/math/BigFraction;

    sget-object v1, Lat/stefl/commons/math/BigFraction$Reduced;->YES:Lat/stefl/commons/math/BigFraction$Reduced;

    invoke-direct {v0, p0, p1, v1}, Lat/stefl/commons/math/BigFraction;-><init>(Ljava/math/BigInteger;Ljava/math/BigInteger;Lat/stefl/commons/math/BigFraction$Reduced;)V

    return-object v0

    .line 695
    :cond_4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "double val is NaN"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 693
    :cond_5
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "double val is infinite"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static valueOfHelper(DD)Lat/stefl/commons/math/BigFraction;
    .locals 3

    const-wide/16 v0, 0x0

    cmpl-double v2, p2, v0

    if-eqz v2, :cond_3

    cmpg-double v0, p2, v0

    if-gez v0, :cond_0

    neg-double p0, p0

    neg-double p2, p2

    .line 779
    :cond_0
    invoke-static {p0, p1}, Lat/stefl/commons/math/BigFraction;->valueOfHelper(D)Lat/stefl/commons/math/BigFraction;

    move-result-object p0

    .line 780
    invoke-static {p2, p3}, Lat/stefl/commons/math/BigFraction;->valueOfHelper(D)Lat/stefl/commons/math/BigFraction;

    move-result-object p1

    .line 802
    iget-object p2, p0, Lat/stefl/commons/math/BigFraction;->numerator:Ljava/math/BigInteger;

    iget-object p3, p1, Lat/stefl/commons/math/BigFraction;->numerator:Ljava/math/BigInteger;

    invoke-virtual {p2, p3}, Ljava/math/BigInteger;->gcd(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p2

    .line 803
    iget-object p3, p0, Lat/stefl/commons/math/BigFraction;->numerator:Ljava/math/BigInteger;

    invoke-virtual {p3, p2}, Ljava/math/BigInteger;->divide(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p3

    .line 804
    iget-object v0, p1, Lat/stefl/commons/math/BigFraction;->numerator:Ljava/math/BigInteger;

    invoke-virtual {v0, p2}, Ljava/math/BigInteger;->divide(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p2

    .line 806
    iget-object p0, p0, Lat/stefl/commons/math/BigFraction;->denominator:Ljava/math/BigInteger;

    invoke-virtual {p0}, Ljava/math/BigInteger;->getLowestSetBit()I

    move-result p0

    .line 807
    iget-object p1, p1, Lat/stefl/commons/math/BigFraction;->denominator:Ljava/math/BigInteger;

    invoke-virtual {p1}, Ljava/math/BigInteger;->getLowestSetBit()I

    move-result p1

    if-ge p0, p1, :cond_1

    sub-int/2addr p1, p0

    .line 810
    invoke-virtual {p3, p1}, Ljava/math/BigInteger;->shiftLeft(I)Ljava/math/BigInteger;

    move-result-object p3

    goto :goto_0

    :cond_1
    if-le p0, p1, :cond_2

    sub-int/2addr p0, p1

    .line 811
    invoke-virtual {p2, p0}, Ljava/math/BigInteger;->shiftLeft(I)Ljava/math/BigInteger;

    move-result-object p2

    .line 814
    :cond_2
    :goto_0
    new-instance p0, Lat/stefl/commons/math/BigFraction;

    sget-object p1, Lat/stefl/commons/math/BigFraction$Reduced;->YES:Lat/stefl/commons/math/BigFraction$Reduced;

    invoke-direct {p0, p3, p2, p1}, Lat/stefl/commons/math/BigFraction;-><init>(Ljava/math/BigInteger;Ljava/math/BigInteger;Lat/stefl/commons/math/BigFraction$Reduced;)V

    return-object p0

    .line 771
    :cond_3
    new-instance p0, Ljava/lang/ArithmeticException;

    const-string p1, "Divide by zero: fraction denominator is zero."

    invoke-direct {p0, p1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static valueOfHelper(Ljava/math/BigDecimal;)Lat/stefl/commons/math/BigFraction;
    .locals 7

    .line 822
    invoke-virtual {p0}, Ljava/math/BigDecimal;->unscaledValue()Ljava/math/BigInteger;

    move-result-object v0

    .line 823
    sget-object v1, Ljava/math/BigInteger;->ONE:Ljava/math/BigInteger;

    .line 830
    sget-object v2, Ljava/math/BigInteger;->ZERO:Ljava/math/BigInteger;

    invoke-virtual {v0, v2}, Ljava/math/BigInteger;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    sget-object p0, Lat/stefl/commons/math/BigFraction;->ZERO:Lat/stefl/commons/math/BigFraction;

    return-object p0

    .line 832
    :cond_0
    invoke-virtual {p0}, Ljava/math/BigDecimal;->scale()I

    move-result v2

    if-gez v2, :cond_1

    .line 833
    sget-object v2, Ljava/math/BigInteger;->TEN:Ljava/math/BigInteger;

    .line 834
    invoke-virtual {p0}, Ljava/math/BigDecimal;->scale()I

    move-result p0

    neg-int p0, p0

    invoke-virtual {v2, p0}, Ljava/math/BigInteger;->pow(I)Ljava/math/BigInteger;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v0

    goto :goto_1

    .line 835
    :cond_1
    invoke-virtual {p0}, Ljava/math/BigDecimal;->scale()I

    move-result v2

    if-lez v2, :cond_3

    .line 843
    invoke-virtual {p0}, Ljava/math/BigDecimal;->scale()I

    move-result v2

    invoke-virtual {v0}, Ljava/math/BigInteger;->getLowestSetBit()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 844
    invoke-virtual {v0, v2}, Ljava/math/BigInteger;->shiftRight(I)Ljava/math/BigInteger;

    move-result-object v0

    .line 845
    invoke-virtual {p0}, Ljava/math/BigDecimal;->scale()I

    move-result v3

    sub-int/2addr v3, v2

    invoke-virtual {v1, v3}, Ljava/math/BigInteger;->shiftLeft(I)Ljava/math/BigInteger;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    .line 853
    :goto_0
    invoke-virtual {p0}, Ljava/math/BigDecimal;->scale()I

    move-result v4

    if-ge v3, v4, :cond_2

    sget-object v4, Ljava/math/BigInteger;->ZERO:Ljava/math/BigInteger;

    sget-object v5, Lat/stefl/commons/math/BigFraction;->BIGINT_FIVE:Ljava/math/BigInteger;

    .line 855
    invoke-virtual {v0, v5}, Ljava/math/BigInteger;->divideAndRemainder(Ljava/math/BigInteger;)[Ljava/math/BigInteger;

    move-result-object v5

    const/4 v6, 0x1

    aget-object v6, v5, v6

    .line 854
    invoke-virtual {v4, v6}, Ljava/math/BigInteger;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 856
    aget-object v0, v5, v2

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 860
    :cond_2
    invoke-virtual {p0}, Ljava/math/BigDecimal;->scale()I

    move-result v2

    if-ge v3, v2, :cond_3

    sget-object v2, Lat/stefl/commons/math/BigFraction;->BIGINT_FIVE:Ljava/math/BigInteger;

    .line 861
    invoke-virtual {p0}, Ljava/math/BigDecimal;->scale()I

    move-result p0

    sub-int/2addr p0, v3

    invoke-virtual {v2, p0}, Ljava/math/BigInteger;->pow(I)Ljava/math/BigInteger;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v1

    .line 866
    :cond_3
    :goto_1
    new-instance p0, Lat/stefl/commons/math/BigFraction;

    sget-object v2, Lat/stefl/commons/math/BigFraction$Reduced;->YES:Lat/stefl/commons/math/BigFraction$Reduced;

    invoke-direct {p0, v0, v1, v2}, Lat/stefl/commons/math/BigFraction;-><init>(Ljava/math/BigInteger;Ljava/math/BigInteger;Lat/stefl/commons/math/BigFraction$Reduced;)V

    return-object p0
.end method

.method private static valueOfHelper(Ljava/math/BigDecimal;Ljava/math/BigDecimal;)Lat/stefl/commons/math/BigFraction;
    .locals 4

    .line 878
    invoke-virtual {p1}, Ljava/math/BigDecimal;->unscaledValue()Ljava/math/BigInteger;

    move-result-object v0

    sget-object v1, Ljava/math/BigInteger;->ZERO:Ljava/math/BigInteger;

    invoke-virtual {v0, v1}, Ljava/math/BigInteger;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 882
    invoke-virtual {p0}, Ljava/math/BigDecimal;->unscaledValue()Ljava/math/BigInteger;

    move-result-object v0

    .line 883
    invoke-virtual {p1}, Ljava/math/BigDecimal;->unscaledValue()Ljava/math/BigInteger;

    move-result-object v1

    .line 887
    invoke-virtual {p0}, Ljava/math/BigDecimal;->scale()I

    move-result v2

    invoke-virtual {p1}, Ljava/math/BigDecimal;->scale()I

    move-result v3

    if-le v2, v3, :cond_0

    sget-object v2, Ljava/math/BigInteger;->TEN:Ljava/math/BigInteger;

    .line 888
    invoke-virtual {p0}, Ljava/math/BigDecimal;->scale()I

    move-result p0

    .line 889
    invoke-virtual {p1}, Ljava/math/BigDecimal;->scale()I

    move-result p1

    sub-int/2addr p0, p1

    .line 888
    invoke-virtual {v2, p0}, Ljava/math/BigInteger;->pow(I)Ljava/math/BigInteger;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v1

    goto :goto_0

    .line 890
    :cond_0
    invoke-virtual {p0}, Ljava/math/BigDecimal;->scale()I

    move-result v2

    invoke-virtual {p1}, Ljava/math/BigDecimal;->scale()I

    move-result v3

    if-ge v2, v3, :cond_1

    sget-object v2, Ljava/math/BigInteger;->TEN:Ljava/math/BigInteger;

    .line 891
    invoke-virtual {p1}, Ljava/math/BigDecimal;->scale()I

    move-result p1

    .line 892
    invoke-virtual {p0}, Ljava/math/BigDecimal;->scale()I

    move-result p0

    sub-int/2addr p1, p0

    .line 891
    invoke-virtual {v2, p1}, Ljava/math/BigInteger;->pow(I)Ljava/math/BigInteger;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v0

    .line 895
    :cond_1
    :goto_0
    invoke-virtual {v0, v1}, Ljava/math/BigInteger;->gcd(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p0

    .line 896
    invoke-virtual {v0, p0}, Ljava/math/BigInteger;->divide(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p1

    .line 897
    invoke-virtual {v1, p0}, Ljava/math/BigInteger;->divide(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p0

    .line 899
    invoke-virtual {p0}, Ljava/math/BigInteger;->signum()I

    move-result v0

    if-gez v0, :cond_2

    .line 900
    invoke-virtual {p1}, Ljava/math/BigInteger;->negate()Ljava/math/BigInteger;

    move-result-object p1

    .line 901
    invoke-virtual {p0}, Ljava/math/BigInteger;->negate()Ljava/math/BigInteger;

    move-result-object p0

    .line 904
    :cond_2
    new-instance v0, Lat/stefl/commons/math/BigFraction;

    sget-object v1, Lat/stefl/commons/math/BigFraction$Reduced;->YES:Lat/stefl/commons/math/BigFraction$Reduced;

    invoke-direct {v0, p1, p0, v1}, Lat/stefl/commons/math/BigFraction;-><init>(Ljava/math/BigInteger;Ljava/math/BigInteger;Lat/stefl/commons/math/BigFraction$Reduced;)V

    return-object v0

    .line 878
    :cond_3
    new-instance p0, Ljava/lang/ArithmeticException;

    const-string p1, "Divide by zero: fraction denominator is zero."

    invoke-direct {p0, p1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public abs()Lat/stefl/commons/math/BigFraction;
    .locals 1

    .line 269
    invoke-virtual {p0}, Lat/stefl/commons/math/BigFraction;->signum()I

    move-result v0

    if-gez v0, :cond_0

    invoke-virtual {p0}, Lat/stefl/commons/math/BigFraction;->negate()Lat/stefl/commons/math/BigFraction;

    move-result-object v0

    return-object v0

    :cond_0
    return-object p0
.end method

.method public add(Ljava/lang/Number;)Lat/stefl/commons/math/BigFraction;
    .locals 4

    if-eqz p1, :cond_1

    .line 149
    invoke-static {p1}, Lat/stefl/commons/math/BigFraction;->isInt(Ljava/lang/Number;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 151
    new-instance v0, Lat/stefl/commons/math/BigFraction;

    iget-object v1, p0, Lat/stefl/commons/math/BigFraction;->numerator:Ljava/math/BigInteger;

    iget-object v2, p0, Lat/stefl/commons/math/BigFraction;->denominator:Ljava/math/BigInteger;

    .line 152
    invoke-static {p1}, Lat/stefl/commons/math/BigFraction;->toBigInteger(Ljava/lang/Number;)Ljava/math/BigInteger;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p1

    .line 151
    invoke-virtual {v1, p1}, Ljava/math/BigInteger;->add(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p1

    iget-object v1, p0, Lat/stefl/commons/math/BigFraction;->denominator:Ljava/math/BigInteger;

    sget-object v2, Lat/stefl/commons/math/BigFraction$Reduced;->YES:Lat/stefl/commons/math/BigFraction$Reduced;

    invoke-direct {v0, p1, v1, v2}, Lat/stefl/commons/math/BigFraction;-><init>(Ljava/math/BigInteger;Ljava/math/BigInteger;Lat/stefl/commons/math/BigFraction$Reduced;)V

    return-object v0

    .line 154
    :cond_0
    invoke-static {p1}, Lat/stefl/commons/math/BigFraction;->valueOf(Ljava/lang/Number;)Lat/stefl/commons/math/BigFraction;

    move-result-object p1

    .line 157
    new-instance v0, Lat/stefl/commons/math/BigFraction;

    iget-object v1, p0, Lat/stefl/commons/math/BigFraction;->numerator:Ljava/math/BigInteger;

    iget-object v2, p1, Lat/stefl/commons/math/BigFraction;->denominator:Ljava/math/BigInteger;

    invoke-virtual {v1, v2}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v1

    iget-object v2, p0, Lat/stefl/commons/math/BigFraction;->denominator:Ljava/math/BigInteger;

    iget-object v3, p1, Lat/stefl/commons/math/BigFraction;->numerator:Ljava/math/BigInteger;

    .line 158
    invoke-virtual {v2, v3}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v2

    .line 157
    invoke-virtual {v1, v2}, Ljava/math/BigInteger;->add(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v1

    iget-object v2, p0, Lat/stefl/commons/math/BigFraction;->denominator:Ljava/math/BigInteger;

    iget-object p1, p1, Lat/stefl/commons/math/BigFraction;->denominator:Ljava/math/BigInteger;

    .line 159
    invoke-virtual {v2, p1}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p1

    sget-object v2, Lat/stefl/commons/math/BigFraction$Reduced;->NO:Lat/stefl/commons/math/BigFraction$Reduced;

    invoke-direct {v0, v1, p1, v2}, Lat/stefl/commons/math/BigFraction;-><init>(Ljava/math/BigInteger;Ljava/math/BigInteger;Lat/stefl/commons/math/BigFraction$Reduced;)V

    return-object v0

    .line 147
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Null argument"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public byteValue()B
    .locals 4

    const-wide/16 v0, 0x7f

    .line 656
    invoke-virtual {p0}, Lat/stefl/commons/math/BigFraction;->longValue()J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    const-wide/16 v2, -0x80

    .line 655
    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    int-to-byte v0, v0

    return v0
.end method

.method public compareTo(Lat/stefl/commons/math/BigFraction;)I
    .locals 2

    if-eqz p1, :cond_2

    .line 443
    invoke-virtual {p0}, Lat/stefl/commons/math/BigFraction;->signum()I

    move-result v0

    invoke-virtual {p1}, Lat/stefl/commons/math/BigFraction;->signum()I

    move-result v1

    if-eq v0, v1, :cond_0

    invoke-virtual {p0}, Lat/stefl/commons/math/BigFraction;->signum()I

    move-result v0

    invoke-virtual {p1}, Lat/stefl/commons/math/BigFraction;->signum()I

    move-result p1

    sub-int/2addr v0, p1

    return v0

    .line 446
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/math/BigFraction;->denominator:Ljava/math/BigInteger;

    iget-object v1, p1, Lat/stefl/commons/math/BigFraction;->denominator:Ljava/math/BigInteger;

    invoke-virtual {v0, v1}, Ljava/math/BigInteger;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lat/stefl/commons/math/BigFraction;->numerator:Ljava/math/BigInteger;

    iget-object p1, p1, Lat/stefl/commons/math/BigFraction;->numerator:Ljava/math/BigInteger;

    .line 447
    invoke-virtual {v0, p1}, Ljava/math/BigInteger;->compareTo(Ljava/math/BigInteger;)I

    move-result p1

    return p1

    .line 451
    :cond_1
    iget-object v0, p0, Lat/stefl/commons/math/BigFraction;->numerator:Ljava/math/BigInteger;

    iget-object v1, p1, Lat/stefl/commons/math/BigFraction;->denominator:Ljava/math/BigInteger;

    invoke-virtual {v0, v1}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v0

    iget-object v1, p0, Lat/stefl/commons/math/BigFraction;->denominator:Ljava/math/BigInteger;

    iget-object p1, p1, Lat/stefl/commons/math/BigFraction;->numerator:Ljava/math/BigInteger;

    .line 452
    invoke-virtual {v1, p1}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p1

    .line 451
    invoke-virtual {v0, p1}, Ljava/math/BigInteger;->compareTo(Ljava/math/BigInteger;)I

    move-result p1

    return p1

    .line 440
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Null argument"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public compareTo(Ljava/lang/Number;)I
    .locals 0

    .line 461
    invoke-static {p1}, Lat/stefl/commons/math/BigFraction;->valueOf(Ljava/lang/Number;)Lat/stefl/commons/math/BigFraction;

    move-result-object p1

    invoke-virtual {p0, p1}, Lat/stefl/commons/math/BigFraction;->compareTo(Lat/stefl/commons/math/BigFraction;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 21
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p0, p1}, Lat/stefl/commons/math/BigFraction;->compareTo(Ljava/lang/Number;)I

    move-result p1

    return p1
.end method

.method public complement()Lat/stefl/commons/math/BigFraction;
    .locals 4

    .line 254
    new-instance v0, Lat/stefl/commons/math/BigFraction;

    iget-object v1, p0, Lat/stefl/commons/math/BigFraction;->denominator:Ljava/math/BigInteger;

    iget-object v2, p0, Lat/stefl/commons/math/BigFraction;->numerator:Ljava/math/BigInteger;

    invoke-virtual {v1, v2}, Ljava/math/BigInteger;->subtract(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v1

    iget-object v2, p0, Lat/stefl/commons/math/BigFraction;->denominator:Ljava/math/BigInteger;

    sget-object v3, Lat/stefl/commons/math/BigFraction$Reduced;->YES:Lat/stefl/commons/math/BigFraction$Reduced;

    invoke-direct {v0, v1, v2, v3}, Lat/stefl/commons/math/BigFraction;-><init>(Ljava/math/BigInteger;Ljava/math/BigInteger;Lat/stefl/commons/math/BigFraction$Reduced;)V

    return-object v0
.end method

.method public divide(Ljava/lang/Number;)Lat/stefl/commons/math/BigFraction;
    .locals 3

    if-eqz p1, :cond_1

    .line 205
    invoke-static {p1}, Lat/stefl/commons/math/BigFraction;->valueOf(Ljava/lang/Number;)Lat/stefl/commons/math/BigFraction;

    move-result-object p1

    .line 207
    iget-object v0, p1, Lat/stefl/commons/math/BigFraction;->numerator:Ljava/math/BigInteger;

    sget-object v1, Ljava/math/BigInteger;->ZERO:Ljava/math/BigInteger;

    invoke-virtual {v0, v1}, Ljava/math/BigInteger;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 211
    new-instance v0, Lat/stefl/commons/math/BigFraction;

    iget-object v1, p0, Lat/stefl/commons/math/BigFraction;->numerator:Ljava/math/BigInteger;

    iget-object v2, p1, Lat/stefl/commons/math/BigFraction;->denominator:Ljava/math/BigInteger;

    invoke-virtual {v1, v2}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v1

    iget-object v2, p0, Lat/stefl/commons/math/BigFraction;->denominator:Ljava/math/BigInteger;

    iget-object p1, p1, Lat/stefl/commons/math/BigFraction;->numerator:Ljava/math/BigInteger;

    .line 212
    invoke-virtual {v2, p1}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p1

    sget-object v2, Lat/stefl/commons/math/BigFraction$Reduced;->NO:Lat/stefl/commons/math/BigFraction$Reduced;

    invoke-direct {v0, v1, p1, v2}, Lat/stefl/commons/math/BigFraction;-><init>(Ljava/math/BigInteger;Ljava/math/BigInteger;Lat/stefl/commons/math/BigFraction$Reduced;)V

    return-object v0

    .line 207
    :cond_0
    new-instance p1, Ljava/lang/ArithmeticException;

    const-string v0, "Divide by zero"

    invoke-direct {p1, v0}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 203
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Null argument"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public doubleValue()D
    .locals 2

    .line 668
    sget-object v0, Ljava/math/MathContext;->DECIMAL64:Ljava/math/MathContext;

    invoke-virtual {v0}, Ljava/math/MathContext;->getPrecision()I

    move-result v0

    add-int/lit8 v0, v0, 0x2

    invoke-virtual {p0, v0}, Lat/stefl/commons/math/BigFraction;->toBigDecimal(I)Ljava/math/BigDecimal;

    move-result-object v0

    .line 669
    invoke-virtual {v0}, Ljava/math/BigDecimal;->doubleValue()D

    move-result-wide v0

    return-wide v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    .line 411
    :cond_0
    instance-of v1, p1, Lat/stefl/commons/math/BigFraction;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 413
    :cond_1
    check-cast p1, Lat/stefl/commons/math/BigFraction;

    .line 414
    iget-object v1, p0, Lat/stefl/commons/math/BigFraction;->numerator:Ljava/math/BigInteger;

    iget-object v3, p1, Lat/stefl/commons/math/BigFraction;->numerator:Ljava/math/BigInteger;

    invoke-virtual {v1, v3}, Ljava/math/BigInteger;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lat/stefl/commons/math/BigFraction;->denominator:Ljava/math/BigInteger;

    iget-object p1, p1, Lat/stefl/commons/math/BigFraction;->denominator:Ljava/math/BigInteger;

    .line 415
    invoke-virtual {v1, p1}, Ljava/math/BigInteger;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    return v0

    :cond_2
    return v2
.end method

.method public equalsNumber(Ljava/lang/Number;)Z
    .locals 0

    .line 423
    invoke-static {p1}, Lat/stefl/commons/math/BigFraction;->valueOf(Ljava/lang/Number;)Lat/stefl/commons/math/BigFraction;

    move-result-object p1

    invoke-virtual {p0, p1}, Lat/stefl/commons/math/BigFraction;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public floatValue()F
    .locals 1

    .line 681
    sget-object v0, Ljava/math/MathContext;->DECIMAL32:Ljava/math/MathContext;

    invoke-virtual {v0}, Ljava/math/MathContext;->getPrecision()I

    move-result v0

    add-int/lit8 v0, v0, 0x2

    invoke-virtual {p0, v0}, Lat/stefl/commons/math/BigFraction;->toBigDecimal(I)Ljava/math/BigDecimal;

    move-result-object v0

    .line 682
    invoke-virtual {v0}, Ljava/math/BigDecimal;->floatValue()F

    move-result v0

    return v0
.end method

.method public final getDenominator()Ljava/math/BigInteger;
    .locals 1

    .line 33
    iget-object v0, p0, Lat/stefl/commons/math/BigFraction;->denominator:Ljava/math/BigInteger;

    return-object v0
.end method

.method public final getNumerator()Ljava/math/BigInteger;
    .locals 1

    .line 29
    iget-object v0, p0, Lat/stefl/commons/math/BigFraction;->numerator:Ljava/math/BigInteger;

    return-object v0
.end method

.method public hashCode()I
    .locals 2

    .line 432
    iget-object v0, p0, Lat/stefl/commons/math/BigFraction;->numerator:Ljava/math/BigInteger;

    invoke-virtual {v0}, Ljava/math/BigInteger;->hashCode()I

    move-result v0

    add-int/lit8 v0, v0, 0x1f

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lat/stefl/commons/math/BigFraction;->denominator:Ljava/math/BigInteger;

    invoke-virtual {v1}, Ljava/math/BigInteger;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public intValue()I
    .locals 4

    const-wide/32 v0, 0x7fffffff

    .line 632
    invoke-virtual {p0}, Lat/stefl/commons/math/BigFraction;->longValue()J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    const-wide/32 v2, -0x80000000

    .line 631
    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    return v0
.end method

.method public longValue()J
    .locals 2

    .line 617
    sget-object v0, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    invoke-virtual {p0, v0}, Lat/stefl/commons/math/BigFraction;->round(Ljava/math/RoundingMode;)Ljava/math/BigInteger;

    move-result-object v0

    .line 618
    sget-object v1, Lat/stefl/commons/math/BigFraction;->BIGINT_MAX_LONG:Ljava/math/BigInteger;

    invoke-virtual {v0, v1}, Ljava/math/BigInteger;->compareTo(Ljava/math/BigInteger;)I

    move-result v1

    if-lez v1, :cond_0

    const-wide v0, 0x7fffffffffffffffL

    return-wide v0

    .line 619
    :cond_0
    sget-object v1, Lat/stefl/commons/math/BigFraction;->BIGINT_MIN_LONG:Ljava/math/BigInteger;

    invoke-virtual {v0, v1}, Ljava/math/BigInteger;->compareTo(Ljava/math/BigInteger;)I

    move-result v1

    if-gez v1, :cond_1

    const-wide/high16 v0, -0x8000000000000000L

    return-wide v0

    .line 620
    :cond_1
    invoke-virtual {v0}, Ljava/math/BigInteger;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public max(Lat/stefl/commons/math/BigFraction;)Lat/stefl/commons/math/BigFraction;
    .locals 1

    if-eqz p1, :cond_1

    .line 488
    invoke-virtual {p0, p1}, Lat/stefl/commons/math/BigFraction;->compareTo(Lat/stefl/commons/math/BigFraction;)I

    move-result v0

    if-ltz v0, :cond_0

    return-object p0

    :cond_0
    return-object p1

    .line 486
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Null argument"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public max(Ljava/lang/Number;)Ljava/lang/Number;
    .locals 1

    if-eqz p1, :cond_1

    .line 497
    invoke-virtual {p0, p1}, Lat/stefl/commons/math/BigFraction;->compareTo(Ljava/lang/Number;)I

    move-result v0

    if-ltz v0, :cond_0

    return-object p0

    :cond_0
    return-object p1

    .line 495
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Null argument"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public min(Lat/stefl/commons/math/BigFraction;)Lat/stefl/commons/math/BigFraction;
    .locals 1

    if-eqz p1, :cond_1

    .line 470
    invoke-virtual {p0, p1}, Lat/stefl/commons/math/BigFraction;->compareTo(Lat/stefl/commons/math/BigFraction;)I

    move-result v0

    if-gtz v0, :cond_0

    return-object p0

    :cond_0
    return-object p1

    .line 468
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Null argument"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public min(Ljava/lang/Number;)Ljava/lang/Number;
    .locals 1

    if-eqz p1, :cond_1

    .line 479
    invoke-virtual {p0, p1}, Lat/stefl/commons/math/BigFraction;->compareTo(Ljava/lang/Number;)I

    move-result v0

    if-gtz v0, :cond_0

    return-object p0

    :cond_0
    return-object p1

    .line 477
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Null argument"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public multiply(Ljava/lang/Number;)Lat/stefl/commons/math/BigFraction;
    .locals 3

    if-eqz p1, :cond_0

    .line 189
    invoke-static {p1}, Lat/stefl/commons/math/BigFraction;->valueOf(Ljava/lang/Number;)Lat/stefl/commons/math/BigFraction;

    move-result-object p1

    .line 192
    new-instance v0, Lat/stefl/commons/math/BigFraction;

    iget-object v1, p0, Lat/stefl/commons/math/BigFraction;->numerator:Ljava/math/BigInteger;

    iget-object v2, p1, Lat/stefl/commons/math/BigFraction;->numerator:Ljava/math/BigInteger;

    invoke-virtual {v1, v2}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v1

    iget-object v2, p0, Lat/stefl/commons/math/BigFraction;->denominator:Ljava/math/BigInteger;

    iget-object p1, p1, Lat/stefl/commons/math/BigFraction;->denominator:Ljava/math/BigInteger;

    .line 193
    invoke-virtual {v2, p1}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p1

    sget-object v2, Lat/stefl/commons/math/BigFraction$Reduced;->NO:Lat/stefl/commons/math/BigFraction$Reduced;

    invoke-direct {v0, v1, p1, v2}, Lat/stefl/commons/math/BigFraction;-><init>(Ljava/math/BigInteger;Ljava/math/BigInteger;Lat/stefl/commons/math/BigFraction$Reduced;)V

    return-object v0

    .line 187
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Null argument"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public negate()Lat/stefl/commons/math/BigFraction;
    .locals 4

    .line 262
    new-instance v0, Lat/stefl/commons/math/BigFraction;

    iget-object v1, p0, Lat/stefl/commons/math/BigFraction;->numerator:Ljava/math/BigInteger;

    invoke-virtual {v1}, Ljava/math/BigInteger;->negate()Ljava/math/BigInteger;

    move-result-object v1

    iget-object v2, p0, Lat/stefl/commons/math/BigFraction;->denominator:Ljava/math/BigInteger;

    sget-object v3, Lat/stefl/commons/math/BigFraction$Reduced;->YES:Lat/stefl/commons/math/BigFraction$Reduced;

    invoke-direct {v0, v1, v2, v3}, Lat/stefl/commons/math/BigFraction;-><init>(Ljava/math/BigInteger;Ljava/math/BigInteger;Lat/stefl/commons/math/BigFraction$Reduced;)V

    return-object v0
.end method

.method public pow(I)Lat/stefl/commons/math/BigFraction;
    .locals 3

    if-gez p1, :cond_1

    .line 224
    iget-object v0, p0, Lat/stefl/commons/math/BigFraction;->numerator:Ljava/math/BigInteger;

    sget-object v1, Ljava/math/BigInteger;->ZERO:Ljava/math/BigInteger;

    invoke-virtual {v0, v1}, Ljava/math/BigInteger;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/ArithmeticException;

    const-string v0, "Divide by zero: raising zero to negative exponent."

    invoke-direct {p1, v0}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    if-nez p1, :cond_2

    .line 227
    sget-object p1, Lat/stefl/commons/math/BigFraction;->ONE:Lat/stefl/commons/math/BigFraction;

    return-object p1

    :cond_2
    const/4 v0, 0x1

    if-ne p1, v0, :cond_3

    return-object p0

    :cond_3
    if-lez p1, :cond_4

    .line 229
    new-instance v0, Lat/stefl/commons/math/BigFraction;

    iget-object v1, p0, Lat/stefl/commons/math/BigFraction;->numerator:Ljava/math/BigInteger;

    invoke-virtual {v1, p1}, Ljava/math/BigInteger;->pow(I)Ljava/math/BigInteger;

    move-result-object v1

    iget-object v2, p0, Lat/stefl/commons/math/BigFraction;->denominator:Ljava/math/BigInteger;

    .line 230
    invoke-virtual {v2, p1}, Ljava/math/BigInteger;->pow(I)Ljava/math/BigInteger;

    move-result-object p1

    sget-object v2, Lat/stefl/commons/math/BigFraction$Reduced;->YES:Lat/stefl/commons/math/BigFraction$Reduced;

    invoke-direct {v0, v1, p1, v2}, Lat/stefl/commons/math/BigFraction;-><init>(Ljava/math/BigInteger;Ljava/math/BigInteger;Lat/stefl/commons/math/BigFraction$Reduced;)V

    return-object v0

    .line 231
    :cond_4
    new-instance v0, Lat/stefl/commons/math/BigFraction;

    iget-object v1, p0, Lat/stefl/commons/math/BigFraction;->denominator:Ljava/math/BigInteger;

    neg-int p1, p1

    invoke-virtual {v1, p1}, Ljava/math/BigInteger;->pow(I)Ljava/math/BigInteger;

    move-result-object v1

    iget-object v2, p0, Lat/stefl/commons/math/BigFraction;->numerator:Ljava/math/BigInteger;

    .line 232
    invoke-virtual {v2, p1}, Ljava/math/BigInteger;->pow(I)Ljava/math/BigInteger;

    move-result-object p1

    sget-object v2, Lat/stefl/commons/math/BigFraction$Reduced;->YES:Lat/stefl/commons/math/BigFraction$Reduced;

    invoke-direct {v0, v1, p1, v2}, Lat/stefl/commons/math/BigFraction;-><init>(Ljava/math/BigInteger;Ljava/math/BigInteger;Lat/stefl/commons/math/BigFraction$Reduced;)V

    return-object v0
.end method

.method public reciprocal()Lat/stefl/commons/math/BigFraction;
    .locals 4

    .line 242
    iget-object v0, p0, Lat/stefl/commons/math/BigFraction;->numerator:Ljava/math/BigInteger;

    sget-object v1, Ljava/math/BigInteger;->ZERO:Ljava/math/BigInteger;

    invoke-virtual {v0, v1}, Ljava/math/BigInteger;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 245
    new-instance v0, Lat/stefl/commons/math/BigFraction;

    iget-object v1, p0, Lat/stefl/commons/math/BigFraction;->denominator:Ljava/math/BigInteger;

    iget-object v2, p0, Lat/stefl/commons/math/BigFraction;->numerator:Ljava/math/BigInteger;

    sget-object v3, Lat/stefl/commons/math/BigFraction$Reduced;->YES:Lat/stefl/commons/math/BigFraction$Reduced;

    invoke-direct {v0, v1, v2, v3}, Lat/stefl/commons/math/BigFraction;-><init>(Ljava/math/BigInteger;Ljava/math/BigInteger;Lat/stefl/commons/math/BigFraction$Reduced;)V

    return-object v0

    .line 242
    :cond_0
    new-instance v0, Ljava/lang/ArithmeticException;

    const-string v1, "Divide by zero: reciprocal of zero."

    invoke-direct {v0, v1}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public round()Ljava/math/BigInteger;
    .locals 1

    .line 284
    sget-object v0, Ljava/math/RoundingMode;->HALF_UP:Ljava/math/RoundingMode;

    invoke-virtual {p0, v0}, Lat/stefl/commons/math/BigFraction;->round(Ljava/math/RoundingMode;)Ljava/math/BigInteger;

    move-result-object v0

    return-object v0
.end method

.method public round(Ljava/math/RoundingMode;)Ljava/math/BigInteger;
    .locals 6

    .line 298
    iget-object v0, p0, Lat/stefl/commons/math/BigFraction;->denominator:Ljava/math/BigInteger;

    sget-object v1, Ljava/math/BigInteger;->ONE:Ljava/math/BigInteger;

    invoke-virtual {v0, v1}, Ljava/math/BigInteger;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p1, p0, Lat/stefl/commons/math/BigFraction;->numerator:Ljava/math/BigInteger;

    return-object p1

    .line 301
    :cond_0
    sget-object v0, Ljava/math/RoundingMode;->UNNECESSARY:Ljava/math/RoundingMode;

    if-eq p1, v0, :cond_10

    .line 304
    sget-object v0, Ljava/math/RoundingMode;->HALF_UP:Ljava/math/RoundingMode;

    sget-object v1, Ljava/math/RoundingMode;->HALF_DOWN:Ljava/math/RoundingMode;

    sget-object v2, Ljava/math/RoundingMode;->HALF_EVEN:Ljava/math/RoundingMode;

    invoke-static {v0, v1, v2}, Ljava/util/EnumSet;->of(Ljava/lang/Enum;Ljava/lang/Enum;Ljava/lang/Enum;)Ljava/util/EnumSet;

    move-result-object v0

    .line 315
    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    iget-object v1, p0, Lat/stefl/commons/math/BigFraction;->denominator:Ljava/math/BigInteger;

    sget-object v4, Lat/stefl/commons/math/BigFraction;->BIGINT_TWO:Ljava/math/BigInteger;

    .line 316
    invoke-virtual {v1, v4}, Ljava/math/BigInteger;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 317
    iget-object v1, p0, Lat/stefl/commons/math/BigFraction;->numerator:Ljava/math/BigInteger;

    iget-object v4, p0, Lat/stefl/commons/math/BigFraction;->denominator:Ljava/math/BigInteger;

    invoke-virtual {v1, v4}, Ljava/math/BigInteger;->divideAndRemainder(Ljava/math/BigInteger;)[Ljava/math/BigInteger;

    move-result-object v1

    .line 318
    aget-object v4, v1, v3

    .line 319
    aget-object v1, v1, v2

    goto :goto_0

    .line 321
    :cond_1
    iget-object v1, p0, Lat/stefl/commons/math/BigFraction;->numerator:Ljava/math/BigInteger;

    iget-object v4, p0, Lat/stefl/commons/math/BigFraction;->denominator:Ljava/math/BigInteger;

    invoke-virtual {v1, v4}, Ljava/math/BigInteger;->divide(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v4

    const/4 v1, 0x0

    .line 325
    :goto_0
    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 329
    iget-object v0, p0, Lat/stefl/commons/math/BigFraction;->denominator:Ljava/math/BigInteger;

    sget-object v5, Lat/stefl/commons/math/BigFraction;->BIGINT_TWO:Ljava/math/BigInteger;

    invoke-virtual {v0, v5}, Ljava/math/BigInteger;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 330
    sget-object v0, Ljava/math/RoundingMode;->HALF_UP:Ljava/math/RoundingMode;

    if-eq p1, v0, :cond_3

    sget-object v0, Ljava/math/RoundingMode;->HALF_EVEN:Ljava/math/RoundingMode;

    if-ne p1, v0, :cond_2

    .line 332
    invoke-virtual {v4, v3}, Ljava/math/BigInteger;->testBit(I)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_1

    .line 335
    :cond_2
    sget-object p1, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    goto :goto_2

    .line 333
    :cond_3
    :goto_1
    sget-object p1, Ljava/math/RoundingMode;->UP:Ljava/math/RoundingMode;

    goto :goto_2

    .line 337
    :cond_4
    invoke-virtual {v1}, Ljava/math/BigInteger;->abs()Ljava/math/BigInteger;

    move-result-object p1

    iget-object v0, p0, Lat/stefl/commons/math/BigFraction;->denominator:Ljava/math/BigInteger;

    invoke-virtual {v0, v2}, Ljava/math/BigInteger;->shiftRight(I)Ljava/math/BigInteger;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/math/BigInteger;->compareTo(Ljava/math/BigInteger;)I

    move-result p1

    if-gtz p1, :cond_5

    .line 339
    sget-object p1, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    goto :goto_2

    .line 341
    :cond_5
    sget-object p1, Ljava/math/RoundingMode;->UP:Ljava/math/RoundingMode;

    .line 346
    :cond_6
    :goto_2
    sget-object v0, Ljava/math/RoundingMode;->CEILING:Ljava/math/RoundingMode;

    if-eq p1, v0, :cond_7

    sget-object v0, Ljava/math/RoundingMode;->FLOOR:Ljava/math/RoundingMode;

    if-ne p1, v0, :cond_b

    .line 351
    :cond_7
    iget-object v0, p0, Lat/stefl/commons/math/BigFraction;->numerator:Ljava/math/BigInteger;

    invoke-virtual {v0}, Ljava/math/BigInteger;->signum()I

    move-result v0

    if-lez v0, :cond_9

    .line 352
    sget-object v0, Ljava/math/RoundingMode;->CEILING:Ljava/math/RoundingMode;

    if-ne p1, v0, :cond_8

    sget-object p1, Ljava/math/RoundingMode;->UP:Ljava/math/RoundingMode;

    goto :goto_3

    .line 353
    :cond_8
    sget-object p1, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    goto :goto_3

    .line 355
    :cond_9
    sget-object v0, Ljava/math/RoundingMode;->CEILING:Ljava/math/RoundingMode;

    if-ne p1, v0, :cond_a

    sget-object p1, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    goto :goto_3

    .line 356
    :cond_a
    sget-object p1, Ljava/math/RoundingMode;->UP:Ljava/math/RoundingMode;

    .line 362
    :cond_b
    :goto_3
    sget-object v0, Ljava/math/RoundingMode;->UP:Ljava/math/RoundingMode;

    if-eq p1, v0, :cond_d

    sget-object v0, Ljava/math/RoundingMode;->DOWN:Ljava/math/RoundingMode;

    if-ne p1, v0, :cond_c

    goto :goto_4

    .line 363
    :cond_c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unsupported rounding mode: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 366
    :cond_d
    :goto_4
    sget-object v0, Ljava/math/RoundingMode;->UP:Ljava/math/RoundingMode;

    if-ne p1, v0, :cond_f

    .line 367
    iget-object p1, p0, Lat/stefl/commons/math/BigFraction;->numerator:Ljava/math/BigInteger;

    invoke-virtual {p1}, Ljava/math/BigInteger;->signum()I

    move-result p1

    if-lez p1, :cond_e

    sget-object p1, Ljava/math/BigInteger;->ONE:Ljava/math/BigInteger;

    invoke-virtual {v4, p1}, Ljava/math/BigInteger;->add(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p1

    return-object p1

    .line 368
    :cond_e
    sget-object p1, Ljava/math/BigInteger;->ONE:Ljava/math/BigInteger;

    invoke-virtual {v4, p1}, Ljava/math/BigInteger;->subtract(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p1

    return-object p1

    :cond_f
    return-object v4

    .line 301
    :cond_10
    new-instance p1, Ljava/lang/ArithmeticException;

    const-string v0, "Rounding necessary"

    invoke-direct {p1, v0}, Ljava/lang/ArithmeticException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public shortValue()S
    .locals 4

    const-wide/16 v0, 0x7fff

    .line 644
    invoke-virtual {p0}, Lat/stefl/commons/math/BigFraction;->longValue()J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    const-wide/16 v2, -0x8000

    .line 643
    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    int-to-short v0, v0

    return v0
.end method

.method public signum()I
    .locals 1

    .line 276
    iget-object v0, p0, Lat/stefl/commons/math/BigFraction;->numerator:Ljava/math/BigInteger;

    invoke-virtual {v0}, Ljava/math/BigInteger;->signum()I

    move-result v0

    return v0
.end method

.method public subtract(Ljava/lang/Number;)Lat/stefl/commons/math/BigFraction;
    .locals 4

    if-eqz p1, :cond_1

    .line 169
    invoke-static {p1}, Lat/stefl/commons/math/BigFraction;->isInt(Ljava/lang/Number;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 171
    new-instance v0, Lat/stefl/commons/math/BigFraction;

    iget-object v1, p0, Lat/stefl/commons/math/BigFraction;->numerator:Ljava/math/BigInteger;

    iget-object v2, p0, Lat/stefl/commons/math/BigFraction;->denominator:Ljava/math/BigInteger;

    .line 172
    invoke-static {p1}, Lat/stefl/commons/math/BigFraction;->toBigInteger(Ljava/lang/Number;)Ljava/math/BigInteger;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p1

    .line 171
    invoke-virtual {v1, p1}, Ljava/math/BigInteger;->subtract(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p1

    iget-object v1, p0, Lat/stefl/commons/math/BigFraction;->denominator:Ljava/math/BigInteger;

    sget-object v2, Lat/stefl/commons/math/BigFraction$Reduced;->YES:Lat/stefl/commons/math/BigFraction$Reduced;

    invoke-direct {v0, p1, v1, v2}, Lat/stefl/commons/math/BigFraction;-><init>(Ljava/math/BigInteger;Ljava/math/BigInteger;Lat/stefl/commons/math/BigFraction$Reduced;)V

    return-object v0

    .line 174
    :cond_0
    invoke-static {p1}, Lat/stefl/commons/math/BigFraction;->valueOf(Ljava/lang/Number;)Lat/stefl/commons/math/BigFraction;

    move-result-object p1

    .line 177
    new-instance v0, Lat/stefl/commons/math/BigFraction;

    iget-object v1, p0, Lat/stefl/commons/math/BigFraction;->numerator:Ljava/math/BigInteger;

    iget-object v2, p1, Lat/stefl/commons/math/BigFraction;->denominator:Ljava/math/BigInteger;

    invoke-virtual {v1, v2}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v1

    iget-object v2, p0, Lat/stefl/commons/math/BigFraction;->denominator:Ljava/math/BigInteger;

    iget-object v3, p1, Lat/stefl/commons/math/BigFraction;->numerator:Ljava/math/BigInteger;

    .line 178
    invoke-virtual {v2, v3}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v2

    .line 177
    invoke-virtual {v1, v2}, Ljava/math/BigInteger;->subtract(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v1

    iget-object v2, p0, Lat/stefl/commons/math/BigFraction;->denominator:Ljava/math/BigInteger;

    iget-object p1, p1, Lat/stefl/commons/math/BigFraction;->denominator:Ljava/math/BigInteger;

    .line 179
    invoke-virtual {v2, p1}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object p1

    sget-object v2, Lat/stefl/commons/math/BigFraction$Reduced;->NO:Lat/stefl/commons/math/BigFraction$Reduced;

    invoke-direct {v0, v1, p1, v2}, Lat/stefl/commons/math/BigFraction;-><init>(Ljava/math/BigInteger;Ljava/math/BigInteger;Lat/stefl/commons/math/BigFraction$Reduced;)V

    return-object v0

    .line 167
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Null argument"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public toBigDecimal()Ljava/math/BigDecimal;
    .locals 8

    .line 524
    iget-object v0, p0, Lat/stefl/commons/math/BigFraction;->denominator:Ljava/math/BigInteger;

    invoke-virtual {v0}, Ljava/math/BigInteger;->getLowestSetBit()I

    move-result v0

    .line 525
    iget-object v1, p0, Lat/stefl/commons/math/BigFraction;->denominator:Ljava/math/BigInteger;

    invoke-virtual {v1, v0}, Ljava/math/BigInteger;->shiftRight(I)Ljava/math/BigInteger;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    .line 531
    :goto_0
    sget-object v4, Ljava/math/BigInteger;->ZERO:Ljava/math/BigInteger;

    sget-object v5, Lat/stefl/commons/math/BigFraction;->BIGINT_FIVE:Ljava/math/BigInteger;

    .line 532
    invoke-virtual {v1, v5}, Ljava/math/BigInteger;->divideAndRemainder(Ljava/math/BigInteger;)[Ljava/math/BigInteger;

    move-result-object v6

    const/4 v7, 0x1

    aget-object v7, v6, v7

    .line 531
    invoke-virtual {v4, v7}, Ljava/math/BigInteger;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 533
    aget-object v1, v6, v2

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 537
    :cond_0
    sget-object v2, Ljava/math/BigInteger;->ONE:Ljava/math/BigInteger;

    invoke-virtual {v2, v1}, Ljava/math/BigInteger;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 552
    iget-object v1, p0, Lat/stefl/commons/math/BigFraction;->numerator:Ljava/math/BigInteger;

    .line 553
    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    if-ge v0, v3, :cond_1

    sub-int/2addr v3, v0

    .line 555
    invoke-virtual {v1, v3}, Ljava/math/BigInteger;->shiftLeft(I)Ljava/math/BigInteger;

    move-result-object v1

    goto :goto_1

    :cond_1
    if-ge v3, v0, :cond_2

    sub-int/2addr v0, v3

    .line 563
    invoke-virtual {v5, v0}, Ljava/math/BigInteger;->pow(I)Ljava/math/BigInteger;

    move-result-object v0

    .line 562
    invoke-virtual {v1, v0}, Ljava/math/BigInteger;->multiply(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v1

    .line 565
    :cond_2
    :goto_1
    new-instance v0, Ljava/math/BigDecimal;

    invoke-direct {v0, v1, v2}, Ljava/math/BigDecimal;-><init>(Ljava/math/BigInteger;I)V

    return-object v0

    .line 577
    :cond_3
    iget-object v0, p0, Lat/stefl/commons/math/BigFraction;->numerator:Ljava/math/BigInteger;

    .line 578
    invoke-virtual {v0}, Ljava/math/BigInteger;->bitLength()I

    move-result v0

    iget-object v1, p0, Lat/stefl/commons/math/BigFraction;->denominator:Ljava/math/BigInteger;

    invoke-virtual {v1}, Ljava/math/BigInteger;->bitLength()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-double v0, v0

    const-wide v2, 0x400a934f0979a371L    # 3.321928094887362

    div-double/2addr v0, v2

    .line 579
    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    .line 588
    sget-object v1, Ljava/math/MathContext;->DECIMAL64:Ljava/math/MathContext;

    invoke-virtual {v1}, Ljava/math/MathContext;->getPrecision()I

    move-result v1

    add-int/lit8 v1, v1, 0x2

    if-ge v0, v1, :cond_4

    sget-object v0, Ljava/math/MathContext;->DECIMAL64:Ljava/math/MathContext;

    .line 589
    invoke-virtual {v0}, Ljava/math/MathContext;->getPrecision()I

    move-result v0

    add-int/lit8 v0, v0, 0x2

    .line 591
    :cond_4
    invoke-virtual {p0, v0}, Lat/stefl/commons/math/BigFraction;->toBigDecimal(I)Ljava/math/BigDecimal;

    move-result-object v0

    return-object v0
.end method

.method public toBigDecimal(I)Ljava/math/BigDecimal;
    .locals 4

    .line 602
    new-instance v0, Ljava/math/BigDecimal;

    iget-object v1, p0, Lat/stefl/commons/math/BigFraction;->numerator:Ljava/math/BigInteger;

    invoke-direct {v0, v1}, Ljava/math/BigDecimal;-><init>(Ljava/math/BigInteger;)V

    new-instance v1, Ljava/math/BigDecimal;

    iget-object v2, p0, Lat/stefl/commons/math/BigFraction;->denominator:Ljava/math/BigInteger;

    invoke-direct {v1, v2}, Ljava/math/BigDecimal;-><init>(Ljava/math/BigInteger;)V

    new-instance v2, Ljava/math/MathContext;

    sget-object v3, Ljava/math/RoundingMode;->HALF_EVEN:Ljava/math/RoundingMode;

    invoke-direct {v2, p1, v3}, Ljava/math/MathContext;-><init>(ILjava/math/RoundingMode;)V

    invoke-virtual {v0, v1, v2}, Ljava/math/BigDecimal;->divide(Ljava/math/BigDecimal;Ljava/math/MathContext;)Ljava/math/BigDecimal;

    move-result-object p1

    return-object p1
.end method

.method public toMixedString()Ljava/lang/String;
    .locals 3

    .line 393
    iget-object v0, p0, Lat/stefl/commons/math/BigFraction;->denominator:Ljava/math/BigInteger;

    sget-object v1, Ljava/math/BigInteger;->ONE:Ljava/math/BigInteger;

    invoke-virtual {v0, v1}, Ljava/math/BigInteger;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lat/stefl/commons/math/BigFraction;->numerator:Ljava/math/BigInteger;

    invoke-virtual {v0}, Ljava/math/BigInteger;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 395
    :cond_0
    iget-object v0, p0, Lat/stefl/commons/math/BigFraction;->numerator:Ljava/math/BigInteger;

    invoke-virtual {v0}, Ljava/math/BigInteger;->abs()Ljava/math/BigInteger;

    move-result-object v0

    iget-object v1, p0, Lat/stefl/commons/math/BigFraction;->denominator:Ljava/math/BigInteger;

    invoke-virtual {v0, v1}, Ljava/math/BigInteger;->compareTo(Ljava/math/BigInteger;)I

    move-result v0

    if-gez v0, :cond_1

    invoke-virtual {p0}, Lat/stefl/commons/math/BigFraction;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 397
    :cond_1
    iget-object v0, p0, Lat/stefl/commons/math/BigFraction;->numerator:Ljava/math/BigInteger;

    iget-object v1, p0, Lat/stefl/commons/math/BigFraction;->denominator:Ljava/math/BigInteger;

    invoke-virtual {v0, v1}, Ljava/math/BigInteger;->divideAndRemainder(Ljava/math/BigInteger;)[Ljava/math/BigInteger;

    move-result-object v0

    .line 398
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    aget-object v2, v0, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v2, 0x1

    aget-object v0, v0, v2

    invoke-virtual {v0}, Ljava/math/BigInteger;->abs()Ljava/math/BigInteger;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lat/stefl/commons/math/BigFraction;->denominator:Ljava/math/BigInteger;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 380
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lat/stefl/commons/math/BigFraction;->numerator:Ljava/math/BigInteger;

    invoke-virtual {v1}, Ljava/math/BigInteger;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lat/stefl/commons/math/BigFraction;->denominator:Ljava/math/BigInteger;

    invoke-virtual {v1}, Ljava/math/BigInteger;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
