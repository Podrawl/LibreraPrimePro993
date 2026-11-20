.class public final synthetic Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lorg/zwobble/mammoth/internal/util/SupplierWithException;


# instance fields
.field public final synthetic f$0:Lorg/zwobble/mammoth/internal/archives/Archive;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lorg/zwobble/mammoth/internal/archives/Archive;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda8;->f$0:Lorg/zwobble/mammoth/internal/archives/Archive;

    iput-object p2, p0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda8;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda8;->f$0:Lorg/zwobble/mammoth/internal/archives/Archive;

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda8;->f$1:Ljava/lang/String;

    invoke-static {v0, v1}, Lorg/zwobble/mammoth/internal/docx/DocumentReader;->lambda$tryParseOfficeXml$8(Lorg/zwobble/mammoth/internal/archives/Archive;Ljava/lang/String;)Ljava/util/Optional;

    move-result-object v0

    return-object v0
.end method
