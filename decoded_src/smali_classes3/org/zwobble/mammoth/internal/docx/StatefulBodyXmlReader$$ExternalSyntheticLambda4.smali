.class public final synthetic Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiFunction;


# instance fields
.field public final synthetic f$0:Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;

.field public final synthetic f$1:Lorg/zwobble/mammoth/internal/xml/XmlElementLike;

.field public final synthetic f$2:Lorg/zwobble/mammoth/internal/documents/ParagraphIndent;


# direct methods
.method public synthetic constructor <init>(Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;Lorg/zwobble/mammoth/internal/xml/XmlElementLike;Lorg/zwobble/mammoth/internal/documents/ParagraphIndent;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda4;->f$0:Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;

    iput-object p2, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda4;->f$1:Lorg/zwobble/mammoth/internal/xml/XmlElementLike;

    iput-object p3, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda4;->f$2:Lorg/zwobble/mammoth/internal/documents/ParagraphIndent;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 0
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda4;->f$0:Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda4;->f$1:Lorg/zwobble/mammoth/internal/xml/XmlElementLike;

    iget-object v2, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda4;->f$2:Lorg/zwobble/mammoth/internal/documents/ParagraphIndent;

    check-cast p1, Ljava/util/Optional;

    check-cast p2, Ljava/util/List;

    invoke-virtual {v0, v1, v2, p1, p2}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->lambda$readParagraph$5$org-zwobble-mammoth-internal-docx-StatefulBodyXmlReader(Lorg/zwobble/mammoth/internal/xml/XmlElementLike;Lorg/zwobble/mammoth/internal/documents/ParagraphIndent;Ljava/util/Optional;Ljava/util/List;)Lorg/zwobble/mammoth/internal/documents/DocumentElement;

    move-result-object p1

    return-object p1
.end method
