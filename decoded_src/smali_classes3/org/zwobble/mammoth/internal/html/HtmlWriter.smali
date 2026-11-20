.class public Lorg/zwobble/mammoth/internal/html/HtmlWriter;
.super Ljava/lang/Object;
.source "HtmlWriter.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/util/Map;Ljava/lang/StringBuilder;)V
    .locals 0

    .line 7
    invoke-static {p0, p1}, Lorg/zwobble/mammoth/internal/html/HtmlWriter;->generateAttributes(Ljava/util/Map;Ljava/lang/StringBuilder;)V

    return-void
.end method

.method static synthetic access$100(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 7
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/html/HtmlWriter;->escapeText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static escapeAttributeValue(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 57
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/html/HtmlWriter;->escapeText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\""

    const-string v1, "&quot;"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static escapeText(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 53
    const-string v0, "&"

    const-string v1, "&amp;"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "<"

    const-string v1, "&lt;"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, ">"

    const-string v1, "&gt;"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static generateAttributes(Ljava/util/Map;Ljava/lang/StringBuilder;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/StringBuilder;",
            ")V"
        }
    .end annotation

    .line 42
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    new-instance v0, Lorg/zwobble/mammoth/internal/html/HtmlWriter$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/html/HtmlWriter$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0, v0}, Lorg/zwobble/mammoth/internal/util/Lists;->orderedBy(Ljava/lang/Iterable;Ljava/util/function/Function;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 43
    const-string v1, " "

    .line 44
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 45
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "=\""

    .line 46
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 47
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/html/HtmlWriter;->escapeAttributeValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\""

    .line 48
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static write(Lorg/zwobble/mammoth/internal/html/HtmlNode;Ljava/lang/StringBuilder;)V
    .locals 1

    .line 9
    new-instance v0, Lorg/zwobble/mammoth/internal/html/HtmlWriter$1;

    invoke-direct {v0, p1}, Lorg/zwobble/mammoth/internal/html/HtmlWriter$1;-><init>(Ljava/lang/StringBuilder;)V

    invoke-interface {p0, v0}, Lorg/zwobble/mammoth/internal/html/HtmlNode;->accept(Lorg/zwobble/mammoth/internal/html/HtmlNode$Visitor;)V

    return-void
.end method
