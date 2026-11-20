.class public final synthetic Lorg/zwobble/mammoth/internal/styles/parsing/HtmlPathParser$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator$Action;


# instance fields
.field public final synthetic f$0:Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;


# direct methods
.method public synthetic constructor <init>(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/styles/parsing/HtmlPathParser$$ExternalSyntheticLambda1;->f$0:Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/styles/parsing/HtmlPathParser$$ExternalSyntheticLambda1;->f$0:Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/styles/parsing/HtmlPathParser;->lambda$parseSeparator$1(Lorg/zwobble/mammoth/internal/styles/parsing/TokenIterator;)V

    return-void
.end method
