.class public final synthetic Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;


# direct methods
.method public synthetic constructor <init>(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor$$ExternalSyntheticLambda0;->f$0:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor$$ExternalSyntheticLambda0;->f$0:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;

    check-cast p1, Lorg/zwobble/mammoth/internal/documents/DocumentElement;

    invoke-virtual {v0, p1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->lambda$generateTableChildren$7$org-zwobble-mammoth-internal-conversion-DocumentToHtml$ElementConverterVisitor(Lorg/zwobble/mammoth/internal/documents/DocumentElement;)Z

    move-result p1

    return p1
.end method
