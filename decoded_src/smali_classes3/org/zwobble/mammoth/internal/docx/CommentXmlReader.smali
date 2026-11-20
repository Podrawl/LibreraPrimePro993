.class public Lorg/zwobble/mammoth/internal/docx/CommentXmlReader;
.super Ljava/lang/Object;
.source "CommentXmlReader.java"


# instance fields
.field private final bodyReader:Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;


# direct methods
.method public static synthetic $r8$lambda$5j6XSTvmtnEt7po72ajBOE2U5ew(Lorg/zwobble/mammoth/internal/docx/CommentXmlReader;Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/results/InternalResult;
    .locals 0

    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/docx/CommentXmlReader;->readCommentElement(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;)V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/docx/CommentXmlReader;->bodyReader:Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;

    return-void
.end method

.method private readCommentElement(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/results/InternalResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/xml/XmlElement;",
            ")",
            "Lorg/zwobble/mammoth/internal/results/InternalResult<",
            "Lorg/zwobble/mammoth/internal/documents/Comment;",
            ">;"
        }
    .end annotation

    .line 25
    const-string v0, "w:id"

    invoke-virtual {p1, v0}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 26
    iget-object v1, p0, Lorg/zwobble/mammoth/internal/docx/CommentXmlReader;->bodyReader:Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;

    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getChildren()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;->readElements(Ljava/lang/Iterable;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object v1

    .line 27
    invoke-virtual {v1}, Lorg/zwobble/mammoth/internal/docx/ReadResult;->toResult()Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object v1

    new-instance v2, Lorg/zwobble/mammoth/internal/docx/CommentXmlReader$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0, p1}, Lorg/zwobble/mammoth/internal/docx/CommentXmlReader$$ExternalSyntheticLambda0;-><init>(Lorg/zwobble/mammoth/internal/docx/CommentXmlReader;Ljava/lang/String;Lorg/zwobble/mammoth/internal/xml/XmlElement;)V

    .line 28
    invoke-virtual {v1, v2}, Lorg/zwobble/mammoth/internal/results/InternalResult;->map(Ljava/util/function/Function;)Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object p1

    return-object p1
.end method

.method private readOptionalAttribute(Lorg/zwobble/mammoth/internal/xml/XmlElement;Ljava/lang/String;)Ljava/util/Optional;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/xml/XmlElement;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 37
    invoke-virtual {p1, p2}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getAttributeOrNone(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object p1

    const-string p2, ""

    invoke-virtual {p1, p2}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 38
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 39
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object p1

    return-object p1

    .line 41
    :cond_0
    invoke-static {p1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method synthetic lambda$readCommentElement$0$org-zwobble-mammoth-internal-docx-CommentXmlReader(Ljava/lang/String;Lorg/zwobble/mammoth/internal/xml/XmlElement;Ljava/util/List;)Lorg/zwobble/mammoth/internal/documents/Comment;
    .locals 3

    .line 28
    new-instance v0, Lorg/zwobble/mammoth/internal/documents/Comment;

    const-string v1, "w:author"

    .line 31
    invoke-direct {p0, p2, v1}, Lorg/zwobble/mammoth/internal/docx/CommentXmlReader;->readOptionalAttribute(Lorg/zwobble/mammoth/internal/xml/XmlElement;Ljava/lang/String;)Ljava/util/Optional;

    move-result-object v1

    const-string v2, "w:initials"

    .line 32
    invoke-direct {p0, p2, v2}, Lorg/zwobble/mammoth/internal/docx/CommentXmlReader;->readOptionalAttribute(Lorg/zwobble/mammoth/internal/xml/XmlElement;Ljava/lang/String;)Ljava/util/Optional;

    move-result-object p2

    invoke-direct {v0, p1, p3, v1, p2}, Lorg/zwobble/mammoth/internal/documents/Comment;-><init>(Ljava/lang/String;Ljava/util/List;Ljava/util/Optional;Ljava/util/Optional;)V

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
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/documents/Comment;",
            ">;>;"
        }
    .end annotation

    .line 18
    const-string v0, "w:comment"

    .line 19
    invoke-virtual {p1, v0}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->findChildren(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlElementList;

    move-result-object p1

    new-instance v0, Lorg/zwobble/mammoth/internal/docx/CommentXmlReader$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lorg/zwobble/mammoth/internal/docx/CommentXmlReader$$ExternalSyntheticLambda1;-><init>(Lorg/zwobble/mammoth/internal/docx/CommentXmlReader;)V

    .line 18
    invoke-static {p1, v0}, Lorg/zwobble/mammoth/internal/results/InternalResult;->flatMap(Ljava/lang/Iterable;Ljava/util/function/Function;)Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object p1

    return-object p1
.end method
