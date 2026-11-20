.class public final enum Lat/stefl/svm/enumeration/GradientStyle;
.super Ljava/lang/Enum;
.source "GradientStyle.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lat/stefl/svm/enumeration/GradientStyle;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lat/stefl/svm/enumeration/GradientStyle;

.field public static final enum AXIAL:Lat/stefl/svm/enumeration/GradientStyle;

.field private static final BY_CODE_MAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lat/stefl/svm/enumeration/GradientStyle;",
            ">;"
        }
    .end annotation
.end field

.field private static final CODE_KEY_GENERATOR:Lat/stefl/commons/util/object/ObjectTransformer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lat/stefl/commons/util/object/ObjectTransformer<",
            "Lat/stefl/svm/enumeration/GradientStyle;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final enum ELLIPTICAL:Lat/stefl/svm/enumeration/GradientStyle;

.field public static final enum FORCE_EQUAL_SIZE:Lat/stefl/svm/enumeration/GradientStyle;

.field public static final enum LINEAR:Lat/stefl/svm/enumeration/GradientStyle;

.field public static final enum RADIAL:Lat/stefl/svm/enumeration/GradientStyle;

.field public static final enum RECT:Lat/stefl/svm/enumeration/GradientStyle;

.field public static final enum SQUARE:Lat/stefl/svm/enumeration/GradientStyle;


# instance fields
.field private final code:I


# direct methods
.method private static synthetic $values()[Lat/stefl/svm/enumeration/GradientStyle;
    .locals 7

    .line 8
    sget-object v0, Lat/stefl/svm/enumeration/GradientStyle;->LINEAR:Lat/stefl/svm/enumeration/GradientStyle;

    sget-object v1, Lat/stefl/svm/enumeration/GradientStyle;->AXIAL:Lat/stefl/svm/enumeration/GradientStyle;

    sget-object v2, Lat/stefl/svm/enumeration/GradientStyle;->RADIAL:Lat/stefl/svm/enumeration/GradientStyle;

    sget-object v3, Lat/stefl/svm/enumeration/GradientStyle;->ELLIPTICAL:Lat/stefl/svm/enumeration/GradientStyle;

    sget-object v4, Lat/stefl/svm/enumeration/GradientStyle;->SQUARE:Lat/stefl/svm/enumeration/GradientStyle;

    sget-object v5, Lat/stefl/svm/enumeration/GradientStyle;->RECT:Lat/stefl/svm/enumeration/GradientStyle;

    sget-object v6, Lat/stefl/svm/enumeration/GradientStyle;->FORCE_EQUAL_SIZE:Lat/stefl/svm/enumeration/GradientStyle;

    filled-new-array/range {v0 .. v6}, [Lat/stefl/svm/enumeration/GradientStyle;

    move-result-object v0

    return-object v0
.end method

.method static bridge synthetic -$$Nest$fgetcode(Lat/stefl/svm/enumeration/GradientStyle;)I
    .locals 0

    iget p0, p0, Lat/stefl/svm/enumeration/GradientStyle;->code:I

    return p0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 10
    new-instance v0, Lat/stefl/svm/enumeration/GradientStyle;

    const-string v1, "LINEAR"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lat/stefl/svm/enumeration/GradientStyle;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lat/stefl/svm/enumeration/GradientStyle;->LINEAR:Lat/stefl/svm/enumeration/GradientStyle;

    new-instance v0, Lat/stefl/svm/enumeration/GradientStyle;

    const-string v1, "AXIAL"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Lat/stefl/svm/enumeration/GradientStyle;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lat/stefl/svm/enumeration/GradientStyle;->AXIAL:Lat/stefl/svm/enumeration/GradientStyle;

    .line 11
    new-instance v0, Lat/stefl/svm/enumeration/GradientStyle;

    const-string v1, "RADIAL"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v2}, Lat/stefl/svm/enumeration/GradientStyle;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lat/stefl/svm/enumeration/GradientStyle;->RADIAL:Lat/stefl/svm/enumeration/GradientStyle;

    .line 12
    new-instance v0, Lat/stefl/svm/enumeration/GradientStyle;

    const-string v1, "ELLIPTICAL"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v2}, Lat/stefl/svm/enumeration/GradientStyle;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lat/stefl/svm/enumeration/GradientStyle;->ELLIPTICAL:Lat/stefl/svm/enumeration/GradientStyle;

    .line 13
    new-instance v0, Lat/stefl/svm/enumeration/GradientStyle;

    const-string v1, "SQUARE"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2, v2}, Lat/stefl/svm/enumeration/GradientStyle;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lat/stefl/svm/enumeration/GradientStyle;->SQUARE:Lat/stefl/svm/enumeration/GradientStyle;

    .line 14
    new-instance v0, Lat/stefl/svm/enumeration/GradientStyle;

    const-string v1, "RECT"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2, v2}, Lat/stefl/svm/enumeration/GradientStyle;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lat/stefl/svm/enumeration/GradientStyle;->RECT:Lat/stefl/svm/enumeration/GradientStyle;

    .line 15
    new-instance v0, Lat/stefl/svm/enumeration/GradientStyle;

    const/4 v1, 0x6

    const v2, 0x7fffffff

    const-string v3, "FORCE_EQUAL_SIZE"

    invoke-direct {v0, v3, v1, v2}, Lat/stefl/svm/enumeration/GradientStyle;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lat/stefl/svm/enumeration/GradientStyle;->FORCE_EQUAL_SIZE:Lat/stefl/svm/enumeration/GradientStyle;

    .line 8
    invoke-static {}, Lat/stefl/svm/enumeration/GradientStyle;->$values()[Lat/stefl/svm/enumeration/GradientStyle;

    move-result-object v0

    sput-object v0, Lat/stefl/svm/enumeration/GradientStyle;->$VALUES:[Lat/stefl/svm/enumeration/GradientStyle;

    .line 18
    new-instance v0, Lat/stefl/svm/enumeration/GradientStyle$1;

    invoke-direct {v0}, Lat/stefl/svm/enumeration/GradientStyle$1;-><init>()V

    sput-object v0, Lat/stefl/svm/enumeration/GradientStyle;->CODE_KEY_GENERATOR:Lat/stefl/commons/util/object/ObjectTransformer;

    .line 29
    invoke-static {}, Lat/stefl/svm/enumeration/GradientStyle;->values()[Lat/stefl/svm/enumeration/GradientStyle;

    move-result-object v1

    invoke-static {v0, v1}, Lat/stefl/commons/util/collection/CollectionUtil;->toHashMap(Lat/stefl/commons/util/object/ObjectTransformer;[Ljava/lang/Object;)Ljava/util/HashMap;

    move-result-object v0

    sput-object v0, Lat/stefl/svm/enumeration/GradientStyle;->BY_CODE_MAP:Ljava/util/Map;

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

    .line 38
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 39
    iput p3, p0, Lat/stefl/svm/enumeration/GradientStyle;->code:I

    return-void
.end method

.method public static getGradientStyleByCode(I)Lat/stefl/svm/enumeration/GradientStyle;
    .locals 1

    .line 33
    sget-object v0, Lat/stefl/svm/enumeration/GradientStyle;->BY_CODE_MAP:Ljava/util/Map;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lat/stefl/svm/enumeration/GradientStyle;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lat/stefl/svm/enumeration/GradientStyle;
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
    const-class v0, Lat/stefl/svm/enumeration/GradientStyle;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lat/stefl/svm/enumeration/GradientStyle;

    return-object p0
.end method

.method public static values()[Lat/stefl/svm/enumeration/GradientStyle;
    .locals 1

    .line 8
    sget-object v0, Lat/stefl/svm/enumeration/GradientStyle;->$VALUES:[Lat/stefl/svm/enumeration/GradientStyle;

    invoke-virtual {v0}, [Lat/stefl/svm/enumeration/GradientStyle;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lat/stefl/svm/enumeration/GradientStyle;

    return-object v0
.end method


# virtual methods
.method public getCode()I
    .locals 1

    .line 43
    iget v0, p0, Lat/stefl/svm/enumeration/GradientStyle;->code:I

    return v0
.end method
