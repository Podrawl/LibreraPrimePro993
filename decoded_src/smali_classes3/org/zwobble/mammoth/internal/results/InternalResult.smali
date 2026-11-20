.class public Lorg/zwobble/mammoth/internal/results/InternalResult;
.super Ljava/lang/Object;
.source "InternalResult.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private final value:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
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
.method public constructor <init>(Ljava/lang/Object;Ljava/lang/Iterable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;",
            "Ljava/lang/Iterable<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/results/InternalResult;->value:Ljava/lang/Object;

    .line 60
    iput-object p2, p0, Lorg/zwobble/mammoth/internal/results/InternalResult;->warnings:Ljava/lang/Iterable;

    return-void
.end method

.method static synthetic access$000(Lorg/zwobble/mammoth/internal/results/InternalResult;)Ljava/lang/Object;
    .locals 0

    .line 18
    iget-object p0, p0, Lorg/zwobble/mammoth/internal/results/InternalResult;->value:Ljava/lang/Object;

    return-object p0
.end method

.method public static empty()Lorg/zwobble/mammoth/internal/results/InternalResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/zwobble/mammoth/internal/results/InternalResult<",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/documents/Style;",
            ">;>;"
        }
    .end annotation

    .line 48
    new-instance v0, Lorg/zwobble/mammoth/internal/results/InternalResult;

    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object v1

    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Lists;->list()Ljava/util/List;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lorg/zwobble/mammoth/internal/results/InternalResult;-><init>(Ljava/lang/Object;Ljava/lang/Iterable;)V

    return-object v0
.end method

.method public static flatMap(Ljava/lang/Iterable;Ljava/util/function/Function;)Lorg/zwobble/mammoth/internal/results/InternalResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "R:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Iterable<",
            "TT;>;",
            "Ljava/util/function/Function<",
            "TT;",
            "Lorg/zwobble/mammoth/internal/results/InternalResult<",
            "TR;>;>;)",
            "Lorg/zwobble/mammoth/internal/results/InternalResult<",
            "Ljava/util/List<",
            "TR;>;>;"
        }
    .end annotation

    .line 20
    invoke-static {p0, p1}, Lorg/zwobble/mammoth/internal/util/Lists;->eagerMap(Ljava/lang/Iterable;Ljava/util/function/Function;)Ljava/util/List;

    move-result-object p0

    .line 21
    new-instance p1, Lorg/zwobble/mammoth/internal/results/InternalResult;

    new-instance v0, Lorg/zwobble/mammoth/internal/results/InternalResult$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/results/InternalResult$$ExternalSyntheticLambda0;-><init>()V

    .line 22
    invoke-static {p0, v0}, Lorg/zwobble/mammoth/internal/util/Lists;->eagerMap(Ljava/lang/Iterable;Ljava/util/function/Function;)Ljava/util/List;

    move-result-object v0

    new-instance v1, Lorg/zwobble/mammoth/internal/results/InternalResult$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lorg/zwobble/mammoth/internal/results/InternalResult$$ExternalSyntheticLambda1;-><init>()V

    .line 23
    invoke-static {p0, v1}, Lorg/zwobble/mammoth/internal/util/Iterables;->lazyFlatMap(Ljava/lang/Iterable;Ljava/util/function/Function;)Ljava/lang/Iterable;

    move-result-object p0

    invoke-direct {p1, v0, p0}, Lorg/zwobble/mammoth/internal/results/InternalResult;-><init>(Ljava/lang/Object;Ljava/lang/Iterable;)V

    return-object p1
.end method

.method public static flatMap(Lorg/zwobble/mammoth/internal/results/InternalResult;Lorg/zwobble/mammoth/internal/results/InternalResult;Ljava/util/function/BiFunction;)Lorg/zwobble/mammoth/internal/results/InternalResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            "T2:",
            "Ljava/lang/Object;",
            "R:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/zwobble/mammoth/internal/results/InternalResult<",
            "TT1;>;",
            "Lorg/zwobble/mammoth/internal/results/InternalResult<",
            "TT2;>;",
            "Ljava/util/function/BiFunction<",
            "TT1;TT2;",
            "Lorg/zwobble/mammoth/internal/results/InternalResult<",
            "TR;>;>;)",
            "Lorg/zwobble/mammoth/internal/results/InternalResult<",
            "TR;>;"
        }
    .end annotation

    .line 31
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/results/InternalResult;->value:Ljava/lang/Object;

    iget-object v1, p1, Lorg/zwobble/mammoth/internal/results/InternalResult;->value:Ljava/lang/Object;

    invoke-interface {p2, v0, v1}, Ljava/util/function/BiFunction;->apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/zwobble/mammoth/internal/results/InternalResult;

    .line 32
    new-instance v0, Lorg/zwobble/mammoth/internal/results/InternalResult;

    iget-object v1, p2, Lorg/zwobble/mammoth/internal/results/InternalResult;->value:Ljava/lang/Object;

    iget-object p0, p0, Lorg/zwobble/mammoth/internal/results/InternalResult;->warnings:Ljava/lang/Iterable;

    iget-object p1, p1, Lorg/zwobble/mammoth/internal/results/InternalResult;->warnings:Ljava/lang/Iterable;

    .line 34
    invoke-static {p0, p1}, Lorg/zwobble/mammoth/internal/util/Iterables;->lazyConcat(Ljava/lang/Iterable;Ljava/lang/Iterable;)Ljava/lang/Iterable;

    move-result-object p0

    iget-object p1, p2, Lorg/zwobble/mammoth/internal/results/InternalResult;->warnings:Ljava/lang/Iterable;

    invoke-static {p0, p1}, Lorg/zwobble/mammoth/internal/util/Iterables;->lazyConcat(Ljava/lang/Iterable;Ljava/lang/Iterable;)Ljava/lang/Iterable;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lorg/zwobble/mammoth/internal/results/InternalResult;-><init>(Ljava/lang/Object;Ljava/lang/Iterable;)V

    return-object v0
.end method

.method static synthetic lambda$flatMap$0(Lorg/zwobble/mammoth/internal/results/InternalResult;)Ljava/lang/Object;
    .locals 0

    .line 22
    iget-object p0, p0, Lorg/zwobble/mammoth/internal/results/InternalResult;->value:Ljava/lang/Object;

    return-object p0
.end method

.method static synthetic lambda$flatMap$1(Lorg/zwobble/mammoth/internal/results/InternalResult;)Ljava/lang/Iterable;
    .locals 0

    .line 23
    iget-object p0, p0, Lorg/zwobble/mammoth/internal/results/InternalResult;->warnings:Ljava/lang/Iterable;

    return-object p0
.end method

.method public static map(Lorg/zwobble/mammoth/internal/results/InternalResult;Lorg/zwobble/mammoth/internal/results/InternalResult;Ljava/util/function/BiFunction;)Lorg/zwobble/mammoth/internal/results/InternalResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T1:",
            "Ljava/lang/Object;",
            "T2:",
            "Ljava/lang/Object;",
            "R:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/zwobble/mammoth/internal/results/InternalResult<",
            "TT1;>;",
            "Lorg/zwobble/mammoth/internal/results/InternalResult<",
            "TT2;>;",
            "Ljava/util/function/BiFunction<",
            "TT1;TT2;TR;>;)",
            "Lorg/zwobble/mammoth/internal/results/InternalResult<",
            "TR;>;"
        }
    .end annotation

    .line 42
    new-instance v0, Lorg/zwobble/mammoth/internal/results/InternalResult;

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/results/InternalResult;->value:Ljava/lang/Object;

    iget-object v2, p1, Lorg/zwobble/mammoth/internal/results/InternalResult;->value:Ljava/lang/Object;

    .line 43
    invoke-interface {p2, v1, v2}, Ljava/util/function/BiFunction;->apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    iget-object p0, p0, Lorg/zwobble/mammoth/internal/results/InternalResult;->warnings:Ljava/lang/Iterable;

    iget-object p1, p1, Lorg/zwobble/mammoth/internal/results/InternalResult;->warnings:Ljava/lang/Iterable;

    .line 44
    invoke-static {p0, p1}, Lorg/zwobble/mammoth/internal/util/Iterables;->lazyConcat(Ljava/lang/Iterable;Ljava/lang/Iterable;)Ljava/lang/Iterable;

    move-result-object p0

    invoke-direct {v0, p2, p0}, Lorg/zwobble/mammoth/internal/results/InternalResult;-><init>(Ljava/lang/Object;Ljava/lang/Iterable;)V

    return-object v0
.end method

.method public static success(Ljava/lang/Object;)Lorg/zwobble/mammoth/internal/results/InternalResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;)",
            "Lorg/zwobble/mammoth/internal/results/InternalResult<",
            "TT;>;"
        }
    .end annotation

    .line 52
    new-instance v0, Lorg/zwobble/mammoth/internal/results/InternalResult;

    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Lists;->list()Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lorg/zwobble/mammoth/internal/results/InternalResult;-><init>(Ljava/lang/Object;Ljava/lang/Iterable;)V

    return-object v0
.end method


# virtual methods
.method public flatMap(Ljava/util/function/Function;)Lorg/zwobble/mammoth/internal/results/InternalResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/function/Function<",
            "TT;",
            "Lorg/zwobble/mammoth/internal/results/InternalResult<",
            "TR;>;>;)",
            "Lorg/zwobble/mammoth/internal/results/InternalResult<",
            "TR;>;"
        }
    .end annotation

    .line 76
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/results/InternalResult;->value:Ljava/lang/Object;

    invoke-interface {p1, v0}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/zwobble/mammoth/internal/results/InternalResult;

    .line 77
    new-instance v0, Lorg/zwobble/mammoth/internal/results/InternalResult;

    iget-object v1, p1, Lorg/zwobble/mammoth/internal/results/InternalResult;->value:Ljava/lang/Object;

    iget-object v2, p0, Lorg/zwobble/mammoth/internal/results/InternalResult;->warnings:Ljava/lang/Iterable;

    iget-object p1, p1, Lorg/zwobble/mammoth/internal/results/InternalResult;->warnings:Ljava/lang/Iterable;

    .line 79
    invoke-static {v2, p1}, Lorg/zwobble/mammoth/internal/util/Iterables;->lazyConcat(Ljava/lang/Iterable;Ljava/lang/Iterable;)Ljava/lang/Iterable;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Lorg/zwobble/mammoth/internal/results/InternalResult;-><init>(Ljava/lang/Object;Ljava/lang/Iterable;)V

    return-object v0
.end method

.method public getValue()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 64
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/results/InternalResult;->value:Ljava/lang/Object;

    return-object v0
.end method

.method public getWarnings()Ljava/lang/Iterable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 68
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/results/InternalResult;->warnings:Ljava/lang/Iterable;

    return-object v0
.end method

.method public map(Ljava/util/function/Function;)Lorg/zwobble/mammoth/internal/results/InternalResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/function/Function<",
            "TT;TR;>;)",
            "Lorg/zwobble/mammoth/internal/results/InternalResult<",
            "TR;>;"
        }
    .end annotation

    .line 72
    new-instance v0, Lorg/zwobble/mammoth/internal/results/InternalResult;

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/results/InternalResult;->value:Ljava/lang/Object;

    invoke-interface {p1, v1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/results/InternalResult;->warnings:Ljava/lang/Iterable;

    invoke-direct {v0, p1, v1}, Lorg/zwobble/mammoth/internal/results/InternalResult;-><init>(Ljava/lang/Object;Ljava/lang/Iterable;)V

    return-object v0
.end method

.method public toResult()Lorg/zwobble/mammoth/Result;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/zwobble/mammoth/Result<",
            "TT;>;"
        }
    .end annotation

    .line 83
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/results/InternalResult;->warnings:Ljava/lang/Iterable;

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/util/Sets;->toSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v0

    .line 84
    new-instance v1, Lorg/zwobble/mammoth/internal/results/InternalResult$1;

    invoke-direct {v1, p0, v0}, Lorg/zwobble/mammoth/internal/results/InternalResult$1;-><init>(Lorg/zwobble/mammoth/internal/results/InternalResult;Ljava/util/Set;)V

    return-object v1
.end method
