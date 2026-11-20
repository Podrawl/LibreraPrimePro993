.class Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;
.super Ljava/lang/Object;
.source "DocumentToHtml.java"

# interfaces
.implements Lorg/zwobble/mammoth/internal/documents/DocumentElementVisitor;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ElementConverterVisitor"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lorg/zwobble/mammoth/internal/documents/DocumentElementVisitor<",
        "Ljava/util/List<",
        "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
        ">;",
        "Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;


# direct methods
.method private constructor <init>(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;)V
    .locals 0

    .line 142
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->this$0:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$1;)V
    .locals 0

    .line 142
    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;-><init>(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;)V

    return-void
.end method

.method private generateHref(Lorg/zwobble/mammoth/internal/documents/Hyperlink;)Ljava/lang/String;
    .locals 2

    .line 287
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/Hyperlink;->getHref()Ljava/util/Optional;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 288
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/Hyperlink;->getHref()Ljava/util/Optional;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1

    .line 289
    :cond_0
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/Hyperlink;->getAnchor()Ljava/util/Optional;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 290
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "#"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->this$0:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;

    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/Hyperlink;->getAnchor()Ljava/util/Optional;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {v1, p1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->access$600(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 292
    :cond_1
    const-string p1, ""

    return-object p1
.end method

.method private generateTableChildren(Lorg/zwobble/mammoth/internal/documents/Table;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/documents/Table;",
            "Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;",
            ")",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ">;"
        }
    .end annotation

    .line 231
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/Table;->getChildren()Ljava/util/List;

    move-result-object v0

    new-instance v1, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor$$ExternalSyntheticLambda0;-><init>(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;)V

    invoke-static {v0, v1}, Lorg/zwobble/mammoth/internal/util/Iterables;->findIndex(Ljava/lang/Iterable;Ljava/util/function/Predicate;)Ljava/util/OptionalInt;

    move-result-object v0

    .line 232
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/Table;->getChildren()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/OptionalInt;->orElse(I)I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 234
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->this$0:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;

    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/Table;->getChildren()Ljava/util/List;

    move-result-object p1

    invoke-virtual {p2, v1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;->isHeader(Z)Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;

    move-result-object p2

    invoke-static {v0, p1, p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->access$300(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;Ljava/util/List;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 236
    :cond_0
    iget-object v2, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->this$0:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;

    .line 237
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/Table;->getChildren()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v1, v0}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v3

    const/4 v4, 0x1

    .line 238
    invoke-virtual {p2, v4}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;->isHeader(Z)Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;

    move-result-object v4

    .line 236
    invoke-static {v2, v3, v4}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->access$300(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;Ljava/util/List;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;

    move-result-object v2

    .line 240
    iget-object v3, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->this$0:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;

    .line 241
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/Table;->getChildren()Ljava/util/List;

    move-result-object v4

    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/Table;->getChildren()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-interface {v4, v0, p1}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object p1

    .line 242
    invoke-virtual {p2, v1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;->isHeader(Z)Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;

    move-result-object p2

    .line 240
    invoke-static {v3, p1, p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->access$300(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;Ljava/util/List;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;

    move-result-object p1

    .line 244
    const-string p2, "thead"

    .line 245
    invoke-static {p2, v2}, Lorg/zwobble/mammoth/internal/html/Html;->element(Ljava/lang/String;Ljava/util/List;)Lorg/zwobble/mammoth/internal/html/HtmlNode;

    move-result-object p2

    const-string v0, "tbody"

    .line 246
    invoke-static {v0, p1}, Lorg/zwobble/mammoth/internal/html/Html;->element(Ljava/lang/String;Ljava/util/List;)Lorg/zwobble/mammoth/internal/html/HtmlNode;

    move-result-object p1

    .line 244
    invoke-static {p2, p1}, Lorg/zwobble/mammoth/internal/util/Lists;->list(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method private isHeader(Lorg/zwobble/mammoth/internal/documents/DocumentElement;)Z
    .locals 1

    .line 252
    const-class v0, Lorg/zwobble/mammoth/internal/documents/TableRow;

    invoke-static {v0, p1}, Lorg/zwobble/mammoth/internal/util/Casts;->tryCast(Ljava/lang/Class;Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    new-instance v0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor$$ExternalSyntheticLambda4;-><init>()V

    .line 253
    invoke-virtual {p1, v0}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p1

    const/4 v0, 0x0

    .line 254
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1
.end method

.method static synthetic lambda$visit$4(Lorg/zwobble/mammoth/internal/documents/Break;)Lorg/zwobble/mammoth/internal/styles/HtmlPath;
    .locals 1

    .line 214
    invoke-virtual {p0}, Lorg/zwobble/mammoth/internal/documents/Break;->getType()Lorg/zwobble/mammoth/internal/documents/Break$Type;

    move-result-object p0

    sget-object v0, Lorg/zwobble/mammoth/internal/documents/Break$Type;->LINE:Lorg/zwobble/mammoth/internal/documents/Break$Type;

    if-ne p0, v0, :cond_0

    .line 215
    const-string p0, "br"

    invoke-static {p0}, Lorg/zwobble/mammoth/internal/styles/HtmlPath;->element(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/styles/HtmlPath;

    move-result-object p0

    return-object p0

    .line 217
    :cond_0
    sget-object p0, Lorg/zwobble/mammoth/internal/styles/HtmlPath;->EMPTY:Lorg/zwobble/mammoth/internal/styles/HtmlPath;

    return-object p0
.end method

.method static synthetic lambda$visit$5()Ljava/util/List;
    .locals 1

    .line 220
    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Lists;->list()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$visit$8(Ljava/util/Map;Ljava/lang/String;)V
    .locals 1

    .line 280
    const-string v0, "target"

    invoke-interface {p0, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method static synthetic lambda$visit$9(Ljava/lang/String;)Ljava/lang/RuntimeException;
    .locals 3

    .line 316
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Referenced comment could not be found, id: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method synthetic lambda$generateTableChildren$7$org-zwobble-mammoth-internal-conversion-DocumentToHtml$ElementConverterVisitor(Lorg/zwobble/mammoth/internal/documents/DocumentElement;)Z
    .locals 0

    .line 231
    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->isHeader(Lorg/zwobble/mammoth/internal/documents/DocumentElement;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method

.method synthetic lambda$visit$0$org-zwobble-mammoth-internal-conversion-DocumentToHtml$ElementConverterVisitor(Lorg/zwobble/mammoth/internal/documents/Paragraph;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;
    .locals 1

    .line 146
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->this$0:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;

    invoke-static {v0, p1, p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->access$400(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;Lorg/zwobble/mammoth/internal/documents/HasChildren;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;

    move-result-object p1

    .line 147
    iget-object p2, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->this$0:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;

    invoke-static {p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->access$1700(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;)Z

    move-result p2

    if-eqz p2, :cond_0

    sget-object p2, Lorg/zwobble/mammoth/internal/html/Html;->FORCE_WRITE:Lorg/zwobble/mammoth/internal/html/HtmlNode;

    invoke-static {p2, p1}, Lorg/zwobble/mammoth/internal/util/Lists;->cons(Ljava/lang/Object;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method synthetic lambda$visit$1$org-zwobble-mammoth-internal-conversion-DocumentToHtml$ElementConverterVisitor(Lorg/zwobble/mammoth/internal/documents/Paragraph;)Lorg/zwobble/mammoth/internal/styles/HtmlPath;
    .locals 3

    .line 151
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/Paragraph;->getStyle()Ljava/util/Optional;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 152
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->this$0:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->access$1100(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;)Ljava/util/Set;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unrecognised paragraph style: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/Paragraph;->getStyle()Ljava/util/Optional;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/zwobble/mammoth/internal/documents/Style;

    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/Style;->describe()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 154
    :cond_0
    const-string p1, "p"

    invoke-static {p1}, Lorg/zwobble/mammoth/internal/styles/HtmlPath;->element(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/styles/HtmlPath;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$visit$10$org-zwobble-mammoth-internal-conversion-DocumentToHtml$ElementConverterVisitor(Lorg/zwobble/mammoth/internal/documents/CommentReference;)Ljava/util/List;
    .locals 5

    .line 314
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/CommentReference;->getCommentId()Ljava/lang/String;

    move-result-object p1

    .line 315
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->this$0:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->access$1200(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;)Ljava/util/Map;

    move-result-object v0

    invoke-static {v0, p1}, Lorg/zwobble/mammoth/internal/util/Maps;->lookup(Ljava/util/Map;Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object v0

    new-instance v1, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor$$ExternalSyntheticLambda11;

    invoke-direct {v1, p1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor$$ExternalSyntheticLambda11;-><init>(Ljava/lang/String;)V

    .line 316
    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElseThrow(Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/zwobble/mammoth/internal/documents/Comment;

    .line 317
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "["

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lorg/zwobble/mammoth/internal/documents/Comment;->getAuthorInitials()Ljava/util/Optional;

    move-result-object v2

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->this$0:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;

    invoke-static {v2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->access$1300(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 318
    iget-object v2, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->this$0:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;

    invoke-static {v2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->access$1300(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;)Ljava/util/List;

    move-result-object v2

    new-instance v3, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ReferencedComment;

    const/4 v4, 0x0

    invoke-direct {v3, v1, v0, v4}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ReferencedComment;-><init>(Ljava/lang/String;Lorg/zwobble/mammoth/internal/documents/Comment;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$1;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 321
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "#"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->this$0:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;

    .line 324
    const-string v3, "comment"

    invoke-static {v2, v3, p1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->access$1500(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->this$0:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;

    .line 325
    invoke-static {v2, v3, p1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->access$1600(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 323
    const-string v2, "href"

    const-string v3, "id"

    invoke-static {v2, v0, v3, p1}, Lorg/zwobble/mammoth/internal/util/Maps;->map(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p1

    .line 326
    invoke-static {v1}, Lorg/zwobble/mammoth/internal/html/Html;->text(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/html/HtmlNode;

    move-result-object v0

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/util/Lists;->list(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 321
    const-string v1, "a"

    invoke-static {v1, p1, v0}, Lorg/zwobble/mammoth/internal/html/Html;->element(Ljava/lang/String;Ljava/util/Map;Ljava/util/List;)Lorg/zwobble/mammoth/internal/html/HtmlNode;

    move-result-object p1

    invoke-static {p1}, Lorg/zwobble/mammoth/internal/util/Lists;->list(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$visit$2$org-zwobble-mammoth-internal-conversion-DocumentToHtml$ElementConverterVisitor(Lorg/zwobble/mammoth/internal/documents/Run;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;
    .locals 1

    .line 161
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->this$0:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;

    invoke-static {v0, p1, p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->access$400(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;Lorg/zwobble/mammoth/internal/documents/HasChildren;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$visit$3$org-zwobble-mammoth-internal-conversion-DocumentToHtml$ElementConverterVisitor(Lorg/zwobble/mammoth/internal/documents/Run;)Lorg/zwobble/mammoth/internal/styles/HtmlPath;
    .locals 3

    .line 188
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/Run;->getStyle()Ljava/util/Optional;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 189
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->this$0:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->access$1100(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;)Ljava/util/Set;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unrecognised run style: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/Run;->getStyle()Ljava/util/Optional;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/zwobble/mammoth/internal/documents/Style;

    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/Style;->describe()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 191
    :cond_0
    sget-object p1, Lorg/zwobble/mammoth/internal/styles/HtmlPath;->EMPTY:Lorg/zwobble/mammoth/internal/styles/HtmlPath;

    return-object p1
.end method

.method synthetic lambda$visit$6$org-zwobble-mammoth-internal-conversion-DocumentToHtml$ElementConverterVisitor(Lorg/zwobble/mammoth/internal/documents/Table;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;
    .locals 0

    .line 227
    invoke-direct {p0, p1, p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->generateTableChildren(Lorg/zwobble/mammoth/internal/documents/Table;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic visit(Lorg/zwobble/mammoth/internal/documents/Bookmark;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 142
    check-cast p2, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;

    invoke-virtual {p0, p1, p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->visit(Lorg/zwobble/mammoth/internal/documents/Bookmark;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic visit(Lorg/zwobble/mammoth/internal/documents/Break;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 142
    check-cast p2, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;

    invoke-virtual {p0, p1, p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->visit(Lorg/zwobble/mammoth/internal/documents/Break;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic visit(Lorg/zwobble/mammoth/internal/documents/CommentReference;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 142
    check-cast p2, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;

    invoke-virtual {p0, p1, p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->visit(Lorg/zwobble/mammoth/internal/documents/CommentReference;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic visit(Lorg/zwobble/mammoth/internal/documents/Hyperlink;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 142
    check-cast p2, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;

    invoke-virtual {p0, p1, p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->visit(Lorg/zwobble/mammoth/internal/documents/Hyperlink;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic visit(Lorg/zwobble/mammoth/internal/documents/Image;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 142
    check-cast p2, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;

    invoke-virtual {p0, p1, p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->visit(Lorg/zwobble/mammoth/internal/documents/Image;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic visit(Lorg/zwobble/mammoth/internal/documents/NoteReference;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 142
    check-cast p2, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;

    invoke-virtual {p0, p1, p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->visit(Lorg/zwobble/mammoth/internal/documents/NoteReference;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic visit(Lorg/zwobble/mammoth/internal/documents/Paragraph;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 142
    check-cast p2, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;

    invoke-virtual {p0, p1, p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->visit(Lorg/zwobble/mammoth/internal/documents/Paragraph;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic visit(Lorg/zwobble/mammoth/internal/documents/Run;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 142
    check-cast p2, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;

    invoke-virtual {p0, p1, p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->visit(Lorg/zwobble/mammoth/internal/documents/Run;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic visit(Lorg/zwobble/mammoth/internal/documents/Tab;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 142
    check-cast p2, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;

    invoke-virtual {p0, p1, p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->visit(Lorg/zwobble/mammoth/internal/documents/Tab;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic visit(Lorg/zwobble/mammoth/internal/documents/Table;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 142
    check-cast p2, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;

    invoke-virtual {p0, p1, p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->visit(Lorg/zwobble/mammoth/internal/documents/Table;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic visit(Lorg/zwobble/mammoth/internal/documents/TableCell;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 142
    check-cast p2, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;

    invoke-virtual {p0, p1, p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->visit(Lorg/zwobble/mammoth/internal/documents/TableCell;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic visit(Lorg/zwobble/mammoth/internal/documents/TableRow;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 142
    check-cast p2, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;

    invoke-virtual {p0, p1, p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->visit(Lorg/zwobble/mammoth/internal/documents/TableRow;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic visit(Lorg/zwobble/mammoth/internal/documents/Text;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 142
    check-cast p2, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;

    invoke-virtual {p0, p1, p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->visit(Lorg/zwobble/mammoth/internal/documents/Text;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public visit(Lorg/zwobble/mammoth/internal/documents/Bookmark;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/documents/Bookmark;",
            "Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;",
            ")",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ">;"
        }
    .end annotation

    .line 298
    iget-object p2, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->this$0:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;

    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/Bookmark;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->access$600(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "id"

    invoke-static {p2, p1}, Lorg/zwobble/mammoth/internal/util/Maps;->map(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p1

    sget-object p2, Lorg/zwobble/mammoth/internal/html/Html;->FORCE_WRITE:Lorg/zwobble/mammoth/internal/html/HtmlNode;

    invoke-static {p2}, Lorg/zwobble/mammoth/internal/util/Lists;->list(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    const-string v0, "a"

    invoke-static {v0, p1, p2}, Lorg/zwobble/mammoth/internal/html/Html;->element(Ljava/lang/String;Ljava/util/Map;Ljava/util/List;)Lorg/zwobble/mammoth/internal/html/HtmlNode;

    move-result-object p1

    invoke-static {p1}, Lorg/zwobble/mammoth/internal/util/Lists;->list(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public visit(Lorg/zwobble/mammoth/internal/documents/Break;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/documents/Break;",
            "Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;",
            ")",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ">;"
        }
    .end annotation

    .line 212
    iget-object p2, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->this$0:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;

    invoke-static {p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->access$200(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;)Lorg/zwobble/mammoth/internal/styles/StyleMap;

    move-result-object p2

    invoke-virtual {p2, p1}, Lorg/zwobble/mammoth/internal/styles/StyleMap;->getBreakHtmlPath(Lorg/zwobble/mammoth/internal/documents/Break;)Ljava/util/Optional;

    move-result-object p2

    new-instance v0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor$$ExternalSyntheticLambda1;

    invoke-direct {v0, p1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor$$ExternalSyntheticLambda1;-><init>(Lorg/zwobble/mammoth/internal/documents/Break;)V

    .line 213
    invoke-virtual {p2, v0}, Ljava/util/Optional;->orElseGet(Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/zwobble/mammoth/internal/styles/HtmlPath;

    .line 220
    new-instance p2, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor$$ExternalSyntheticLambda2;

    invoke-direct {p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor$$ExternalSyntheticLambda2;-><init>()V

    invoke-interface {p1, p2}, Lorg/zwobble/mammoth/internal/styles/HtmlPath;->wrap(Ljava/util/function/Supplier;)Ljava/util/function/Supplier;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public visit(Lorg/zwobble/mammoth/internal/documents/CommentReference;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/documents/CommentReference;",
            "Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;",
            ")",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ">;"
        }
    .end annotation

    .line 313
    iget-object p2, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->this$0:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;

    invoke-static {p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->access$200(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;)Lorg/zwobble/mammoth/internal/styles/StyleMap;

    move-result-object p2

    invoke-virtual {p2}, Lorg/zwobble/mammoth/internal/styles/StyleMap;->getCommentReference()Ljava/util/Optional;

    move-result-object p2

    sget-object v0, Lorg/zwobble/mammoth/internal/styles/HtmlPath;->IGNORE:Lorg/zwobble/mammoth/internal/styles/HtmlPath;

    invoke-virtual {p2, v0}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/zwobble/mammoth/internal/styles/HtmlPath;

    new-instance v0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor$$ExternalSyntheticLambda3;-><init>(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;Lorg/zwobble/mammoth/internal/documents/CommentReference;)V

    invoke-interface {p2, v0}, Lorg/zwobble/mammoth/internal/styles/HtmlPath;->wrap(Ljava/util/function/Supplier;)Ljava/util/function/Supplier;

    move-result-object p1

    .line 327
    invoke-interface {p1}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public visit(Lorg/zwobble/mammoth/internal/documents/Hyperlink;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/documents/Hyperlink;",
            "Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;",
            ")",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ">;"
        }
    .end annotation

    .line 278
    const-string v0, "href"

    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->generateHref(Lorg/zwobble/mammoth/internal/documents/Hyperlink;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lorg/zwobble/mammoth/internal/util/Maps;->mutableMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v0

    .line 279
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/Hyperlink;->getTargetFrame()Ljava/util/Optional;

    move-result-object v1

    new-instance v2, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor$$ExternalSyntheticLambda5;

    invoke-direct {v2, v0}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor$$ExternalSyntheticLambda5;-><init>(Ljava/util/Map;)V

    invoke-virtual {v1, v2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 283
    iget-object v1, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->this$0:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;

    invoke-static {v1, p1, p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->access$400(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;Lorg/zwobble/mammoth/internal/documents/HasChildren;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;

    move-result-object p1

    const-string p2, "a"

    invoke-static {p2, v0, p1}, Lorg/zwobble/mammoth/internal/html/Html;->collapsibleElement(Ljava/lang/String;Ljava/util/Map;Ljava/util/List;)Lorg/zwobble/mammoth/internal/html/HtmlNode;

    move-result-object p1

    invoke-static {p1}, Lorg/zwobble/mammoth/internal/util/Lists;->list(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public visit(Lorg/zwobble/mammoth/internal/documents/Image;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/documents/Image;",
            "Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;",
            ")",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ">;"
        }
    .end annotation

    .line 334
    :try_start_0
    iget-object p2, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->this$0:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;

    invoke-static {p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->access$1000(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;)Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter;

    move-result-object p2

    invoke-virtual {p2, p1}, Lorg/zwobble/mammoth/internal/conversion/InternalImageConverter;->convert(Lorg/zwobble/mammoth/internal/documents/Image;)Ljava/util/List;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 336
    iget-object p2, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->this$0:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;

    invoke-static {p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->access$1100(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;)Ljava/util/Set;

    move-result-object p2

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 337
    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Lists;->list()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public visit(Lorg/zwobble/mammoth/internal/documents/NoteReference;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/documents/NoteReference;",
            "Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;",
            ")",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ">;"
        }
    .end annotation

    .line 303
    iget-object p2, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->this$0:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;

    invoke-static {p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->access$700(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 304
    iget-object p2, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->this$0:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;

    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/NoteReference;->getNoteType()Lorg/zwobble/mammoth/internal/documents/NoteType;

    move-result-object v0

    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/NoteReference;->getNoteId()Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v0, v1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->access$800(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;Lorg/zwobble/mammoth/internal/documents/NoteType;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 305
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->this$0:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;

    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/NoteReference;->getNoteType()Lorg/zwobble/mammoth/internal/documents/NoteType;

    move-result-object v1

    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/NoteReference;->getNoteId()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, v1, p1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->access$900(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;Lorg/zwobble/mammoth/internal/documents/NoteType;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 306
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "#"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "id"

    .line 307
    const-string v1, "href"

    invoke-static {v1, p2, v0, p1}, Lorg/zwobble/mammoth/internal/util/Maps;->map(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "["

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->this$0:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;

    .line 308
    invoke-static {v0}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->access$700(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "]"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lorg/zwobble/mammoth/internal/html/Html;->text(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/html/HtmlNode;

    move-result-object p2

    .line 307
    invoke-static {p2}, Lorg/zwobble/mammoth/internal/util/Lists;->list(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    const-string v0, "a"

    invoke-static {v0, p1, p2}, Lorg/zwobble/mammoth/internal/html/Html;->element(Ljava/lang/String;Ljava/util/Map;Ljava/util/List;)Lorg/zwobble/mammoth/internal/html/HtmlNode;

    move-result-object p1

    .line 306
    invoke-static {p1}, Lorg/zwobble/mammoth/internal/util/Lists;->list(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    const-string p2, "sup"

    invoke-static {p2, p1}, Lorg/zwobble/mammoth/internal/html/Html;->element(Ljava/lang/String;Ljava/util/List;)Lorg/zwobble/mammoth/internal/html/HtmlNode;

    move-result-object p1

    invoke-static {p1}, Lorg/zwobble/mammoth/internal/util/Lists;->list(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public visit(Lorg/zwobble/mammoth/internal/documents/Paragraph;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/documents/Paragraph;",
            "Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;",
            ")",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ">;"
        }
    .end annotation

    .line 145
    new-instance v0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0, p1, p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor$$ExternalSyntheticLambda8;-><init>(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;Lorg/zwobble/mammoth/internal/documents/Paragraph;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)V

    .line 149
    iget-object p2, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->this$0:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;

    invoke-static {p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->access$200(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;)Lorg/zwobble/mammoth/internal/styles/StyleMap;

    move-result-object p2

    invoke-virtual {p2, p1}, Lorg/zwobble/mammoth/internal/styles/StyleMap;->getParagraphHtmlPath(Lorg/zwobble/mammoth/internal/documents/Paragraph;)Ljava/util/Optional;

    move-result-object p2

    new-instance v1, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0, p1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor$$ExternalSyntheticLambda9;-><init>(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;Lorg/zwobble/mammoth/internal/documents/Paragraph;)V

    .line 150
    invoke-virtual {p2, v1}, Ljava/util/Optional;->orElseGet(Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/zwobble/mammoth/internal/styles/HtmlPath;

    .line 156
    invoke-interface {p1, v0}, Lorg/zwobble/mammoth/internal/styles/HtmlPath;->wrap(Ljava/util/function/Supplier;)Ljava/util/function/Supplier;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public visit(Lorg/zwobble/mammoth/internal/documents/Run;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/documents/Run;",
            "Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;",
            ")",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ">;"
        }
    .end annotation

    .line 161
    new-instance v0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0, p1, p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor$$ExternalSyntheticLambda6;-><init>(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;Lorg/zwobble/mammoth/internal/documents/Run;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)V

    .line 162
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/Run;->isSmallCaps()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 163
    iget-object p2, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->this$0:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;

    invoke-static {p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->access$200(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;)Lorg/zwobble/mammoth/internal/styles/StyleMap;

    move-result-object p2

    invoke-virtual {p2}, Lorg/zwobble/mammoth/internal/styles/StyleMap;->getSmallCaps()Ljava/util/Optional;

    move-result-object p2

    sget-object v1, Lorg/zwobble/mammoth/internal/styles/HtmlPath;->EMPTY:Lorg/zwobble/mammoth/internal/styles/HtmlPath;

    invoke-virtual {p2, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/zwobble/mammoth/internal/styles/HtmlPath;

    invoke-interface {p2, v0}, Lorg/zwobble/mammoth/internal/styles/HtmlPath;->wrap(Ljava/util/function/Supplier;)Ljava/util/function/Supplier;

    move-result-object v0

    .line 165
    :cond_0
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/Run;->isAllCaps()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 166
    iget-object p2, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->this$0:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;

    invoke-static {p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->access$200(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;)Lorg/zwobble/mammoth/internal/styles/StyleMap;

    move-result-object p2

    invoke-virtual {p2}, Lorg/zwobble/mammoth/internal/styles/StyleMap;->getAllCaps()Ljava/util/Optional;

    move-result-object p2

    sget-object v1, Lorg/zwobble/mammoth/internal/styles/HtmlPath;->EMPTY:Lorg/zwobble/mammoth/internal/styles/HtmlPath;

    invoke-virtual {p2, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/zwobble/mammoth/internal/styles/HtmlPath;

    invoke-interface {p2, v0}, Lorg/zwobble/mammoth/internal/styles/HtmlPath;->wrap(Ljava/util/function/Supplier;)Ljava/util/function/Supplier;

    move-result-object v0

    .line 168
    :cond_1
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/Run;->isStrikethrough()Z

    move-result p2

    if-eqz p2, :cond_2

    .line 169
    iget-object p2, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->this$0:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;

    invoke-static {p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->access$200(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;)Lorg/zwobble/mammoth/internal/styles/StyleMap;

    move-result-object p2

    invoke-virtual {p2}, Lorg/zwobble/mammoth/internal/styles/StyleMap;->getStrikethrough()Ljava/util/Optional;

    move-result-object p2

    const-string v1, "s"

    invoke-static {v1}, Lorg/zwobble/mammoth/internal/styles/HtmlPath;->collapsibleElement(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/styles/HtmlPath;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/zwobble/mammoth/internal/styles/HtmlPath;

    invoke-interface {p2, v0}, Lorg/zwobble/mammoth/internal/styles/HtmlPath;->wrap(Ljava/util/function/Supplier;)Ljava/util/function/Supplier;

    move-result-object v0

    .line 171
    :cond_2
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/Run;->isUnderline()Z

    move-result p2

    if-eqz p2, :cond_3

    .line 172
    iget-object p2, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->this$0:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;

    invoke-static {p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->access$200(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;)Lorg/zwobble/mammoth/internal/styles/StyleMap;

    move-result-object p2

    invoke-virtual {p2}, Lorg/zwobble/mammoth/internal/styles/StyleMap;->getUnderline()Ljava/util/Optional;

    move-result-object p2

    sget-object v1, Lorg/zwobble/mammoth/internal/styles/HtmlPath;->EMPTY:Lorg/zwobble/mammoth/internal/styles/HtmlPath;

    invoke-virtual {p2, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/zwobble/mammoth/internal/styles/HtmlPath;

    invoke-interface {p2, v0}, Lorg/zwobble/mammoth/internal/styles/HtmlPath;->wrap(Ljava/util/function/Supplier;)Ljava/util/function/Supplier;

    move-result-object v0

    .line 174
    :cond_3
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/Run;->getVerticalAlignment()Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;

    move-result-object p2

    sget-object v1, Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;->SUBSCRIPT:Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;

    if-ne p2, v1, :cond_4

    .line 175
    const-string p2, "sub"

    invoke-static {p2}, Lorg/zwobble/mammoth/internal/styles/HtmlPath;->collapsibleElement(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/styles/HtmlPath;

    move-result-object p2

    invoke-interface {p2, v0}, Lorg/zwobble/mammoth/internal/styles/HtmlPath;->wrap(Ljava/util/function/Supplier;)Ljava/util/function/Supplier;

    move-result-object v0

    .line 177
    :cond_4
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/Run;->getVerticalAlignment()Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;

    move-result-object p2

    sget-object v1, Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;->SUPERSCRIPT:Lorg/zwobble/mammoth/internal/documents/VerticalAlignment;

    if-ne p2, v1, :cond_5

    .line 178
    const-string p2, "sup"

    invoke-static {p2}, Lorg/zwobble/mammoth/internal/styles/HtmlPath;->collapsibleElement(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/styles/HtmlPath;

    move-result-object p2

    invoke-interface {p2, v0}, Lorg/zwobble/mammoth/internal/styles/HtmlPath;->wrap(Ljava/util/function/Supplier;)Ljava/util/function/Supplier;

    move-result-object v0

    .line 180
    :cond_5
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/Run;->isItalic()Z

    move-result p2

    if-eqz p2, :cond_6

    .line 181
    iget-object p2, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->this$0:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;

    invoke-static {p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->access$200(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;)Lorg/zwobble/mammoth/internal/styles/StyleMap;

    move-result-object p2

    invoke-virtual {p2}, Lorg/zwobble/mammoth/internal/styles/StyleMap;->getItalic()Ljava/util/Optional;

    move-result-object p2

    const-string v1, "em"

    invoke-static {v1}, Lorg/zwobble/mammoth/internal/styles/HtmlPath;->collapsibleElement(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/styles/HtmlPath;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/zwobble/mammoth/internal/styles/HtmlPath;

    invoke-interface {p2, v0}, Lorg/zwobble/mammoth/internal/styles/HtmlPath;->wrap(Ljava/util/function/Supplier;)Ljava/util/function/Supplier;

    move-result-object v0

    .line 183
    :cond_6
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/Run;->isBold()Z

    move-result p2

    if-eqz p2, :cond_7

    .line 184
    iget-object p2, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->this$0:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;

    invoke-static {p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->access$200(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;)Lorg/zwobble/mammoth/internal/styles/StyleMap;

    move-result-object p2

    invoke-virtual {p2}, Lorg/zwobble/mammoth/internal/styles/StyleMap;->getBold()Ljava/util/Optional;

    move-result-object p2

    const-string v1, "strong"

    invoke-static {v1}, Lorg/zwobble/mammoth/internal/styles/HtmlPath;->collapsibleElement(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/styles/HtmlPath;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/zwobble/mammoth/internal/styles/HtmlPath;

    invoke-interface {p2, v0}, Lorg/zwobble/mammoth/internal/styles/HtmlPath;->wrap(Ljava/util/function/Supplier;)Ljava/util/function/Supplier;

    move-result-object v0

    .line 186
    :cond_7
    iget-object p2, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->this$0:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;

    invoke-static {p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->access$200(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;)Lorg/zwobble/mammoth/internal/styles/StyleMap;

    move-result-object p2

    invoke-virtual {p2, p1}, Lorg/zwobble/mammoth/internal/styles/StyleMap;->getRunHtmlPath(Lorg/zwobble/mammoth/internal/documents/Run;)Ljava/util/Optional;

    move-result-object p2

    new-instance v1, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, p1}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor$$ExternalSyntheticLambda7;-><init>(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;Lorg/zwobble/mammoth/internal/documents/Run;)V

    .line 187
    invoke-virtual {p2, v1}, Ljava/util/Optional;->orElseGet(Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/zwobble/mammoth/internal/styles/HtmlPath;

    .line 193
    invoke-interface {p1, v0}, Lorg/zwobble/mammoth/internal/styles/HtmlPath;->wrap(Ljava/util/function/Supplier;)Ljava/util/function/Supplier;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public visit(Lorg/zwobble/mammoth/internal/documents/Tab;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/documents/Tab;",
            "Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;",
            ")",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ">;"
        }
    .end annotation

    .line 207
    const-string p1, "\t"

    invoke-static {p1}, Lorg/zwobble/mammoth/internal/html/Html;->text(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/html/HtmlNode;

    move-result-object p1

    invoke-static {p1}, Lorg/zwobble/mammoth/internal/util/Lists;->list(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public visit(Lorg/zwobble/mammoth/internal/documents/Table;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/documents/Table;",
            "Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;",
            ")",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ">;"
        }
    .end annotation

    .line 225
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->this$0:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->access$200(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;)Lorg/zwobble/mammoth/internal/styles/StyleMap;

    move-result-object v0

    invoke-virtual {v0, p1}, Lorg/zwobble/mammoth/internal/styles/StyleMap;->getTableHtmlPath(Lorg/zwobble/mammoth/internal/documents/Table;)Ljava/util/Optional;

    move-result-object v0

    const-string v1, "table"

    .line 226
    invoke-static {v1}, Lorg/zwobble/mammoth/internal/styles/HtmlPath;->element(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/styles/HtmlPath;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/zwobble/mammoth/internal/styles/HtmlPath;

    .line 227
    new-instance v1, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0, p1, p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor$$ExternalSyntheticLambda10;-><init>(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;Lorg/zwobble/mammoth/internal/documents/Table;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)V

    invoke-interface {v0, v1}, Lorg/zwobble/mammoth/internal/styles/HtmlPath;->wrap(Ljava/util/function/Supplier;)Ljava/util/function/Supplier;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public visit(Lorg/zwobble/mammoth/internal/documents/TableCell;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/documents/TableCell;",
            "Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;",
            ")",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ">;"
        }
    .end annotation

    .line 264
    invoke-static {p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;->access$500(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "th"

    goto :goto_0

    :cond_0
    const-string v0, "td"

    .line 265
    :goto_0
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 266
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/TableCell;->getColspan()I

    move-result v2

    const/4 v3, 0x1

    if-eq v2, v3, :cond_1

    .line 267
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/TableCell;->getColspan()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    const-string v4, "colspan"

    invoke-interface {v1, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 269
    :cond_1
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/TableCell;->getRowspan()I

    move-result v2

    if-eq v2, v3, :cond_2

    .line 270
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/TableCell;->getRowspan()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "rowspan"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 272
    :cond_2
    sget-object v2, Lorg/zwobble/mammoth/internal/html/Html;->FORCE_WRITE:Lorg/zwobble/mammoth/internal/html/HtmlNode;

    iget-object v3, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->this$0:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;

    .line 273
    invoke-static {v3, p1, p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->access$400(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;Lorg/zwobble/mammoth/internal/documents/HasChildren;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;

    move-result-object p1

    invoke-static {v2, p1}, Lorg/zwobble/mammoth/internal/util/Lists;->cons(Ljava/lang/Object;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    .line 272
    invoke-static {v0, v1, p1}, Lorg/zwobble/mammoth/internal/html/Html;->element(Ljava/lang/String;Ljava/util/Map;Ljava/util/List;)Lorg/zwobble/mammoth/internal/html/HtmlNode;

    move-result-object p1

    invoke-static {p1}, Lorg/zwobble/mammoth/internal/util/Lists;->list(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public visit(Lorg/zwobble/mammoth/internal/documents/TableRow;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/documents/TableRow;",
            "Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;",
            ")",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ">;"
        }
    .end annotation

    .line 259
    sget-object v0, Lorg/zwobble/mammoth/internal/html/Html;->FORCE_WRITE:Lorg/zwobble/mammoth/internal/html/HtmlNode;

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$ElementConverterVisitor;->this$0:Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;

    invoke-static {v1, p1, p2}, Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;->access$400(Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml;Lorg/zwobble/mammoth/internal/documents/HasChildren;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;

    move-result-object p1

    invoke-static {v0, p1}, Lorg/zwobble/mammoth/internal/util/Lists;->cons(Ljava/lang/Object;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    const-string p2, "tr"

    invoke-static {p2, p1}, Lorg/zwobble/mammoth/internal/html/Html;->element(Ljava/lang/String;Ljava/util/List;)Lorg/zwobble/mammoth/internal/html/HtmlNode;

    move-result-object p1

    invoke-static {p1}, Lorg/zwobble/mammoth/internal/util/Lists;->list(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public visit(Lorg/zwobble/mammoth/internal/documents/Text;Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/documents/Text;",
            "Lorg/zwobble/mammoth/internal/conversion/DocumentToHtml$Context;",
            ")",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ">;"
        }
    .end annotation

    .line 198
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/Text;->getValue()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 199
    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Lists;->list()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 201
    :cond_0
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/documents/Text;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/zwobble/mammoth/internal/html/Html;->text(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/html/HtmlNode;

    move-result-object p1

    invoke-static {p1}, Lorg/zwobble/mammoth/internal/util/Lists;->list(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method
