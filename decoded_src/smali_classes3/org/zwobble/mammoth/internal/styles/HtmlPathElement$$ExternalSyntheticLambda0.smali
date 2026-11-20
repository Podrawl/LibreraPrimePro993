.class public final synthetic Lorg/zwobble/mammoth/internal/styles/HtmlPathElement$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lorg/zwobble/mammoth/internal/styles/HtmlPathElement;

.field public final synthetic f$1:Ljava/util/function/Supplier;


# direct methods
.method public synthetic constructor <init>(Lorg/zwobble/mammoth/internal/styles/HtmlPathElement;Ljava/util/function/Supplier;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/styles/HtmlPathElement$$ExternalSyntheticLambda0;->f$0:Lorg/zwobble/mammoth/internal/styles/HtmlPathElement;

    iput-object p2, p0, Lorg/zwobble/mammoth/internal/styles/HtmlPathElement$$ExternalSyntheticLambda0;->f$1:Ljava/util/function/Supplier;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/styles/HtmlPathElement$$ExternalSyntheticLambda0;->f$0:Lorg/zwobble/mammoth/internal/styles/HtmlPathElement;

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/styles/HtmlPathElement$$ExternalSyntheticLambda0;->f$1:Ljava/util/function/Supplier;

    invoke-virtual {v0, v1}, Lorg/zwobble/mammoth/internal/styles/HtmlPathElement;->lambda$wrap$0$org-zwobble-mammoth-internal-styles-HtmlPathElement(Ljava/util/function/Supplier;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method
