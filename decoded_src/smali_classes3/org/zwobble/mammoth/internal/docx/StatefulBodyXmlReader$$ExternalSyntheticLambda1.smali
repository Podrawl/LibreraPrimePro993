.class public final synthetic Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;

.field public final synthetic f$1:Lorg/zwobble/mammoth/internal/xml/XmlElement;


# direct methods
.method public synthetic constructor <init>(Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;Lorg/zwobble/mammoth/internal/xml/XmlElement;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda1;->f$0:Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;

    iput-object p2, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda1;->f$1:Lorg/zwobble/mammoth/internal/xml/XmlElement;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda1;->f$0:Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader$$ExternalSyntheticLambda1;->f$1:Lorg/zwobble/mammoth/internal/xml/XmlElement;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lorg/zwobble/mammoth/internal/docx/StatefulBodyXmlReader;->lambda$readImagedata$20$org-zwobble-mammoth-internal-docx-StatefulBodyXmlReader(Lorg/zwobble/mammoth/internal/xml/XmlElement;Ljava/lang/String;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    return-object p1
.end method
