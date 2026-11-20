.class public Lorg/zwobble/mammoth/internal/styles/parsing/HtmlPathParser;
.super Ljava/lang/Object;
.source "HtmlPathParser.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$parseIsFresh$0(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)V
    .locals 2

    .line 76
    sget-object v0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->SYMBOL:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    const-string v1, ":"

    invoke-virtual {p0, v0, v1}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->skip(Ljava/lang/Object;Ljava/lang/String;)V

    .line 77
    sget-object v0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->IDENTIFIER:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    const-string v1, "fresh"

    invoke-virtual {p0, v0, v1}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->skip(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$parseSeparator$1(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)V
    .locals 2

    .line 83
    sget-object v0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->SYMBOL:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    const-string v1, ":"

    invoke-virtual {p0, v0, v1}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->skip(Ljava/lang/Object;Ljava/lang/String;)V

    .line 84
    sget-object v0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->IDENTIFIER:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    const-string v1, "separator"

    invoke-virtual {p0, v0, v1}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->skip(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public static parse(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Lorg/zwobble/mammoth/internal/styles/HtmlPath;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator<",
            "Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;",
            ">;)",
            "Lorg/zwobble/mammoth/internal/styles/HtmlPath;"
        }
    .end annotation

    .line 18
    sget-object v0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->SYMBOL:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    const-string v1, "!"

    invoke-virtual {p0, v0, v1}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->trySkip(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 19
    sget-object p0, Lorg/zwobble/mammoth/internal/styles/HtmlPath;->IGNORE:Lorg/zwobble/mammoth/internal/styles/HtmlPath;

    return-object p0

    .line 21
    :cond_0
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/HtmlPathParser;->parseHtmlPathElements(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Lorg/zwobble/mammoth/internal/styles/HtmlPath;

    move-result-object p0

    return-object p0
.end method

.method private static parseClassNames(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator<",
            "Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 63
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 65
    :goto_0
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenParser;->parseClassName(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Ljava/util/Optional;

    move-result-object v1

    .line 66
    invoke-virtual {v1}, Ljava/util/Optional;->isPresent()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 67
    invoke-virtual {v1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private static parseElement(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Lorg/zwobble/mammoth/internal/styles/HtmlPathElement;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator<",
            "Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;",
            ">;)",
            "Lorg/zwobble/mammoth/internal/styles/HtmlPathElement;"
        }
    .end annotation

    .line 43
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/HtmlPathParser;->parseTagNames(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Ljava/util/List;

    move-result-object v0

    .line 44
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/HtmlPathParser;->parseClassNames(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Ljava/util/List;

    move-result-object v1

    .line 45
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 46
    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Maps;->map()Ljava/util/Map;

    move-result-object v1

    goto :goto_0

    .line 47
    :cond_0
    const-string v2, " "

    invoke-static {v2, v1}, Lkotlin/UByte$$ExternalSyntheticBackport0;->m(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "class"

    invoke-static {v2, v1}, Lorg/zwobble/mammoth/internal/util/Maps;->map(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v1

    .line 48
    :goto_0
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/HtmlPathParser;->parseIsFresh(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Z

    move-result v2

    .line 49
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/HtmlPathParser;->parseSeparator(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Ljava/lang/String;

    move-result-object p0

    .line 50
    new-instance v3, Lorg/zwobble/mammoth/internal/styles/HtmlPathElement;

    new-instance v4, Lorg/zwobble/mammoth/internal/html/HtmlTag;

    xor-int/lit8 v2, v2, 0x1

    invoke-direct {v4, v0, v1, v2, p0}, Lorg/zwobble/mammoth/internal/html/HtmlTag;-><init>(Ljava/util/List;Ljava/util/Map;ZLjava/lang/String;)V

    invoke-direct {v3, v4}, Lorg/zwobble/mammoth/internal/styles/HtmlPathElement;-><init>(Lorg/zwobble/mammoth/internal/html/HtmlTag;)V

    return-object v3
.end method

.method private static parseHtmlPathElements(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Lorg/zwobble/mammoth/internal/styles/HtmlPath;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator<",
            "Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;",
            ">;)",
            "Lorg/zwobble/mammoth/internal/styles/HtmlPath;"
        }
    .end annotation

    .line 26
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 28
    invoke-virtual {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->peekTokenType()Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->IDENTIFIER:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    if-ne v1, v2, :cond_0

    .line 29
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/HtmlPathParser;->parseElement(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Lorg/zwobble/mammoth/internal/styles/HtmlPathElement;

    move-result-object v1

    .line 30
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 31
    :goto_0
    invoke-virtual {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->peekTokenType()Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->WHITESPACE:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    if-ne v1, v2, :cond_0

    const/4 v1, 0x1

    sget-object v2, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->SYMBOL:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    const-string v3, ">"

    invoke-virtual {p0, v1, v2, v3}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->isNext(ILjava/lang/Object;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 32
    sget-object v1, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->WHITESPACE:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    invoke-virtual {p0, v1}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->skip(Ljava/lang/Object;)V

    .line 33
    sget-object v1, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->SYMBOL:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    invoke-virtual {p0, v1, v3}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->skip(Ljava/lang/Object;Ljava/lang/String;)V

    .line 34
    sget-object v1, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->WHITESPACE:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    invoke-virtual {p0, v1}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->skip(Ljava/lang/Object;)V

    .line 35
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/HtmlPathParser;->parseElement(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Lorg/zwobble/mammoth/internal/styles/HtmlPathElement;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 39
    :cond_0
    new-instance p0, Lorg/zwobble/mammoth/internal/styles/HtmlPathElements;

    invoke-direct {p0, v0}, Lorg/zwobble/mammoth/internal/styles/HtmlPathElements;-><init>(Ljava/util/List;)V

    return-object p0
.end method

.method private static parseIsFresh(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator<",
            "Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;",
            ">;)Z"
        }
    .end annotation

    .line 75
    new-instance v0, Lorg/zwobble/mammoth/internal/styles/parsing/HtmlPathParser$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lorg/zwobble/mammoth/internal/styles/parsing/HtmlPathParser$$ExternalSyntheticLambda0;-><init>(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)V

    invoke-virtual {p0, v0}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->tryParse(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator$Action;)Z

    move-result p0

    return p0
.end method

.method private static parseSeparator(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator<",
            "Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 82
    new-instance v0, Lorg/zwobble/mammoth/internal/styles/parsing/HtmlPathParser$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lorg/zwobble/mammoth/internal/styles/parsing/HtmlPathParser$$ExternalSyntheticLambda1;-><init>(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)V

    invoke-virtual {p0, v0}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->tryParse(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator$Action;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 87
    sget-object v0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->SYMBOL:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    const-string v1, "("

    invoke-virtual {p0, v0, v1}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->skip(Ljava/lang/Object;Ljava/lang/String;)V

    .line 88
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenParser;->parseString(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Ljava/lang/String;

    move-result-object v0

    .line 89
    sget-object v1, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->SYMBOL:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    const-string v2, ")"

    invoke-virtual {p0, v1, v2}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->skip(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0

    .line 92
    :cond_0
    const-string p0, ""

    return-object p0
.end method

.method private static parseTagNames(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator<",
            "Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 54
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 55
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenParser;->parseIdentifier(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 56
    :goto_0
    sget-object v1, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->SYMBOL:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    const-string v2, "|"

    invoke-virtual {p0, v1, v2}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->trySkip(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 57
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenParser;->parseIdentifier(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method
