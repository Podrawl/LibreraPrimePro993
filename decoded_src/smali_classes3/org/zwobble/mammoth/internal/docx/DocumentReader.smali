.class public Lorg/zwobble/mammoth/internal/docx/DocumentReader;
.super Ljava/lang/Object;
.source "DocumentReader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartPaths;,
        Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartWithBodyReader;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 24
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/docx/DocumentReader;->findRelationshipsPathFor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Lorg/zwobble/mammoth/internal/archives/Archive;Ljava/lang/String;)Lorg/zwobble/mammoth/internal/docx/Relationships;
    .locals 0

    .line 24
    invoke-static {p0, p1}, Lorg/zwobble/mammoth/internal/docx/DocumentReader;->readRelationships(Lorg/zwobble/mammoth/internal/archives/Archive;Ljava/lang/String;)Lorg/zwobble/mammoth/internal/docx/Relationships;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Lorg/zwobble/mammoth/internal/archives/Archive;Ljava/lang/String;)Ljava/util/Optional;
    .locals 0

    .line 24
    invoke-static {p0, p1}, Lorg/zwobble/mammoth/internal/docx/DocumentReader;->tryParseOfficeXml(Lorg/zwobble/mammoth/internal/archives/Archive;Ljava/lang/String;)Ljava/util/Optional;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Lorg/zwobble/mammoth/internal/archives/Archive;Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlElement;
    .locals 0

    .line 24
    invoke-static {p0, p1}, Lorg/zwobble/mammoth/internal/docx/DocumentReader;->parseOfficeXml(Lorg/zwobble/mammoth/internal/archives/Archive;Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlElement;

    move-result-object p0

    return-object p0
.end method

.method private static findDocumentFilename(Lorg/zwobble/mammoth/internal/archives/Archive;Lorg/zwobble/mammoth/internal/docx/Relationships;)Ljava/lang/String;
    .locals 3

    .line 153
    const-string v0, ""

    const-string v1, "word/document.xml"

    const-string v2, "http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument"

    invoke-static {p0, p1, v2, v0, v1}, Lorg/zwobble/mammoth/internal/docx/DocumentReader;->findPartPath(Lorg/zwobble/mammoth/internal/archives/Archive;Lorg/zwobble/mammoth/internal/docx/Relationships;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 161
    invoke-interface {p0, p1}, Lorg/zwobble/mammoth/internal/archives/Archive;->exists(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    return-object p1

    .line 164
    :cond_0
    new-instance p0, Lorg/zwobble/mammoth/internal/util/PassThroughException;

    new-instance p1, Ljava/io/IOException;

    const-string v0, "Could not find main document part. Are you sure this is a valid .docx file?"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/util/PassThroughException;-><init>(Ljava/io/IOException;)V

    throw p0
.end method

.method private static findPartPath(Lorg/zwobble/mammoth/internal/archives/Archive;Lorg/zwobble/mammoth/internal/docx/Relationships;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 179
    invoke-virtual {p1, p2}, Lorg/zwobble/mammoth/internal/docx/Relationships;->findTargetsByType(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    new-instance p2, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda14;

    invoke-direct {p2, p3}, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda14;-><init>(Ljava/lang/String;)V

    .line 178
    invoke-static {p1, p2}, Lorg/zwobble/mammoth/internal/util/Lists;->eagerMap(Ljava/lang/Iterable;Ljava/util/function/Function;)Ljava/util/List;

    move-result-object p1

    .line 182
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p2, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda15;

    invoke-direct {p2, p0}, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda15;-><init>(Lorg/zwobble/mammoth/internal/archives/Archive;)V

    invoke-static {p1, p2}, Lorg/zwobble/mammoth/internal/util/Lists;->eagerFilter(Ljava/lang/Iterable;Ljava/util/function/Predicate;)Ljava/util/List;

    move-result-object p0

    .line 183
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/util/Lists;->tryGetFirst(Ljava/util/List;)Ljava/util/Optional;

    move-result-object p0

    invoke-virtual {p0, p4}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public static findPartPaths(Lorg/zwobble/mammoth/internal/archives/Archive;)Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartPaths;
    .locals 8

    .line 121
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/docx/DocumentReader;->readPackageRelationships(Lorg/zwobble/mammoth/internal/archives/Archive;)Lorg/zwobble/mammoth/internal/docx/Relationships;

    move-result-object v0

    .line 122
    invoke-static {p0, v0}, Lorg/zwobble/mammoth/internal/docx/DocumentReader;->findDocumentFilename(Lorg/zwobble/mammoth/internal/archives/Archive;Lorg/zwobble/mammoth/internal/docx/Relationships;)Ljava/lang/String;

    move-result-object v2

    .line 126
    invoke-static {v2}, Lorg/zwobble/mammoth/internal/docx/DocumentReader;->findRelationshipsPathFor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 124
    invoke-static {p0, v0}, Lorg/zwobble/mammoth/internal/docx/DocumentReader;->readRelationships(Lorg/zwobble/mammoth/internal/archives/Archive;Ljava/lang/String;)Lorg/zwobble/mammoth/internal/docx/Relationships;

    move-result-object v0

    .line 129
    new-instance v1, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda13;

    invoke-direct {v1, p0, v0, v2}, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda13;-><init>(Lorg/zwobble/mammoth/internal/archives/Archive;Lorg/zwobble/mammoth/internal/docx/Relationships;Ljava/lang/String;)V

    move-object p0, v1

    .line 137
    new-instance v1, Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartPaths;

    const-string v0, "comments"

    .line 139
    invoke-interface {p0, v0}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Ljava/lang/String;

    const-string v0, "endnotes"

    .line 140
    invoke-interface {p0, v0}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Ljava/lang/String;

    const-string v0, "footnotes"

    .line 141
    invoke-interface {p0, v0}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Ljava/lang/String;

    const-string v0, "numbering"

    .line 142
    invoke-interface {p0, v0}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Ljava/lang/String;

    const-string v0, "styles"

    .line 143
    invoke-interface {p0, v0}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    move-object v7, p0

    check-cast v7, Ljava/lang/String;

    invoke-direct/range {v1 .. v7}, Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartPaths;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v1
.end method

.method private static findRelationshipsPathFor(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 234
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/archives/ZipPaths;->splitPath(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/archives/ZipPaths$SplitPath;

    move-result-object p0

    const/4 v0, 0x3

    .line 235
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {p0}, Lorg/zwobble/mammoth/internal/archives/ZipPaths$SplitPath;->getDirname()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "_rels"

    aput-object v2, v0, v1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lorg/zwobble/mammoth/internal/archives/ZipPaths$SplitPath;->getBasename()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, ".rels"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x2

    aput-object p0, v0, v1

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/archives/ZipPaths;->joinPath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$findPartPath$3(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x2

    .line 180
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    const/4 p0, 0x1

    aput-object p1, v0, p0

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/archives/ZipPaths;->joinPath([Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/16 p1, 0x2f

    invoke-static {p0, p1}, Lorg/zwobble/mammoth/internal/util/Strings;->trimLeft(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$findPartPaths$2(Lorg/zwobble/mammoth/internal/archives/Archive;Lorg/zwobble/mammoth/internal/docx/Relationships;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 129
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "http://schemas.openxmlformats.org/officeDocument/2006/relationships/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 133
    invoke-static {p2}, Lorg/zwobble/mammoth/internal/archives/ZipPaths;->splitPath(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/archives/ZipPaths$SplitPath;

    move-result-object p2

    invoke-virtual {p2}, Lorg/zwobble/mammoth/internal/archives/ZipPaths$SplitPath;->getDirname()Ljava/lang/String;

    move-result-object p2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "word/"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v1, ".xml"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 129
    invoke-static {p0, p1, v0, p2, p3}, Lorg/zwobble/mammoth/internal/docx/DocumentReader;->findPartPath(Lorg/zwobble/mammoth/internal/archives/Archive;Lorg/zwobble/mammoth/internal/docx/Relationships;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$parseOfficeXml$9(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/util/PassThroughException;
    .locals 4

    .line 245
    new-instance v0, Lorg/zwobble/mammoth/internal/util/PassThroughException;

    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Missing entry in file: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lorg/zwobble/mammoth/internal/util/PassThroughException;-><init>(Ljava/io/IOException;)V

    return-object v0
.end method

.method static synthetic lambda$readComments$4(Lorg/zwobble/mammoth/internal/xml/XmlElement;Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;)Lorg/zwobble/mammoth/internal/results/InternalResult;
    .locals 1

    .line 189
    new-instance v0, Lorg/zwobble/mammoth/internal/docx/CommentXmlReader;

    invoke-direct {v0, p1}, Lorg/zwobble/mammoth/internal/docx/CommentXmlReader;-><init>(Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;)V

    invoke-virtual {v0, p0}, Lorg/zwobble/mammoth/internal/docx/CommentXmlReader;->readElement(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$readDocument$0(Lorg/zwobble/mammoth/internal/documents/Notes;Ljava/util/List;Lorg/zwobble/mammoth/internal/xml/XmlElement;Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;)Lorg/zwobble/mammoth/internal/results/InternalResult;
    .locals 1

    .line 38
    new-instance v0, Lorg/zwobble/mammoth/internal/docx/DocumentXmlReader;

    invoke-direct {v0, p3, p0, p1}, Lorg/zwobble/mammoth/internal/docx/DocumentXmlReader;-><init>(Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;Lorg/zwobble/mammoth/internal/documents/Notes;Ljava/util/List;)V

    invoke-virtual {v0, p2}, Lorg/zwobble/mammoth/internal/docx/DocumentXmlReader;->readElement(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$readDocument$1(Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartWithBodyReader;Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartPaths;Lorg/zwobble/mammoth/internal/documents/Notes;Ljava/util/List;)Lorg/zwobble/mammoth/internal/results/InternalResult;
    .locals 1

    .line 37
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartPaths;->getMainDocument()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda12;

    invoke-direct {v0, p2, p3}, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda12;-><init>(Lorg/zwobble/mammoth/internal/documents/Notes;Ljava/util/List;)V

    .line 39
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    move-result-object p2

    .line 36
    invoke-virtual {p0, p1, v0, p2}, Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartWithBodyReader;->readPart(Ljava/lang/String;Ljava/util/function/BiFunction;Ljava/util/Optional;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/zwobble/mammoth/internal/results/InternalResult;

    return-object p0
.end method

.method static synthetic lambda$readNotes$5(Lorg/zwobble/mammoth/internal/xml/XmlElement;Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;)Lorg/zwobble/mammoth/internal/results/InternalResult;
    .locals 0

    .line 198
    invoke-static {p1}, Lorg/zwobble/mammoth/internal/docx/NotesXmlReader;->footnote(Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;)Lorg/zwobble/mammoth/internal/docx/NotesXmlReader;

    move-result-object p1

    invoke-virtual {p1, p0}, Lorg/zwobble/mammoth/internal/docx/NotesXmlReader;->readElement(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$readNotes$6(Lorg/zwobble/mammoth/internal/xml/XmlElement;Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;)Lorg/zwobble/mammoth/internal/results/InternalResult;
    .locals 0

    .line 203
    invoke-static {p1}, Lorg/zwobble/mammoth/internal/docx/NotesXmlReader;->endnote(Lorg/zwobble/mammoth/internal/docx/BodyXmlReader;)Lorg/zwobble/mammoth/internal/docx/NotesXmlReader;

    move-result-object p1

    invoke-virtual {p1, p0}, Lorg/zwobble/mammoth/internal/docx/NotesXmlReader;->readElement(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$readNumbering$7(Lorg/zwobble/mammoth/internal/docx/Styles;Lorg/zwobble/mammoth/internal/xml/XmlElement;)Lorg/zwobble/mammoth/internal/docx/Numbering;
    .locals 0

    .line 217
    invoke-static {p1, p0}, Lorg/zwobble/mammoth/internal/docx/NumberingXml;->readNumberingXmlElement(Lorg/zwobble/mammoth/internal/xml/XmlElement;Lorg/zwobble/mammoth/internal/docx/Styles;)Lorg/zwobble/mammoth/internal/docx/Numbering;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$tryParseOfficeXml$8(Lorg/zwobble/mammoth/internal/archives/Archive;Ljava/lang/String;)Ljava/util/Optional;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 240
    invoke-interface {p0, p1}, Lorg/zwobble/mammoth/internal/archives/Archive;->tryGetInputStream(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object p0

    new-instance p1, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda7;

    invoke-direct {p1}, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda7;-><init>()V

    invoke-virtual {p0, p1}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p0

    return-object p0
.end method

.method private static parseOfficeXml(Lorg/zwobble/mammoth/internal/archives/Archive;Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlElement;
    .locals 1

    .line 244
    invoke-static {p0, p1}, Lorg/zwobble/mammoth/internal/docx/DocumentReader;->tryParseOfficeXml(Lorg/zwobble/mammoth/internal/archives/Archive;Ljava/lang/String;)Ljava/util/Optional;

    move-result-object p0

    new-instance v0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda11;

    invoke-direct {v0, p1}, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda11;-><init>(Ljava/lang/String;)V

    .line 245
    invoke-virtual {p0, v0}, Ljava/util/Optional;->orElseThrow(Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/zwobble/mammoth/internal/xml/XmlElement;

    return-object p0
.end method

.method private static readComments(Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartWithBodyReader;Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartPaths;)Lorg/zwobble/mammoth/internal/results/InternalResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartWithBodyReader;",
            "Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartPaths;",
            ")",
            "Lorg/zwobble/mammoth/internal/results/InternalResult<",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/documents/Comment;",
            ">;>;"
        }
    .end annotation

    .line 188
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartPaths;->getComments()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda6;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda6;-><init>()V

    .line 190
    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Lists;->list()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lorg/zwobble/mammoth/internal/results/InternalResult;->success(Ljava/lang/Object;)Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v1

    .line 187
    invoke-virtual {p0, p1, v0, v1}, Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartWithBodyReader;->readPart(Ljava/lang/String;Ljava/util/function/BiFunction;Ljava/util/Optional;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/zwobble/mammoth/internal/results/InternalResult;

    return-object p0
.end method

.method private static readContentTypes(Lorg/zwobble/mammoth/internal/archives/Archive;)Lorg/zwobble/mammoth/internal/docx/ContentTypes;
    .locals 1

    .line 222
    const-string v0, "[Content_Types].xml"

    invoke-static {p0, v0}, Lorg/zwobble/mammoth/internal/docx/DocumentReader;->tryParseOfficeXml(Lorg/zwobble/mammoth/internal/archives/Archive;Ljava/lang/String;)Ljava/util/Optional;

    move-result-object p0

    new-instance v0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda4;-><init>()V

    .line 223
    invoke-virtual {p0, v0}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p0

    sget-object v0, Lorg/zwobble/mammoth/internal/docx/ContentTypes;->DEFAULT:Lorg/zwobble/mammoth/internal/docx/ContentTypes;

    .line 224
    invoke-virtual {p0, v0}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/zwobble/mammoth/internal/docx/ContentTypes;

    return-object p0
.end method

.method public static readDocument(Ljava/util/Optional;Lorg/zwobble/mammoth/internal/archives/Archive;)Lorg/zwobble/mammoth/internal/results/InternalResult;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Optional<",
            "Ljava/nio/file/Path;",
            ">;",
            "Lorg/zwobble/mammoth/internal/archives/Archive;",
            ")",
            "Lorg/zwobble/mammoth/internal/results/InternalResult<",
            "Lorg/zwobble/mammoth/internal/documents/Document;",
            ">;"
        }
    .end annotation

    .line 26
    invoke-static {p1}, Lorg/zwobble/mammoth/internal/docx/DocumentReader;->findPartPaths(Lorg/zwobble/mammoth/internal/archives/Archive;)Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartPaths;

    move-result-object v0

    .line 28
    invoke-static {p1, v0}, Lorg/zwobble/mammoth/internal/docx/DocumentReader;->readStyles(Lorg/zwobble/mammoth/internal/archives/Archive;Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartPaths;)Lorg/zwobble/mammoth/internal/docx/Styles;

    move-result-object v6

    .line 29
    invoke-static {p1, v0, v6}, Lorg/zwobble/mammoth/internal/docx/DocumentReader;->readNumbering(Lorg/zwobble/mammoth/internal/archives/Archive;Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartPaths;Lorg/zwobble/mammoth/internal/docx/Styles;)Lorg/zwobble/mammoth/internal/docx/Numbering;

    move-result-object v5

    .line 30
    invoke-static {p1}, Lorg/zwobble/mammoth/internal/docx/DocumentReader;->readContentTypes(Lorg/zwobble/mammoth/internal/archives/Archive;)Lorg/zwobble/mammoth/internal/docx/ContentTypes;

    move-result-object v3

    .line 31
    new-instance v4, Lorg/zwobble/mammoth/internal/docx/PathRelativeFileReader;

    invoke-direct {v4, p0}, Lorg/zwobble/mammoth/internal/docx/PathRelativeFileReader;-><init>(Ljava/util/Optional;)V

    .line 32
    new-instance v1, Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartWithBodyReader;

    move-object v2, p1

    invoke-direct/range {v1 .. v6}, Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartWithBodyReader;-><init>(Lorg/zwobble/mammoth/internal/archives/Archive;Lorg/zwobble/mammoth/internal/docx/ContentTypes;Lorg/zwobble/mammoth/internal/docx/FileReader;Lorg/zwobble/mammoth/internal/docx/Numbering;Lorg/zwobble/mammoth/internal/docx/Styles;)V

    .line 34
    invoke-static {v1, v0}, Lorg/zwobble/mammoth/internal/docx/DocumentReader;->readNotes(Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartWithBodyReader;Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartPaths;)Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object p0

    .line 35
    invoke-static {v1, v0}, Lorg/zwobble/mammoth/internal/docx/DocumentReader;->readComments(Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartWithBodyReader;Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartPaths;)Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object p1

    new-instance v2, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda10;

    invoke-direct {v2, v1, v0}, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda10;-><init>(Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartWithBodyReader;Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartPaths;)V

    .line 33
    invoke-static {p0, p1, v2}, Lorg/zwobble/mammoth/internal/results/InternalResult;->flatMap(Lorg/zwobble/mammoth/internal/results/InternalResult;Lorg/zwobble/mammoth/internal/results/InternalResult;Ljava/util/function/BiFunction;)Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object p0

    return-object p0
.end method

.method private static readNotes(Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartWithBodyReader;Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartPaths;)Lorg/zwobble/mammoth/internal/results/InternalResult;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartWithBodyReader;",
            "Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartPaths;",
            ")",
            "Lorg/zwobble/mammoth/internal/results/InternalResult<",
            "Lorg/zwobble/mammoth/internal/documents/Notes;",
            ">;"
        }
    .end annotation

    .line 197
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartPaths;->getFootnotes()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda16;

    invoke-direct {v1}, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda16;-><init>()V

    .line 199
    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Lists;->list()Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lorg/zwobble/mammoth/internal/results/InternalResult;->success(Ljava/lang/Object;)Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v2

    .line 196
    invoke-virtual {p0, v0, v1, v2}, Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartWithBodyReader;->readPart(Ljava/lang/String;Ljava/util/function/BiFunction;Ljava/util/Optional;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/zwobble/mammoth/internal/results/InternalResult;

    .line 202
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartPaths;->getEndnotes()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda1;-><init>()V

    .line 204
    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Lists;->list()Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lorg/zwobble/mammoth/internal/results/InternalResult;->success(Ljava/lang/Object;)Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v2

    .line 201
    invoke-virtual {p0, p1, v1, v2}, Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartWithBodyReader;->readPart(Ljava/lang/String;Ljava/util/function/BiFunction;Ljava/util/Optional;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/zwobble/mammoth/internal/results/InternalResult;

    new-instance p1, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda2;

    invoke-direct {p1}, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda2;-><init>()V

    .line 195
    invoke-static {v0, p0, p1}, Lorg/zwobble/mammoth/internal/results/InternalResult;->map(Lorg/zwobble/mammoth/internal/results/InternalResult;Lorg/zwobble/mammoth/internal/results/InternalResult;Ljava/util/function/BiFunction;)Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object p0

    new-instance p1, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda3;

    invoke-direct {p1}, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda3;-><init>()V

    .line 206
    invoke-virtual {p0, p1}, Lorg/zwobble/mammoth/internal/results/InternalResult;->map(Ljava/util/function/Function;)Lorg/zwobble/mammoth/internal/results/InternalResult;

    move-result-object p0

    return-object p0
.end method

.method private static readNumbering(Lorg/zwobble/mammoth/internal/archives/Archive;Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartPaths;Lorg/zwobble/mammoth/internal/docx/Styles;)Lorg/zwobble/mammoth/internal/docx/Numbering;
    .locals 0

    .line 216
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartPaths;->getNumbering()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lorg/zwobble/mammoth/internal/docx/DocumentReader;->tryParseOfficeXml(Lorg/zwobble/mammoth/internal/archives/Archive;Ljava/lang/String;)Ljava/util/Optional;

    move-result-object p0

    new-instance p1, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda0;

    invoke-direct {p1, p2}, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda0;-><init>(Lorg/zwobble/mammoth/internal/docx/Styles;)V

    .line 217
    invoke-virtual {p0, p1}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p0

    sget-object p1, Lorg/zwobble/mammoth/internal/docx/Numbering;->EMPTY:Lorg/zwobble/mammoth/internal/docx/Numbering;

    .line 218
    invoke-virtual {p0, p1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/zwobble/mammoth/internal/docx/Numbering;

    return-object p0
.end method

.method private static readPackageRelationships(Lorg/zwobble/mammoth/internal/archives/Archive;)Lorg/zwobble/mammoth/internal/docx/Relationships;
    .locals 1

    .line 148
    const-string v0, "_rels/.rels"

    invoke-static {p0, v0}, Lorg/zwobble/mammoth/internal/docx/DocumentReader;->readRelationships(Lorg/zwobble/mammoth/internal/archives/Archive;Ljava/lang/String;)Lorg/zwobble/mammoth/internal/docx/Relationships;

    move-result-object p0

    return-object p0
.end method

.method private static readRelationships(Lorg/zwobble/mammoth/internal/archives/Archive;Ljava/lang/String;)Lorg/zwobble/mammoth/internal/docx/Relationships;
    .locals 0

    .line 228
    invoke-static {p0, p1}, Lorg/zwobble/mammoth/internal/docx/DocumentReader;->tryParseOfficeXml(Lorg/zwobble/mammoth/internal/archives/Archive;Ljava/lang/String;)Ljava/util/Optional;

    move-result-object p0

    new-instance p1, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda5;

    invoke-direct {p1}, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda5;-><init>()V

    .line 229
    invoke-virtual {p0, p1}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p0

    sget-object p1, Lorg/zwobble/mammoth/internal/docx/Relationships;->EMPTY:Lorg/zwobble/mammoth/internal/docx/Relationships;

    .line 230
    invoke-virtual {p0, p1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/zwobble/mammoth/internal/docx/Relationships;

    return-object p0
.end method

.method private static readStyles(Lorg/zwobble/mammoth/internal/archives/Archive;Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartPaths;)Lorg/zwobble/mammoth/internal/docx/Styles;
    .locals 0

    .line 210
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/docx/DocumentReader$PartPaths;->getStyles()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lorg/zwobble/mammoth/internal/docx/DocumentReader;->tryParseOfficeXml(Lorg/zwobble/mammoth/internal/archives/Archive;Ljava/lang/String;)Ljava/util/Optional;

    move-result-object p0

    new-instance p1, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda9;

    invoke-direct {p1}, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda9;-><init>()V

    .line 211
    invoke-virtual {p0, p1}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p0

    sget-object p1, Lorg/zwobble/mammoth/internal/docx/Styles;->EMPTY:Lorg/zwobble/mammoth/internal/docx/Styles;

    .line 212
    invoke-virtual {p0, p1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/zwobble/mammoth/internal/docx/Styles;

    return-object p0
.end method

.method private static tryParseOfficeXml(Lorg/zwobble/mammoth/internal/archives/Archive;Ljava/lang/String;)Ljava/util/Optional;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/archives/Archive;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/xml/XmlElement;",
            ">;"
        }
    .end annotation

    .line 239
    new-instance v0, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0, p1}, Lorg/zwobble/mammoth/internal/docx/DocumentReader$$ExternalSyntheticLambda8;-><init>(Lorg/zwobble/mammoth/internal/archives/Archive;Ljava/lang/String;)V

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/util/PassThroughException;->wrap(Lorg/zwobble/mammoth/internal/util/SupplierWithException;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Optional;

    return-object p0
.end method
