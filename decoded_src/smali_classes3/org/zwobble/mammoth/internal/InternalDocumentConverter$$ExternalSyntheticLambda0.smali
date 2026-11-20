.class public final synthetic Lorg/zwobble/mammoth/internal/InternalDocumentConverter$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/zwobble/mammoth/internal/util/SupplierWithException;


# instance fields
.field public final synthetic f$0:Lorg/zwobble/mammoth/internal/archives/Archive;


# direct methods
.method public synthetic constructor <init>(Lorg/zwobble/mammoth/internal/archives/Archive;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/InternalDocumentConverter$$ExternalSyntheticLambda0;->f$0:Lorg/zwobble/mammoth/internal/archives/Archive;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/InternalDocumentConverter$$ExternalSyntheticLambda0;->f$0:Lorg/zwobble/mammoth/internal/archives/Archive;

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/InternalDocumentConverter;->lambda$readEmbeddedStyleMap$5(Lorg/zwobble/mammoth/internal/archives/Archive;)Ljava/util/Optional;

    move-result-object v0

    return-object v0
.end method
