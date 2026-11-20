.class public final enum Lorg/ebookdroid/common/touch/TouchManager$Touch;
.super Ljava/lang/Enum;
.source "TouchManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/ebookdroid/common/touch/TouchManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Touch"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/ebookdroid/common/touch/TouchManager$Touch;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/ebookdroid/common/touch/TouchManager$Touch;

.field public static final enum DoubleTap:Lorg/ebookdroid/common/touch/TouchManager$Touch;

.field public static final enum LongTap:Lorg/ebookdroid/common/touch/TouchManager$Touch;

.field public static final enum SingleTap:Lorg/ebookdroid/common/touch/TouchManager$Touch;

.field public static final enum TwoFingerTap:Lorg/ebookdroid/common/touch/TouchManager$Touch;


# direct methods
.method private static synthetic $values()[Lorg/ebookdroid/common/touch/TouchManager$Touch;
    .locals 4

    .line 5
    sget-object v0, Lorg/ebookdroid/common/touch/TouchManager$Touch;->SingleTap:Lorg/ebookdroid/common/touch/TouchManager$Touch;

    sget-object v1, Lorg/ebookdroid/common/touch/TouchManager$Touch;->DoubleTap:Lorg/ebookdroid/common/touch/TouchManager$Touch;

    sget-object v2, Lorg/ebookdroid/common/touch/TouchManager$Touch;->LongTap:Lorg/ebookdroid/common/touch/TouchManager$Touch;

    sget-object v3, Lorg/ebookdroid/common/touch/TouchManager$Touch;->TwoFingerTap:Lorg/ebookdroid/common/touch/TouchManager$Touch;

    filled-new-array {v0, v1, v2, v3}, [Lorg/ebookdroid/common/touch/TouchManager$Touch;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 6
    new-instance v0, Lorg/ebookdroid/common/touch/TouchManager$Touch;

    const-string v1, "SingleTap"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/ebookdroid/common/touch/TouchManager$Touch;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/ebookdroid/common/touch/TouchManager$Touch;->SingleTap:Lorg/ebookdroid/common/touch/TouchManager$Touch;

    new-instance v0, Lorg/ebookdroid/common/touch/TouchManager$Touch;

    const-string v1, "DoubleTap"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lorg/ebookdroid/common/touch/TouchManager$Touch;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/ebookdroid/common/touch/TouchManager$Touch;->DoubleTap:Lorg/ebookdroid/common/touch/TouchManager$Touch;

    new-instance v0, Lorg/ebookdroid/common/touch/TouchManager$Touch;

    const-string v1, "LongTap"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lorg/ebookdroid/common/touch/TouchManager$Touch;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/ebookdroid/common/touch/TouchManager$Touch;->LongTap:Lorg/ebookdroid/common/touch/TouchManager$Touch;

    new-instance v0, Lorg/ebookdroid/common/touch/TouchManager$Touch;

    const-string v1, "TwoFingerTap"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lorg/ebookdroid/common/touch/TouchManager$Touch;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/ebookdroid/common/touch/TouchManager$Touch;->TwoFingerTap:Lorg/ebookdroid/common/touch/TouchManager$Touch;

    .line 5
    invoke-static {}, Lorg/ebookdroid/common/touch/TouchManager$Touch;->$values()[Lorg/ebookdroid/common/touch/TouchManager$Touch;

    move-result-object v0

    sput-object v0, Lorg/ebookdroid/common/touch/TouchManager$Touch;->$VALUES:[Lorg/ebookdroid/common/touch/TouchManager$Touch;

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

    .line 5
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/ebookdroid/common/touch/TouchManager$Touch;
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
    const-class v0, Lorg/ebookdroid/common/touch/TouchManager$Touch;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/ebookdroid/common/touch/TouchManager$Touch;

    return-object p0
.end method

.method public static values()[Lorg/ebookdroid/common/touch/TouchManager$Touch;
    .locals 1

    .line 5
    sget-object v0, Lorg/ebookdroid/common/touch/TouchManager$Touch;->$VALUES:[Lorg/ebookdroid/common/touch/TouchManager$Touch;

    invoke-virtual {v0}, [Lorg/ebookdroid/common/touch/TouchManager$Touch;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/ebookdroid/common/touch/TouchManager$Touch;

    return-object v0
.end method
