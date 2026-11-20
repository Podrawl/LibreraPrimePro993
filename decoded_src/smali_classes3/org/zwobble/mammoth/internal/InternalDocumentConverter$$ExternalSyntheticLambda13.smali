.class public final synthetic Lorg/zwobble/mammoth/internal/InternalDocumentConverter$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/zwobble/mammoth/internal/util/SupplierWithException;


# instance fields
.field public final synthetic f$0:Lorg/zwobble/mammoth/internal/InternalDocumentConverter;

.field public final synthetic f$1:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Lorg/zwobble/mammoth/internal/InternalDocumentConverter;Ljava/io/File;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/InternalDocumentConverter$$ExternalSyntheticLambda13;->f$0:Lorg/zwobble/mammoth/internal/InternalDocumentConverter;

    iput-object p2, p0, Lorg/zwobble/mammoth/internal/InternalDocumentConverter$$ExternalSyntheticLambda13;->f$1:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/InternalDocumentConverter$$ExternalSyntheticLambda13;->f$0:Lorg/zwobble/mammoth/internal/InternalDocumentConverter;

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/InternalDocumentConverter$$ExternalSyntheticLambda13;->f$1:Ljava/io/File;

    invoke-virtual {v0, v1}, Lorg/zwobble/mammoth/internal/InternalDocumentConverter;->lambda$convertToHtml$3$org-zwobble-mammoth-internal-InternalDocumentConverter(Ljava/io/File;)Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object v0

    return-object v0
.end method
