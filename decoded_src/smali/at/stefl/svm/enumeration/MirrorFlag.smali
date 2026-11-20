.class public final enum Lat/stefl/svm/enumeration/MirrorFlag;
.super Ljava/lang/Enum;
.source "MirrorFlag.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lat/stefl/svm/enumeration/MirrorFlag;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lat/stefl/svm/enumeration/MirrorFlag;

.field public static final enum HORIZONTALLY:Lat/stefl/svm/enumeration/MirrorFlag;

.field public static final enum VERTICAL:Lat/stefl/svm/enumeration/MirrorFlag;


# instance fields
.field private final mask:I


# direct methods
.method private static synthetic $values()[Lat/stefl/svm/enumeration/MirrorFlag;
    .locals 2

    .line 6
    sget-object v0, Lat/stefl/svm/enumeration/MirrorFlag;->HORIZONTALLY:Lat/stefl/svm/enumeration/MirrorFlag;

    sget-object v1, Lat/stefl/svm/enumeration/MirrorFlag;->VERTICAL:Lat/stefl/svm/enumeration/MirrorFlag;

    filled-new-array {v0, v1}, [Lat/stefl/svm/enumeration/MirrorFlag;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 8
    new-instance v0, Lat/stefl/svm/enumeration/MirrorFlag;

    const-string v1, "HORIZONTALLY"

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lat/stefl/svm/enumeration/MirrorFlag;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lat/stefl/svm/enumeration/MirrorFlag;->HORIZONTALLY:Lat/stefl/svm/enumeration/MirrorFlag;

    new-instance v0, Lat/stefl/svm/enumeration/MirrorFlag;

    const-string v1, "VERTICAL"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v3, v2}, Lat/stefl/svm/enumeration/MirrorFlag;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lat/stefl/svm/enumeration/MirrorFlag;->VERTICAL:Lat/stefl/svm/enumeration/MirrorFlag;

    .line 6
    invoke-static {}, Lat/stefl/svm/enumeration/MirrorFlag;->$values()[Lat/stefl/svm/enumeration/MirrorFlag;

    move-result-object v0

    sput-object v0, Lat/stefl/svm/enumeration/MirrorFlag;->$VALUES:[Lat/stefl/svm/enumeration/MirrorFlag;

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

    .line 34
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 35
    iput p3, p0, Lat/stefl/svm/enumeration/MirrorFlag;->mask:I

    return-void
.end method

.method public static getCodeByMirrorFlags(Ljava/util/Set;)I
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lat/stefl/svm/enumeration/MirrorFlag;",
            ">;)I"
        }
    .end annotation

    .line 27
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lat/stefl/svm/enumeration/MirrorFlag;

    .line 28
    iget v1, v1, Lat/stefl/svm/enumeration/MirrorFlag;->mask:I

    or-int/2addr v0, v1

    goto :goto_0

    :cond_0
    return v0
.end method

.method public static getMirrorFlagsByCode(I)Ljava/util/Set;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Set<",
            "Lat/stefl/svm/enumeration/MirrorFlag;",
            ">;"
        }
    .end annotation

    .line 14
    invoke-static {}, Lat/stefl/svm/enumeration/MirrorFlag;->values()[Lat/stefl/svm/enumeration/MirrorFlag;

    move-result-object v0

    .line 15
    new-instance v1, Ljava/util/HashSet;

    array-length v2, v0

    invoke-direct {v1, v2}, Ljava/util/HashSet;-><init>(I)V

    const/4 v2, 0x0

    .line 17
    :goto_0
    array-length v3, v0

    if-ge v2, v3, :cond_1

    .line 18
    aget-object v3, v0, v2

    iget v4, v3, Lat/stefl/svm/enumeration/MirrorFlag;->mask:I

    and-int/2addr v4, p0

    if-eqz v4, :cond_0

    invoke-interface {v1, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v1
.end method

.method public static valueOf(Ljava/lang/String;)Lat/stefl/svm/enumeration/MirrorFlag;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 6
    const-class v0, Lat/stefl/svm/enumeration/MirrorFlag;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lat/stefl/svm/enumeration/MirrorFlag;

    return-object p0
.end method

.method public static values()[Lat/stefl/svm/enumeration/MirrorFlag;
    .locals 1

    .line 6
    sget-object v0, Lat/stefl/svm/enumeration/MirrorFlag;->$VALUES:[Lat/stefl/svm/enumeration/MirrorFlag;

    invoke-virtual {v0}, [Lat/stefl/svm/enumeration/MirrorFlag;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lat/stefl/svm/enumeration/MirrorFlag;

    return-object v0
.end method


# virtual methods
.method public getMask()I
    .locals 1

    .line 39
    iget v0, p0, Lat/stefl/svm/enumeration/MirrorFlag;->mask:I

    return v0
.end method
