.class public final synthetic Lorg/zwobble/mammoth/internal/docx/CommentXmlReader$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lorg/zwobble/mammoth/internal/docx/CommentXmlReader;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Lorg/zwobble/mammoth/internal/xml/XmlElement;


# direct methods
.method public synthetic constructor <init>(Lorg/zwobble/mammoth/internal/docx/CommentXmlReader;Ljava/lang/String;Lorg/zwobble/mammoth/internal/xml/XmlElement;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/docx/CommentXmlReader$$ExternalSyntheticLambda0;->f$0:Lorg/zwobble/mammoth/internal/docx/CommentXmlReader;

    iput-object p2, p0, Lorg/zwobble/mammoth/internal/docx/CommentXmlReader$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lorg/zwobble/mammoth/internal/docx/CommentXmlReader$$ExternalSyntheticLambda0;->f$2:Lorg/zwobble/mammoth/internal/xml/XmlElement;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 0
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/CommentXmlReader$$ExternalSyntheticLambda0;->f$0:Lorg/zwobble/mammoth/internal/docx/CommentXmlReader;

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/docx/CommentXmlReader$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lorg/zwobble/mammoth/internal/docx/CommentXmlReader$$ExternalSyntheticLambda0;->f$2:Lorg/zwobble/mammoth/internal/xml/XmlElement;

    check-cast p1, Ljava/util/List;

    invoke-virtual {v0, v1, v2, p1}, Lorg/zwobble/mammoth/internal/docx/CommentXmlReader;->lambda$readCommentElement$0$org-zwobble-mammoth-internal-docx-CommentXmlReader(Ljava/lang/String;Lorg/zwobble/mammoth/internal/xml/XmlElement;Ljava/util/List;)Lorg/zwobble/mammoth/internal/documents/Comment;

    move-result-object p1

    return-object p1
.end method
