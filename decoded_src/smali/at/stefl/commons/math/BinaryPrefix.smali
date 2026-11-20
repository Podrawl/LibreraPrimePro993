.class public final enum Lat/stefl/commons/math/BinaryPrefix;
.super Ljava/lang/Enum;
.source "BinaryPrefix.java"

# interfaces
.implements Lat/stefl/commons/math/UnitPrefix;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lat/stefl/commons/math/BinaryPrefix;",
        ">;",
        "Lat/stefl/commons/math/UnitPrefix;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lat/stefl/commons/math/BinaryPrefix;

.field public static final BASE_1024:I = 0x400

.field public static final BASE_2:I = 0x2

.field public static final BIG_BASE_1024:Ljava/math/BigDecimal;

.field public static final BIG_BASE_2:Ljava/math/BigDecimal;

.field public static final enum EXBI:Lat/stefl/commons/math/BinaryPrefix;

.field public static final enum GIBI:Lat/stefl/commons/math/BinaryPrefix;

.field public static final enum KIBI:Lat/stefl/commons/math/BinaryPrefix;

.field public static final enum MEBI:Lat/stefl/commons/math/BinaryPrefix;

.field public static final enum PEBI:Lat/stefl/commons/math/BinaryPrefix;

.field public static final enum TEBI:Lat/stefl/commons/math/BinaryPrefix;

.field public static final enum YOBI:Lat/stefl/commons/math/BinaryPrefix;

.field public static final enum ZEBI:Lat/stefl/commons/math/BinaryPrefix;


# instance fields
.field private final bigValue:Ljava/math/BigDecimal;

.field private final exponent1024:I

.field private final exponent2:I

.field private final name:Ljava/lang/String;

.field private final symbol:Ljava/lang/String;

.field private final value:D


# direct methods
.method private static synthetic $values()[Lat/stefl/commons/math/BinaryPrefix;
    .locals 8

    .line 5
    sget-object v0, Lat/stefl/commons/math/BinaryPrefix;->KIBI:Lat/stefl/commons/math/BinaryPrefix;

    sget-object v1, Lat/stefl/commons/math/BinaryPrefix;->MEBI:Lat/stefl/commons/math/BinaryPrefix;

    sget-object v2, Lat/stefl/commons/math/BinaryPrefix;->GIBI:Lat/stefl/commons/math/BinaryPrefix;

    sget-object v3, Lat/stefl/commons/math/BinaryPrefix;->TEBI:Lat/stefl/commons/math/BinaryPrefix;

    sget-object v4, Lat/stefl/commons/math/BinaryPrefix;->PEBI:Lat/stefl/commons/math/BinaryPrefix;

    sget-object v5, Lat/stefl/commons/math/BinaryPrefix;->EXBI:Lat/stefl/commons/math/BinaryPrefix;

    sget-object v6, Lat/stefl/commons/math/BinaryPrefix;->ZEBI:Lat/stefl/commons/math/BinaryPrefix;

    sget-object v7, Lat/stefl/commons/math/BinaryPrefix;->YOBI:Lat/stefl/commons/math/BinaryPrefix;

    filled-new-array/range {v0 .. v7}, [Lat/stefl/commons/math/BinaryPrefix;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 12

    .line 7
    new-instance v0, Lat/stefl/commons/math/BinaryPrefix;

    const/4 v4, 0x1

    const-string v5, "Ki"

    const-string v1, "KIBI"

    const/4 v2, 0x0

    const/16 v3, 0xa

    invoke-direct/range {v0 .. v5}, Lat/stefl/commons/math/BinaryPrefix;-><init>(Ljava/lang/String;IIILjava/lang/String;)V

    sput-object v0, Lat/stefl/commons/math/BinaryPrefix;->KIBI:Lat/stefl/commons/math/BinaryPrefix;

    new-instance v1, Lat/stefl/commons/math/BinaryPrefix;

    const/4 v5, 0x2

    const-string v6, "Me"

    const-string v2, "MEBI"

    const/4 v3, 0x1

    const/16 v4, 0x14

    invoke-direct/range {v1 .. v6}, Lat/stefl/commons/math/BinaryPrefix;-><init>(Ljava/lang/String;IIILjava/lang/String;)V

    sput-object v1, Lat/stefl/commons/math/BinaryPrefix;->MEBI:Lat/stefl/commons/math/BinaryPrefix;

    new-instance v2, Lat/stefl/commons/math/BinaryPrefix;

    const/4 v6, 0x3

    const-string v7, "Gi"

    const-string v3, "GIBI"

    const/4 v4, 0x2

    const/16 v5, 0x1e

    invoke-direct/range {v2 .. v7}, Lat/stefl/commons/math/BinaryPrefix;-><init>(Ljava/lang/String;IIILjava/lang/String;)V

    sput-object v2, Lat/stefl/commons/math/BinaryPrefix;->GIBI:Lat/stefl/commons/math/BinaryPrefix;

    new-instance v3, Lat/stefl/commons/math/BinaryPrefix;

    const/4 v7, 0x4

    const-string v8, "Ti"

    const-string v4, "TEBI"

    const/4 v5, 0x3

    const/16 v6, 0x28

    invoke-direct/range {v3 .. v8}, Lat/stefl/commons/math/BinaryPrefix;-><init>(Ljava/lang/String;IIILjava/lang/String;)V

    sput-object v3, Lat/stefl/commons/math/BinaryPrefix;->TEBI:Lat/stefl/commons/math/BinaryPrefix;

    .line 8
    new-instance v4, Lat/stefl/commons/math/BinaryPrefix;

    const/4 v8, 0x5

    const-string v9, "Pi"

    const-string v5, "PEBI"

    const/4 v6, 0x4

    const/16 v7, 0x32

    invoke-direct/range {v4 .. v9}, Lat/stefl/commons/math/BinaryPrefix;-><init>(Ljava/lang/String;IIILjava/lang/String;)V

    sput-object v4, Lat/stefl/commons/math/BinaryPrefix;->PEBI:Lat/stefl/commons/math/BinaryPrefix;

    new-instance v5, Lat/stefl/commons/math/BinaryPrefix;

    const/4 v9, 0x6

    const-string v10, "Ei"

    const-string v6, "EXBI"

    const/4 v7, 0x5

    const/16 v8, 0x3c

    invoke-direct/range {v5 .. v10}, Lat/stefl/commons/math/BinaryPrefix;-><init>(Ljava/lang/String;IIILjava/lang/String;)V

    sput-object v5, Lat/stefl/commons/math/BinaryPrefix;->EXBI:Lat/stefl/commons/math/BinaryPrefix;

    new-instance v6, Lat/stefl/commons/math/BinaryPrefix;

    const/4 v10, 0x7

    const-string v11, "Zi"

    const-string v7, "ZEBI"

    const/4 v8, 0x6

    const/16 v9, 0x46

    invoke-direct/range {v6 .. v11}, Lat/stefl/commons/math/BinaryPrefix;-><init>(Ljava/lang/String;IIILjava/lang/String;)V

    sput-object v6, Lat/stefl/commons/math/BinaryPrefix;->ZEBI:Lat/stefl/commons/math/BinaryPrefix;

    new-instance v0, Lat/stefl/commons/math/BinaryPrefix;

    const/16 v4, 0x8

    const-string v5, "Yi"

    const-string v1, "YOBI"

    const/4 v2, 0x7

    const/16 v3, 0x50

    invoke-direct/range {v0 .. v5}, Lat/stefl/commons/math/BinaryPrefix;-><init>(Ljava/lang/String;IIILjava/lang/String;)V

    sput-object v0, Lat/stefl/commons/math/BinaryPrefix;->YOBI:Lat/stefl/commons/math/BinaryPrefix;

    .line 5
    invoke-static {}, Lat/stefl/commons/math/BinaryPrefix;->$values()[Lat/stefl/commons/math/BinaryPrefix;

    move-result-object v0

    sput-object v0, Lat/stefl/commons/math/BinaryPrefix;->$VALUES:[Lat/stefl/commons/math/BinaryPrefix;

    const-wide/16 v0, 0x2

    .line 12
    invoke-static {v0, v1}, Ljava/math/BigDecimal;->valueOf(J)Ljava/math/BigDecimal;

    move-result-object v0

    sput-object v0, Lat/stefl/commons/math/BinaryPrefix;->BIG_BASE_2:Ljava/math/BigDecimal;

    const-wide/16 v0, 0x400

    .line 13
    invoke-static {v0, v1}, Ljava/math/BigDecimal;->valueOf(J)Ljava/math/BigDecimal;

    move-result-object v0

    sput-object v0, Lat/stefl/commons/math/BinaryPrefix;->BIG_BASE_1024:Ljava/math/BigDecimal;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IIILjava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 22
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 23
    invoke-super {p0}, Ljava/lang/Enum;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lat/stefl/commons/math/BinaryPrefix;->name:Ljava/lang/String;

    .line 24
    iput p3, p0, Lat/stefl/commons/math/BinaryPrefix;->exponent2:I

    .line 25
    iput p4, p0, Lat/stefl/commons/math/BinaryPrefix;->exponent1024:I

    const-wide/high16 p1, 0x4090000000000000L    # 1024.0

    int-to-double v0, p4

    .line 26
    invoke-static {p1, p2, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide p1

    iput-wide p1, p0, Lat/stefl/commons/math/BinaryPrefix;->value:D

    const-wide/16 p1, 0x400

    .line 27
    invoke-static {p1, p2}, Ljava/math/BigDecimal;->valueOf(J)Ljava/math/BigDecimal;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/math/BigDecimal;->pow(I)Ljava/math/BigDecimal;

    move-result-object p1

    iput-object p1, p0, Lat/stefl/commons/math/BinaryPrefix;->bigValue:Ljava/math/BigDecimal;

    .line 28
    iput-object p5, p0, Lat/stefl/commons/math/BinaryPrefix;->symbol:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lat/stefl/commons/math/BinaryPrefix;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 5
    const-class v0, Lat/stefl/commons/math/BinaryPrefix;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lat/stefl/commons/math/BinaryPrefix;

    return-object p0
.end method

.method public static values()[Lat/stefl/commons/math/BinaryPrefix;
    .locals 1

    .line 5
    sget-object v0, Lat/stefl/commons/math/BinaryPrefix;->$VALUES:[Lat/stefl/commons/math/BinaryPrefix;

    invoke-virtual {v0}, [Lat/stefl/commons/math/BinaryPrefix;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lat/stefl/commons/math/BinaryPrefix;

    return-object v0
.end method


# virtual methods
.method public bigValue()Ljava/math/BigDecimal;
    .locals 1

    .line 51
    iget-object v0, p0, Lat/stefl/commons/math/BinaryPrefix;->bigValue:Ljava/math/BigDecimal;

    return-object v0
.end method

.method public exponent1024()I
    .locals 1

    .line 41
    iget v0, p0, Lat/stefl/commons/math/BinaryPrefix;->exponent1024:I

    return v0
.end method

.method public exponent2()I
    .locals 1

    .line 37
    iget v0, p0, Lat/stefl/commons/math/BinaryPrefix;->exponent2:I

    return v0
.end method

.method public symbol()Ljava/lang/String;
    .locals 1

    .line 56
    iget-object v0, p0, Lat/stefl/commons/math/BinaryPrefix;->symbol:Ljava/lang/String;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 33
    iget-object v0, p0, Lat/stefl/commons/math/BinaryPrefix;->name:Ljava/lang/String;

    return-object v0
.end method

.method public value()D
    .locals 2

    .line 46
    iget-wide v0, p0, Lat/stefl/commons/math/BinaryPrefix;->value:D

    return-wide v0
.end method
