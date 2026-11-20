.class public final enum Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;
.super Ljava/lang/Enum;
.source "StyleAbsoluteUnit.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;

.field private static final BY_SYMBOL_MAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;",
            ">;"
        }
    .end annotation
.end field

.field public static final enum CM:Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;

.field public static final enum IN:Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;

.field public static final enum MM:Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;

.field public static final enum PC:Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;

.field public static final enum PT:Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;

.field private static final SYMBOL_KEY_GENERATOR:Lat/stefl/commons/util/object/ObjectTransformer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lat/stefl/commons/util/object/ObjectTransformer<",
            "Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final meterFactor:D

.field private final symbol:Ljava/lang/String;


# direct methods
.method private static synthetic $values()[Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;
    .locals 5

    .line 8
    sget-object v0, Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;->IN:Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;

    sget-object v1, Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;->CM:Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;

    sget-object v2, Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;->MM:Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;

    sget-object v3, Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;->PT:Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;

    sget-object v4, Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;->PC:Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;

    filled-new-array {v0, v1, v2, v3, v4}, [Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;

    move-result-object v0

    return-object v0
.end method

.method static bridge synthetic -$$Nest$fgetsymbol(Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;->symbol:Ljava/lang/String;

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 10

    .line 10
    new-instance v0, Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;

    const-string v3, "in"

    const-wide v4, 0x3f9a027525460aa6L    # 0.0254

    const-string v1, "IN"

    const/4 v2, 0x0

    invoke-direct/range {v0 .. v5}, Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;-><init>(Ljava/lang/String;ILjava/lang/String;D)V

    sput-object v0, Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;->IN:Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;

    new-instance v1, Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;

    const-string v4, "cm"

    const-wide v5, 0x3f847ae147ae147bL    # 0.01

    const-string v2, "CM"

    const/4 v3, 0x1

    invoke-direct/range {v1 .. v6}, Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;-><init>(Ljava/lang/String;ILjava/lang/String;D)V

    sput-object v1, Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;->CM:Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;

    new-instance v2, Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;

    const-string v5, "mm"

    const-wide v6, 0x3f50624dd2f1a9fcL    # 0.001

    const-string v3, "MM"

    const/4 v4, 0x2

    invoke-direct/range {v2 .. v7}, Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;-><init>(Ljava/lang/String;ILjava/lang/String;D)V

    sput-object v2, Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;->MM:Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;

    new-instance v3, Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;

    const-string v6, "pt"

    const-wide v7, 0x3f371ea1f9060824L    # 3.52778E-4

    const-string v4, "PT"

    const/4 v5, 0x3

    invoke-direct/range {v3 .. v8}, Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;-><init>(Ljava/lang/String;ILjava/lang/String;D)V

    sput-object v3, Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;->PT:Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;

    .line 11
    new-instance v4, Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;

    const-string v7, "pc"

    const-wide v8, 0x3f7156f97ac4861bL    # 0.004233336

    const-string v5, "PC"

    const/4 v6, 0x4

    invoke-direct/range {v4 .. v9}, Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;-><init>(Ljava/lang/String;ILjava/lang/String;D)V

    sput-object v4, Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;->PC:Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;

    .line 8
    invoke-static {}, Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;->$values()[Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;

    move-result-object v0

    sput-object v0, Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;->$VALUES:[Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;

    .line 13
    new-instance v0, Lat/stefl/opendocument/java/css/StyleAbsoluteUnit$1;

    invoke-direct {v0}, Lat/stefl/opendocument/java/css/StyleAbsoluteUnit$1;-><init>()V

    sput-object v0, Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;->SYMBOL_KEY_GENERATOR:Lat/stefl/commons/util/object/ObjectTransformer;

    .line 25
    invoke-static {}, Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;->values()[Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;

    move-result-object v1

    invoke-static {v0, v1}, Lat/stefl/commons/util/collection/CollectionUtil;->toHashMap(Lat/stefl/commons/util/object/ObjectTransformer;[Ljava/lang/Object;)Ljava/util/HashMap;

    move-result-object v0

    sput-object v0, Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;->BY_SYMBOL_MAP:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;D)V
    .locals 0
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
            "(",
            "Ljava/lang/String;",
            "D)V"
        }
    .end annotation

    .line 40
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 41
    iput-object p3, p0, Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;->symbol:Ljava/lang/String;

    .line 42
    iput-wide p4, p0, Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;->meterFactor:D

    return-void
.end method

.method public static getBySymbol(Ljava/lang/String;)Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;
    .locals 1

    .line 29
    sget-object v0, Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;->BY_SYMBOL_MAP:Ljava/util/Map;

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;

    return-object p0
.end method

.method public static getConversionFactor(Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;)D
    .locals 0

    .line 34
    invoke-virtual {p0, p1}, Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;->getConversionFactor(Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;)D

    move-result-wide p0

    return-wide p0
.end method

.method public static valueOf(Ljava/lang/String;)Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 8
    const-class v0, Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;

    return-object p0
.end method

.method public static values()[Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;
    .locals 1

    .line 8
    sget-object v0, Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;->$VALUES:[Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;

    invoke-virtual {v0}, [Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;

    return-object v0
.end method


# virtual methods
.method public getConversionFactor(Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;)D
    .locals 4

    .line 59
    iget-wide v0, p0, Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;->meterFactor:D

    iget-wide v2, p1, Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;->meterFactor:D

    div-double/2addr v0, v2

    return-wide v0
.end method

.method public getMeterFactor()D
    .locals 2

    .line 55
    iget-wide v0, p0, Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;->meterFactor:D

    return-wide v0
.end method

.method public getSymbol()Ljava/lang/String;
    .locals 1

    .line 51
    iget-object v0, p0, Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;->symbol:Ljava/lang/String;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 47
    iget-object v0, p0, Lat/stefl/opendocument/java/css/StyleAbsoluteUnit;->symbol:Ljava/lang/String;

    return-object v0
.end method
