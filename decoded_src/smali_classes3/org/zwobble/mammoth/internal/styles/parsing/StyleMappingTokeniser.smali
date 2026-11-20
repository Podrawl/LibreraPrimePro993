.class public Lorg/zwobble/mammoth/internal/styles/parsing/StyleMappingTokeniser;
.super Ljava/lang/Object;
.source "StyleMappingTokeniser.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static tokenise(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator<",
            "Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;",
            ">;"
        }
    .end annotation

    .line 9
    new-instance v0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;

    .line 10
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/StyleMappingTokeniser;->tokeniseToList(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    new-instance v2, Lorg/zwobble/mammoth/internal/styles/parsing/Token;

    .line 11
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    sget-object v3, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->EOF:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    const-string v4, ""

    invoke-direct {v2, p0, v3, v4}, Lorg/zwobble/mammoth/internal/styles/parsing/Token;-><init>(ILjava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, v1, v2}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;-><init>(Ljava/util/List;Lorg/zwobble/mammoth/internal/styles/parsing/Token;)V

    return-object v0
.end method

.method public static tokeniseToList(Ljava/lang/String;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/styles/parsing/Token<",
            "Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;",
            ">;>;"
        }
    .end annotation

    .line 19
    new-instance v0, Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser;

    sget-object v1, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->UNKNOWN:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    const/4 v2, 0x6

    new-array v2, v2, [Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser$TokenRule;

    sget-object v3, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->IDENTIFIER:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    const-string v4, "(?:[a-zA-Z\\-_]|\\\\.)(?:(?:[a-zA-Z\\-_]|\\\\.)|[0-9])*"

    .line 22
    invoke-static {v3, v4}, Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser;->rule(Ljava/lang/Object;Ljava/lang/String;)Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser$TokenRule;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    sget-object v3, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->SYMBOL:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    const-string v4, ":|>|=>|\\^=|=|\\(|\\)|\\[|\\]|\\||!|\\."

    .line 23
    invoke-static {v3, v4}, Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser;->rule(Ljava/lang/Object;Ljava/lang/String;)Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser$TokenRule;

    move-result-object v3

    const/4 v4, 0x1

    aput-object v3, v2, v4

    sget-object v3, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->WHITESPACE:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    const-string v4, "\\s+"

    .line 24
    invoke-static {v3, v4}, Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser;->rule(Ljava/lang/Object;Ljava/lang/String;)Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser$TokenRule;

    move-result-object v3

    const/4 v4, 0x2

    aput-object v3, v2, v4

    sget-object v3, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->STRING:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    const-string v4, "\'(?:(?:\\\\.|[^\'])*)\'"

    .line 25
    invoke-static {v3, v4}, Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser;->rule(Ljava/lang/Object;Ljava/lang/String;)Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser$TokenRule;

    move-result-object v3

    const/4 v4, 0x3

    aput-object v3, v2, v4

    sget-object v3, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->UNTERMINATED_STRING:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    .line 26
    const-string v4, "\'(?:(?:\\\\.|[^\'])*)"

    invoke-static {v3, v4}, Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser;->rule(Ljava/lang/Object;Ljava/lang/String;)Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser$TokenRule;

    move-result-object v3

    const/4 v4, 0x4

    aput-object v3, v2, v4

    sget-object v3, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->INTEGER:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    const-string v4, "[0-9]+"

    .line 27
    invoke-static {v3, v4}, Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser;->rule(Ljava/lang/Object;Ljava/lang/String;)Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser$TokenRule;

    move-result-object v3

    const/4 v4, 0x5

    aput-object v3, v2, v4

    .line 21
    invoke-static {v2}, Lorg/zwobble/mammoth/internal/util/Lists;->list([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser;-><init>(Ljava/lang/Object;Ljava/util/List;)V

    .line 30
    invoke-virtual {v0, p0}, Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser;->tokenise(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method
