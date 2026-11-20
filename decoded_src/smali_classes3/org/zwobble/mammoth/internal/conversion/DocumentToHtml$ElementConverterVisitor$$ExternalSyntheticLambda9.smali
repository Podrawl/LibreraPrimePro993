.class public final synthetic Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;

.field public final synthetic f$1:Lorg/zwobble/mammoth/internal/documents/Paragraph;


# direct methods
.method public synthetic constructor <init>(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;Lorg/zwobble/mammoth/internal/documents/Paragraph;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor$$ExternalSyntheticLambda9;->f$0:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;

    iput-object p2, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor$$ExternalSyntheticLambda9;->f$1:Lorg/zwobble/mammoth/internal/documents/Paragraph;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor$$ExternalSyntheticLambda9;->f$0:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor$$ExternalSyntheticLambda9;->f$1:Lorg/zwobble/mammoth/internal/documents/Paragraph;

    invoke-virtual {v0, v1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->lambda$visit$1$org-zwobble-mammoth-internal-conversion-DocumentToHtml$ElementConverterVisitor(Lorg/zwobble/mammoth/internal/documents/Paragraph;)Lorg/zwobble/mammoth/internal/styles/HtmlPath;

    move-result-object v0

    return-object v0
.end method
