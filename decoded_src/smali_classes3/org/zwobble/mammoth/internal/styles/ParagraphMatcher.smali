.class public Lorg/zwobble/mammoth/internal/styles/ParagraphMatcher;
.super Ljava/lang/Object;
.source "ParagraphMatcher.java"

# interfaces
.implements Lorg/zwobble/mammoth/internal/styles/DocumentElementMatcher;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/zwobble/mammoth/internal/styles/DocumentElementMatcher<",
        "Lorg/zwobble/mammoth/internal/documents/Paragraph;",
        ">;"
    }
.end annotation


# static fields
.field public static final ANY:Lorg/zwobble/mammoth/internal/styles/ParagraphMatcher;


# instance fields
.field private final numbering:Ljava/util/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/documents/NumberingLevel;",
            ">;"
        }
    .end annotation
.end field

.field private final styleId:Ljava/util/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final styleName:Ljava/util/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/styles/StringMatcher;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 9
    new-instance v0, Lorg/zwobble/mammoth/internal/styles/ParagraphMatcher;

    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v1

    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v2

    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Lorg/zwobble/mammoth/internal/styles/ParagraphMatcher;-><init>(Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;)V

    sput-object v0, Lorg/zwobble/mammoth/internal/styles/ParagraphMatcher;->ANY:Lorg/zwobble/mammoth/internal/styles/ParagraphMatcher;

    return-void
.end method

.method public constructor <init>(Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/styles/StringMatcher;",
            ">;",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/documents/NumberingLevel;",
            ">;)V"
        }
    .end annotation

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/styles/ParagraphMatcher;->styleId:Ljava/util/Optional;

    .line 37
    iput-object p2, p0, Lorg/zwobble/mammoth/internal/styles/ParagraphMatcher;->styleName:Ljava/util/Optional;

    .line 38
    iput-object p3, p0, Lorg/zwobble/mammoth/internal/styles/ParagraphMatcher;->numbering:Ljava/util/Optional;

    return-void
.end method

.method static synthetic lambda$matchesNumbering$0(Lorg/zwobble/mammoth/internal/documents/NumberingLevel;Lorg/zwobble/mammoth/internal/documents/NumberingLevel;)Z
    .locals 2

    .line 52
    invoke-virtual {p0}, Lorg/zwobble/mammoth/internal/documents/NumberingLevel;->isOrdered()Z

    move-result v0

    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/NumberingLevel;->isOrdered()Z

    move-result v1

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lorg/zwobble/mammoth/internal/documents/NumberingLevel;->getLevelIndex()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/NumberingLevel;->getLevelIndex()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private matchesNumbering(Lorg/zwobble/mammoth/internal/documents/Paragraph;)Z
    .locals 2

    .line 51
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/styles/ParagraphMatcher;->numbering:Ljava/util/Optional;

    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/Paragraph;->getNumbering()Ljava/util/Optional;

    move-result-object p1

    new-instance v1, Lorg/zwobble/mammoth/internal/styles/ParagraphMatcher$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/zwobble/mammoth/internal/styles/ParagraphMatcher$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0, p1, v1}, Lorg/zwobble/mammoth/internal/styles/DocumentElementMatching;->matches(Ljava/util/Optional;Ljava/util/Optional;Ljava/util/function/BiPredicate;)Z

    move-result p1

    return p1
.end method

.method private matchesStyle(Lorg/zwobble/mammoth/internal/documents/Paragraph;)Z
    .locals 2

    .line 47
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/styles/ParagraphMatcher;->styleId:Ljava/util/Optional;

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/styles/ParagraphMatcher;->styleName:Ljava/util/Optional;

    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/Paragraph;->getStyle()Ljava/util/Optional;

    move-result-object p1

    invoke-static {v0, v1, p1}, Lorg/zwobble/mammoth/internal/styles/DocumentElementMatching;->matchesStyle(Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;)Z

    move-result p1

    return p1
.end method

.method public static orderedList(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/styles/ParagraphMatcher;
    .locals 3

    .line 24
    new-instance v0, Lorg/zwobble/mammoth/internal/styles/ParagraphMatcher;

    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v1

    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v2

    invoke-static {p0}, Lorg/zwobble/mammoth/internal/documents/NumberingLevel;->ordered(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/documents/NumberingLevel;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    invoke-direct {v0, v1, v2, p0}, Lorg/zwobble/mammoth/internal/styles/ParagraphMatcher;-><init>(Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;)V

    return-object v0
.end method

.method public static styleId(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/styles/ParagraphMatcher;
    .locals 3

    .line 12
    new-instance v0, Lorg/zwobble/mammoth/internal/styles/ParagraphMatcher;

    invoke-static {p0}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v1

    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v2

    invoke-direct {v0, p0, v1, v2}, Lorg/zwobble/mammoth/internal/styles/ParagraphMatcher;-><init>(Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;)V

    return-object v0
.end method

.method public static styleName(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/styles/ParagraphMatcher;
    .locals 1

    .line 16
    new-instance v0, Lorg/zwobble/mammoth/internal/styles/EqualToStringMatcher;

    invoke-direct {v0, p0}, Lorg/zwobble/mammoth/internal/styles/EqualToStringMatcher;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/styles/ParagraphMatcher;->styleName(Lorg/zwobble/mammoth/internal/styles/StringMatcher;)Lorg/zwobble/mammoth/internal/styles/ParagraphMatcher;

    move-result-object p0

    return-object p0
.end method

.method public static styleName(Lorg/zwobble/mammoth/internal/styles/StringMatcher;)Lorg/zwobble/mammoth/internal/styles/ParagraphMatcher;
    .locals 3

    .line 20
    new-instance v0, Lorg/zwobble/mammoth/internal/styles/ParagraphMatcher;

    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v1

    invoke-static {p0}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v2

    invoke-direct {v0, v1, p0, v2}, Lorg/zwobble/mammoth/internal/styles/ParagraphMatcher;-><init>(Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;)V

    return-object v0
.end method

.method public static unorderedList(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/styles/ParagraphMatcher;
    .locals 3

    .line 28
    new-instance v0, Lorg/zwobble/mammoth/internal/styles/ParagraphMatcher;

    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v1

    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v2

    invoke-static {p0}, Lorg/zwobble/mammoth/internal/documents/NumberingLevel;->unordered(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/documents/NumberingLevel;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    invoke-direct {v0, v1, v2, p0}, Lorg/zwobble/mammoth/internal/styles/ParagraphMatcher;-><init>(Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;)V

    return-object v0
.end method


# virtual methods
.method public bridge synthetic matches(Ljava/lang/Object;)Z
    .locals 0

    .line 8
    check-cast p1, Lorg/zwobble/mammoth/internal/documents/Paragraph;

    invoke-virtual {p0, p1}, Lorg/zwobble/mammoth/internal/styles/ParagraphMatcher;->matches(Lorg/zwobble/mammoth/internal/documents/Paragraph;)Z

    move-result p1

    return p1
.end method

.method public matches(Lorg/zwobble/mammoth/internal/documents/Paragraph;)Z
    .locals 1

    .line 43
    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/styles/ParagraphMatcher;->matchesStyle(Lorg/zwobble/mammoth/internal/documents/Paragraph;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/styles/ParagraphMatcher;->matchesNumbering(Lorg/zwobble/mammoth/internal/documents/Paragraph;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
