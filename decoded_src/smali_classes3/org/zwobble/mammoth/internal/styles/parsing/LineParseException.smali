.class Lorg/zwobble/mammoth/internal/styles/parsing/LineParseException;
.super Ljava/lang/RuntimeException;
.source "LineParseException.java"


# instance fields
.field private final characterIndex:I


# direct methods
.method private constructor <init>(ILjava/lang/String;)V
    .locals 0

    .line 11
    invoke-direct {p0, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 12
    iput p1, p0, Lorg/zwobble/mammoth/internal/styles/parsing/LineParseException;->characterIndex:I

    return-void
.end method

.method static lineParseException(Lorg/zwobble/mammoth/internal/styles/parsing/Token;Ljava/lang/String;)Lorg/zwobble/mammoth/internal/styles/parsing/LineParseException;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/zwobble/mammoth/internal/styles/parsing/Token<",
            "TT;>;",
            "Ljava/lang/String;",
            ")",
            "Lorg/zwobble/mammoth/internal/styles/parsing/LineParseException;"
        }
    .end annotation

    .line 5
    new-instance v0, Lorg/zwobble/mammoth/internal/styles/parsing/LineParseException;

    invoke-virtual {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/Token;->getCharacterIndex()I

    move-result p0

    invoke-direct {v0, p0, p1}, Lorg/zwobble/mammoth/internal/styles/parsing/LineParseException;-><init>(ILjava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method getCharacterIndex()I
    .locals 1

    .line 16
    iget v0, p0, Lorg/zwobble/mammoth/internal/styles/parsing/LineParseException;->characterIndex:I

    return v0
.end method
