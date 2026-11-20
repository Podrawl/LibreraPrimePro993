.class public final synthetic Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic f$0:Lorg/zwobble/mammoth/internal/documents/Break;


# direct methods
.method public synthetic constructor <init>(Lorg/zwobble/mammoth/internal/documents/Break;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor$$ExternalSyntheticLambda1;->f$0:Lorg/zwobble/mammoth/internal/documents/Break;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor$$ExternalSyntheticLambda1;->f$0:Lorg/zwobble/mammoth/internal/documents/Break;

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->lambda$visit$4(Lorg/zwobble/mammoth/internal/documents/Break;)Lorg/zwobble/mammoth/internal/styles/HtmlPath;

    move-result-object v0

    return-object v0
.end method
