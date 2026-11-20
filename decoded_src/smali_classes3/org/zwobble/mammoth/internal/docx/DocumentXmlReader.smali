.class public Lorg/zwobble/mammoth/internal/docx/DocumentXmlReader;
.super Ljava/lang/Object;
.source "DocumentXmlReader.java"


# instance fields
.field private final bodyReader:Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;

.field private final comments:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/documents/Comment;",
            ">;"
        }
    .end annotation
.end field

.field private final notes:Lorg/zwobble/mammoth/internal/documents/Notes;


# direct methods
.method public constructor <init>(Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;Lorg/zwobble/mammoth/internal/documents/Notes;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;",
            "Lorg/zwobble/mammoth/internal/documents/Notes;",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/documents/Comment;",
            ">;)V"
        }
    .end annotation

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/docx/DocumentXmlReader;->bodyReader:Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;

    .line 19
    iput-object p2, p0, Lorg/zwobble/mammoth/internal/docx/DocumentXmlReader;->notes:Lorg/zwobble/mammoth/internal/documents/Notes;

    .line 20
    iput-object p3, p0, Lorg/zwobble/mammoth/internal/docx/DocumentXmlReader;->comments:Ljava/util/List;

    return-void
.end method


# virtual methods
.method synthetic lambda$readElement$0$org-zwobble-mammoth-internal-docx-DocumentXmlReader(Ljava/util/List;)Lorg/zwobble/mammoth/internal/documents/Document;
    .locals 3

    .line 27
    new-instance v0, Lorg/zwobble/mammoth/internal/documents/Document;

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/docx/DocumentXmlReader;->notes:Lorg/zwobble/mammoth/internal/documents/Notes;

    iget-object v2, p0, Lorg/zwobble/mammoth/internal/docx/DocumentXmlReader;->comments:Ljava/util/List;

    invoke-direct {v0, p1, v1, v2}, Lorg/zwobble/mammoth/internal/documents/Document;-><init>(Ljava/util/List;Lorg/zwobble/mammoth/internal/documents/Notes;Ljava/util/List;)V

    return-object v0
.end method

.method public readElement(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/results/InternalResult;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/xml/XmlElement;",
            ")",
            "Lorg/zwobble/mammoth/internal/results/InternalResult<",
            "Lorg/zwobble/mammoth/internal/documents/Document;",
            ">;"
        }
    .end annotation

    .line 24
    const-string v0, "w:body"

    invoke-virtual {p1, v0}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->findChildOrEmpty(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlElementLike;

    move-result-object p1

    .line 25
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/DocumentXmlReader;->bodyReader:Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;

    invoke-interface {p1}, Lorg/zwobble/mammoth/internal/xml/XmlElementLike;->getChildren()Ljava/util/List;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;->readElements(Ljava/lang/Iterable;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object p1

    .line 26
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/docx/ReadResult;->toResult()Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object p1

    new-instance v0, Lorg/zwobble/mammoth/internal/docx/DocumentXmlReader$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lorg/zwobble/mammoth/internal/docx/DocumentXmlReader$$ExternalSyntheticLambda0;-><init>(Lorg/zwobble/mammoth/internal/docx/DocumentXmlReader;)V

    .line 27
    invoke-virtual {p1, v0}, Lorg/zwobble/mammoth/internal/results/InternalResult;->map(Ljava/util/function/Function;)Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object p1

    return-object p1
.end method
