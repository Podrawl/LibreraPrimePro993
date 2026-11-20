.class public final enum Lorg/ebookdroid/common/settings/types/DocumentViewMode;
.super Ljava/lang/Enum;
.source "DocumentViewMode.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/ebookdroid/common/settings/types/DocumentViewMode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/ebookdroid/common/settings/types/DocumentViewMode;

.field public static final enum HORIZONTAL_SCROLL:Lorg/ebookdroid/common/settings/types/DocumentViewMode;

.field public static final enum VERTICALL_SCROLL:Lorg/ebookdroid/common/settings/types/DocumentViewMode;


# instance fields
.field private final pageAlign:Lorg/ebookdroid/common/settings/types/PageAlign;


# direct methods
.method private static synthetic $values()[Lorg/ebookdroid/common/settings/types/DocumentViewMode;
    .locals 2

    .line 10
    sget-object v0, Lorg/ebookdroid/common/settings/types/DocumentViewMode;->VERTICALL_SCROLL:Lorg/ebookdroid/common/settings/types/DocumentViewMode;

    sget-object v1, Lorg/ebookdroid/common/settings/types/DocumentViewMode;->HORIZONTAL_SCROLL:Lorg/ebookdroid/common/settings/types/DocumentViewMode;

    filled-new-array {v0, v1}, [Lorg/ebookdroid/common/settings/types/DocumentViewMode;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 5

    .line 12
    new-instance v0, Lorg/ebookdroid/common/settings/types/DocumentViewMode;

    sget-object v1, Lorg/ebookdroid/common/settings/types/PageAlign;->WIDTH:Lorg/ebookdroid/common/settings/types/PageAlign;

    const-class v2, Lorg/ebookdroid/core/VScrollController;

    const-string v3, "VERTICALL_SCROLL"

    const/4 v4, 0x0

    invoke-direct {v0, v3, v4, v1, v2}, Lorg/ebookdroid/common/settings/types/DocumentViewMode;-><init>(Ljava/lang/String;ILorg/ebookdroid/common/settings/types/PageAlign;Ljava/lang/Class;)V

    sput-object v0, Lorg/ebookdroid/common/settings/types/DocumentViewMode;->VERTICALL_SCROLL:Lorg/ebookdroid/common/settings/types/DocumentViewMode;

    .line 14
    new-instance v0, Lorg/ebookdroid/common/settings/types/DocumentViewMode;

    sget-object v1, Lorg/ebookdroid/common/settings/types/PageAlign;->HEIGHT:Lorg/ebookdroid/common/settings/types/PageAlign;

    const-class v2, Lorg/ebookdroid/core/HScrollController;

    const-string v3, "HORIZONTAL_SCROLL"

    const/4 v4, 0x1

    invoke-direct {v0, v3, v4, v1, v2}, Lorg/ebookdroid/common/settings/types/DocumentViewMode;-><init>(Ljava/lang/String;ILorg/ebookdroid/common/settings/types/PageAlign;Ljava/lang/Class;)V

    sput-object v0, Lorg/ebookdroid/common/settings/types/DocumentViewMode;->HORIZONTAL_SCROLL:Lorg/ebookdroid/common/settings/types/DocumentViewMode;

    .line 10
    invoke-static {}, Lorg/ebookdroid/common/settings/types/DocumentViewMode;->$values()[Lorg/ebookdroid/common/settings/types/DocumentViewMode;

    move-result-object v0

    sput-object v0, Lorg/ebookdroid/common/settings/types/DocumentViewMode;->$VALUES:[Lorg/ebookdroid/common/settings/types/DocumentViewMode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILorg/ebookdroid/common/settings/types/PageAlign;Ljava/lang/Class;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x10,
            0x10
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
            "Lorg/ebookdroid/common/settings/types/PageAlign;",
            "Ljava/lang/Class<",
            "+",
            "Lorg/ebookdroid/ui/viewer/IViewController;",
            ">;)V"
        }
    .end annotation

    .line 19
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 20
    iput-object p3, p0, Lorg/ebookdroid/common/settings/types/DocumentViewMode;->pageAlign:Lorg/ebookdroid/common/settings/types/PageAlign;

    return-void
.end method

.method public static getPageAlign(Lcom/foobnix/model/AppBook;)Lorg/ebookdroid/common/settings/types/PageAlign;
    .locals 0

    .line 30
    sget-object p0, Lorg/ebookdroid/common/settings/types/PageAlign;->AUTO:Lorg/ebookdroid/common/settings/types/PageAlign;

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/ebookdroid/common/settings/types/DocumentViewMode;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 10
    const-class v0, Lorg/ebookdroid/common/settings/types/DocumentViewMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/ebookdroid/common/settings/types/DocumentViewMode;

    return-object p0
.end method

.method public static values()[Lorg/ebookdroid/common/settings/types/DocumentViewMode;
    .locals 1

    .line 10
    sget-object v0, Lorg/ebookdroid/common/settings/types/DocumentViewMode;->$VALUES:[Lorg/ebookdroid/common/settings/types/DocumentViewMode;

    invoke-virtual {v0}, [Lorg/ebookdroid/common/settings/types/DocumentViewMode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/ebookdroid/common/settings/types/DocumentViewMode;

    return-object v0
.end method


# virtual methods
.method public create(Lorg/ebookdroid/ui/viewer/IActivityController;)Lorg/ebookdroid/ui/viewer/IViewController;
    .locals 1

    .line 26
    new-instance v0, Lorg/ebookdroid/core/VScrollController;

    invoke-direct {v0, p1}, Lorg/ebookdroid/core/VScrollController;-><init>(Lorg/ebookdroid/ui/viewer/IActivityController;)V

    return-object v0
.end method
