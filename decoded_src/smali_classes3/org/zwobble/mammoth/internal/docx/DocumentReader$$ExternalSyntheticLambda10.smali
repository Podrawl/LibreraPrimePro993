.class public final synthetic Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiFunction;


# instance fields
.field public final synthetic f$0:Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartWithBodyReader;

.field public final synthetic f$1:Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartPaths;


# direct methods
.method public synthetic constructor <init>(Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartWithBodyReader;Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartPaths;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda10;->f$0:Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartWithBodyReader;

    iput-object p2, p0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda10;->f$1:Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartPaths;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda10;->f$0:Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartWithBodyReader;

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda10;->f$1:Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartPaths;

    check-cast p1, Lorg/zwobble/mammoth/internal/documents/Notes;

    check-cast p2, Ljava/util/List;

    invoke-static {v0, v1, p1, p2}, Lorg/zwobble/mammoth/internal/docx/DocumentReader;->lambda$readDocument$1(Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartWithBodyReader;Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartPaths;Lorg/zwobble/mammoth/internal/documents/Notes;Ljava/util/List;)Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object p1

    return-object p1
.end method
