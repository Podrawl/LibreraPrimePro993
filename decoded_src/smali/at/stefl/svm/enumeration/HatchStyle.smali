.class public final enum Lat/stefl/svm/enumeration/HatchStyle;
.super Ljava/lang/Enum;
.source "HatchStyle.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lat/stefl/svm/enumeration/HatchStyle;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lat/stefl/svm/enumeration/HatchStyle;

.field private static final BY_CODE_MAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lat/stefl/svm/enumeration/HatchStyle;",
            ">;"
        }
    .end annotation
.end field

.field private static final CODE_KEY_GENERATOR:Lat/stefl/commons/util/object/ObjectTransformer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lat/stefl/commons/util/object/ObjectTransformer<",
            "Lat/stefl/svm/enumeration/HatchStyle;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final enum DOUBLE:Lat/stefl/svm/enumeration/HatchStyle;

.field public static final enum FORCE_EQUAL_SIZE:Lat/stefl/svm/enumeration/HatchStyle;

.field public static final enum SINGLE:Lat/stefl/svm/enumeration/HatchStyle;

.field public static final enum TRIPLE:Lat/stefl/svm/enumeration/HatchStyle;


# instance fields
.field private final code:I


# direct methods
.method private static synthetic $values()[Lat/stefl/svm/enumeration/HatchStyle;
    .locals 4

    .line 8
    sget-object v0, Lat/stefl/svm/enumeration/HatchStyle;->SINGLE:Lat/stefl/svm/enumeration/HatchStyle;

    sget-object v1, Lat/stefl/svm/enumeration/HatchStyle;->DOUBLE:Lat/stefl/svm/enumeration/HatchStyle;

    sget-object v2, Lat/stefl/svm/enumeration/HatchStyle;->TRIPLE:Lat/stefl/svm/enumeration/HatchStyle;

    sget-object v3, Lat/stefl/svm/enumeration/HatchStyle;->FORCE_EQUAL_SIZE:Lat/stefl/svm/enumeration/HatchStyle;

    filled-new-array {v0, v1, v2, v3}, [Lat/stefl/svm/enumeration/HatchStyle;

    move-result-object v0

    return-object v0
.end method

.method static bridge synthetic -$$Nest$fgetcode(Lat/stefl/svm/enumeration/HatchStyle;)I
    .locals 0

    iget p0, p0, Lat/stefl/svm/enumeration/HatchStyle;->code:I

    return p0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 10
    new-instance v0, Lat/stefl/svm/enumeration/HatchStyle;

    const-string v1, "SINGLE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lat/stefl/svm/enumeration/HatchStyle;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lat/stefl/svm/enumeration/HatchStyle;->SINGLE:Lat/stefl/svm/enumeration/HatchStyle;

    new-instance v0, Lat/stefl/svm/enumeration/HatchStyle;

    const-string v1, "DOUBLE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lat/stefl/svm/enumeration/HatchStyle;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lat/stefl/svm/enumeration/HatchStyle;->DOUBLE:Lat/stefl/svm/enumeration/HatchStyle;

    .line 11
    new-instance v0, Lat/stefl/svm/enumeration/HatchStyle;

    const-string v1, "TRIPLE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lat/stefl/svm/enumeration/HatchStyle;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lat/stefl/svm/enumeration/HatchStyle;->TRIPLE:Lat/stefl/svm/enumeration/HatchStyle;

    .line 12
    new-instance v0, Lat/stefl/svm/enumeration/HatchStyle;

    const/4 v1, 0x3

    const v2, 0x7fffffff

    const-string v3, "FORCE_EQUAL_SIZE"

    invoke-direct {v0, v3, v1, v2}, Lat/stefl/svm/enumeration/HatchStyle;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lat/stefl/svm/enumeration/HatchStyle;->FORCE_EQUAL_SIZE:Lat/stefl/svm/enumeration/HatchStyle;

    .line 8
    invoke-static {}, Lat/stefl/svm/enumeration/HatchStyle;->$values()[Lat/stefl/svm/enumeration/HatchStyle;

    move-result-object v0

    sput-object v0, Lat/stefl/svm/enumeration/HatchStyle;->$VALUES:[Lat/stefl/svm/enumeration/HatchStyle;

    .line 15
    new-instance v0, Lat/stefl/svm/enumeration/HatchStyle$1;

    invoke-direct {v0}, Lat/stefl/svm/enumeration/HatchStyle$1;-><init>()V

    sput-object v0, Lat/stefl/svm/enumeration/HatchStyle;->CODE_KEY_GENERATOR:Lat/stefl/commons/util/object/ObjectTransformer;

    .line 26
    invoke-static {}, Lat/stefl/svm/enumeration/HatchStyle;->values()[Lat/stefl/svm/enumeration/HatchStyle;

    move-result-object v1

    invoke-static {v0, v1}, Lat/stefl/commons/util/collection/CollectionUtil;->toHashMap(Lat/stefl/commons/util/object/ObjectTransformer;[Ljava/lang/Object;)Ljava/util/HashMap;

    move-result-object v0

    sput-object v0, Lat/stefl/svm/enumeration/HatchStyle;->BY_CODE_MAP:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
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
            "(I)V"
        }
    .end annotation

    .line 35
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 36
    iput p3, p0, Lat/stefl/svm/enumeration/HatchStyle;->code:I

    return-void
.end method

.method public static getByCode(I)Lat/stefl/svm/enumeration/HatchStyle;
    .locals 1

    .line 30
    sget-object v0, Lat/stefl/svm/enumeration/HatchStyle;->BY_CODE_MAP:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lat/stefl/svm/enumeration/HatchStyle;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lat/stefl/svm/enumeration/HatchStyle;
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
    const-class v0, Lat/stefl/svm/enumeration/HatchStyle;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lat/stefl/svm/enumeration/HatchStyle;

    return-object p0
.end method

.method public static values()[Lat/stefl/svm/enumeration/HatchStyle;
    .locals 1

    .line 8
    sget-object v0, Lat/stefl/svm/enumeration/HatchStyle;->$VALUES:[Lat/stefl/svm/enumeration/HatchStyle;

    invoke-virtual {v0}, [Lat/stefl/svm/enumeration/HatchStyle;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lat/stefl/svm/enumeration/HatchStyle;

    return-object v0
.end method


# virtual methods
.method public getCode()I
    .locals 1

    .line 40
    iget v0, p0, Lat/stefl/svm/enumeration/HatchStyle;->code:I

    return v0
.end method
