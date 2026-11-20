.class public final synthetic Lorg/zwobble/mammoth/internal/docx/Numbering$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lorg/zwobble/mammoth/internal/docx/Numbering;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lorg/zwobble/mammoth/internal/docx/Numbering;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/docx/Numbering$$ExternalSyntheticLambda2;->f$0:Lorg/zwobble/mammoth/internal/docx/Numbering;

    iput-object p2, p0, Lorg/zwobble/mammoth/internal/docx/Numbering$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/Numbering$$ExternalSyntheticLambda2;->f$0:Lorg/zwobble/mammoth/internal/docx/Numbering;

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/docx/Numbering$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    check-cast p1, Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNum;

    invoke-virtual {v0, v1, p1}, Lorg/zwobble/mammoth/internal/docx/Numbering;->lambda$findLevel$10$org-zwobble-mammoth-internal-docx-Numbering(Ljava/lang/String;Lorg/zwobble/mammoth/internal/docx/Numbering$AbstractNum;)Ljava/util/Optional;

    move-result-object p1

    return-object p1
.end method
