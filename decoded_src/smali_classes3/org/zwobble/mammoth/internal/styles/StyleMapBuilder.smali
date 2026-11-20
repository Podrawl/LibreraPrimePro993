.class public Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;
.super Ljava/lang/Object;
.source "StyleMapBuilder.java"


# instance fields
.field private allCaps:Ljava/util/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/styles/HtmlPath;",
            ">;"
        }
    .end annotation
.end field

.field private bold:Ljava/util/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/styles/HtmlPath;",
            ">;"
        }
    .end annotation
.end field

.field private final breakStyles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/styles/StyleMapping<",
            "Lorg/zwobble/mammoth/internal/documents/Break;",
            ">;>;"
        }
    .end annotation
.end field

.field private commentReference:Ljava/util/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/styles/HtmlPath;",
            ">;"
        }
    .end annotation
.end field

.field private italic:Ljava/util/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/styles/HtmlPath;",
            ">;"
        }
    .end annotation
.end field

.field private final paragraphStyles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/styles/StyleMapping<",
            "Lorg/zwobble/mammoth/internal/documents/Paragraph;",
            ">;>;"
        }
    .end annotation
.end field

.field private final runStyles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/styles/StyleMapping<",
            "Lorg/zwobble/mammoth/internal/documents/Run;",
            ">;>;"
        }
    .end annotation
.end field

.field private smallCaps:Ljava/util/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/styles/HtmlPath;",
            ">;"
        }
    .end annotation
.end field

.field private strikethrough:Ljava/util/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/styles/HtmlPath;",
            ">;"
        }
    .end annotation
.end field

.field private final tableStyles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/styles/StyleMapping<",
            "Lorg/zwobble/mammoth/internal/documents/Table;",
            ">;>;"
        }
    .end annotation
.end field

.field private underline:Ljava/util/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/styles/HtmlPath;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;->paragraphStyles:Ljava/util/List;

    .line 21
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;->runStyles:Ljava/util/List;

    .line 22
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;->tableStyles:Ljava/util/List;

    .line 23
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;->breakStyles:Ljava/util/List;

    .line 26
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;->bold:Ljava/util/Optional;

    .line 27
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;->underline:Ljava/util/Optional;

    .line 28
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;->strikethrough:Ljava/util/Optional;

    .line 29
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;->allCaps:Ljava/util/Optional;

    .line 30
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;->smallCaps:Ljava/util/Optional;

    .line 31
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;->italic:Ljava/util/Optional;

    .line 32
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v0

    iput-object v0, p0, Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;->commentReference:Ljava/util/Optional;

    return-void
.end method


# virtual methods
.method public allCaps(Lorg/zwobble/mammoth/internal/styles/HtmlPath;)Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;
    .locals 0

    .line 56
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;->allCaps:Ljava/util/Optional;

    return-object p0
.end method

.method public bold(Lorg/zwobble/mammoth/internal/styles/HtmlPath;)Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;
    .locals 0

    .line 36
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;->bold:Ljava/util/Optional;

    return-object p0
.end method

.method public build()Lorg/zwobble/mammoth/internal/styles/StyleMap;
    .locals 12

    .line 91
    new-instance v0, Lorg/zwobble/mammoth/internal/styles/StyleMap;

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;->bold:Ljava/util/Optional;

    iget-object v2, p0, Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;->italic:Ljava/util/Optional;

    iget-object v3, p0, Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;->underline:Ljava/util/Optional;

    iget-object v4, p0, Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;->strikethrough:Ljava/util/Optional;

    iget-object v5, p0, Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;->allCaps:Ljava/util/Optional;

    iget-object v6, p0, Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;->smallCaps:Ljava/util/Optional;

    iget-object v7, p0, Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;->commentReference:Ljava/util/Optional;

    iget-object v8, p0, Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;->paragraphStyles:Ljava/util/List;

    iget-object v9, p0, Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;->runStyles:Ljava/util/List;

    iget-object v10, p0, Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;->tableStyles:Ljava/util/List;

    iget-object v11, p0, Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;->breakStyles:Ljava/util/List;

    invoke-direct/range {v0 .. v11}, Lorg/zwobble/mammoth/internal/styles/StyleMap;-><init>(Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    return-object v0
.end method

.method public commentReference(Lorg/zwobble/mammoth/internal/styles/HtmlPath;)Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;
    .locals 0

    .line 66
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;->commentReference:Ljava/util/Optional;

    return-object p0
.end method

.method public italic(Lorg/zwobble/mammoth/internal/styles/HtmlPath;)Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;
    .locals 0

    .line 41
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;->italic:Ljava/util/Optional;

    return-object p0
.end method

.method public mapBreak(Lorg/zwobble/mammoth/internal/styles/BreakMatcher;Lorg/zwobble/mammoth/internal/styles/HtmlPath;)Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;
    .locals 2

    .line 86
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;->breakStyles:Ljava/util/List;

    new-instance v1, Lorg/zwobble/mammoth/internal/styles/StyleMapping;

    invoke-direct {v1, p1, p2}, Lorg/zwobble/mammoth/internal/styles/StyleMapping;-><init>(Lorg/zwobble/mammoth/internal/styles/DocumentElementMatcher;Lorg/zwobble/mammoth/internal/styles/HtmlPath;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public mapParagraph(Lorg/zwobble/mammoth/internal/styles/ParagraphMatcher;Lorg/zwobble/mammoth/internal/styles/HtmlPath;)Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;
    .locals 2

    .line 71
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;->paragraphStyles:Ljava/util/List;

    new-instance v1, Lorg/zwobble/mammoth/internal/styles/StyleMapping;

    invoke-direct {v1, p1, p2}, Lorg/zwobble/mammoth/internal/styles/StyleMapping;-><init>(Lorg/zwobble/mammoth/internal/styles/DocumentElementMatcher;Lorg/zwobble/mammoth/internal/styles/HtmlPath;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public mapRun(Lorg/zwobble/mammoth/internal/styles/RunMatcher;Lorg/zwobble/mammoth/internal/styles/HtmlPath;)Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;
    .locals 2

    .line 76
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;->runStyles:Ljava/util/List;

    new-instance v1, Lorg/zwobble/mammoth/internal/styles/StyleMapping;

    invoke-direct {v1, p1, p2}, Lorg/zwobble/mammoth/internal/styles/StyleMapping;-><init>(Lorg/zwobble/mammoth/internal/styles/DocumentElementMatcher;Lorg/zwobble/mammoth/internal/styles/HtmlPath;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public mapTable(Lorg/zwobble/mammoth/internal/styles/TableMatcher;Lorg/zwobble/mammoth/internal/styles/HtmlPath;)Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;
    .locals 2

    .line 81
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;->tableStyles:Ljava/util/List;

    new-instance v1, Lorg/zwobble/mammoth/internal/styles/StyleMapping;

    invoke-direct {v1, p1, p2}, Lorg/zwobble/mammoth/internal/styles/StyleMapping;-><init>(Lorg/zwobble/mammoth/internal/styles/DocumentElementMatcher;Lorg/zwobble/mammoth/internal/styles/HtmlPath;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public smallCaps(Lorg/zwobble/mammoth/internal/styles/HtmlPath;)Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;
    .locals 0

    .line 61
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;->smallCaps:Ljava/util/Optional;

    return-object p0
.end method

.method public strikethrough(Lorg/zwobble/mammoth/internal/styles/HtmlPath;)Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;
    .locals 0

    .line 51
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;->strikethrough:Ljava/util/Optional;

    return-object p0
.end method

.method public underline(Lorg/zwobble/mammoth/internal/styles/HtmlPath;)Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;
    .locals 0

    .line 46
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;->underline:Ljava/util/Optional;

    return-object p0
.end method
