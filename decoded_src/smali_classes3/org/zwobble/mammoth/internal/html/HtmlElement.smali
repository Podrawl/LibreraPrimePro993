.class public Lorg/zwobble/mammoth/internal/html/HtmlElement;
.super Ljava/lang/Object;
.source "HtmlElement.java"

# interfaces
.implements Lorg/zwobble/mammoth/internal/html/HtmlNode;


# static fields
.field private static final VOID_TAG_NAMES:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final children:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ">;"
        }
    .end annotation
.end field

.field private final tag:Lorg/zwobble/mammoth/internal/html/HtmlTag;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x3

    .line 50
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "img"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "br"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "hr"

    aput-object v2, v0, v1

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/util/Sets;->set([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    sput-object v0, Lorg/zwobble/mammoth/internal/html/HtmlElement;->VOID_TAG_NAMES:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>(Lorg/zwobble/mammoth/internal/html/HtmlTag;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/html/HtmlTag;",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ">;)V"
        }
    .end annotation

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/html/HtmlElement;->tag:Lorg/zwobble/mammoth/internal/html/HtmlTag;

    .line 15
    iput-object p2, p0, Lorg/zwobble/mammoth/internal/html/HtmlElement;->children:Ljava/util/List;

    return-void
.end method

.method private static isVoidTag(Ljava/lang/String;)Z
    .locals 1

    .line 53
    sget-object v0, Lorg/zwobble/mammoth/internal/html/HtmlElement;->VOID_TAG_NAMES:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public accept(Lorg/zwobble/mammoth/internal/html/HtmlNode$Mapper;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode$Mapper<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 63
    invoke-interface {p1, p0}, Lorg/zwobble/mammoth/internal/html/HtmlNode$Mapper;->visit(Lorg/zwobble/mammoth/internal/html/HtmlElement;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public accept(Lorg/zwobble/mammoth/internal/html/HtmlNode$Visitor;)V
    .locals 0

    .line 58
    invoke-interface {p1, p0}, Lorg/zwobble/mammoth/internal/html/HtmlNode$Visitor;->visit(Lorg/zwobble/mammoth/internal/html/HtmlElement;)V

    return-void
.end method

.method public getAttributes()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 31
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/html/HtmlElement;->tag:Lorg/zwobble/mammoth/internal/html/HtmlTag;

    invoke-virtual {v0}, Lorg/zwobble/mammoth/internal/html/HtmlTag;->getAttributes()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public getChildren()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ">;"
        }
    .end annotation

    .line 35
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/html/HtmlElement;->children:Ljava/util/List;

    return-object v0
.end method

.method public getSeparator()Ljava/lang/String;
    .locals 1

    .line 43
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/html/HtmlElement;->tag:Lorg/zwobble/mammoth/internal/html/HtmlTag;

    invoke-virtual {v0}, Lorg/zwobble/mammoth/internal/html/HtmlTag;->getSeparator()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getTag()Lorg/zwobble/mammoth/internal/html/HtmlTag;
    .locals 1

    .line 19
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/html/HtmlElement;->tag:Lorg/zwobble/mammoth/internal/html/HtmlTag;

    return-object v0
.end method

.method public getTagName()Ljava/lang/String;
    .locals 2

    .line 27
    invoke-virtual {p0}, Lorg/zwobble/mammoth/internal/html/HtmlElement;->getTagNames()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public getTagNames()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 23
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/html/HtmlElement;->tag:Lorg/zwobble/mammoth/internal/html/HtmlTag;

    invoke-virtual {v0}, Lorg/zwobble/mammoth/internal/html/HtmlTag;->getTagNames()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public isCollapsible()Z
    .locals 1

    .line 39
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/html/HtmlElement;->tag:Lorg/zwobble/mammoth/internal/html/HtmlTag;

    invoke-virtual {v0}, Lorg/zwobble/mammoth/internal/html/HtmlTag;->isCollapsible()Z

    move-result v0

    return v0
.end method

.method public isVoid()Z
    .locals 1

    .line 47
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/html/HtmlElement;->children:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lorg/zwobble/mammoth/internal/html/HtmlElement;->getTagName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/html/HtmlElement;->isVoidTag(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
