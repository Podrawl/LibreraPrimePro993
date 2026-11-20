.class public final enum Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;
.super Ljava/lang/Enum;
.source "TokenType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

.field public static final enum EOF:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

.field public static final enum IDENTIFIER:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

.field public static final enum INTEGER:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

.field public static final enum STRING:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

.field public static final enum SYMBOL:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

.field public static final enum UNKNOWN:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

.field public static final enum UNTERMINATED_STRING:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

.field public static final enum WHITESPACE:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;


# direct methods
.method private static synthetic $values()[Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;
    .locals 8

    .line 3
    sget-object v0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->WHITESPACE:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    sget-object v1, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->IDENTIFIER:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    sget-object v2, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->SYMBOL:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    sget-object v3, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->STRING:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    sget-object v4, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->UNTERMINATED_STRING:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    sget-object v5, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->INTEGER:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    sget-object v6, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->EOF:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    sget-object v7, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->UNKNOWN:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    filled-new-array/range {v0 .. v7}, [Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 4
    new-instance v0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    const-string v1, "WHITESPACE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->WHITESPACE:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    .line 5
    new-instance v0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    const-string v1, "IDENTIFIER"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->IDENTIFIER:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    .line 6
    new-instance v0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    const-string v1, "SYMBOL"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->SYMBOL:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    .line 7
    new-instance v0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    const-string v1, "STRING"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->STRING:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    .line 8
    new-instance v0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    const-string v1, "UNTERMINATED_STRING"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->UNTERMINATED_STRING:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    .line 9
    new-instance v0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    const-string v1, "INTEGER"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->INTEGER:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    .line 10
    new-instance v0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    const-string v1, "EOF"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->EOF:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    .line 11
    new-instance v0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    const-string v1, "UNKNOWN"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->UNKNOWN:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    .line 3
    invoke-static {}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->$values()[Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    move-result-object v0

    sput-object v0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->$VALUES:[Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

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

.method public static valueOf(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;
    .locals 1

    .line 3
    const-class v0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    return-object p0
.end method

.method public static values()[Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;
    .locals 1

    .line 3
    sget-object v0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->$VALUES:[Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    invoke-virtual {v0}, [Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    return-object v0
.end method
