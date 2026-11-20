.class public final synthetic Lorg/zwobble/mammoth/internal/styles/DocumentElementMatching$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiPredicate;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 0

    .line 0
    check-cast p1, Lorg/zwobble/mammoth/internal/styles/StringMatcher;

    check-cast p2, Ljava/lang/String;

    invoke-interface {p1, p2}, Lorg/zwobble/mammoth/internal/styles/StringMatcher;->matches(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method
