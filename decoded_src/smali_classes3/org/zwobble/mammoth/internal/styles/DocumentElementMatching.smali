.class Lorg/zwobble/mammoth/internal/styles/DocumentElementMatching;
.super Ljava/lang/Object;
.source "DocumentElementMatching.java"


# direct methods
.method public static synthetic $r8$lambda$LGSGp-tAlmxo_SSHy7IX37gUazA(Ljava/lang/String;Ljava/lang/Object;)Z
    .locals 0

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$matches$0(Ljava/util/function/BiPredicate;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Boolean;
    .locals 0

    .line 23
    invoke-interface {p0, p1, p2}, Ljava/util/function/BiPredicate;->test(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$matches$1(Ljava/util/Optional;Ljava/util/function/BiPredicate;Ljava/lang/Object;)Ljava/lang/Boolean;
    .locals 1

    .line 23
    new-instance v0, Lorg/zwobble/mammoth/internal/styles/DocumentElementMatching$$ExternalSyntheticLambda2;

    invoke-direct {v0, p1, p2}, Lorg/zwobble/mammoth/internal/styles/DocumentElementMatching$$ExternalSyntheticLambda2;-><init>(Ljava/util/function/BiPredicate;Ljava/lang/Object;)V

    invoke-virtual {p0, v0}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p0

    const/4 p1, 0x0

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    return-object p0
.end method

.method static matches(Ljava/util/Optional;Ljava/util/Optional;Ljava/util/function/BiPredicate;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "U:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Optional<",
            "TT;>;",
            "Ljava/util/Optional<",
            "TU;>;",
            "Ljava/util/function/BiPredicate<",
            "TT;TU;>;)Z"
        }
    .end annotation

    .line 22
    new-instance v0, Lorg/zwobble/mammoth/internal/styles/DocumentElementMatching$$ExternalSyntheticLambda5;

    invoke-direct {v0, p1, p2}, Lorg/zwobble/mammoth/internal/styles/DocumentElementMatching$$ExternalSyntheticLambda5;-><init>(Ljava/util/Optional;Ljava/util/function/BiPredicate;)V

    .line 23
    invoke-virtual {p0, v0}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p0

    const/4 p1, 0x1

    .line 24
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method static matchesStyle(Ljava/util/Optional;Ljava/util/Optional;Ljava/util/Optional;)Z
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
            "Lorg/zwobble/mammoth/internal/documents/Style;",
            ">;)Z"
        }
    .end annotation

    .line 10
    invoke-static {p0, p2}, Lorg/zwobble/mammoth/internal/styles/DocumentElementMatching;->matchesStyleId(Ljava/util/Optional;Ljava/util/Optional;)Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-static {p1, p2}, Lorg/zwobble/mammoth/internal/styles/DocumentElementMatching;->matchesStyleName(Ljava/util/Optional;Ljava/util/Optional;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static matchesStyleId(Ljava/util/Optional;Ljava/util/Optional;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/documents/Style;",
            ">;)Z"
        }
    .end annotation

    .line 14
    new-instance v0, Lorg/zwobble/mammoth/internal/styles/DocumentElementMatching$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/styles/DocumentElementMatching$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p1, v0}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p1

    new-instance v0, Lorg/zwobble/mammoth/internal/styles/DocumentElementMatching$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/styles/DocumentElementMatching$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {p0, p1, v0}, Lorg/zwobble/mammoth/internal/styles/DocumentElementMatching;->matches(Ljava/util/Optional;Ljava/util/Optional;Ljava/util/function/BiPredicate;)Z

    move-result p0

    return p0
.end method

.method private static matchesStyleName(Ljava/util/Optional;Ljava/util/Optional;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/styles/StringMatcher;",
            ">;",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/documents/Style;",
            ">;)Z"
        }
    .end annotation

    .line 18
    new-instance v0, Lorg/zwobble/mammoth/internal/styles/DocumentElementMatching$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/styles/DocumentElementMatching$$ExternalSyntheticLambda3;-><init>()V

    invoke-virtual {p1, v0}, Ljava/util/Optional;->flatMap(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p1

    new-instance v0, Lorg/zwobble/mammoth/internal/styles/DocumentElementMatching$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/styles/DocumentElementMatching$$ExternalSyntheticLambda4;-><init>()V

    invoke-static {p0, p1, v0}, Lorg/zwobble/mammoth/internal/styles/DocumentElementMatching;->matches(Ljava/util/Optional;Ljava/util/Optional;Ljava/util/function/BiPredicate;)Z

    move-result p0

    return p0
.end method
