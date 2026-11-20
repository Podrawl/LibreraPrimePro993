.class public final synthetic Lorg/zwobble/mammoth/internal/archives/InMemoryArchive$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/zwobble/mammoth/internal/util/SupplierWithException;


# instance fields
.field public final synthetic f$0:Lorg/zwobble/mammoth/internal/archives/InMemoryArchive;


# direct methods
.method public synthetic constructor <init>(Lorg/zwobble/mammoth/internal/archives/InMemoryArchive;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/archives/InMemoryArchive$$ExternalSyntheticLambda1;->f$0:Lorg/zwobble/mammoth/internal/archives/InMemoryArchive;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/archives/InMemoryArchive$$ExternalSyntheticLambda1;->f$0:Lorg/zwobble/mammoth/internal/archives/InMemoryArchive;

    invoke-virtual {v0}, Lorg/zwobble/mammoth/internal/archives/InMemoryArchive;->lambda$toByteArray$1$org-zwobble-mammoth-internal-archives-InMemoryArchive()[B

    move-result-object v0

    return-object v0
.end method
