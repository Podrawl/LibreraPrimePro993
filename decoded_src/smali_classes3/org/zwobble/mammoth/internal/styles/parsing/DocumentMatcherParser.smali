.class public Lorg/zwobble/mammoth/internal/styles/parsing/DocumentMatcherParser;
.super Ljava/lang/Object;
.source "DocumentMatcherParser.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$parse$0(Lorg/zwobble/mammoth/internal/styles/ParagraphMatcher;Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;Lorg/zwobble/mammoth/internal/styles/HtmlPath;)V
    .locals 0

    .line 18
    invoke-virtual {p1, p0, p2}, Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;->mapParagraph(Lorg/zwobble/mammoth/internal/styles/ParagraphMatcher;Lorg/zwobble/mammoth/internal/styles/HtmlPath;)Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;

    return-void
.end method

.method static synthetic lambda$parse$1(Lorg/zwobble/mammoth/internal/styles/RunMatcher;Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;Lorg/zwobble/mammoth/internal/styles/HtmlPath;)V
    .locals 0

    .line 21
    invoke-virtual {p1, p0, p2}, Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;->mapRun(Lorg/zwobble/mammoth/internal/styles/RunMatcher;Lorg/zwobble/mammoth/internal/styles/HtmlPath;)Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;

    return-void
.end method

.method static synthetic lambda$parse$2(Lorg/zwobble/mammoth/internal/styles/TableMatcher;Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;Lorg/zwobble/mammoth/internal/styles/HtmlPath;)V
    .locals 0

    .line 24
    invoke-virtual {p1, p0, p2}, Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;->mapTable(Lorg/zwobble/mammoth/internal/styles/TableMatcher;Lorg/zwobble/mammoth/internal/styles/HtmlPath;)Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;

    return-void
.end method

.method static synthetic lambda$parse$3(Lorg/zwobble/mammoth/internal/styles/BreakMatcher;Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;Lorg/zwobble/mammoth/internal/styles/HtmlPath;)V
    .locals 0

    .line 41
    invoke-virtual {p1, p0, p2}, Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;->mapBreak(Lorg/zwobble/mammoth/internal/styles/BreakMatcher;Lorg/zwobble/mammoth/internal/styles/HtmlPath;)Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;

    return-void
.end method

.method public static parse(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Ljava/util/function/BiConsumer;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator<",
            "Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;",
            ">;)",
            "Ljava/util/function/BiConsumer<",
            "Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;",
            "Lorg/zwobble/mammoth/internal/styles/HtmlPath;",
            ">;"
        }
    .end annotation

    .line 14
    sget-object v0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->IDENTIFIER:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    invoke-virtual {p0, v0}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->next(Ljava/lang/Object;)Lorg/zwobble/mammoth/internal/styles/parsing/Token;

    move-result-object v0

    .line 15
    invoke-virtual {v0}, Lorg/zwobble/mammoth/internal/styles/parsing/Token;->getValue()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    const/4 v3, -0x1

    sparse-switch v2, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v2, "all-caps"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_0

    :cond_0
    const/16 v3, 0xa

    goto/16 :goto_0

    :sswitch_1
    const-string v2, "small-caps"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    goto/16 :goto_0

    :cond_1
    const/16 v3, 0x9

    goto/16 :goto_0

    :sswitch_2
    const-string v2, "comment-reference"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    goto/16 :goto_0

    :cond_2
    const/16 v3, 0x8

    goto/16 :goto_0

    :sswitch_3
    const-string v2, "table"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v3, 0x7

    goto :goto_0

    :sswitch_4
    const-string v2, "br"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    goto :goto_0

    :cond_4
    const/4 v3, 0x6

    goto :goto_0

    :sswitch_5
    const-string v2, "u"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    goto :goto_0

    :cond_5
    const/4 v3, 0x5

    goto :goto_0

    :sswitch_6
    const-string v2, "r"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    goto :goto_0

    :cond_6
    const/4 v3, 0x4

    goto :goto_0

    :sswitch_7
    const-string v2, "p"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    goto :goto_0

    :cond_7
    const/4 v3, 0x3

    goto :goto_0

    :sswitch_8
    const-string v2, "i"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    goto :goto_0

    :cond_8
    const/4 v3, 0x2

    goto :goto_0

    :sswitch_9
    const-string v2, "b"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    goto :goto_0

    :cond_9
    const/4 v3, 0x1

    goto :goto_0

    :sswitch_a
    const-string v2, "strike"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    goto :goto_0

    :cond_a
    const/4 v3, 0x0

    :goto_0
    packed-switch v3, :pswitch_data_0

    .line 43
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "Unrecognised document element: "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lorg/zwobble/mammoth/internal/styles/parsing/LineParseException;->lineParseException(Lorg/zwobble/mammoth/internal/styles/parsing/Token;Ljava/lang/String;)Lorg/zwobble/mammoth/internal/styles/parsing/LineParseException;

    move-result-object p0

    throw p0

    .line 34
    :pswitch_0
    new-instance p0, Lorg/zwobble/mammoth/internal/styles/parsing/DocumentMatcherParser$$ExternalSyntheticLambda9;

    invoke-direct {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/DocumentMatcherParser$$ExternalSyntheticLambda9;-><init>()V

    return-object p0

    .line 36
    :pswitch_1
    new-instance p0, Lorg/zwobble/mammoth/internal/styles/parsing/DocumentMatcherParser$$ExternalSyntheticLambda10;

    invoke-direct {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/DocumentMatcherParser$$ExternalSyntheticLambda10;-><init>()V

    return-object p0

    .line 38
    :pswitch_2
    new-instance p0, Lorg/zwobble/mammoth/internal/styles/parsing/DocumentMatcherParser$$ExternalSyntheticLambda1;

    invoke-direct {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/DocumentMatcherParser$$ExternalSyntheticLambda1;-><init>()V

    return-object p0

    .line 23
    :pswitch_3
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/DocumentMatcherParser;->parseTableMatcher(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Lorg/zwobble/mammoth/internal/styles/TableMatcher;

    move-result-object p0

    .line 24
    new-instance v0, Lorg/zwobble/mammoth/internal/styles/parsing/DocumentMatcherParser$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lorg/zwobble/mammoth/internal/styles/parsing/DocumentMatcherParser$$ExternalSyntheticLambda4;-><init>(Lorg/zwobble/mammoth/internal/styles/TableMatcher;)V

    return-object v0

    .line 40
    :pswitch_4
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/DocumentMatcherParser;->parseBreakMatcher(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Lorg/zwobble/mammoth/internal/styles/BreakMatcher;

    move-result-object p0

    .line 41
    new-instance v0, Lorg/zwobble/mammoth/internal/styles/parsing/DocumentMatcherParser$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lorg/zwobble/mammoth/internal/styles/parsing/DocumentMatcherParser$$ExternalSyntheticLambda2;-><init>(Lorg/zwobble/mammoth/internal/styles/BreakMatcher;)V

    return-object v0

    .line 30
    :pswitch_5
    new-instance p0, Lorg/zwobble/mammoth/internal/styles/parsing/DocumentMatcherParser$$ExternalSyntheticLambda7;

    invoke-direct {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/DocumentMatcherParser$$ExternalSyntheticLambda7;-><init>()V

    return-object p0

    .line 20
    :pswitch_6
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/DocumentMatcherParser;->parseRunMatcher(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Lorg/zwobble/mammoth/internal/styles/RunMatcher;

    move-result-object p0

    .line 21
    new-instance v0, Lorg/zwobble/mammoth/internal/styles/parsing/DocumentMatcherParser$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lorg/zwobble/mammoth/internal/styles/parsing/DocumentMatcherParser$$ExternalSyntheticLambda3;-><init>(Lorg/zwobble/mammoth/internal/styles/RunMatcher;)V

    return-object v0

    .line 17
    :pswitch_7
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/DocumentMatcherParser;->parseParagraphMatcher(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Lorg/zwobble/mammoth/internal/styles/ParagraphMatcher;

    move-result-object p0

    .line 18
    new-instance v0, Lorg/zwobble/mammoth/internal/styles/parsing/DocumentMatcherParser$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lorg/zwobble/mammoth/internal/styles/parsing/DocumentMatcherParser$$ExternalSyntheticLambda0;-><init>(Lorg/zwobble/mammoth/internal/styles/ParagraphMatcher;)V

    return-object v0

    .line 28
    :pswitch_8
    new-instance p0, Lorg/zwobble/mammoth/internal/styles/parsing/DocumentMatcherParser$$ExternalSyntheticLambda6;

    invoke-direct {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/DocumentMatcherParser$$ExternalSyntheticLambda6;-><init>()V

    return-object p0

    .line 26
    :pswitch_9
    new-instance p0, Lorg/zwobble/mammoth/internal/styles/parsing/DocumentMatcherParser$$ExternalSyntheticLambda5;

    invoke-direct {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/DocumentMatcherParser$$ExternalSyntheticLambda5;-><init>()V

    return-object p0

    .line 32
    :pswitch_a
    new-instance p0, Lorg/zwobble/mammoth/internal/styles/parsing/DocumentMatcherParser$$ExternalSyntheticLambda8;

    invoke-direct {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/DocumentMatcherParser$$ExternalSyntheticLambda8;-><init>()V

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x352aa04e -> :sswitch_a
        0x62 -> :sswitch_9
        0x69 -> :sswitch_8
        0x70 -> :sswitch_7
        0x72 -> :sswitch_6
        0x75 -> :sswitch_5
        0xc50 -> :sswitch_4
        0x6903bce -> :sswitch_3
        0x736e55d -> :sswitch_2
        0x468813e7 -> :sswitch_1
        0x6866ff8d -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static parseBreakMatcher(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Lorg/zwobble/mammoth/internal/styles/BreakMatcher;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator<",
            "Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;",
            ">;)",
            "Lorg/zwobble/mammoth/internal/styles/BreakMatcher;"
        }
    .end annotation

    .line 116
    sget-object v0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->SYMBOL:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    const-string v1, "["

    invoke-virtual {p0, v0, v1}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->skip(Ljava/lang/Object;Ljava/lang/String;)V

    .line 117
    sget-object v0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->IDENTIFIER:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    const-string v1, "type"

    invoke-virtual {p0, v0, v1}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->skip(Ljava/lang/Object;Ljava/lang/String;)V

    .line 118
    sget-object v0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->SYMBOL:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    const-string v1, "="

    invoke-virtual {p0, v0, v1}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->skip(Ljava/lang/Object;Ljava/lang/String;)V

    .line 119
    sget-object v0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->STRING:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    invoke-virtual {p0, v0}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->next(Ljava/lang/Object;)Lorg/zwobble/mammoth/internal/styles/parsing/Token;

    move-result-object v0

    .line 120
    sget-object v1, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->SYMBOL:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    const-string v2, "]"

    invoke-virtual {p0, v1, v2}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->skip(Ljava/lang/Object;Ljava/lang/String;)V

    .line 121
    invoke-static {v0}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenParser;->parseStringToken(Lorg/zwobble/mammoth/internal/styles/parsing/Token;)Ljava/lang/String;

    move-result-object p0

    .line 122
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, -0x1

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v1, "page"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    goto :goto_0

    :sswitch_1
    const-string v1, "line"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x1

    goto :goto_0

    :sswitch_2
    const-string v1, "column"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    :goto_0
    packed-switch v2, :pswitch_data_0

    .line 130
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unrecognised break type: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lorg/zwobble/mammoth/internal/styles/parsing/LineParseException;->lineParseException(Lorg/zwobble/mammoth/internal/styles/parsing/Token;Ljava/lang/String;)Lorg/zwobble/mammoth/internal/styles/parsing/LineParseException;

    move-result-object p0

    throw p0

    .line 126
    :pswitch_0
    sget-object p0, Lorg/zwobble/mammoth/internal/styles/BreakMatcher;->PAGE_BREAK:Lorg/zwobble/mammoth/internal/styles/BreakMatcher;

    return-object p0

    .line 124
    :pswitch_1
    sget-object p0, Lorg/zwobble/mammoth/internal/styles/BreakMatcher;->LINE_BREAK:Lorg/zwobble/mammoth/internal/styles/BreakMatcher;

    return-object p0

    .line 128
    :pswitch_2
    sget-object p0, Lorg/zwobble/mammoth/internal/styles/BreakMatcher;->COLUMN_BREAK:Lorg/zwobble/mammoth/internal/styles/BreakMatcher;

    return-object p0

    :sswitch_data_0
    .sparse-switch
        -0x50c12caa -> :sswitch_2
        0x32aff4 -> :sswitch_1
        0x34628f -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static parseListType(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator<",
            "Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;",
            ">;)Z"
        }
    .end annotation

    .line 104
    sget-object v0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->IDENTIFIER:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    invoke-virtual {p0, v0}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->next(Ljava/lang/Object;)Lorg/zwobble/mammoth/internal/styles/parsing/Token;

    move-result-object p0

    .line 105
    invoke-virtual {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/Token;->getValue()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    const-string v1, "unordered-list"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "ordered-list"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    .line 111
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unrecognised list type: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lorg/zwobble/mammoth/internal/styles/parsing/LineParseException;->lineParseException(Lorg/zwobble/mammoth/internal/styles/parsing/Token;Ljava/lang/String;)Lorg/zwobble/mammoth/internal/styles/parsing/LineParseException;

    move-result-object p0

    throw p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private static parseNumbering(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Ljava/util/Optional;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator<",
            "Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;",
            ">;)",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/documents/NumberingLevel;",
            ">;"
        }
    .end annotation

    .line 92
    sget-object v0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->SYMBOL:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    const-string v1, ":"

    invoke-virtual {p0, v0, v1}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->trySkip(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 93
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/DocumentMatcherParser;->parseListType(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Z

    move-result v0

    .line 94
    sget-object v1, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->SYMBOL:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    const-string v2, "("

    invoke-virtual {p0, v1, v2}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->skip(Ljava/lang/Object;Ljava/lang/String;)V

    .line 95
    new-instance v1, Ljava/math/BigInteger;

    sget-object v2, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->INTEGER:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    invoke-virtual {p0, v2}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->nextValue(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;)V

    sget-object v2, Ljava/math/BigInteger;->ONE:Ljava/math/BigInteger;

    invoke-virtual {v1, v2}, Ljava/math/BigInteger;->subtract(Ljava/math/BigInteger;)Ljava/math/BigInteger;

    move-result-object v1

    invoke-virtual {v1}, Ljava/math/BigInteger;->toString()Ljava/lang/String;

    move-result-object v1

    .line 96
    sget-object v2, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->SYMBOL:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    const-string v3, ")"

    invoke-virtual {p0, v2, v3}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->skip(Ljava/lang/Object;Ljava/lang/String;)V

    .line 97
    new-instance p0, Lorg/zwobble/mammoth/internal/documents/NumberingLevel;

    invoke-direct {p0, v1, v0}, Lorg/zwobble/mammoth/internal/documents/NumberingLevel;-><init>(Ljava/lang/String;Z)V

    invoke-static {p0}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    return-object p0

    .line 99
    :cond_0
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object p0

    return-object p0
.end method

.method private static parseParagraphMatcher(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Lorg/zwobble/mammoth/internal/styles/ParagraphMatcher;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator<",
            "Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;",
            ">;)",
            "Lorg/zwobble/mammoth/internal/styles/ParagraphMatcher;"
        }
    .end annotation

    .line 48
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/DocumentMatcherParser;->parseStyleId(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Ljava/util/Optional;

    move-result-object v0

    .line 49
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/DocumentMatcherParser;->parseStyleName(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Ljava/util/Optional;

    move-result-object v1

    .line 50
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/DocumentMatcherParser;->parseNumbering(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Ljava/util/Optional;

    move-result-object p0

    .line 51
    new-instance v2, Lorg/zwobble/mammoth/internal/styles/ParagraphMatcher;

    invoke-direct {v2, v0, v1, p0}, Lorg/zwobble/mammoth/internal/styles/ParagraphMatcher;-><init>(Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;)V

    return-object v2
.end method

.method private static parseRunMatcher(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Lorg/zwobble/mammoth/internal/styles/RunMatcher;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator<",
            "Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;",
            ">;)",
            "Lorg/zwobble/mammoth/internal/styles/RunMatcher;"
        }
    .end annotation

    .line 55
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/DocumentMatcherParser;->parseStyleId(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Ljava/util/Optional;

    move-result-object v0

    .line 56
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/DocumentMatcherParser;->parseStyleName(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Ljava/util/Optional;

    move-result-object p0

    .line 57
    new-instance v1, Lorg/zwobble/mammoth/internal/styles/RunMatcher;

    invoke-direct {v1, v0, p0}, Lorg/zwobble/mammoth/internal/styles/RunMatcher;-><init>(Ljava/util/Optional;Ljava/util/Optional;)V

    return-object v1
.end method

.method private static parseStringMatcher(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Lorg/zwobble/mammoth/internal/styles/StringMatcher;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator<",
            "Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;",
            ">;)",
            "Lorg/zwobble/mammoth/internal/styles/StringMatcher;"
        }
    .end annotation

    .line 82
    sget-object v0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->SYMBOL:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    const-string v1, "="

    invoke-virtual {p0, v0, v1}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->trySkip(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 83
    new-instance v0, Lorg/zwobble/mammoth/internal/styles/EqualToStringMatcher;

    invoke-static {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenParser;->parseString(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/zwobble/mammoth/internal/styles/EqualToStringMatcher;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 84
    :cond_0
    sget-object v0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->SYMBOL:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    const-string v1, "^="

    invoke-virtual {p0, v0, v1}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->trySkip(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 85
    new-instance v0, Lorg/zwobble/mammoth/internal/styles/StartsWithStringMatcher;

    invoke-static {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenParser;->parseString(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lorg/zwobble/mammoth/internal/styles/StartsWithStringMatcher;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 87
    :cond_1
    invoke-virtual {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->next()Lorg/zwobble/mammoth/internal/styles/parsing/Token;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Expected string matcher but got token "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->next()Lorg/zwobble/mammoth/internal/styles/parsing/Token;

    move-result-object p0

    invoke-virtual {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/Token;->getValue()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lorg/zwobble/mammoth/internal/styles/parsing/LineParseException;->lineParseException(Lorg/zwobble/mammoth/internal/styles/parsing/Token;Ljava/lang/String;)Lorg/zwobble/mammoth/internal/styles/parsing/LineParseException;

    move-result-object p0

    throw p0
.end method

.method private static parseStyleId(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Ljava/util/Optional;
    .locals 0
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

    .line 67
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenParser;->parseClassName(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Ljava/util/Optional;

    move-result-object p0

    return-object p0
.end method

.method private static parseStyleName(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Ljava/util/Optional;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator<",
            "Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;",
            ">;)",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/styles/StringMatcher;",
            ">;"
        }
    .end annotation

    .line 71
    sget-object v0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->SYMBOL:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    const-string v1, "["

    invoke-virtual {p0, v0, v1}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->trySkip(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 72
    sget-object v0, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->IDENTIFIER:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    const-string v1, "style-name"

    invoke-virtual {p0, v0, v1}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->skip(Ljava/lang/Object;Ljava/lang/String;)V

    .line 73
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/DocumentMatcherParser;->parseStringMatcher(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Lorg/zwobble/mammoth/internal/styles/StringMatcher;

    move-result-object v0

    .line 74
    sget-object v1, Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;->SYMBOL:Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;

    const-string v2, "]"

    invoke-virtual {p0, v1, v2}, Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;->skip(Ljava/lang/Object;Ljava/lang/String;)V

    .line 75
    invoke-static {v0}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    return-object p0

    .line 77
    :cond_0
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object p0

    return-object p0
.end method

.method private static parseTableMatcher(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Lorg/zwobble/mammoth/internal/styles/TableMatcher;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator<",
            "Lorg/zwobble/mammoth/internal/styles/parsing/TokenType;",
            ">;)",
            "Lorg/zwobble/mammoth/internal/styles/TableMatcher;"
        }
    .end annotation

    .line 61
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/DocumentMatcherParser;->parseStyleId(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Ljava/util/Optional;

    move-result-object v0

    .line 62
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/DocumentMatcherParser;->parseStyleName(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)Ljava/util/Optional;

    move-result-object p0

    .line 63
    new-instance v1, Lorg/zwobble/mammoth/internal/styles/TableMatcher;

    invoke-direct {v1, v0, p0}, Lorg/zwobble/mammoth/internal/styles/TableMatcher;-><init>(Ljava/util/Optional;Ljava/util/Optional;)V

    return-object v1
.end method
