.class public Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;
.super Ljava/lang/Object;
.source "DocumentToHtml.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;,
        Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ReferencedComment;,
        Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;
    }
.end annotation


# static fields
.field private static final INITIAL_CONTEXT:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;


# instance fields
.field private final comments:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/zwobble/mammoth/internal/documents/Comment;",
            ">;"
        }
    .end annotation
.end field

.field private final idPrefix:Ljava/lang/String;

.field private final imageConverter:Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter;

.field private final noteReferences:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/documents/NoteReference;",
            ">;"
        }
    .end annotation
.end field

.field private final preserveEmptyParagraphs:Z

.field private final referencedComments:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ReferencedComment;",
            ">;"
        }
    .end annotation
.end field

.field private final styleMap:Lorg/zwobble/mammoth/internal/styles/StyleMap;

.field private final warnings:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 62
    new-instance v0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;-><init>(Z)V

    sput-object v0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->INITIAL_CONTEXT:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;

    return-void
.end method

.method private constructor <init>(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/documents/Comment;",
            ">;)V"
        }
    .end annotation

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->noteReferences:Ljava/util/List;

    .line 59
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->referencedComments:Ljava/util/List;

    .line 60
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->warnings:Ljava/util/Set;

    .line 77
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->idPrefix()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->idPrefix:Ljava/lang/String;

    .line 78
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->shouldPreserveEmptyParagraphs()Z

    move-result v0

    iput-boolean v0, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->preserveEmptyParagraphs:Z

    .line 79
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->styleMap()Lorg/zwobble/mammoth/internal/styles/StyleMap;

    move-result-object v0

    iput-object v0, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->styleMap:Lorg/zwobble/mammoth/internal/styles/StyleMap;

    .line 80
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;->imageConverter()Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter;

    move-result-object p1

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->imageConverter:Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter;

    .line 81
    new-instance p1, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$$ExternalSyntheticLambda2;

    invoke-direct {p1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$$ExternalSyntheticLambda2;-><init>()V

    invoke-static {p2, p1}, Lorg/zwobble/mammoth/internal/util/Maps;->toMapWithKey(Ljava/lang/Iterable;Ljava/util/function/Function;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->comments:Ljava/util/Map;

    return-void
.end method

.method static synthetic access$1000(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;)Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter;
    .locals 0

    .line 21
    iget-object p0, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->imageConverter:Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter;

    return-object p0
.end method

.method static synthetic access$1100(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;)Ljava/util/Set;
    .locals 0

    .line 21
    iget-object p0, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->warnings:Ljava/util/Set;

    return-object p0
.end method

.method static synthetic access$1200(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;)Ljava/util/Map;
    .locals 0

    .line 21
    iget-object p0, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->comments:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$1300(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;)Ljava/util/List;
    .locals 0

    .line 21
    iget-object p0, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->referencedComments:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$1500(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 21
    invoke-direct {p0, p1, p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->generateReferentHtmlId(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1600(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 21
    invoke-direct {p0, p1, p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->generateReferenceHtmlId(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1700(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;)Z
    .locals 0

    .line 21
    iget-boolean p0, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->preserveEmptyParagraphs:Z

    return p0
.end method

.method static synthetic access$200(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;)Lorg/zwobble/mammoth/internal/styles/StyleMap;
    .locals 0

    .line 21
    iget-object p0, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->styleMap:Lorg/zwobble/mammoth/internal/styles/StyleMap;

    return-object p0
.end method

.method static synthetic access$300(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;Ljava/util/List;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;
    .locals 0

    .line 21
    invoke-direct {p0, p1, p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->convertToHtml(Ljava/util/List;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;Lorg/zwobble/mammoth/internal/documents/HasChildren;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;
    .locals 0

    .line 21
    invoke-direct {p0, p1, p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->convertChildrenToHtml(Lorg/zwobble/mammoth/internal/documents/HasChildren;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$600(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 21
    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->generateId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$700(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;)Ljava/util/List;
    .locals 0

    .line 21
    iget-object p0, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->noteReferences:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$800(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;Lorg/zwobble/mammoth/internal/documents/NoteType;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 21
    invoke-direct {p0, p1, p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->generateNoteHtmlId(Lorg/zwobble/mammoth/internal/documents/NoteType;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$900(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;Lorg/zwobble/mammoth/internal/documents/NoteType;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 21
    invoke-direct {p0, p1, p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->generateNoteRefHtmlId(Lorg/zwobble/mammoth/internal/documents/NoteType;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private convertChildrenToHtml(Lorg/zwobble/mammoth/internal/documents/HasChildren;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/documents/HasChildren;",
            "Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;",
            ")",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ">;"
        }
    .end annotation

    .line 139
    invoke-interface {p1}, Lorg/zwobble/mammoth/internal/documents/HasChildren;->getChildren()Ljava/util/List;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->convertToHtml(Ljava/util/List;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method private convertToHtml(Ljava/util/List;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/documents/DocumentElement;",
            ">;",
            "Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;",
            ")",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ">;"
        }
    .end annotation

    .line 132
    new-instance v0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$$ExternalSyntheticLambda1;-><init>(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)V

    invoke-static {p1, v0}, Lorg/zwobble/mammoth/internal/util/Lists;->eagerFlatMap(Ljava/lang/Iterable;Ljava/util/function/Function;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method private convertToHtml(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ReferencedComment;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ReferencedComment;",
            "Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;",
            ")",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ">;"
        }
    .end annotation

    .line 114
    invoke-static {p1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ReferencedComment;->access$000(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ReferencedComment;)Lorg/zwobble/mammoth/internal/documents/Comment;

    move-result-object v0

    invoke-virtual {v0}, Lorg/zwobble/mammoth/internal/documents/Comment;->getCommentId()Ljava/lang/String;

    move-result-object v0

    .line 115
    invoke-static {p1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ReferencedComment;->access$000(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ReferencedComment;)Lorg/zwobble/mammoth/internal/documents/Comment;

    move-result-object v1

    invoke-virtual {v1}, Lorg/zwobble/mammoth/internal/documents/Comment;->getBody()Ljava/util/List;

    move-result-object v1

    invoke-direct {p0, v1, p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->convertToHtml(Ljava/util/List;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;

    move-result-object p2

    .line 118
    const-string v1, " "

    .line 119
    invoke-static {v1}, Lorg/zwobble/mammoth/internal/html/Html;->text(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/html/HtmlNode;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "#"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 120
    const-string v3, "comment"

    invoke-direct {p0, v3, v0}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->generateReferenceHtmlId(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "href"

    invoke-static {v4, v2}, Lorg/zwobble/mammoth/internal/util/Maps;->map(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v2

    const-string v4, "\u2191"

    invoke-static {v4}, Lorg/zwobble/mammoth/internal/html/Html;->text(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/html/HtmlNode;

    move-result-object v4

    invoke-static {v4}, Lorg/zwobble/mammoth/internal/util/Lists;->list(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    const-string v5, "a"

    invoke-static {v5, v2, v4}, Lorg/zwobble/mammoth/internal/html/Html;->element(Ljava/lang/String;Ljava/util/Map;Ljava/util/List;)Lorg/zwobble/mammoth/internal/html/HtmlNode;

    move-result-object v2

    .line 118
    invoke-static {v1, v2}, Lorg/zwobble/mammoth/internal/util/Lists;->list(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    const-string v2, "p"

    invoke-static {v2, v1}, Lorg/zwobble/mammoth/internal/html/Html;->collapsibleElement(Ljava/lang/String;Ljava/util/List;)Lorg/zwobble/mammoth/internal/html/HtmlNode;

    move-result-object v1

    .line 122
    const-string v2, "id"

    .line 125
    invoke-direct {p0, v3, v0}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->generateReferentHtmlId(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lorg/zwobble/mammoth/internal/util/Maps;->map(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Comment "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 126
    invoke-static {p1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ReferencedComment;->access$100(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ReferencedComment;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/zwobble/mammoth/internal/html/Html;->text(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/html/HtmlNode;

    move-result-object p1

    invoke-static {p1}, Lorg/zwobble/mammoth/internal/util/Lists;->list(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    .line 123
    const-string v2, "dt"

    invoke-static {v2, v0, p1}, Lorg/zwobble/mammoth/internal/html/Html;->element(Ljava/lang/String;Ljava/util/Map;Ljava/util/List;)Lorg/zwobble/mammoth/internal/html/HtmlNode;

    move-result-object p1

    .line 128
    invoke-static {v1}, Lorg/zwobble/mammoth/internal/util/Lists;->list(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-static {p2, v0}, Lorg/zwobble/mammoth/internal/util/Lists;->eagerConcat(Ljava/lang/Iterable;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p2

    .line 127
    const-string v0, "dd"

    invoke-static {v0, p2}, Lorg/zwobble/mammoth/internal/html/Html;->element(Ljava/lang/String;Ljava/util/List;)Lorg/zwobble/mammoth/internal/html/HtmlNode;

    move-result-object p2

    .line 122
    invoke-static {p1, p2}, Lorg/zwobble/mammoth/internal/util/Lists;->list(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method private convertToHtml(Lorg/zwobble/mammoth/internal/documents/Document;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/documents/Document;",
            "Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;",
            ")",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ">;"
        }
    .end annotation

    .line 85
    invoke-direct {p0, p1, p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->convertChildrenToHtml(Lorg/zwobble/mammoth/internal/documents/HasChildren;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;

    move-result-object v0

    .line 87
    iget-object v1, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->noteReferences:Ljava/util/List;

    invoke-static {p1, v1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->findNotes(Lorg/zwobble/mammoth/internal/documents/Document;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    .line 89
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 90
    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Lists;->list()Ljava/util/List;

    move-result-object p1

    goto :goto_0

    .line 91
    :cond_0
    new-instance v1, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$$ExternalSyntheticLambda3;-><init>(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)V

    invoke-static {p1, v1}, Lorg/zwobble/mammoth/internal/util/Lists;->eagerMap(Ljava/lang/Iterable;Ljava/util/function/Function;)Ljava/util/List;

    move-result-object p1

    const-string v1, "ol"

    invoke-static {v1, p1}, Lorg/zwobble/mammoth/internal/html/Html;->element(Ljava/lang/String;Ljava/util/List;)Lorg/zwobble/mammoth/internal/html/HtmlNode;

    move-result-object p1

    invoke-static {p1}, Lorg/zwobble/mammoth/internal/util/Lists;->list(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    .line 93
    :goto_0
    iget-object v1, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->referencedComments:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 94
    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Lists;->list()Ljava/util/List;

    move-result-object p2

    goto :goto_1

    .line 95
    :cond_1
    iget-object v1, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->referencedComments:Ljava/util/List;

    new-instance v2, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$$ExternalSyntheticLambda4;-><init>(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)V

    invoke-static {v1, v2}, Lorg/zwobble/mammoth/internal/util/Lists;->eagerFlatMap(Ljava/lang/Iterable;Ljava/util/function/Function;)Ljava/util/List;

    move-result-object p2

    const-string v1, "dl"

    invoke-static {v1, p2}, Lorg/zwobble/mammoth/internal/html/Html;->element(Ljava/lang/String;Ljava/util/List;)Lorg/zwobble/mammoth/internal/html/HtmlNode;

    move-result-object p2

    invoke-static {p2}, Lorg/zwobble/mammoth/internal/util/Lists;->list(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    .line 97
    :goto_1
    invoke-static {v0, p1, p2}, Lorg/zwobble/mammoth/internal/util/Lists;->eagerConcat(Ljava/util/Collection;Ljava/util/Collection;Ljava/util/Collection;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method private convertToHtml(Lorg/zwobble/mammoth/internal/documents/DocumentElement;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/documents/DocumentElement;",
            "Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;",
            ")",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ">;"
        }
    .end annotation

    .line 343
    new-instance v0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;-><init>(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$1;)V

    invoke-interface {p1, v0, p2}, Lorg/zwobble/mammoth/internal/documents/DocumentElement;->accept(Lorg/zwobble/mammoth/internal/documents/DocumentElementVisitor;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method private convertToHtml(Lorg/zwobble/mammoth/internal/documents/Note;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Lorg/zwobble/mammoth/internal/html/HtmlNode;
    .locals 4

    .line 101
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/Note;->getNoteType()Lorg/zwobble/mammoth/internal/documents/NoteType;

    move-result-object v0

    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/Note;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->generateNoteHtmlId(Lorg/zwobble/mammoth/internal/documents/NoteType;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 102
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/Note;->getNoteType()Lorg/zwobble/mammoth/internal/documents/NoteType;

    move-result-object v1

    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/Note;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v1, v2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->generateNoteRefHtmlId(Lorg/zwobble/mammoth/internal/documents/NoteType;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 103
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/Note;->getBody()Ljava/util/List;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->convertToHtml(Ljava/util/List;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;

    move-result-object p1

    .line 106
    const-string p2, " "

    .line 107
    invoke-static {p2}, Lorg/zwobble/mammoth/internal/html/Html;->text(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/html/HtmlNode;

    move-result-object p2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "#"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 108
    const-string v2, "href"

    invoke-static {v2, v1}, Lorg/zwobble/mammoth/internal/util/Maps;->map(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v1

    const-string v2, "\u2191"

    invoke-static {v2}, Lorg/zwobble/mammoth/internal/html/Html;->text(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/html/HtmlNode;

    move-result-object v2

    invoke-static {v2}, Lorg/zwobble/mammoth/internal/util/Lists;->list(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    const-string v3, "a"

    invoke-static {v3, v1, v2}, Lorg/zwobble/mammoth/internal/html/Html;->element(Ljava/lang/String;Ljava/util/Map;Ljava/util/List;)Lorg/zwobble/mammoth/internal/html/HtmlNode;

    move-result-object v1

    .line 106
    invoke-static {p2, v1}, Lorg/zwobble/mammoth/internal/util/Lists;->list(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    const-string v1, "p"

    invoke-static {v1, p2}, Lorg/zwobble/mammoth/internal/html/Html;->collapsibleElement(Ljava/lang/String;Ljava/util/List;)Lorg/zwobble/mammoth/internal/html/HtmlNode;

    move-result-object p2

    .line 109
    const-string v1, "id"

    invoke-static {v1, v0}, Lorg/zwobble/mammoth/internal/util/Maps;->map(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v0

    invoke-static {p2}, Lorg/zwobble/mammoth/internal/util/Lists;->list(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    invoke-static {p1, p2}, Lorg/zwobble/mammoth/internal/util/Lists;->eagerConcat(Ljava/lang/Iterable;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    const-string p2, "li"

    invoke-static {p2, v0, p1}, Lorg/zwobble/mammoth/internal/html/Html;->element(Ljava/lang/String;Ljava/util/Map;Ljava/util/List;)Lorg/zwobble/mammoth/internal/html/HtmlNode;

    move-result-object p1

    return-object p1
.end method

.method public static convertToHtml(Lorg/zwobble/mammoth/internal/documents/Document;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;)Lorg/zwobble/mammoth/internal/results/InternalResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/documents/Document;",
            "Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;",
            ")",
            "Lorg/zwobble/mammoth/internal/results/InternalResult<",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ">;>;"
        }
    .end annotation

    .line 23
    new-instance v0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;

    invoke-virtual {p0}, Lorg/zwobble/mammoth/internal/documents/Document;->getComments()Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;-><init>(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;Ljava/util/List;)V

    .line 24
    new-instance p1, Lorg/zwobble/mammoth/internal/results/InternalResult;

    sget-object v1, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->INITIAL_CONTEXT:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;

    .line 25
    invoke-direct {v0, p0, v1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->convertToHtml(Lorg/zwobble/mammoth/internal/documents/Document;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;

    move-result-object p0

    iget-object v0, v0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->warnings:Ljava/util/Set;

    invoke-direct {p1, p0, v0}, Lorg/zwobble/mammoth/internal/results/InternalResult;-><init>(Ljava/lang/Object;Ljava/lang/Iterable;)V

    return-object p1
.end method

.method public static convertToHtml(Lorg/zwobble/mammoth/internal/documents/DocumentElement;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;)Lorg/zwobble/mammoth/internal/results/InternalResult;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/documents/DocumentElement;",
            "Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;",
            ")",
            "Lorg/zwobble/mammoth/internal/results/InternalResult<",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ">;>;"
        }
    .end annotation

    .line 37
    new-instance v0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;

    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Lists;->list()Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;-><init>(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtmlOptions;Ljava/util/List;)V

    .line 38
    new-instance p1, Lorg/zwobble/mammoth/internal/results/InternalResult;

    sget-object v1, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->INITIAL_CONTEXT:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;

    .line 39
    invoke-direct {v0, p0, v1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->convertToHtml(Lorg/zwobble/mammoth/internal/documents/DocumentElement;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;

    move-result-object p0

    iget-object v0, v0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->warnings:Ljava/util/Set;

    invoke-direct {p1, p0, v0}, Lorg/zwobble/mammoth/internal/results/InternalResult;-><init>(Ljava/lang/Object;Ljava/lang/Iterable;)V

    return-object p1
.end method

.method private static findNotes(Lorg/zwobble/mammoth/internal/documents/Document;Ljava/lang/Iterable;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/documents/Document;",
            "Ljava/lang/Iterable<",
            "Lorg/zwobble/mammoth/internal/documents/NoteReference;",
            ">;)",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/documents/Note;",
            ">;"
        }
    .end annotation

    .line 30
    new-instance v0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$$ExternalSyntheticLambda0;-><init>(Lorg/zwobble/mammoth/internal/documents/Document;)V

    invoke-static {p1, v0}, Lorg/zwobble/mammoth/internal/util/Lists;->eagerMap(Ljava/lang/Iterable;Ljava/util/function/Function;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private generateId(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 374
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->idPrefix:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private generateNoteHtmlId(Lorg/zwobble/mammoth/internal/documents/NoteType;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 347
    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->noteTypeToIdFragment(Lorg/zwobble/mammoth/internal/documents/NoteType;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->generateReferentHtmlId(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private generateNoteRefHtmlId(Lorg/zwobble/mammoth/internal/documents/NoteType;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 351
    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->noteTypeToIdFragment(Lorg/zwobble/mammoth/internal/documents/NoteType;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->generateReferenceHtmlId(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private generateReferenceHtmlId(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 359
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "-ref-"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->generateId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private generateReferentHtmlId(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 355
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "-"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->generateId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method static synthetic lambda$findNotes$0(Lorg/zwobble/mammoth/internal/documents/Document;Lorg/zwobble/mammoth/internal/documents/NoteReference;)Lorg/zwobble/mammoth/internal/documents/Note;
    .locals 1

    .line 33
    invoke-virtual {p0}, Lorg/zwobble/mammoth/internal/documents/Document;->getNotes()Lorg/zwobble/mammoth/internal/documents/Notes;

    move-result-object p0

    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/NoteReference;->getNoteType()Lorg/zwobble/mammoth/internal/documents/NoteType;

    move-result-object v0

    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/NoteReference;->getNoteId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lorg/zwobble/mammoth/internal/documents/Notes;->findNote(Lorg/zwobble/mammoth/internal/documents/NoteType;Ljava/lang/String;)Ljava/util/Optional;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/zwobble/mammoth/internal/documents/Note;

    return-object p0
.end method

.method private noteTypeToIdFragment(Lorg/zwobble/mammoth/internal/documents/NoteType;)Ljava/lang/String;
    .locals 1

    .line 363
    sget-object v0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$1;->$SwitchMap$org$zwobble$mammoth$internal$documents$NoteType:[I

    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/NoteType;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    .line 367
    const-string p1, "endnote"

    return-object p1

    .line 369
    :cond_0
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1

    .line 365
    :cond_1
    const-string p1, "footnote"

    return-object p1
.end method


# virtual methods
.method synthetic lambda$convertToHtml$1$org-zwobble-mammoth-internal-conversion-DocumentToHtml(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;Lorg/zwobble/mammoth/internal/documents/Note;)Lorg/zwobble/mammoth/internal/html/HtmlNode;
    .locals 0

    .line 91
    invoke-direct {p0, p2, p1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->convertToHtml(Lorg/zwobble/mammoth/internal/documents/Note;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Lorg/zwobble/mammoth/internal/html/HtmlNode;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$convertToHtml$2$org-zwobble-mammoth-internal-conversion-DocumentToHtml(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ReferencedComment;)Ljava/lang/Iterable;
    .locals 0

    .line 95
    invoke-direct {p0, p2, p1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->convertToHtml(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ReferencedComment;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$convertToHtml$3$org-zwobble-mammoth-internal-conversion-DocumentToHtml(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;Lorg/zwobble/mammoth/internal/documents/DocumentElement;)Ljava/lang/Iterable;
    .locals 0

    .line 134
    invoke-direct {p0, p2, p1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->convertToHtml(Lorg/zwobble/mammoth/internal/documents/DocumentElement;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method
