.class public Lorg/zwobble/mammoth/internal/docx/NotesXmlReader;
.super Ljava/lang/Object;
.source "NotesXmlReader.java"


# instance fields
.field private final bodyReader:Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;

.field private final noteType:Lorg/zwobble/mammoth/internal/documents/NoteType;

.field private final tagName:Ljava/lang/String;


# direct methods
.method public static synthetic $r8$lambda$9bJtGgg0KbZnKSgPr8vokyJwYCA(Lorg/zwobble/mammoth/internal/docx/NotesXmlReader;Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/results/InternalResult;
    .locals 0

    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/docx/NotesXmlReader;->readNoteElement(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$E2pbXjVk8A8cPhRB1ndOLhWicm4(Lorg/zwobble/mammoth/internal/docx/NotesXmlReader;Lorg/zwobble/mammoth/internal/xml/XmlElement;)Z
    .locals 0

    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/docx/NotesXmlReader;->isNoteElement(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Z

    move-result p0

    return p0
.end method

.method private constructor <init>(Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;Ljava/lang/String;Lorg/zwobble/mammoth/internal/documents/NoteType;)V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/docx/NotesXmlReader;->bodyReader:Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;

    .line 27
    iput-object p2, p0, Lorg/zwobble/mammoth/internal/docx/NotesXmlReader;->tagName:Ljava/lang/String;

    .line 28
    iput-object p3, p0, Lorg/zwobble/mammoth/internal/docx/NotesXmlReader;->noteType:Lorg/zwobble/mammoth/internal/documents/NoteType;

    return-void
.end method

.method public static endnote(Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;)Lorg/zwobble/mammoth/internal/docx/NotesXmlReader;
    .locals 3

    .line 18
    new-instance v0, Lorg/zwobble/mammoth/internal/docx/NotesXmlReader;

    const-string v1, "endnote"

    sget-object v2, Lorg/zwobble/mammoth/internal/documents/NoteType;->ENDNOTE:Lorg/zwobble/mammoth/internal/documents/NoteType;

    invoke-direct {v0, p0, v1, v2}, Lorg/zwobble/mammoth/internal/docx/NotesXmlReader;-><init>(Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;Ljava/lang/String;Lorg/zwobble/mammoth/internal/documents/NoteType;)V

    return-object v0
.end method

.method public static footnote(Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;)Lorg/zwobble/mammoth/internal/docx/NotesXmlReader;
    .locals 3

    .line 14
    new-instance v0, Lorg/zwobble/mammoth/internal/docx/NotesXmlReader;

    const-string v1, "footnote"

    sget-object v2, Lorg/zwobble/mammoth/internal/documents/NoteType;->FOOTNOTE:Lorg/zwobble/mammoth/internal/documents/NoteType;

    invoke-direct {v0, p0, v1, v2}, Lorg/zwobble/mammoth/internal/docx/NotesXmlReader;-><init>(Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;Ljava/lang/String;Lorg/zwobble/mammoth/internal/documents/NoteType;)V

    return-object v0
.end method

.method private isNoteElement(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Z
    .locals 1

    .line 37
    const-string v0, "w:type"

    invoke-virtual {p1, v0}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getAttributeOrNone(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object p1

    new-instance v0, Lorg/zwobble/mammoth/internal/docx/NotesXmlReader$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lorg/zwobble/mammoth/internal/docx/NotesXmlReader$$ExternalSyntheticLambda3;-><init>(Lorg/zwobble/mammoth/internal/docx/NotesXmlReader;)V

    .line 38
    invoke-virtual {p1, v0}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p1

    const/4 v0, 0x1

    .line 39
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1
.end method

.method private isSeparatorType(Ljava/lang/String;)Z
    .locals 1

    .line 43
    const-string v0, "continuationSeparator"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "separator"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method private readNoteElement(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/results/InternalResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/xml/XmlElement;",
            ")",
            "Lorg/zwobble/mammoth/internal/results/InternalResult<",
            "Lorg/zwobble/mammoth/internal/documents/Note;",
            ">;"
        }
    .end annotation

    .line 47
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/docx/NotesXmlReader;->bodyReader:Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;

    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getChildren()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;->readElements(Ljava/lang/Iterable;)Lorg/zwobble/mammoth/internal/docx/ReadResult;

    move-result-object v0

    .line 48
    invoke-virtual {v0}, Lorg/zwobble/mammoth/internal/docx/ReadResult;->toResult()Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object v0

    new-instance v1, Lorg/zwobble/mammoth/internal/docx/NotesXmlReader$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Lorg/zwobble/mammoth/internal/docx/NotesXmlReader$$ExternalSyntheticLambda2;-><init>(Lorg/zwobble/mammoth/internal/docx/NotesXmlReader;Lorg/zwobble/mammoth/internal/xml/XmlElement;)V

    .line 49
    invoke-virtual {v0, v1}, Lorg/zwobble/mammoth/internal/results/InternalResult;->map(Ljava/util/function/Function;)Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method synthetic lambda$isNoteElement$0$org-zwobble-mammoth-internal-docx-NotesXmlReader(Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 0

    .line 38
    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/docx/NotesXmlReader;->isSeparatorType(Ljava/lang/String;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$readNoteElement$1$org-zwobble-mammoth-internal-docx-NotesXmlReader(Lorg/zwobble/mammoth/internal/xml/XmlElement;Ljava/util/List;)Lorg/zwobble/mammoth/internal/documents/Note;
    .locals 3

    .line 49
    new-instance v0, Lorg/zwobble/mammoth/internal/documents/Note;

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/docx/NotesXmlReader;->noteType:Lorg/zwobble/mammoth/internal/documents/NoteType;

    const-string v2, "w:id"

    .line 51
    invoke-virtual {p1, v2}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, p1, p2}, Lorg/zwobble/mammoth/internal/documents/Note;-><init>(Lorg/zwobble/mammoth/internal/documents/NoteType;Ljava/lang/String;Ljava/util/List;)V

    return-object v0
.end method

.method public readElement(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/results/InternalResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/xml/XmlElement;",
            ")",
            "Lorg/zwobble/mammoth/internal/results/InternalResult<",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/documents/Note;",
            ">;>;"
        }
    .end annotation

    .line 32
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "w:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/docx/NotesXmlReader;->tagName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->findChildren(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlElementList;

    move-result-object p1

    new-instance v0, Lorg/zwobble/mammoth/internal/docx/NotesXmlReader$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lorg/zwobble/mammoth/internal/docx/NotesXmlReader$$ExternalSyntheticLambda0;-><init>(Lorg/zwobble/mammoth/internal/docx/NotesXmlReader;)V

    invoke-static {p1, v0}, Lorg/zwobble/mammoth/internal/util/Iterables;->lazyFilter(Ljava/lang/Iterable;Ljava/util/function/Predicate;)Ljava/lang/Iterable;

    move-result-object p1

    .line 33
    new-instance v0, Lorg/zwobble/mammoth/internal/docx/NotesXmlReader$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lorg/zwobble/mammoth/internal/docx/NotesXmlReader$$ExternalSyntheticLambda1;-><init>(Lorg/zwobble/mammoth/internal/docx/NotesXmlReader;)V

    invoke-static {p1, v0}, Lorg/zwobble/mammoth/internal/results/InternalResult;->flatMap(Ljava/lang/Iterable;Ljava/util/function/Function;)Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object p1

    return-object p1
.end method
