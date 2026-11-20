.class public final synthetic Lorg/zwobble/mammoth/internal/styles/parsing/DocumentMatcherParser$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiConsumer;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 0
    check-cast p1, Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;

    check-cast p2, Lorg/zwobble/mammoth/internal/styles/HtmlPath;

    invoke-virtual {p1, p2}, Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;->commentReference(Lorg/zwobble/mammoth/internal/styles/HtmlPath;)Lorg/zwobble/mammoth/internal/styles/StyleMapBuilder;

    return-void
.end method
