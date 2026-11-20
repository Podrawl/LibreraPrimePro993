.class public final synthetic Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lorg/zwobble/mammoth/internal/archives/Archive;

.field public final synthetic f$1:Lorg/zwobble/mammoth/internal/docx/Relationships;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lorg/zwobble/mammoth/internal/archives/Archive;Lorg/zwobble/mammoth/internal/docx/Relationships;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda13;->f$0:Lorg/zwobble/mammoth/internal/archives/Archive;

    iput-object p2, p0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda13;->f$1:Lorg/zwobble/mammoth/internal/docx/Relationships;

    iput-object p3, p0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda13;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 0
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda13;->f$0:Lorg/zwobble/mammoth/internal/archives/Archive;

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda13;->f$1:Lorg/zwobble/mammoth/internal/docx/Relationships;

    iget-object v2, p0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda13;->f$2:Ljava/lang/String;

    check-cast p1, Ljava/lang/String;

    invoke-static {v0, v1, v2, p1}, Lorg/zwobble/mammoth/internal/docx/DocumentReader;->lambda$findPartPaths$2(Lorg/zwobble/mammoth/internal/archives/Archive;Lorg/zwobble/mammoth/internal/docx/Relationships;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
