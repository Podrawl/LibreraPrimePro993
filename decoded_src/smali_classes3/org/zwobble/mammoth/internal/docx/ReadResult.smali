.class public Lorg/zwobble/mammoth/internal/docx/ReadResult;
.super Ljava/lang/Object;
.source "ReadResult.java"


# static fields
.field public static final EMPTY_SUCCESS:Lorg/zwobble/mammoth/internal/docx/ReadResult;


# instance fields
.field private final elements:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/documents/DocumentElement;",
            ">;"
        }
    .end annotation
.end field

.field private final extra:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/documents/DocumentElement;",
            ">;"
        }
    .end annotation
.end field

.field private final warnings:Ljava/lang/Iterable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Iterable<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 15
    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Lists;->list()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/docx/ReadResult;->success(Ljava/util/List;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object v0

    sput-object v0, Lorg/zwobble/mammoth/internal/docx/ReadResult;->EMPTY_SUCCESS:Lorg/zwobble/mammoth/internal/docx/ReadResult;

    return-void
.end method

.method public constructor <init>(Ljava/util/List;Ljava/util/List;Ljava/lang/Iterable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/documents/DocumentElement;",
            ">;",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/documents/DocumentElement;",
            ">;",
            "Ljava/lang/Iterable<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/docx/ReadResult;->elements:Ljava/util/List;

    .line 62
    iput-object p2, p0, Lorg/zwobble/mammoth/internal/docx/ReadResult;->extra:Ljava/util/List;

    .line 63
    iput-object p3, p0, Lorg/zwobble/mammoth/internal/docx/ReadResult;->warnings:Ljava/lang/Iterable;

    return-void
.end method

.method public static emptyWithWarning(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/docx/ReadResult;
    .locals 1

    .line 45
    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Lists;->list()Ljava/util/List;

    move-result-object v0

    invoke-static {v0, p0}, Lorg/zwobble/mammoth/internal/docx/ReadResult;->withWarning(Ljava/util/List;Ljava/lang/String;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p0

    return-object p0
.end method

.method public static flatMap(Ljava/lang/Iterable;Ljava/util/function/Function;)Lorg/zwobble/mammoth/internal/docx/ReadResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Iterable<",
            "TT;>;",
            "Ljava/util/function/Function<",
            "TT;",
            "Lorg/zwobble/mammoth/internal/docx/ReadResult;",
            ">;)",
            "Lorg/zwobble/mammoth/internal/docx/ReadResult;"
        }
    .end annotation

    .line 18
    invoke-static {p0, p1}, Lorg/zwobble/mammoth/internal/util/Lists;->eagerMap(Ljava/lang/Iterable;Ljava/util/function/Function;)Ljava/util/List;

    move-result-object p0

    .line 19
    new-instance p1, Lorg/zwobble/mammoth/internal/docx/ReadResult;

    new-instance v0, Lorg/zwobble/mammoth/internal/docx/ReadResult$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/docx/ReadResult$$ExternalSyntheticLambda0;-><init>()V

    .line 20
    invoke-static {p0, v0}, Lorg/zwobble/mammoth/internal/util/Lists;->eagerFlatMap(Ljava/lang/Iterable;Ljava/util/function/Function;)Ljava/util/List;

    move-result-object v0

    new-instance v1, Lorg/zwobble/mammoth/internal/docx/ReadResult$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lorg/zwobble/mammoth/internal/docx/ReadResult$$ExternalSyntheticLambda1;-><init>()V

    .line 21
    invoke-static {p0, v1}, Lorg/zwobble/mammoth/internal/util/Lists;->eagerFlatMap(Ljava/lang/Iterable;Ljava/util/function/Function;)Ljava/util/List;

    move-result-object v1

    new-instance v2, Lorg/zwobble/mammoth/internal/docx/ReadResult$$ExternalSyntheticLambda2;

    invoke-direct {v2}, Lorg/zwobble/mammoth/internal/docx/ReadResult$$ExternalSyntheticLambda2;-><init>()V

    .line 22
    invoke-static {p0, v2}, Lorg/zwobble/mammoth/internal/util/Iterables;->lazyFlatMap(Ljava/lang/Iterable;Ljava/util/function/Function;)Ljava/lang/Iterable;

    move-result-object p0

    invoke-direct {p1, v0, v1, p0}, Lorg/zwobble/mammoth/internal/docx/ReadResult;-><init>(Ljava/util/List;Ljava/util/List;Ljava/lang/Iterable;)V

    return-object p1
.end method

.method static synthetic lambda$flatMap$0(Lorg/zwobble/mammoth/internal/docx/ReadResult;)Ljava/lang/Iterable;
    .locals 0

    .line 20
    iget-object p0, p0, Lorg/zwobble/mammoth/internal/docx/ReadResult;->elements:Ljava/util/List;

    return-object p0
.end method

.method static synthetic lambda$flatMap$1(Lorg/zwobble/mammoth/internal/docx/ReadResult;)Ljava/lang/Iterable;
    .locals 0

    .line 21
    iget-object p0, p0, Lorg/zwobble/mammoth/internal/docx/ReadResult;->extra:Ljava/util/List;

    return-object p0
.end method

.method static synthetic lambda$flatMap$2(Lorg/zwobble/mammoth/internal/docx/ReadResult;)Ljava/lang/Iterable;
    .locals 0

    .line 22
    iget-object p0, p0, Lorg/zwobble/mammoth/internal/docx/ReadResult;->warnings:Ljava/lang/Iterable;

    return-object p0
.end method

.method public static map(Lorg/zwobble/mammoth/internal/results/InternalResult;Lorg/zwobble/mammoth/internal/docx/ReadResult;Ljava/util/function/BiFunction;)Lorg/zwobble/mammoth/internal/docx/ReadResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/zwobble/mammoth/internal/results/InternalResult<",
            "TT;>;",
            "Lorg/zwobble/mammoth/internal/docx/ReadResult;",
            "Ljava/util/function/BiFunction<",
            "TT;",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/documents/DocumentElement;",
            ">;",
            "Lorg/zwobble/mammoth/internal/documents/DocumentElement;",
            ">;)",
            "Lorg/zwobble/mammoth/internal/docx/ReadResult;"
        }
    .end annotation

    .line 30
    new-instance v0, Lorg/zwobble/mammoth/internal/docx/ReadResult;

    .line 31
    invoke-virtual {p0}, Lorg/zwobble/mammoth/internal/results/InternalResult;->getValue()Ljava/lang/Object;

    move-result-object v1

    iget-object v2, p1, Lorg/zwobble/mammoth/internal/docx/ReadResult;->elements:Ljava/util/List;

    invoke-interface {p2, v1, v2}, Ljava/util/function/BiFunction;->apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/zwobble/mammoth/internal/documents/DocumentElement;

    invoke-static {p2}, Lorg/zwobble/mammoth/internal/util/Lists;->list(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    iget-object v1, p1, Lorg/zwobble/mammoth/internal/docx/ReadResult;->extra:Ljava/util/List;

    .line 33
    invoke-virtual {p0}, Lorg/zwobble/mammoth/internal/results/InternalResult;->getWarnings()Ljava/lang/Iterable;

    move-result-object p0

    iget-object p1, p1, Lorg/zwobble/mammoth/internal/docx/ReadResult;->warnings:Ljava/lang/Iterable;

    invoke-static {p0, p1}, Lorg/zwobble/mammoth/internal/util/Iterables;->lazyConcat(Ljava/lang/Iterable;Ljava/lang/Iterable;)Ljava/lang/Iterable;

    move-result-object p0

    invoke-direct {v0, p2, v1, p0}, Lorg/zwobble/mammoth/internal/docx/ReadResult;-><init>(Ljava/util/List;Ljava/util/List;Ljava/lang/Iterable;)V

    return-object v0
.end method

.method public static success(Ljava/util/List;)Lorg/zwobble/mammoth/internal/docx/ReadResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/documents/DocumentElement;",
            ">;)",
            "Lorg/zwobble/mammoth/internal/docx/ReadResult;"
        }
    .end annotation

    .line 41
    new-instance v0, Lorg/zwobble/mammoth/internal/docx/ReadResult;

    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Lists;->list()Ljava/util/List;

    move-result-object v1

    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Lists;->list()Ljava/util/List;

    move-result-object v2

    invoke-direct {v0, p0, v1, v2}, Lorg/zwobble/mammoth/internal/docx/ReadResult;-><init>(Ljava/util/List;Ljava/util/List;Ljava/lang/Iterable;)V

    return-object v0
.end method

.method public static success(Lorg/zwobble/mammoth/internal/documents/DocumentElement;)Lorg/zwobble/mammoth/internal/docx/ReadResult;
    .locals 0

    .line 37
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/util/Lists;->list(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lorg/zwobble/mammoth/internal/docx/ReadResult;->success(Ljava/util/List;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p0

    return-object p0
.end method

.method public static withWarning(Ljava/util/List;Ljava/lang/String;)Lorg/zwobble/mammoth/internal/docx/ReadResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/documents/DocumentElement;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lorg/zwobble/mammoth/internal/docx/ReadResult;"
        }
    .end annotation

    .line 53
    new-instance v0, Lorg/zwobble/mammoth/internal/docx/ReadResult;

    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Lists;->list()Ljava/util/List;

    move-result-object v1

    invoke-static {p1}, Lorg/zwobble/mammoth/internal/util/Lists;->list(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-direct {v0, p0, v1, p1}, Lorg/zwobble/mammoth/internal/docx/ReadResult;-><init>(Ljava/util/List;Ljava/util/List;Ljava/lang/Iterable;)V

    return-object v0
.end method

.method public static withWarning(Lorg/zwobble/mammoth/internal/documents/DocumentElement;Ljava/lang/String;)Lorg/zwobble/mammoth/internal/docx/ReadResult;
    .locals 0

    .line 49
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/util/Lists;->list(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-static {p0, p1}, Lorg/zwobble/mammoth/internal/docx/ReadResult;->withWarning(Ljava/util/List;Ljava/lang/String;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public appendExtra()Lorg/zwobble/mammoth/internal/docx/ReadResult;
    .locals 4

    .line 86
    new-instance v0, Lorg/zwobble/mammoth/internal/docx/ReadResult;

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/docx/ReadResult;->elements:Ljava/util/List;

    iget-object v2, p0, Lorg/zwobble/mammoth/internal/docx/ReadResult;->extra:Ljava/util/List;

    invoke-static {v1, v2}, Lorg/zwobble/mammoth/internal/util/Lists;->eagerConcat(Ljava/lang/Iterable;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Lists;->list()Ljava/util/List;

    move-result-object v2

    iget-object v3, p0, Lorg/zwobble/mammoth/internal/docx/ReadResult;->warnings:Ljava/lang/Iterable;

    invoke-direct {v0, v1, v2, v3}, Lorg/zwobble/mammoth/internal/docx/ReadResult;-><init>(Ljava/util/List;Ljava/util/List;Ljava/lang/Iterable;)V

    return-object v0
.end method

.method public flatMap(Ljava/util/function/Function;)Lorg/zwobble/mammoth/internal/docx/ReadResult;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Function<",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/documents/DocumentElement;",
            ">;",
            "Lorg/zwobble/mammoth/internal/docx/ReadResult;",
            ">;)",
            "Lorg/zwobble/mammoth/internal/docx/ReadResult;"
        }
    .end annotation

    .line 74
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/ReadResult;->elements:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/zwobble/mammoth/internal/docx/ReadResult;

    .line 75
    new-instance v0, Lorg/zwobble/mammoth/internal/docx/ReadResult;

    iget-object v1, p1, Lorg/zwobble/mammoth/internal/docx/ReadResult;->elements:Ljava/util/List;

    iget-object v2, p0, Lorg/zwobble/mammoth/internal/docx/ReadResult;->extra:Ljava/util/List;

    iget-object v3, p1, Lorg/zwobble/mammoth/internal/docx/ReadResult;->extra:Ljava/util/List;

    .line 77
    invoke-static {v2, v3}, Lorg/zwobble/mammoth/internal/util/Lists;->eagerConcat(Ljava/lang/Iterable;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v2

    iget-object v3, p0, Lorg/zwobble/mammoth/internal/docx/ReadResult;->warnings:Ljava/lang/Iterable;

    iget-object p1, p1, Lorg/zwobble/mammoth/internal/docx/ReadResult;->warnings:Ljava/lang/Iterable;

    .line 78
    invoke-static {v3, p1}, Lorg/zwobble/mammoth/internal/util/Iterables;->lazyConcat(Ljava/lang/Iterable;Ljava/lang/Iterable;)Ljava/lang/Iterable;

    move-result-object p1

    invoke-direct {v0, v1, v2, p1}, Lorg/zwobble/mammoth/internal/docx/ReadResult;-><init>(Ljava/util/List;Ljava/util/List;Ljava/lang/Iterable;)V

    return-object v0
.end method

.method public map(Ljava/util/function/Function;)Lorg/zwobble/mammoth/internal/docx/ReadResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Function<",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/documents/DocumentElement;",
            ">;",
            "Lorg/zwobble/mammoth/internal/documents/DocumentElement;",
            ">;)",
            "Lorg/zwobble/mammoth/internal/docx/ReadResult;"
        }
    .end annotation

    .line 67
    new-instance v0, Lorg/zwobble/mammoth/internal/docx/ReadResult;

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/docx/ReadResult;->elements:Ljava/util/List;

    .line 68
    invoke-interface {p1, v1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/zwobble/mammoth/internal/documents/DocumentElement;

    invoke-static {p1}, Lorg/zwobble/mammoth/internal/util/Lists;->list(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/docx/ReadResult;->extra:Ljava/util/List;

    iget-object v2, p0, Lorg/zwobble/mammoth/internal/docx/ReadResult;->warnings:Ljava/lang/Iterable;

    invoke-direct {v0, p1, v1, v2}, Lorg/zwobble/mammoth/internal/docx/ReadResult;-><init>(Ljava/util/List;Ljava/util/List;Ljava/lang/Iterable;)V

    return-object v0
.end method

.method public toExtra()Lorg/zwobble/mammoth/internal/docx/ReadResult;
    .locals 4

    .line 82
    new-instance v0, Lorg/zwobble/mammoth/internal/docx/ReadResult;

    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Lists;->list()Ljava/util/List;

    move-result-object v1

    iget-object v2, p0, Lorg/zwobble/mammoth/internal/docx/ReadResult;->extra:Ljava/util/List;

    iget-object v3, p0, Lorg/zwobble/mammoth/internal/docx/ReadResult;->elements:Ljava/util/List;

    invoke-static {v2, v3}, Lorg/zwobble/mammoth/internal/util/Lists;->eagerConcat(Ljava/lang/Iterable;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v2

    iget-object v3, p0, Lorg/zwobble/mammoth/internal/docx/ReadResult;->warnings:Ljava/lang/Iterable;

    invoke-direct {v0, v1, v2, v3}, Lorg/zwobble/mammoth/internal/docx/ReadResult;-><init>(Ljava/util/List;Ljava/util/List;Ljava/lang/Iterable;)V

    return-object v0
.end method

.method public toResult()Lorg/zwobble/mammoth/internal/results/InternalResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/zwobble/mammoth/internal/results/InternalResult<",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/documents/DocumentElement;",
            ">;>;"
        }
    .end annotation

    .line 90
    new-instance v0, Lorg/zwobble/mammoth/internal/results/InternalResult;

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/docx/ReadResult;->elements:Ljava/util/List;

    iget-object v2, p0, Lorg/zwobble/mammoth/internal/docx/ReadResult;->warnings:Ljava/lang/Iterable;

    invoke-direct {v0, v1, v2}, Lorg/zwobble/mammoth/internal/results/InternalResult;-><init>(Ljava/lang/Object;Ljava/lang/Iterable;)V

    return-object v0
.end method
