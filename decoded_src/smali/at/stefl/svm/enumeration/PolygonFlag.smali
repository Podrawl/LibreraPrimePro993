.class public final enum Lat/stefl/svm/enumeration/PolygonFlag;
.super Ljava/lang/Enum;
.source "PolygonFlag.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lat/stefl/svm/enumeration/PolygonFlag;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lat/stefl/svm/enumeration/PolygonFlag;

.field private static final BY_CODE_MAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Byte;",
            "Lat/stefl/svm/enumeration/PolygonFlag;",
            ">;"
        }
    .end annotation
.end field

.field private static final CODE_KEY_GENERATOR:Lat/stefl/commons/util/object/ObjectTransformer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lat/stefl/commons/util/object/ObjectTransformer<",
            "Lat/stefl/svm/enumeration/PolygonFlag;",
            "Ljava/lang/Byte;",
            ">;"
        }
    .end annotation
.end field

.field public static final enum CONTROL:Lat/stefl/svm/enumeration/PolygonFlag;

.field public static final enum NORMAL:Lat/stefl/svm/enumeration/PolygonFlag;

.field public static final enum SMOOTH:Lat/stefl/svm/enumeration/PolygonFlag;

.field public static final enum SYMMETRY:Lat/stefl/svm/enumeration/PolygonFlag;


# instance fields
.field private final code:B


# direct methods
.method private static synthetic $values()[Lat/stefl/svm/enumeration/PolygonFlag;
    .locals 4

    .line 8
    sget-object v0, Lat/stefl/svm/enumeration/PolygonFlag;->NORMAL:Lat/stefl/svm/enumeration/PolygonFlag;

    sget-object v1, Lat/stefl/svm/enumeration/PolygonFlag;->SMOOTH:Lat/stefl/svm/enumeration/PolygonFlag;

    sget-object v2, Lat/stefl/svm/enumeration/PolygonFlag;->CONTROL:Lat/stefl/svm/enumeration/PolygonFlag;

    sget-object v3, Lat/stefl/svm/enumeration/PolygonFlag;->SYMMETRY:Lat/stefl/svm/enumeration/PolygonFlag;

    filled-new-array {v0, v1, v2, v3}, [Lat/stefl/svm/enumeration/PolygonFlag;

    move-result-object v0

    return-object v0
.end method

.method static bridge synthetic -$$Nest$fgetcode(Lat/stefl/svm/enumeration/PolygonFlag;)B
    .locals 0

    iget-byte p0, p0, Lat/stefl/svm/enumeration/PolygonFlag;->code:B

    return p0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 10
    new-instance v0, Lat/stefl/svm/enumeration/PolygonFlag;

    const-string v1, "NORMAL"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lat/stefl/svm/enumeration/PolygonFlag;-><init>(Ljava/lang/String;IB)V

    sput-object v0, Lat/stefl/svm/enumeration/PolygonFlag;->NORMAL:Lat/stefl/svm/enumeration/PolygonFlag;

    new-instance v0, Lat/stefl/svm/enumeration/PolygonFlag;

    const-string v1, "SMOOTH"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lat/stefl/svm/enumeration/PolygonFlag;-><init>(Ljava/lang/String;IB)V

    sput-object v0, Lat/stefl/svm/enumeration/PolygonFlag;->SMOOTH:Lat/stefl/svm/enumeration/PolygonFlag;

    .line 11
    new-instance v0, Lat/stefl/svm/enumeration/PolygonFlag;

    const-string v1, "CONTROL"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lat/stefl/svm/enumeration/PolygonFlag;-><init>(Ljava/lang/String;IB)V

    sput-object v0, Lat/stefl/svm/enumeration/PolygonFlag;->CONTROL:Lat/stefl/svm/enumeration/PolygonFlag;

    .line 12
    new-instance v0, Lat/stefl/svm/enumeration/PolygonFlag;

    const-string v1, "SYMMETRY"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2}, Lat/stefl/svm/enumeration/PolygonFlag;-><init>(Ljava/lang/String;IB)V

    sput-object v0, Lat/stefl/svm/enumeration/PolygonFlag;->SYMMETRY:Lat/stefl/svm/enumeration/PolygonFlag;

    .line 8
    invoke-static {}, Lat/stefl/svm/enumeration/PolygonFlag;->$values()[Lat/stefl/svm/enumeration/PolygonFlag;

    move-result-object v0

    sput-object v0, Lat/stefl/svm/enumeration/PolygonFlag;->$VALUES:[Lat/stefl/svm/enumeration/PolygonFlag;

    .line 15
    new-instance v0, Lat/stefl/svm/enumeration/PolygonFlag$1;

    invoke-direct {v0}, Lat/stefl/svm/enumeration/PolygonFlag$1;-><init>()V

    sput-object v0, Lat/stefl/svm/enumeration/PolygonFlag;->CODE_KEY_GENERATOR:Lat/stefl/commons/util/object/ObjectTransformer;

    .line 26
    invoke-static {}, Lat/stefl/svm/enumeration/PolygonFlag;->values()[Lat/stefl/svm/enumeration/PolygonFlag;

    move-result-object v1

    invoke-static {v0, v1}, Lat/stefl/commons/util/collection/CollectionUtil;->toHashMap(Lat/stefl/commons/util/object/ObjectTransformer;[Ljava/lang/Object;)Ljava/util/HashMap;

    move-result-object v0

    sput-object v0, Lat/stefl/svm/enumeration/PolygonFlag;->BY_CODE_MAP:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IB)V
    .locals 0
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

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(B)V"
        }
    .end annotation

    .line 35
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 36
    iput-byte p3, p0, Lat/stefl/svm/enumeration/PolygonFlag;->code:B

    return-void
.end method

.method public static getActionTypeByCode(I)Lat/stefl/svm/enumeration/PolygonFlag;
    .locals 1

    .line 30
    sget-object v0, Lat/stefl/svm/enumeration/PolygonFlag;->BY_CODE_MAP:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lat/stefl/svm/enumeration/PolygonFlag;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lat/stefl/svm/enumeration/PolygonFlag;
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
    const-class v0, Lat/stefl/svm/enumeration/PolygonFlag;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lat/stefl/svm/enumeration/PolygonFlag;

    return-object p0
.end method

.method public static values()[Lat/stefl/svm/enumeration/PolygonFlag;
    .locals 1

    .line 8
    sget-object v0, Lat/stefl/svm/enumeration/PolygonFlag;->$VALUES:[Lat/stefl/svm/enumeration/PolygonFlag;

    invoke-virtual {v0}, [Lat/stefl/svm/enumeration/PolygonFlag;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lat/stefl/svm/enumeration/PolygonFlag;

    return-object v0
.end method


# virtual methods
.method public getCode()I
    .locals 1

    .line 40
    iget-byte v0, p0, Lat/stefl/svm/enumeration/PolygonFlag;->code:B

    return v0
.end method
