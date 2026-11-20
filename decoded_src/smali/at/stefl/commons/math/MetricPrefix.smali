.class public final enum Lat/stefl/commons/math/MetricPrefix;
.super Ljava/lang/Enum;
.source "MetricPrefix.java"

# interfaces
.implements Lat/stefl/commons/math/UnitPrefix;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lat/stefl/commons/math/MetricPrefix;",
        ">;",
        "Lat/stefl/commons/math/UnitPrefix;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lat/stefl/commons/math/MetricPrefix;

.field public static final enum ATTO:Lat/stefl/commons/math/MetricPrefix;

.field public static final BASE:I = 0xa

.field public static final BIG_BASE:Ljava/math/BigDecimal;

.field public static final enum CENTI:Lat/stefl/commons/math/MetricPrefix;

.field public static final enum DECA:Lat/stefl/commons/math/MetricPrefix;

.field public static final enum DECI:Lat/stefl/commons/math/MetricPrefix;

.field public static final enum EXA:Lat/stefl/commons/math/MetricPrefix;

.field public static final enum FEMTO:Lat/stefl/commons/math/MetricPrefix;

.field public static final enum GIGA:Lat/stefl/commons/math/MetricPrefix;

.field public static final enum HECTO:Lat/stefl/commons/math/MetricPrefix;

.field private static final KEY_GENERATOR:Lat/stefl/commons/util/object/ObjectTransformer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lat/stefl/commons/util/object/ObjectTransformer<",
            "Lat/stefl/commons/math/MetricPrefix;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final enum KILO:Lat/stefl/commons/math/MetricPrefix;

.field public static final enum MEGA:Lat/stefl/commons/math/MetricPrefix;

.field public static final enum MICRO:Lat/stefl/commons/math/MetricPrefix;

.field public static final enum MILLI:Lat/stefl/commons/math/MetricPrefix;

.field public static final enum NANO:Lat/stefl/commons/math/MetricPrefix;

.field public static final enum PETA:Lat/stefl/commons/math/MetricPrefix;

.field public static final enum PICO:Lat/stefl/commons/math/MetricPrefix;

.field private static final SYMBOL_MAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lat/stefl/commons/math/MetricPrefix;",
            ">;"
        }
    .end annotation
.end field

.field public static final enum TERA:Lat/stefl/commons/math/MetricPrefix;

.field public static final enum YOCTO:Lat/stefl/commons/math/MetricPrefix;

.field public static final enum YOTTA:Lat/stefl/commons/math/MetricPrefix;

.field public static final enum ZEPTO:Lat/stefl/commons/math/MetricPrefix;

.field public static final enum ZETTA:Lat/stefl/commons/math/MetricPrefix;


# instance fields
.field private final bigValue:Ljava/math/BigDecimal;

.field private final exponent:I

.field private final name:Ljava/lang/String;

.field private final symbol:Ljava/lang/String;

.field private final value:D


# direct methods
.method private static synthetic $values()[Lat/stefl/commons/math/MetricPrefix;
    .locals 21

    .line 9
    sget-object v1, Lat/stefl/commons/math/MetricPrefix;->YOTTA:Lat/stefl/commons/math/MetricPrefix;

    sget-object v2, Lat/stefl/commons/math/MetricPrefix;->ZETTA:Lat/stefl/commons/math/MetricPrefix;

    sget-object v3, Lat/stefl/commons/math/MetricPrefix;->EXA:Lat/stefl/commons/math/MetricPrefix;

    sget-object v4, Lat/stefl/commons/math/MetricPrefix;->PETA:Lat/stefl/commons/math/MetricPrefix;

    sget-object v5, Lat/stefl/commons/math/MetricPrefix;->TERA:Lat/stefl/commons/math/MetricPrefix;

    sget-object v6, Lat/stefl/commons/math/MetricPrefix;->GIGA:Lat/stefl/commons/math/MetricPrefix;

    sget-object v7, Lat/stefl/commons/math/MetricPrefix;->MEGA:Lat/stefl/commons/math/MetricPrefix;

    sget-object v8, Lat/stefl/commons/math/MetricPrefix;->KILO:Lat/stefl/commons/math/MetricPrefix;

    sget-object v9, Lat/stefl/commons/math/MetricPrefix;->HECTO:Lat/stefl/commons/math/MetricPrefix;

    sget-object v10, Lat/stefl/commons/math/MetricPrefix;->DECA:Lat/stefl/commons/math/MetricPrefix;

    sget-object v11, Lat/stefl/commons/math/MetricPrefix;->DECI:Lat/stefl/commons/math/MetricPrefix;

    sget-object v12, Lat/stefl/commons/math/MetricPrefix;->CENTI:Lat/stefl/commons/math/MetricPrefix;

    sget-object v13, Lat/stefl/commons/math/MetricPrefix;->MILLI:Lat/stefl/commons/math/MetricPrefix;

    sget-object v14, Lat/stefl/commons/math/MetricPrefix;->MICRO:Lat/stefl/commons/math/MetricPrefix;

    sget-object v15, Lat/stefl/commons/math/MetricPrefix;->NANO:Lat/stefl/commons/math/MetricPrefix;

    sget-object v16, Lat/stefl/commons/math/MetricPrefix;->PICO:Lat/stefl/commons/math/MetricPrefix;

    sget-object v17, Lat/stefl/commons/math/MetricPrefix;->FEMTO:Lat/stefl/commons/math/MetricPrefix;

    sget-object v18, Lat/stefl/commons/math/MetricPrefix;->ATTO:Lat/stefl/commons/math/MetricPrefix;

    sget-object v19, Lat/stefl/commons/math/MetricPrefix;->ZEPTO:Lat/stefl/commons/math/MetricPrefix;

    sget-object v20, Lat/stefl/commons/math/MetricPrefix;->YOCTO:Lat/stefl/commons/math/MetricPrefix;

    filled-new-array/range {v1 .. v20}, [Lat/stefl/commons/math/MetricPrefix;

    move-result-object v0

    return-object v0
.end method

.method static bridge synthetic -$$Nest$fgetsymbol(Lat/stefl/commons/math/MetricPrefix;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lat/stefl/commons/math/MetricPrefix;->symbol:Ljava/lang/String;

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 11

    .line 11
    new-instance v0, Lat/stefl/commons/math/MetricPrefix;

    const/16 v1, 0x18

    const-string v2, "Y"

    const-string v3, "YOTTA"

    const/4 v4, 0x0

    invoke-direct {v0, v3, v4, v1, v2}, Lat/stefl/commons/math/MetricPrefix;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lat/stefl/commons/math/MetricPrefix;->YOTTA:Lat/stefl/commons/math/MetricPrefix;

    new-instance v0, Lat/stefl/commons/math/MetricPrefix;

    const/16 v1, 0x15

    const-string v2, "Z"

    const-string v3, "ZETTA"

    const/4 v4, 0x1

    invoke-direct {v0, v3, v4, v1, v2}, Lat/stefl/commons/math/MetricPrefix;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lat/stefl/commons/math/MetricPrefix;->ZETTA:Lat/stefl/commons/math/MetricPrefix;

    new-instance v0, Lat/stefl/commons/math/MetricPrefix;

    const-string v1, "E"

    const-string v2, "EXA"

    const/4 v3, 0x2

    const/16 v5, 0x12

    invoke-direct {v0, v2, v3, v5, v1}, Lat/stefl/commons/math/MetricPrefix;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lat/stefl/commons/math/MetricPrefix;->EXA:Lat/stefl/commons/math/MetricPrefix;

    new-instance v0, Lat/stefl/commons/math/MetricPrefix;

    const-string v1, "P"

    const-string v2, "PETA"

    const/4 v6, 0x3

    const/16 v7, 0xf

    invoke-direct {v0, v2, v6, v7, v1}, Lat/stefl/commons/math/MetricPrefix;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lat/stefl/commons/math/MetricPrefix;->PETA:Lat/stefl/commons/math/MetricPrefix;

    new-instance v0, Lat/stefl/commons/math/MetricPrefix;

    const-string v1, "T"

    const-string v2, "TERA"

    const/4 v8, 0x4

    const/16 v9, 0xc

    invoke-direct {v0, v2, v8, v9, v1}, Lat/stefl/commons/math/MetricPrefix;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lat/stefl/commons/math/MetricPrefix;->TERA:Lat/stefl/commons/math/MetricPrefix;

    .line 12
    new-instance v0, Lat/stefl/commons/math/MetricPrefix;

    const-string v1, "G"

    const-string v2, "GIGA"

    const/4 v8, 0x5

    const/16 v10, 0x9

    invoke-direct {v0, v2, v8, v10, v1}, Lat/stefl/commons/math/MetricPrefix;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lat/stefl/commons/math/MetricPrefix;->GIGA:Lat/stefl/commons/math/MetricPrefix;

    new-instance v0, Lat/stefl/commons/math/MetricPrefix;

    const/4 v1, 0x6

    const-string v2, "M"

    const-string v8, "MEGA"

    invoke-direct {v0, v8, v1, v1, v2}, Lat/stefl/commons/math/MetricPrefix;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lat/stefl/commons/math/MetricPrefix;->MEGA:Lat/stefl/commons/math/MetricPrefix;

    new-instance v0, Lat/stefl/commons/math/MetricPrefix;

    const/4 v1, 0x7

    const-string v2, "k"

    const-string v8, "KILO"

    invoke-direct {v0, v8, v1, v6, v2}, Lat/stefl/commons/math/MetricPrefix;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lat/stefl/commons/math/MetricPrefix;->KILO:Lat/stefl/commons/math/MetricPrefix;

    new-instance v0, Lat/stefl/commons/math/MetricPrefix;

    const/16 v1, 0x8

    const-string v2, "h"

    const-string v6, "HECTO"

    invoke-direct {v0, v6, v1, v3, v2}, Lat/stefl/commons/math/MetricPrefix;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lat/stefl/commons/math/MetricPrefix;->HECTO:Lat/stefl/commons/math/MetricPrefix;

    new-instance v0, Lat/stefl/commons/math/MetricPrefix;

    const-string v1, "DECA"

    const-string v2, "da"

    invoke-direct {v0, v1, v10, v4, v2}, Lat/stefl/commons/math/MetricPrefix;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lat/stefl/commons/math/MetricPrefix;->DECA:Lat/stefl/commons/math/MetricPrefix;

    .line 13
    new-instance v0, Lat/stefl/commons/math/MetricPrefix;

    const/4 v1, -0x1

    const-string v2, "d"

    const-string v3, "DECI"

    const/16 v4, 0xa

    invoke-direct {v0, v3, v4, v1, v2}, Lat/stefl/commons/math/MetricPrefix;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lat/stefl/commons/math/MetricPrefix;->DECI:Lat/stefl/commons/math/MetricPrefix;

    new-instance v0, Lat/stefl/commons/math/MetricPrefix;

    const/4 v1, -0x2

    const-string v2, "c"

    const-string v3, "CENTI"

    const/16 v4, 0xb

    invoke-direct {v0, v3, v4, v1, v2}, Lat/stefl/commons/math/MetricPrefix;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lat/stefl/commons/math/MetricPrefix;->CENTI:Lat/stefl/commons/math/MetricPrefix;

    new-instance v0, Lat/stefl/commons/math/MetricPrefix;

    const/4 v1, -0x3

    const-string v2, "m"

    const-string v3, "MILLI"

    invoke-direct {v0, v3, v9, v1, v2}, Lat/stefl/commons/math/MetricPrefix;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lat/stefl/commons/math/MetricPrefix;->MILLI:Lat/stefl/commons/math/MetricPrefix;

    new-instance v0, Lat/stefl/commons/math/MetricPrefix;

    const/4 v1, -0x6

    const-string/jumbo v2, "\u00b5"

    const-string v3, "MICRO"

    const/16 v4, 0xd

    invoke-direct {v0, v3, v4, v1, v2}, Lat/stefl/commons/math/MetricPrefix;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lat/stefl/commons/math/MetricPrefix;->MICRO:Lat/stefl/commons/math/MetricPrefix;

    .line 14
    new-instance v0, Lat/stefl/commons/math/MetricPrefix;

    const/16 v1, -0x9

    const-string v2, "n"

    const-string v3, "NANO"

    const/16 v4, 0xe

    invoke-direct {v0, v3, v4, v1, v2}, Lat/stefl/commons/math/MetricPrefix;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lat/stefl/commons/math/MetricPrefix;->NANO:Lat/stefl/commons/math/MetricPrefix;

    new-instance v0, Lat/stefl/commons/math/MetricPrefix;

    const/16 v1, -0xc

    const-string v2, "p"

    const-string v3, "PICO"

    invoke-direct {v0, v3, v7, v1, v2}, Lat/stefl/commons/math/MetricPrefix;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lat/stefl/commons/math/MetricPrefix;->PICO:Lat/stefl/commons/math/MetricPrefix;

    new-instance v0, Lat/stefl/commons/math/MetricPrefix;

    const/16 v1, -0xf

    const-string v2, "f"

    const-string v3, "FEMTO"

    const/16 v4, 0x10

    invoke-direct {v0, v3, v4, v1, v2}, Lat/stefl/commons/math/MetricPrefix;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lat/stefl/commons/math/MetricPrefix;->FEMTO:Lat/stefl/commons/math/MetricPrefix;

    new-instance v0, Lat/stefl/commons/math/MetricPrefix;

    const/16 v1, -0x12

    const-string v2, "a"

    const-string v3, "ATTO"

    const/16 v4, 0x11

    invoke-direct {v0, v3, v4, v1, v2}, Lat/stefl/commons/math/MetricPrefix;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lat/stefl/commons/math/MetricPrefix;->ATTO:Lat/stefl/commons/math/MetricPrefix;

    new-instance v0, Lat/stefl/commons/math/MetricPrefix;

    const/16 v1, -0x15

    const-string/jumbo v2, "z"

    const-string v3, "ZEPTO"

    invoke-direct {v0, v3, v5, v1, v2}, Lat/stefl/commons/math/MetricPrefix;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lat/stefl/commons/math/MetricPrefix;->ZEPTO:Lat/stefl/commons/math/MetricPrefix;

    .line 15
    new-instance v0, Lat/stefl/commons/math/MetricPrefix;

    const/16 v1, -0x18

    const-string/jumbo v2, "y"

    const-string v3, "YOCTO"

    const/16 v4, 0x13

    invoke-direct {v0, v3, v4, v1, v2}, Lat/stefl/commons/math/MetricPrefix;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Lat/stefl/commons/math/MetricPrefix;->YOCTO:Lat/stefl/commons/math/MetricPrefix;

    .line 9
    invoke-static {}, Lat/stefl/commons/math/MetricPrefix;->$values()[Lat/stefl/commons/math/MetricPrefix;

    move-result-object v0

    sput-object v0, Lat/stefl/commons/math/MetricPrefix;->$VALUES:[Lat/stefl/commons/math/MetricPrefix;

    .line 18
    sget-object v0, Ljava/math/BigDecimal;->TEN:Ljava/math/BigDecimal;

    sput-object v0, Lat/stefl/commons/math/MetricPrefix;->BIG_BASE:Ljava/math/BigDecimal;

    .line 20
    new-instance v0, Lat/stefl/commons/math/MetricPrefix$1;

    invoke-direct {v0}, Lat/stefl/commons/math/MetricPrefix$1;-><init>()V

    sput-object v0, Lat/stefl/commons/math/MetricPrefix;->KEY_GENERATOR:Lat/stefl/commons/util/object/ObjectTransformer;

    .line 31
    invoke-static {}, Lat/stefl/commons/math/MetricPrefix;->values()[Lat/stefl/commons/math/MetricPrefix;

    move-result-object v1

    invoke-static {v0, v1}, Lat/stefl/commons/util/collection/CollectionUtil;->toHashMap(Lat/stefl/commons/util/object/ObjectTransformer;[Ljava/lang/Object;)Ljava/util/HashMap;

    move-result-object v0

    sput-object v0, Lat/stefl/commons/math/MetricPrefix;->SYMBOL_MAP:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IILjava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 44
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 45
    invoke-super {p0}, Ljava/lang/Enum;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lat/stefl/commons/math/MetricPrefix;->name:Ljava/lang/String;

    .line 46
    iput p3, p0, Lat/stefl/commons/math/MetricPrefix;->exponent:I

    const-wide/high16 p1, 0x4024000000000000L    # 10.0

    int-to-double v0, p3

    .line 47
    invoke-static {p1, p2, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide p1

    iput-wide p1, p0, Lat/stefl/commons/math/MetricPrefix;->value:D

    .line 48
    sget-object p1, Ljava/math/BigDecimal;->TEN:Ljava/math/BigDecimal;

    invoke-virtual {p1, p3}, Ljava/math/BigDecimal;->pow(I)Ljava/math/BigDecimal;

    move-result-object p1

    iput-object p1, p0, Lat/stefl/commons/math/MetricPrefix;->bigValue:Ljava/math/BigDecimal;

    .line 49
    iput-object p4, p0, Lat/stefl/commons/math/MetricPrefix;->symbol:Ljava/lang/String;

    return-void
.end method

.method public static getBySymbol(Ljava/lang/String;)Lat/stefl/commons/math/MetricPrefix;
    .locals 1

    .line 35
    sget-object v0, Lat/stefl/commons/math/MetricPrefix;->SYMBOL_MAP:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lat/stefl/commons/math/MetricPrefix;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lat/stefl/commons/math/MetricPrefix;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 9
    const-class v0, Lat/stefl/commons/math/MetricPrefix;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lat/stefl/commons/math/MetricPrefix;

    return-object p0
.end method

.method public static values()[Lat/stefl/commons/math/MetricPrefix;
    .locals 1

    .line 9
    sget-object v0, Lat/stefl/commons/math/MetricPrefix;->$VALUES:[Lat/stefl/commons/math/MetricPrefix;

    invoke-virtual {v0}, [Lat/stefl/commons/math/MetricPrefix;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lat/stefl/commons/math/MetricPrefix;

    return-object v0
.end method


# virtual methods
.method public bigValue()Ljava/math/BigDecimal;
    .locals 1

    .line 68
    iget-object v0, p0, Lat/stefl/commons/math/MetricPrefix;->bigValue:Ljava/math/BigDecimal;

    return-object v0
.end method

.method public exponent()I
    .locals 1

    .line 58
    iget v0, p0, Lat/stefl/commons/math/MetricPrefix;->exponent:I

    return v0
.end method

.method public symbol()Ljava/lang/String;
    .locals 1

    .line 73
    iget-object v0, p0, Lat/stefl/commons/math/MetricPrefix;->symbol:Ljava/lang/String;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 54
    iget-object v0, p0, Lat/stefl/commons/math/MetricPrefix;->name:Ljava/lang/String;

    return-object v0
.end method

.method public value()D
    .locals 2

    .line 63
    iget-wide v0, p0, Lat/stefl/commons/math/MetricPrefix;->value:D

    return-wide v0
.end method
