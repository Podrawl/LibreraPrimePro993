.class public final synthetic Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/zwobble/mammoth/internal/util/SupplierWithException;


# instance fields
.field public final synthetic f$0:Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter;

.field public final synthetic f$1:Lorg/zwobble/mammoth/images/Image;


# direct methods
.method public synthetic constructor <init>(Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter;Lorg/zwobble/mammoth/images/Image;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter$$ExternalSyntheticLambda1;->f$0:Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter;

    iput-object p2, p0, Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter$$ExternalSyntheticLambda1;->f$1:Lorg/zwobble/mammoth/images/Image;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter$$ExternalSyntheticLambda1;->f$0:Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter;

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter$$ExternalSyntheticLambda1;->f$1:Lorg/zwobble/mammoth/images/Image;

    invoke-virtual {v0, v1}, Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter;->lambda$convert$1$org-zwobble-mammoth-internal-conversion-InternalImageConverter(Lorg/zwobble/mammoth/images/Image;)Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method
