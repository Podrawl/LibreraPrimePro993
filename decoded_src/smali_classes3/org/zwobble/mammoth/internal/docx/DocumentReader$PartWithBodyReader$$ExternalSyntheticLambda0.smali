.class public final synthetic Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartWithBodyReader$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Ljava/util/function/BiFunction;

.field public final synthetic f$1:Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;


# direct methods
.method public synthetic constructor <init>(Ljava/util/function/BiFunction;Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartWithBodyReader$$ExternalSyntheticLambda0;->f$0:Ljava/util/function/BiFunction;

    iput-object p2, p0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartWithBodyReader$$ExternalSyntheticLambda0;->f$1:Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartWithBodyReader$$ExternalSyntheticLambda0;->f$0:Ljava/util/function/BiFunction;

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartWithBodyReader$$ExternalSyntheticLambda0;->f$1:Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;

    check-cast p1, Lorg/zwobble/mammoth/internal/xml/XmlElement;

    invoke-static {v0, v1, p1}, Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartWithBodyReader;->lambda$readPart$0(Ljava/util/function/BiFunction;Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;Lorg/zwobble/mammoth/internal/xml/XmlElement;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
