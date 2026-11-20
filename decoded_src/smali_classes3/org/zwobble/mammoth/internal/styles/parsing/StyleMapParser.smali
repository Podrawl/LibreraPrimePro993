.class public Lorg/zwobble/mammoth/internal/styles/parsing/StyleMapParser;
.super Ljava/lang/Object;
.source "StyleMapParser.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static generateErrorMessage(Ljava/lang/String;IILjava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 68
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "error reading style map at line "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ", character "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    add-int/lit8 v0, p2, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ": "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, "\n\n"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " "

    .line 71
    invoke-static {p1, p2}, Lorg/zwobble/mammoth/internal/styles/parsing/StyleMapParser;->repeatString(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "^"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static handleLine(Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;Ljava/lang/String;)V
    .locals 1

    .line 32
    const-string v0, "#"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 35
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 36
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    :goto_0
    return-void

    .line 40
    :cond_1
    invoke-static {p1}, Lorg/zwobble/mammoth/internal/styles/parsing/StyleMapParser;->parseStyleMapping(Ljava/lang/String;)Ljava/util/function/Consumer;

    move-result-object p1

    invoke-interface {p1, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$parseStyleMapping$0(Ljava/util/function/BiConsumer;Lorg/zwobble/mammoth/internal/styles/HtmlPath;Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;)V
    .locals 0

    .line 55
    invoke-interface {p0, p2, p1}, Ljava/util/function/BiConsumer;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public static parse(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/styles/StyleMap;
    .locals 1

    .line 15
    const-string v0, "\\r?\\n"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/StyleMapParser;->parseStyleMappings(Ljava/util/List;)Lorg/zwobble/mammoth/internal/styles/StyleMap;

    move-result-object p0

    return-object p0
.end method

.method private static parseHtmlPath(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Lorg/zwobble/mammoth/internal/styles/HtmlPath;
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

    .line 59
    invoke-virtual {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->peekTokenType()Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->EOF:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    if-ne v0, v1, :cond_0

    .line 60
    sget-object p0, Lorg/zwobble/mammoth/internal/styles/HtmlPath;->EMPTY:Lorg/zwobble/mammoth/internal/styles/HtmlPath;

    return-object p0

    .line 62
    :cond_0
    sget-object v0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->WHITESPACE:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    invoke-virtual {p0, v0}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->skip(Ljava/lang/Object;)V

    .line 63
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/HtmlPathParser;->parse(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Lorg/zwobble/mammoth/internal/styles/HtmlPath;

    move-result-object p0

    return-object p0
.end method

.method private static parseStyleMapping(Ljava/lang/String;)Ljava/util/function/Consumer;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/function/Consumer<",
            "Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;",
            ">;"
        }
    .end annotation

    .line 44
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/StyleMappingTokeniser;->tokenise(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;

    move-result-object p0

    .line 46
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/DocumentMatcherParser;->parse(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Ljava/util/function/BiConsumer;

    move-result-object v0

    .line 48
    sget-object v1, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->WHITESPACE:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    invoke-virtual {p0, v1}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->skip(Ljava/lang/Object;)V

    .line 49
    sget-object v1, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->SYMBOL:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    const-string v2, "=>"

    invoke-virtual {p0, v1, v2}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->skip(Ljava/lang/Object;Ljava/lang/String;)V

    .line 51
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/StyleMapParser;->parseHtmlPath(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Lorg/zwobble/mammoth/internal/styles/HtmlPath;

    move-result-object v1

    .line 53
    sget-object v2, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->EOF:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    invoke-virtual {p0, v2}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->skip(Ljava/lang/Object;)V

    .line 55
    new-instance p0, Lorg/zwobble/mammoth/internal/styles/parsing/StyleMapParser$$ExternalSyntheticLambda0;

    invoke-direct {p0, v0, v1}, Lorg/zwobble/mammoth/internal/styles/parsing/StyleMapParser$$ExternalSyntheticLambda0;-><init>(Ljava/util/function/BiConsumer;Lorg/zwobble/mammoth/internal/styles/HtmlPath;)V

    return-object p0
.end method

.method public static parseStyleMappings(Ljava/util/List;)Lorg/zwobble/mammoth/internal/styles/StyleMap;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lorg/zwobble/mammoth/internal/styles/StyleMap;"
        }
    .end annotation

    .line 19
    invoke-static {}, Lorg/zwobble/mammoth/internal/styles/StyleMap;->builder()Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;

    move-result-object v0

    const/4 v1, 0x0

    .line 20
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 21
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 23
    :try_start_0
    invoke-static {v0, v2}, Lorg/zwobble/mammoth/internal/styles/parsing/StyleMapParser;->handleLine(Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/zwobble/mammoth/internal/styles/parsing/LineParseException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catch_0
    move-exception p0

    .line 25
    new-instance v0, Lorg/zwobble/mammoth/internal/styles/parsing/ParseException;

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/LineParseException;->getCharacterIndex()I

    move-result v3

    invoke-virtual {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/LineParseException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, v1, v3, p0}, Lorg/zwobble/mammoth/internal/styles/parsing/StyleMapParser;->generateErrorMessage(Ljava/lang/String;IILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/zwobble/mammoth/internal/styles/parsing/ParseException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 28
    :cond_0
    invoke-virtual {v0}, Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;->build()Lorg/zwobble/mammoth/internal/styles/StyleMap;

    move-result-object p0

    return-object p0
.end method

.method private static repeatString(Ljava/lang/String;I)Ljava/lang/String;
    .locals 2

    .line 75
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_0

    .line 77
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 79
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
