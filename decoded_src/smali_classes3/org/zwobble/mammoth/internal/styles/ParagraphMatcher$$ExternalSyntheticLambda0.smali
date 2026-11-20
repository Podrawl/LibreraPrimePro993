.class public final synthetic Lorg/zwobble/mammoth/internal/styles/ParagraphMatcher$$ExternalSyntheticLambda0;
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
    check-cast p1, Lorg/zwobble/mammoth/internal/documents/NumberingLevel;

    check-cast p2, Lorg/zwobble/mammoth/internal/documents/NumberingLevel;

    invoke-static {p1, p2}, Lorg/zwobble/mammoth/internal/styles/ParagraphMatcher;->lambda$matchesNumbering$0(Lorg/zwobble/mammoth/internal/documents/NumberingLevel;Lorg/zwobble/mammoth/internal/documents/NumberingLevel;)Z

    move-result p1

    return p1
.end method
