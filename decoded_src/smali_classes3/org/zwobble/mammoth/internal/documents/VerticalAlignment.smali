.class public final enum Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;
.super Ljava/lang/Enum;
.source "VerticalAlignment.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;

.field public static final enum BASELINE:Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;

.field public static final enum SUBSCRIPT:Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;

.field public static final enum SUPERSCRIPT:Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;


# direct methods
.method private static synthetic $values()[Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;
    .locals 3

    .line 3
    sget-object v0, Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;->SUPERSCRIPT:Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;

    sget-object v1, Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;->SUBSCRIPT:Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;

    sget-object v2, Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;->BASELINE:Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;

    filled-new-array {v0, v1, v2}, [Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 4
    new-instance v0, Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;

    const-string v1, "SUPERSCRIPT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;->SUPERSCRIPT:Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;

    .line 5
    new-instance v0, Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;

    const-string v1, "SUBSCRIPT"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;->SUBSCRIPT:Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;

    .line 6
    new-instance v0, Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;

    const-string v1, "BASELINE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;->BASELINE:Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;

    .line 3
    invoke-static {}, Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;->$values()[Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;

    move-result-object v0

    sput-object v0, Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;->$VALUES:[Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;
    .locals 1

    .line 3
    const-class v0, Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;

    return-object p0
.end method

.method public static values()[Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;
    .locals 1

    .line 3
    sget-object v0, Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;->$VALUES:[Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;

    invoke-virtual {v0}, [Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;

    return-object v0
.end method
