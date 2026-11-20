.class public final enum Lorg/ebookdroid/common/settings/types/PageType;
.super Ljava/lang/Enum;
.source "PageType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/ebookdroid/common/settings/types/PageType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/ebookdroid/common/settings/types/PageType;

.field public static final enum FULL_PAGE:Lorg/ebookdroid/common/settings/types/PageType;

.field public static final enum LEFT_PAGE:Lorg/ebookdroid/common/settings/types/PageType;

.field public static final enum RIGHT_PAGE:Lorg/ebookdroid/common/settings/types/PageType;


# instance fields
.field private final initialRect:Landroid/graphics/RectF;

.field private final leftPos:F

.field private final widthScale:F


# direct methods
.method private static synthetic $values()[Lorg/ebookdroid/common/settings/types/PageType;
    .locals 3

    .line 5
    sget-object v0, Lorg/ebookdroid/common/settings/types/PageType;->LEFT_PAGE:Lorg/ebookdroid/common/settings/types/PageType;

    sget-object v1, Lorg/ebookdroid/common/settings/types/PageType;->RIGHT_PAGE:Lorg/ebookdroid/common/settings/types/PageType;

    sget-object v2, Lorg/ebookdroid/common/settings/types/PageType;->FULL_PAGE:Lorg/ebookdroid/common/settings/types/PageType;

    filled-new-array {v0, v1, v2}, [Lorg/ebookdroid/common/settings/types/PageType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 6

    .line 10
    new-instance v0, Lorg/ebookdroid/common/settings/types/PageType;

    const-string v1, "LEFT_PAGE"

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/high16 v4, 0x40000000    # 2.0f

    invoke-direct {v0, v1, v2, v3, v4}, Lorg/ebookdroid/common/settings/types/PageType;-><init>(Ljava/lang/String;IFF)V

    sput-object v0, Lorg/ebookdroid/common/settings/types/PageType;->LEFT_PAGE:Lorg/ebookdroid/common/settings/types/PageType;

    .line 14
    new-instance v0, Lorg/ebookdroid/common/settings/types/PageType;

    const-string v1, "RIGHT_PAGE"

    const/4 v2, 0x1

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2, v5, v4}, Lorg/ebookdroid/common/settings/types/PageType;-><init>(Ljava/lang/String;IFF)V

    sput-object v0, Lorg/ebookdroid/common/settings/types/PageType;->RIGHT_PAGE:Lorg/ebookdroid/common/settings/types/PageType;

    .line 18
    new-instance v0, Lorg/ebookdroid/common/settings/types/PageType;

    const-string v1, "FULL_PAGE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2, v3, v5}, Lorg/ebookdroid/common/settings/types/PageType;-><init>(Ljava/lang/String;IFF)V

    sput-object v0, Lorg/ebookdroid/common/settings/types/PageType;->FULL_PAGE:Lorg/ebookdroid/common/settings/types/PageType;

    .line 5
    invoke-static {}, Lorg/ebookdroid/common/settings/types/PageType;->$values()[Lorg/ebookdroid/common/settings/types/PageType;

    move-result-object v0

    sput-object v0, Lorg/ebookdroid/common/settings/types/PageType;->$VALUES:[Lorg/ebookdroid/common/settings/types/PageType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IFF)V
    .locals 3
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
            "(FF)V"
        }
    .end annotation

    .line 24
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 25
    new-instance p1, Landroid/graphics/RectF;

    div-float p2, p3, p4

    const/high16 v0, 0x3f800000    # 1.0f

    add-float v1, p3, v0

    div-float/2addr v1, p4

    const/4 v2, 0x0

    invoke-direct {p1, p2, v2, v1, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object p1, p0, Lorg/ebookdroid/common/settings/types/PageType;->initialRect:Landroid/graphics/RectF;

    .line 26
    iput p3, p0, Lorg/ebookdroid/common/settings/types/PageType;->leftPos:F

    .line 27
    iput p4, p0, Lorg/ebookdroid/common/settings/types/PageType;->widthScale:F

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/ebookdroid/common/settings/types/PageType;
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
    const-class v0, Lorg/ebookdroid/common/settings/types/PageType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/ebookdroid/common/settings/types/PageType;

    return-object p0
.end method

.method public static values()[Lorg/ebookdroid/common/settings/types/PageType;
    .locals 1

    .line 5
    sget-object v0, Lorg/ebookdroid/common/settings/types/PageType;->$VALUES:[Lorg/ebookdroid/common/settings/types/PageType;

    invoke-virtual {v0}, [Lorg/ebookdroid/common/settings/types/PageType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/ebookdroid/common/settings/types/PageType;

    return-object v0
.end method


# virtual methods
.method public getInitialRect()Landroid/graphics/RectF;
    .locals 1

    .line 31
    iget-object v0, p0, Lorg/ebookdroid/common/settings/types/PageType;->initialRect:Landroid/graphics/RectF;

    return-object v0
.end method

.method public getLeftPos()F
    .locals 1

    .line 35
    iget v0, p0, Lorg/ebookdroid/common/settings/types/PageType;->leftPos:F

    return v0
.end method

.method public getWidthScale()F
    .locals 1

    .line 39
    iget v0, p0, Lorg/ebookdroid/common/settings/types/PageType;->widthScale:F

    return v0
.end method
