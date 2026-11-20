.class public final enum Lorg/zwobble/mammoth/internal/documents/Break$Type;
.super Ljava/lang/Enum;
.source "Break.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/zwobble/mammoth/internal/documents/Break;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Type"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/zwobble/mammoth/internal/documents/Break$Type;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/zwobble/mammoth/internal/documents/Break$Type;

.field public static final enum COLUMN:Lorg/zwobble/mammoth/internal/documents/Break$Type;

.field public static final enum LINE:Lorg/zwobble/mammoth/internal/documents/Break$Type;

.field public static final enum PAGE:Lorg/zwobble/mammoth/internal/documents/Break$Type;


# direct methods
.method private static synthetic $values()[Lorg/zwobble/mammoth/internal/documents/Break$Type;
    .locals 3

    .line 4
    sget-object v0, Lorg/zwobble/mammoth/internal/documents/Break$Type;->LINE:Lorg/zwobble/mammoth/internal/documents/Break$Type;

    sget-object v1, Lorg/zwobble/mammoth/internal/documents/Break$Type;->PAGE:Lorg/zwobble/mammoth/internal/documents/Break$Type;

    sget-object v2, Lorg/zwobble/mammoth/internal/documents/Break$Type;->COLUMN:Lorg/zwobble/mammoth/internal/documents/Break$Type;

    filled-new-array {v0, v1, v2}, [Lorg/zwobble/mammoth/internal/documents/Break$Type;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 5
    new-instance v0, Lorg/zwobble/mammoth/internal/documents/Break$Type;

    const-string v1, "LINE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/zwobble/mammoth/internal/documents/Break$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/zwobble/mammoth/internal/documents/Break$Type;->LINE:Lorg/zwobble/mammoth/internal/documents/Break$Type;

    .line 6
    new-instance v0, Lorg/zwobble/mammoth/internal/documents/Break$Type;

    const-string v1, "PAGE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lorg/zwobble/mammoth/internal/documents/Break$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/zwobble/mammoth/internal/documents/Break$Type;->PAGE:Lorg/zwobble/mammoth/internal/documents/Break$Type;

    .line 7
    new-instance v0, Lorg/zwobble/mammoth/internal/documents/Break$Type;

    const-string v1, "COLUMN"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lorg/zwobble/mammoth/internal/documents/Break$Type;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/zwobble/mammoth/internal/documents/Break$Type;->COLUMN:Lorg/zwobble/mammoth/internal/documents/Break$Type;

    .line 4
    invoke-static {}, Lorg/zwobble/mammoth/internal/documents/Break$Type;->$values()[Lorg/zwobble/mammoth/internal/documents/Break$Type;

    move-result-object v0

    sput-object v0, Lorg/zwobble/mammoth/internal/documents/Break$Type;->$VALUES:[Lorg/zwobble/mammoth/internal/documents/Break$Type;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 4
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/documents/Break$Type;
    .locals 1

    .line 4
    const-class v0, Lorg/zwobble/mammoth/internal/documents/Break$Type;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/zwobble/mammoth/internal/documents/Break$Type;

    return-object p0
.end method

.method public static values()[Lorg/zwobble/mammoth/internal/documents/Break$Type;
    .locals 1

    .line 4
    sget-object v0, Lorg/zwobble/mammoth/internal/documents/Break$Type;->$VALUES:[Lorg/zwobble/mammoth/internal/documents/Break$Type;

    invoke-virtual {v0}, [Lorg/zwobble/mammoth/internal/documents/Break$Type;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/zwobble/mammoth/internal/documents/Break$Type;

    return-object v0
.end method
