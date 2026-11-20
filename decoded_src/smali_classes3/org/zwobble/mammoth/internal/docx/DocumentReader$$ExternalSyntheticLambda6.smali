.class public final synthetic Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiFunction;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 0
    check-cast p1, Lorg/zwobble/mammoth/internal/xml/XmlElement;

    check-cast p2, Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;

    invoke-static {p1, p2}, Lorg/zwobble/mammoth/internal/docx/DocumentReader;->lambda$readComments$4(Lorg/zwobble/mammoth/internal/xml/XmlElement;Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;)Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object p1

    return-object p1
.end method
