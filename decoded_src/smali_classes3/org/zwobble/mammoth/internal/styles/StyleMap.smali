.class public Lorg/zwobble/mammoth/internal/styles/StyleMap;
.super Ljava/lang/Object;
.source "StyleMap.java"


# static fields
.field public static final EMPTY:Lorg/zwobble/mammoth/internal/styles/StyleMap;


# instance fields
.field private final allCaps:Ljava/util/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/styles/HtmlPath;",
            ">;"
        }
    .end annotation
.end field

.field private final bold:Ljava/util/Optional;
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

.field private final commentReference:Ljava/util/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/styles/HtmlPath;",
            ">;"
        }
    .end annotation
.end field

.field private final italic:Ljava/util/Optional;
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

.field private final smallCaps:Ljava/util/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/styles/HtmlPath;",
            ">;"
        }
    .end annotation
.end field

.field private final strikethrough:Ljava/util/Optional;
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

.field private final underline:Ljava/util/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/styles/HtmlPath;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 37
    new-instance v0, Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;-><init>()V

    invoke-virtual {v0}, Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;->build()Lorg/zwobble/mammoth/internal/styles/StyleMap;

    move-result-object v0

    sput-object v0, Lorg/zwobble/mammoth/internal/styles/StyleMap;->EMPTY:Lorg/zwobble/mammoth/internal/styles/StyleMap;

    return-void
.end method

.method public constructor <init>(Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/styles/HtmlPath;",
            ">;",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/styles/HtmlPath;",
            ">;",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/styles/HtmlPath;",
            ">;",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/styles/HtmlPath;",
            ">;",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/styles/HtmlPath;",
            ">;",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/styles/HtmlPath;",
            ">;",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/styles/HtmlPath;",
            ">;",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/styles/StyleMapping<",
            "Lorg/zwobble/mammoth/internal/documents/Paragraph;",
            ">;>;",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/styles/StyleMapping<",
            "Lorg/zwobble/mammoth/internal/documents/Run;",
            ">;>;",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/styles/StyleMapping<",
            "Lorg/zwobble/mammoth/internal/documents/Table;",
            ">;>;",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/styles/StyleMapping<",
            "Lorg/zwobble/mammoth/internal/documents/Break;",
            ">;>;)V"
        }
    .end annotation

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/styles/StyleMap;->bold:Ljava/util/Optional;

    .line 66
    iput-object p2, p0, Lorg/zwobble/mammoth/internal/styles/StyleMap;->italic:Ljava/util/Optional;

    .line 67
    iput-object p3, p0, Lorg/zwobble/mammoth/internal/styles/StyleMap;->underline:Ljava/util/Optional;

    .line 68
    iput-object p4, p0, Lorg/zwobble/mammoth/internal/styles/StyleMap;->strikethrough:Ljava/util/Optional;

    .line 69
    iput-object p5, p0, Lorg/zwobble/mammoth/internal/styles/StyleMap;->allCaps:Ljava/util/Optional;

    .line 70
    iput-object p6, p0, Lorg/zwobble/mammoth/internal/styles/StyleMap;->smallCaps:Ljava/util/Optional;

    .line 71
    iput-object p7, p0, Lorg/zwobble/mammoth/internal/styles/StyleMap;->commentReference:Ljava/util/Optional;

    .line 72
    iput-object p8, p0, Lorg/zwobble/mammoth/internal/styles/StyleMap;->paragraphStyles:Ljava/util/List;

    .line 73
    iput-object p9, p0, Lorg/zwobble/mammoth/internal/styles/StyleMap;->runStyles:Ljava/util/List;

    .line 74
    iput-object p10, p0, Lorg/zwobble/mammoth/internal/styles/StyleMap;->tableStyles:Ljava/util/List;

    .line 75
    iput-object p11, p0, Lorg/zwobble/mammoth/internal/styles/StyleMap;->breakStyles:Ljava/util/List;

    return-void
.end method

.method public static builder()Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;
    .locals 1

    .line 17
    new-instance v0, Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;-><init>()V

    return-object v0
.end method

.method static synthetic lambda$getBreakHtmlPath$3(Lorg/zwobble/mammoth/internal/documents/Break;Lorg/zwobble/mammoth/internal/styles/StyleMapping;)Z
    .locals 0

    .line 127
    invoke-virtual {p1, p0}, Lorg/zwobble/mammoth/internal/styles/StyleMapping;->matches(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$getParagraphHtmlPath$0(Lorg/zwobble/mammoth/internal/documents/Paragraph;Lorg/zwobble/mammoth/internal/styles/StyleMapping;)Z
    .locals 0

    .line 112
    invoke-virtual {p1, p0}, Lorg/zwobble/mammoth/internal/styles/StyleMapping;->matches(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$getRunHtmlPath$1(Lorg/zwobble/mammoth/internal/documents/Run;Lorg/zwobble/mammoth/internal/styles/StyleMapping;)Z
    .locals 0

    .line 117
    invoke-virtual {p1, p0}, Lorg/zwobble/mammoth/internal/styles/StyleMapping;->matches(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$getTableHtmlPath$2(Lorg/zwobble/mammoth/internal/documents/Table;Lorg/zwobble/mammoth/internal/styles/StyleMapping;)Z
    .locals 0

    .line 122
    invoke-virtual {p1, p0}, Lorg/zwobble/mammoth/internal/styles/StyleMapping;->matches(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static merge(Lorg/zwobble/mammoth/internal/styles/StyleMap;Lorg/zwobble/mammoth/internal/styles/StyleMap;)Lorg/zwobble/mammoth/internal/styles/StyleMap;
    .locals 12

    .line 22
    new-instance v0, Lorg/zwobble/mammoth/internal/styles/StyleMap;

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/styles/StyleMap;->bold:Ljava/util/Optional;

    iget-object v2, p1, Lorg/zwobble/mammoth/internal/styles/StyleMap;->bold:Ljava/util/Optional;

    .line 23
    invoke-static {v1, v2}, Lorg/zwobble/mammoth/internal/util/Optionals;->first(Ljava/util/Optional;Ljava/util/Optional;)Ljava/util/Optional;

    move-result-object v1

    iget-object v2, p0, Lorg/zwobble/mammoth/internal/styles/StyleMap;->italic:Ljava/util/Optional;

    iget-object v3, p1, Lorg/zwobble/mammoth/internal/styles/StyleMap;->italic:Ljava/util/Optional;

    .line 24
    invoke-static {v2, v3}, Lorg/zwobble/mammoth/internal/util/Optionals;->first(Ljava/util/Optional;Ljava/util/Optional;)Ljava/util/Optional;

    move-result-object v2

    iget-object v3, p0, Lorg/zwobble/mammoth/internal/styles/StyleMap;->underline:Ljava/util/Optional;

    iget-object v4, p1, Lorg/zwobble/mammoth/internal/styles/StyleMap;->underline:Ljava/util/Optional;

    .line 25
    invoke-static {v3, v4}, Lorg/zwobble/mammoth/internal/util/Optionals;->first(Ljava/util/Optional;Ljava/util/Optional;)Ljava/util/Optional;

    move-result-object v3

    iget-object v4, p0, Lorg/zwobble/mammoth/internal/styles/StyleMap;->strikethrough:Ljava/util/Optional;

    iget-object v5, p1, Lorg/zwobble/mammoth/internal/styles/StyleMap;->strikethrough:Ljava/util/Optional;

    .line 26
    invoke-static {v4, v5}, Lorg/zwobble/mammoth/internal/util/Optionals;->first(Ljava/util/Optional;Ljava/util/Optional;)Ljava/util/Optional;

    move-result-object v4

    iget-object v5, p0, Lorg/zwobble/mammoth/internal/styles/StyleMap;->allCaps:Ljava/util/Optional;

    iget-object v6, p1, Lorg/zwobble/mammoth/internal/styles/StyleMap;->allCaps:Ljava/util/Optional;

    .line 27
    invoke-static {v5, v6}, Lorg/zwobble/mammoth/internal/util/Optionals;->first(Ljava/util/Optional;Ljava/util/Optional;)Ljava/util/Optional;

    move-result-object v5

    iget-object v6, p0, Lorg/zwobble/mammoth/internal/styles/StyleMap;->smallCaps:Ljava/util/Optional;

    iget-object v7, p1, Lorg/zwobble/mammoth/internal/styles/StyleMap;->smallCaps:Ljava/util/Optional;

    .line 28
    invoke-static {v6, v7}, Lorg/zwobble/mammoth/internal/util/Optionals;->first(Ljava/util/Optional;Ljava/util/Optional;)Ljava/util/Optional;

    move-result-object v6

    iget-object v7, p0, Lorg/zwobble/mammoth/internal/styles/StyleMap;->commentReference:Ljava/util/Optional;

    iget-object v8, p1, Lorg/zwobble/mammoth/internal/styles/StyleMap;->commentReference:Ljava/util/Optional;

    .line 29
    invoke-static {v7, v8}, Lorg/zwobble/mammoth/internal/util/Optionals;->first(Ljava/util/Optional;Ljava/util/Optional;)Ljava/util/Optional;

    move-result-object v7

    iget-object v8, p0, Lorg/zwobble/mammoth/internal/styles/StyleMap;->paragraphStyles:Ljava/util/List;

    iget-object v9, p1, Lorg/zwobble/mammoth/internal/styles/StyleMap;->paragraphStyles:Ljava/util/List;

    .line 30
    invoke-static {v8, v9}, Lorg/zwobble/mammoth/internal/util/Lists;->eagerConcat(Ljava/lang/Iterable;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v8

    iget-object v9, p0, Lorg/zwobble/mammoth/internal/styles/StyleMap;->runStyles:Ljava/util/List;

    iget-object v10, p1, Lorg/zwobble/mammoth/internal/styles/StyleMap;->runStyles:Ljava/util/List;

    .line 31
    invoke-static {v9, v10}, Lorg/zwobble/mammoth/internal/util/Lists;->eagerConcat(Ljava/lang/Iterable;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v9

    iget-object v10, p0, Lorg/zwobble/mammoth/internal/styles/StyleMap;->tableStyles:Ljava/util/List;

    iget-object v11, p1, Lorg/zwobble/mammoth/internal/styles/StyleMap;->tableStyles:Ljava/util/List;

    .line 32
    invoke-static {v10, v11}, Lorg/zwobble/mammoth/internal/util/Lists;->eagerConcat(Ljava/lang/Iterable;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v10

    iget-object p0, p0, Lorg/zwobble/mammoth/internal/styles/StyleMap;->breakStyles:Ljava/util/List;

    iget-object p1, p1, Lorg/zwobble/mammoth/internal/styles/StyleMap;->breakStyles:Ljava/util/List;

    .line 33
    invoke-static {p0, p1}, Lorg/zwobble/mammoth/internal/util/Lists;->eagerConcat(Ljava/lang/Iterable;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v11

    invoke-direct/range {v0 .. v11}, Lorg/zwobble/mammoth/internal/styles/StyleMap;-><init>(Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    return-object v0
.end method


# virtual methods
.method public getAllCaps()Ljava/util/Optional;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/styles/HtmlPath;",
            ">;"
        }
    .end annotation

    .line 100
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/styles/StyleMap;->allCaps:Ljava/util/Optional;

    return-object v0
.end method

.method public getBold()Ljava/util/Optional;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/styles/HtmlPath;",
            ">;"
        }
    .end annotation

    .line 84
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/styles/StyleMap;->bold:Ljava/util/Optional;

    return-object v0
.end method

.method public getBreakHtmlPath(Lorg/zwobble/mammoth/internal/documents/Break;)Ljava/util/Optional;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/documents/Break;",
            ")",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/styles/HtmlPath;",
            ">;"
        }
    .end annotation

    .line 127
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/styles/StyleMap;->breakStyles:Ljava/util/List;

    new-instance v1, Lorg/zwobble/mammoth/internal/styles/StyleMap$$ExternalSyntheticLambda4;

    invoke-direct {v1, p1}, Lorg/zwobble/mammoth/internal/styles/StyleMap$$ExternalSyntheticLambda4;-><init>(Lorg/zwobble/mammoth/internal/documents/Break;)V

    invoke-static {v0, v1}, Lorg/zwobble/mammoth/internal/util/Iterables;->tryFind(Ljava/lang/Iterable;Ljava/util/function/Predicate;)Ljava/util/Optional;

    move-result-object p1

    new-instance v0, Lorg/zwobble/mammoth/internal/styles/StyleMap$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/styles/StyleMap$$ExternalSyntheticLambda1;-><init>()V

    .line 128
    invoke-virtual {p1, v0}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p1

    return-object p1
.end method

.method public getCommentReference()Ljava/util/Optional;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/styles/HtmlPath;",
            ">;"
        }
    .end annotation

    .line 108
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/styles/StyleMap;->commentReference:Ljava/util/Optional;

    return-object v0
.end method

.method public getItalic()Ljava/util/Optional;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/styles/HtmlPath;",
            ">;"
        }
    .end annotation

    .line 88
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/styles/StyleMap;->italic:Ljava/util/Optional;

    return-object v0
.end method

.method public getParagraphHtmlPath(Lorg/zwobble/mammoth/internal/documents/Paragraph;)Ljava/util/Optional;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/documents/Paragraph;",
            ")",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/styles/HtmlPath;",
            ">;"
        }
    .end annotation

    .line 112
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/styles/StyleMap;->paragraphStyles:Ljava/util/List;

    new-instance v1, Lorg/zwobble/mammoth/internal/styles/StyleMap$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1}, Lorg/zwobble/mammoth/internal/styles/StyleMap$$ExternalSyntheticLambda0;-><init>(Lorg/zwobble/mammoth/internal/documents/Paragraph;)V

    invoke-static {v0, v1}, Lorg/zwobble/mammoth/internal/util/Iterables;->tryFind(Ljava/lang/Iterable;Ljava/util/function/Predicate;)Ljava/util/Optional;

    move-result-object p1

    new-instance v0, Lorg/zwobble/mammoth/internal/styles/StyleMap$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/styles/StyleMap$$ExternalSyntheticLambda1;-><init>()V

    .line 113
    invoke-virtual {p1, v0}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p1

    return-object p1
.end method

.method public getRunHtmlPath(Lorg/zwobble/mammoth/internal/documents/Run;)Ljava/util/Optional;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/documents/Run;",
            ")",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/styles/HtmlPath;",
            ">;"
        }
    .end annotation

    .line 117
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/styles/StyleMap;->runStyles:Ljava/util/List;

    new-instance v1, Lorg/zwobble/mammoth/internal/styles/StyleMap$$ExternalSyntheticLambda2;

    invoke-direct {v1, p1}, Lorg/zwobble/mammoth/internal/styles/StyleMap$$ExternalSyntheticLambda2;-><init>(Lorg/zwobble/mammoth/internal/documents/Run;)V

    invoke-static {v0, v1}, Lorg/zwobble/mammoth/internal/util/Iterables;->tryFind(Ljava/lang/Iterable;Ljava/util/function/Predicate;)Ljava/util/Optional;

    move-result-object p1

    new-instance v0, Lorg/zwobble/mammoth/internal/styles/StyleMap$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/styles/StyleMap$$ExternalSyntheticLambda1;-><init>()V

    .line 118
    invoke-virtual {p1, v0}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p1

    return-object p1
.end method

.method public getSmallCaps()Ljava/util/Optional;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/styles/HtmlPath;",
            ">;"
        }
    .end annotation

    .line 104
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/styles/StyleMap;->smallCaps:Ljava/util/Optional;

    return-object v0
.end method

.method public getStrikethrough()Ljava/util/Optional;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/styles/HtmlPath;",
            ">;"
        }
    .end annotation

    .line 96
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/styles/StyleMap;->strikethrough:Ljava/util/Optional;

    return-object v0
.end method

.method public getTableHtmlPath(Lorg/zwobble/mammoth/internal/documents/Table;)Ljava/util/Optional;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/documents/Table;",
            ")",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/styles/HtmlPath;",
            ">;"
        }
    .end annotation

    .line 122
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/styles/StyleMap;->tableStyles:Ljava/util/List;

    new-instance v1, Lorg/zwobble/mammoth/internal/styles/StyleMap$$ExternalSyntheticLambda3;

    invoke-direct {v1, p1}, Lorg/zwobble/mammoth/internal/styles/StyleMap$$ExternalSyntheticLambda3;-><init>(Lorg/zwobble/mammoth/internal/documents/Table;)V

    invoke-static {v0, v1}, Lorg/zwobble/mammoth/internal/util/Iterables;->tryFind(Ljava/lang/Iterable;Ljava/util/function/Predicate;)Ljava/util/Optional;

    move-result-object p1

    new-instance v0, Lorg/zwobble/mammoth/internal/styles/StyleMap$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/styles/StyleMap$$ExternalSyntheticLambda1;-><init>()V

    .line 123
    invoke-virtual {p1, v0}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p1

    return-object p1
.end method

.method public getUnderline()Ljava/util/Optional;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/styles/HtmlPath;",
            ">;"
        }
    .end annotation

    .line 92
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/styles/StyleMap;->underline:Ljava/util/Optional;

    return-object v0
.end method

.method public update(Lorg/zwobble/mammoth/internal/styles/StyleMap;)Lorg/zwobble/mammoth/internal/styles/StyleMap;
    .locals 0

    .line 80
    invoke-static {p1, p0}, Lorg/zwobble/mammoth/internal/styles/StyleMap;->merge(Lorg/zwobble/mammoth/internal/styles/StyleMap;Lorg/zwobble/mammoth/internal/styles/StyleMap;)Lorg/zwobble/mammoth/internal/styles/StyleMap;

    move-result-object p1

    return-object p1
.end method
