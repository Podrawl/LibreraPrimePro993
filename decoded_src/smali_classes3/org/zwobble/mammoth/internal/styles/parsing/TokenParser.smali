.class public Lorg/zwobble/mammoth/internal/styles/parsing/TokenParser;
.super Ljava/lang/Object;
.source "TokenParser.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static parseClassName(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Ljava/util/Optional;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator<",
            "Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;",
            ">;)",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 7
    sget-object v0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->SYMBOL:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    const-string v1, "."

    invoke-virtual {p0, v0, v1}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->trySkip(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 8
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenParser;->parseIdentifier(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    return-object p0

    .line 10
    :cond_0
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object p0

    return-object p0
.end method

.method public static parseIdentifier(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator<",
            "Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 15
    sget-object v0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->IDENTIFIER:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    invoke-virtual {p0, v0}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->nextValue(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/EscapeSequences;->decode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static parseString(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator<",
            "Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 19
    sget-object v0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->STRING:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    invoke-virtual {p0, v0}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->next(Ljava/lang/Object;)Lorg/zwobble/mammoth/internal/styles/parsing/Token;

    move-result-object p0

    invoke-static {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenParser;->parseStringToken(Lorg/zwobble/mammoth/internal/styles/parsing/Token;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static parseStringToken(Lorg/zwobble/mammoth/internal/styles/parsing/Token;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/styles/parsing/Token<",
            "Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 23
    invoke-virtual {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/Token;->getValue()Ljava/lang/String;

    move-result-object p0

    .line 24
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/EscapeSequences;->decode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
