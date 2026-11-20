.class public final enum Lorg/ebookdroid/common/settings/types/ToastPosition;
.super Ljava/lang/Enum;
.source "ToastPosition.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/ebookdroid/common/settings/types/ToastPosition;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/ebookdroid/common/settings/types/ToastPosition;

.field public static final enum Bottom:Lorg/ebookdroid/common/settings/types/ToastPosition;

.field public static final enum Invisible:Lorg/ebookdroid/common/settings/types/ToastPosition;

.field public static final enum LeftBottom:Lorg/ebookdroid/common/settings/types/ToastPosition;

.field public static final enum LeftTop:Lorg/ebookdroid/common/settings/types/ToastPosition;

.field public static final enum RightBottom:Lorg/ebookdroid/common/settings/types/ToastPosition;

.field public static final enum RightTop:Lorg/ebookdroid/common/settings/types/ToastPosition;


# instance fields
.field public final position:I


# direct methods
.method private static synthetic $values()[Lorg/ebookdroid/common/settings/types/ToastPosition;
    .locals 6

    .line 9
    sget-object v0, Lorg/ebookdroid/common/settings/types/ToastPosition;->Invisible:Lorg/ebookdroid/common/settings/types/ToastPosition;

    sget-object v1, Lorg/ebookdroid/common/settings/types/ToastPosition;->LeftTop:Lorg/ebookdroid/common/settings/types/ToastPosition;

    sget-object v2, Lorg/ebookdroid/common/settings/types/ToastPosition;->RightTop:Lorg/ebookdroid/common/settings/types/ToastPosition;

    sget-object v3, Lorg/ebookdroid/common/settings/types/ToastPosition;->LeftBottom:Lorg/ebookdroid/common/settings/types/ToastPosition;

    sget-object v4, Lorg/ebookdroid/common/settings/types/ToastPosition;->Bottom:Lorg/ebookdroid/common/settings/types/ToastPosition;

    sget-object v5, Lorg/ebookdroid/common/settings/types/ToastPosition;->RightBottom:Lorg/ebookdroid/common/settings/types/ToastPosition;

    filled-new-array/range {v0 .. v5}, [Lorg/ebookdroid/common/settings/types/ToastPosition;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 14
    new-instance v0, Lorg/ebookdroid/common/settings/types/ToastPosition;

    const-string v1, "Invisible"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lorg/ebookdroid/common/settings/types/ToastPosition;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/ebookdroid/common/settings/types/ToastPosition;->Invisible:Lorg/ebookdroid/common/settings/types/ToastPosition;

    .line 18
    new-instance v0, Lorg/ebookdroid/common/settings/types/ToastPosition;

    const/4 v1, 0x1

    const/16 v2, 0x33

    const-string v3, "LeftTop"

    invoke-direct {v0, v3, v1, v2}, Lorg/ebookdroid/common/settings/types/ToastPosition;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/ebookdroid/common/settings/types/ToastPosition;->LeftTop:Lorg/ebookdroid/common/settings/types/ToastPosition;

    .line 22
    new-instance v0, Lorg/ebookdroid/common/settings/types/ToastPosition;

    const/4 v1, 0x2

    const/16 v2, 0x35

    const-string v3, "RightTop"

    invoke-direct {v0, v3, v1, v2}, Lorg/ebookdroid/common/settings/types/ToastPosition;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/ebookdroid/common/settings/types/ToastPosition;->RightTop:Lorg/ebookdroid/common/settings/types/ToastPosition;

    .line 26
    new-instance v0, Lorg/ebookdroid/common/settings/types/ToastPosition;

    const/4 v1, 0x3

    const/16 v2, 0x53

    const-string v3, "LeftBottom"

    invoke-direct {v0, v3, v1, v2}, Lorg/ebookdroid/common/settings/types/ToastPosition;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/ebookdroid/common/settings/types/ToastPosition;->LeftBottom:Lorg/ebookdroid/common/settings/types/ToastPosition;

    .line 30
    new-instance v0, Lorg/ebookdroid/common/settings/types/ToastPosition;

    const/4 v1, 0x4

    const/16 v2, 0x51

    const-string v3, "Bottom"

    invoke-direct {v0, v3, v1, v2}, Lorg/ebookdroid/common/settings/types/ToastPosition;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/ebookdroid/common/settings/types/ToastPosition;->Bottom:Lorg/ebookdroid/common/settings/types/ToastPosition;

    .line 34
    new-instance v0, Lorg/ebookdroid/common/settings/types/ToastPosition;

    const/4 v1, 0x5

    const/16 v2, 0x55

    const-string v3, "RightBottom"

    invoke-direct {v0, v3, v1, v2}, Lorg/ebookdroid/common/settings/types/ToastPosition;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/ebookdroid/common/settings/types/ToastPosition;->RightBottom:Lorg/ebookdroid/common/settings/types/ToastPosition;

    .line 9
    invoke-static {}, Lorg/ebookdroid/common/settings/types/ToastPosition;->$values()[Lorg/ebookdroid/common/settings/types/ToastPosition;

    move-result-object v0

    sput-object v0, Lorg/ebookdroid/common/settings/types/ToastPosition;->$VALUES:[Lorg/ebookdroid/common/settings/types/ToastPosition;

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
    iput p3, p0, Lorg/ebookdroid/common/settings/types/ToastPosition;->position:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/ebookdroid/common/settings/types/ToastPosition;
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
    const-class v0, Lorg/ebookdroid/common/settings/types/ToastPosition;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/ebookdroid/common/settings/types/ToastPosition;

    return-object p0
.end method

.method public static values()[Lorg/ebookdroid/common/settings/types/ToastPosition;
    .locals 1

    .line 9
    sget-object v0, Lorg/ebookdroid/common/settings/types/ToastPosition;->$VALUES:[Lorg/ebookdroid/common/settings/types/ToastPosition;

    invoke-virtual {v0}, [Lorg/ebookdroid/common/settings/types/ToastPosition;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/ebookdroid/common/settings/types/ToastPosition;

    return-object v0
.end method
