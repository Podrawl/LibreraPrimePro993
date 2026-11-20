.class public final enum Lorg/ebookdroid/common/settings/types/PageAlign;
.super Ljava/lang/Enum;
.source "PageAlign.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/ebookdroid/common/settings/types/PageAlign;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/ebookdroid/common/settings/types/PageAlign;

.field public static final enum AUTO:Lorg/ebookdroid/common/settings/types/PageAlign;

.field public static final enum HEIGHT:Lorg/ebookdroid/common/settings/types/PageAlign;

.field public static final enum WIDTH:Lorg/ebookdroid/common/settings/types/PageAlign;


# direct methods
.method private static synthetic $values()[Lorg/ebookdroid/common/settings/types/PageAlign;
    .locals 3

    .line 4
    sget-object v0, Lorg/ebookdroid/common/settings/types/PageAlign;->WIDTH:Lorg/ebookdroid/common/settings/types/PageAlign;

    sget-object v1, Lorg/ebookdroid/common/settings/types/PageAlign;->HEIGHT:Lorg/ebookdroid/common/settings/types/PageAlign;

    sget-object v2, Lorg/ebookdroid/common/settings/types/PageAlign;->AUTO:Lorg/ebookdroid/common/settings/types/PageAlign;

    filled-new-array {v0, v1, v2}, [Lorg/ebookdroid/common/settings/types/PageAlign;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 6
    new-instance v0, Lorg/ebookdroid/common/settings/types/PageAlign;

    const-string v1, "WIDTH"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/ebookdroid/common/settings/types/PageAlign;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/ebookdroid/common/settings/types/PageAlign;->WIDTH:Lorg/ebookdroid/common/settings/types/PageAlign;

    .line 8
    new-instance v0, Lorg/ebookdroid/common/settings/types/PageAlign;

    const-string v1, "HEIGHT"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lorg/ebookdroid/common/settings/types/PageAlign;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/ebookdroid/common/settings/types/PageAlign;->HEIGHT:Lorg/ebookdroid/common/settings/types/PageAlign;

    .line 10
    new-instance v0, Lorg/ebookdroid/common/settings/types/PageAlign;

    const-string v1, "AUTO"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lorg/ebookdroid/common/settings/types/PageAlign;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/ebookdroid/common/settings/types/PageAlign;->AUTO:Lorg/ebookdroid/common/settings/types/PageAlign;

    .line 4
    invoke-static {}, Lorg/ebookdroid/common/settings/types/PageAlign;->$values()[Lorg/ebookdroid/common/settings/types/PageAlign;

    move-result-object v0

    sput-object v0, Lorg/ebookdroid/common/settings/types/PageAlign;->$VALUES:[Lorg/ebookdroid/common/settings/types/PageAlign;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 4
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/ebookdroid/common/settings/types/PageAlign;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 4
    const-class v0, Lorg/ebookdroid/common/settings/types/PageAlign;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/ebookdroid/common/settings/types/PageAlign;

    return-object p0
.end method

.method public static values()[Lorg/ebookdroid/common/settings/types/PageAlign;
    .locals 1

    .line 4
    sget-object v0, Lorg/ebookdroid/common/settings/types/PageAlign;->$VALUES:[Lorg/ebookdroid/common/settings/types/PageAlign;

    invoke-virtual {v0}, [Lorg/ebookdroid/common/settings/types/PageAlign;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/ebookdroid/common/settings/types/PageAlign;

    return-object v0
.end method
