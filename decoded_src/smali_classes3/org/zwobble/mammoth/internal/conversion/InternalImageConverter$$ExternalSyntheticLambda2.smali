.class public final synthetic Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter;

.field public final synthetic f$1:Lorg/zwobble/mammoth/internal/documents/Image;


# direct methods
.method public synthetic constructor <init>(Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter;Lorg/zwobble/mammoth/internal/documents/Image;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter$$ExternalSyntheticLambda2;->f$0:Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter;

    iput-object p2, p0, Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter$$ExternalSyntheticLambda2;->f$1:Lorg/zwobble/mammoth/internal/documents/Image;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter$$ExternalSyntheticLambda2;->f$0:Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter;

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter$$ExternalSyntheticLambda2;->f$1:Lorg/zwobble/mammoth/internal/documents/Image;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter;->lambda$convert$2$org-zwobble-mammoth-internal-conversion-InternalImageConverter(Lorg/zwobble/mammoth/internal/documents/Image;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method
