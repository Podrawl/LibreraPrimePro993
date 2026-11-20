.class public final synthetic Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiFunction;


# instance fields
.field public final synthetic f$0:Lorg/zwobble/mammoth/internal/documents/Notes;

.field public final synthetic f$1:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lorg/zwobble/mammoth/internal/documents/Notes;Ljava/util/List;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda12;->f$0:Lorg/zwobble/mammoth/internal/documents/Notes;

    iput-object p2, p0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda12;->f$1:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda12;->f$0:Lorg/zwobble/mammoth/internal/documents/Notes;

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda12;->f$1:Ljava/util/List;

    check-cast p1, Lorg/zwobble/mammoth/internal/xml/XmlElement;

    check-cast p2, Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;

    invoke-static {v0, v1, p1, p2}, Lorg/zwobble/mammoth/internal/docx/DocumentReader;->lambda$readDocument$0(Lorg/zwobble/mammoth/internal/documents/Notes;Ljava/util/List;Lorg/zwobble/mammoth/internal/xml/XmlElement;Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;)Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object p1

    return-object p1
.end method
