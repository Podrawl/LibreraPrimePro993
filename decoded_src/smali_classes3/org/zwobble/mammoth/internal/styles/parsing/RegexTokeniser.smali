.class public Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser;
.super Ljava/lang/Object;
.source "RegexTokeniser.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser$TokenRule;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private final pattern:Ljava/util/regex/Pattern;

.field private final rules:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/Object;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser$TokenRule<",
            "TT;>;>;)V"
        }
    .end annotation

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 37
    const-string p2, "."

    invoke-static {p1, p2}, Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser;->rule(Ljava/lang/Object;Ljava/lang/String;)Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser$TokenRule;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 38
    new-instance p1, Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser$$ExternalSyntheticLambda1;

    invoke-direct {p1}, Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {v0, p1}, Lorg/zwobble/mammoth/internal/util/Iterables;->lazyMap(Ljava/lang/Iterable;Ljava/util/function/Function;)Ljava/lang/Iterable;

    move-result-object p1

    const-string p2, "|"

    invoke-static {p2, p1}, Lkotlin/UByte$$ExternalSyntheticBackport0;->m(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object p1

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser;->pattern:Ljava/util/regex/Pattern;

    .line 39
    new-instance p1, Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser$$ExternalSyntheticLambda2;

    invoke-direct {p1}, Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser$$ExternalSyntheticLambda2;-><init>()V

    invoke-static {v0, p1}, Lorg/zwobble/mammoth/internal/util/Lists;->eagerMap(Ljava/lang/Iterable;Ljava/util/function/Function;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser;->rules:Ljava/util/List;

    return-void
.end method

.method static synthetic lambda$new$0(Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser$TokenRule;)Ljava/lang/String;
    .locals 2

    .line 38
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser$TokenRule;->access$100(Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser$TokenRule;)Ljava/util/regex/Pattern;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Pattern;->pattern()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$new$1(Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser$TokenRule;)Ljava/lang/Object;
    .locals 0

    .line 39
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser$TokenRule;->access$000(Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser$TokenRule;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$tokenise$2(Ljava/util/regex/Matcher;Ljava/lang/Integer;)Z
    .locals 1

    .line 46
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/4 v0, 0x1

    add-int/2addr p1, v0

    invoke-virtual {p0, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->isNull(Ljava/lang/Object;)Z

    if-eqz p0, :cond_0

    return v0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static rule(Ljava/lang/Object;Ljava/lang/String;)Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser$TokenRule;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;",
            "Ljava/lang/String;",
            ")",
            "Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser$TokenRule<",
            "TT;>;"
        }
    .end annotation

    .line 15
    new-instance v0, Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser$TokenRule;

    invoke-static {p1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser$TokenRule;-><init>(Ljava/lang/Object;Ljava/util/regex/Pattern;)V

    return-object v0
.end method


# virtual methods
.method public tokenise(Ljava/lang/String;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/styles/parsing/Token<",
            "TT;>;>;"
        }
    .end annotation

    .line 43
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser;->pattern:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 44
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 45
    :goto_0
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->lookingAt()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 46
    iget-object v2, p0, Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser;->rules:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x0

    invoke-static {v3, v2}, Lorg/zwobble/mammoth/internal/util/Iterables;->intRange(II)Ljava/lang/Iterable;

    move-result-object v2

    new-instance v3, Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser$$ExternalSyntheticLambda0;

    invoke-direct {v3, v0}, Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser$$ExternalSyntheticLambda0;-><init>(Ljava/util/regex/Matcher;)V

    invoke-static {v2, v3}, Lorg/zwobble/mammoth/internal/util/Iterables;->tryFind(Ljava/lang/Iterable;Ljava/util/function/Predicate;)Ljava/util/Optional;

    move-result-object v2

    .line 47
    invoke-virtual {v2}, Ljava/util/Optional;->isPresent()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 48
    iget-object v3, p0, Lorg/zwobble/mammoth/internal/styles/parsing/RegexTokeniser;->rules:Ljava/util/List;

    invoke-virtual {v2}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    .line 49
    new-instance v3, Lorg/zwobble/mammoth/internal/styles/parsing/Token;

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->regionStart()I

    move-result v4

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v4, v2, v5}, Lorg/zwobble/mammoth/internal/styles/parsing/Token;-><init>(ILjava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 50
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->end()I

    move-result v2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v0, v2, v3}, Ljava/util/regex/Matcher;->region(II)Ljava/util/regex/Matcher;

    goto :goto_0

    .line 53
    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "Could not find group"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    return-object v1
.end method
