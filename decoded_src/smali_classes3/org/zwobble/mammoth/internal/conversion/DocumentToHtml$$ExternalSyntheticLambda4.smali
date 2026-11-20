.class public final synthetic Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;

.field public final synthetic f$1:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;


# direct methods
.method public synthetic constructor <init>(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$$ExternalSyntheticLambda4;->f$0:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;

    iput-object p2, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$$ExternalSyntheticLambda4;->f$1:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$$ExternalSyntheticLambda4;->f$0:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$$ExternalSyntheticLambda4;->f$1:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;

    check-cast p1, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ReferencedComment;

    invoke-virtual {v0, v1, p1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->lambda$convertToHtml$2$org-zwobble-mammoth-internal-conversion-DocumentToHtml(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ReferencedComment;)Ljava/lang/Iterable;

    move-result-object p1

    return-object p1
.end method
