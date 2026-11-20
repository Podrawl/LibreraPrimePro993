.class public final synthetic Lorg/zwobble/mammoth/internal/styles/parsing/DocumentMatcherParser$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public final synthetic f$0:Lorg/zwobble/mammoth/internal/styles/ParagraphMatcher;


# direct methods
.method public synthetic constructor <init>(Lorg/zwobble/mammoth/internal/styles/ParagraphMatcher;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/styles/parsing/DocumentMatcherParser$$ExternalSyntheticLambda0;->f$0:Lorg/zwobble/mammoth/internal/styles/ParagraphMatcher;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/styles/parsing/DocumentMatcherParser$$ExternalSyntheticLambda0;->f$0:Lorg/zwobble/mammoth/internal/styles/ParagraphMatcher;

    check-cast p1, Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;

    check-cast p2, Lorg/zwobble/mammoth/internal/styles/HtmlPath;

    invoke-static {v0, p1, p2}, Lorg/zwobble/mammoth/internal/styles/parsing/DocumentMatcherParser;->lambda$parse$0(Lorg/zwobble/mammoth/internal/styles/ParagraphMatcher;Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;Lorg/zwobble/mammoth/internal/styles/HtmlPath;)V

    return-void
.end method
