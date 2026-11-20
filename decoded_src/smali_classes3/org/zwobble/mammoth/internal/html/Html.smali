.class public Lorg/zwobble/mammoth/internal/html/Html;
.super Ljava/lang/Object;
.source "Html.java"


# static fields
.field public static final FORCE_WRITE:Lorg/zwobble/mammoth/internal/html/HtmlNode;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 16
    sget-object v0, Lorg/zwobble/mammoth/internal/html/HtmlForceWrite;->FORCE_WRITE:Lorg/zwobble/mammoth/internal/html/HtmlForceWrite;

    sput-object v0, Lorg/zwobble/mammoth/internal/html/Html;->FORCE_WRITE:Lorg/zwobble/mammoth/internal/html/HtmlNode;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static collapse(Ljava/util/List;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ">;)",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ">;"
        }
    .end annotation

    .line 97
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 99
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/zwobble/mammoth/internal/html/HtmlNode;

    .line 100
    invoke-static {v0, v1}, Lorg/zwobble/mammoth/internal/html/Html;->collapsingAdd(Ljava/util/List;Lorg/zwobble/mammoth/internal/html/HtmlNode;)V

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private static collapse(Lorg/zwobble/mammoth/internal/html/HtmlNode;)Lorg/zwobble/mammoth/internal/html/HtmlNode;
    .locals 1

    .line 114
    new-instance v0, Lorg/zwobble/mammoth/internal/html/Html$2;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/html/Html$2;-><init>()V

    invoke-interface {p0, v0}, Lorg/zwobble/mammoth/internal/html/HtmlNode;->accept(Lorg/zwobble/mammoth/internal/html/HtmlNode$Mapper;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/zwobble/mammoth/internal/html/HtmlNode;

    return-object p0
.end method

.method public static collapsibleElement(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/html/HtmlNode;
    .locals 0

    .line 45
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/util/Lists;->list(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lorg/zwobble/mammoth/internal/html/Html;->collapsibleElement(Ljava/util/List;)Lorg/zwobble/mammoth/internal/html/HtmlNode;

    move-result-object p0

    return-object p0
.end method

.method public static collapsibleElement(Ljava/lang/String;Ljava/util/List;)Lorg/zwobble/mammoth/internal/html/HtmlNode;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ">;)",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;"
        }
    .end annotation

    .line 53
    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Maps;->map()Ljava/util/Map;

    move-result-object v0

    invoke-static {p0, v0, p1}, Lorg/zwobble/mammoth/internal/html/Html;->collapsibleElement(Ljava/lang/String;Ljava/util/Map;Ljava/util/List;)Lorg/zwobble/mammoth/internal/html/HtmlNode;

    move-result-object p0

    return-object p0
.end method

.method public static collapsibleElement(Ljava/lang/String;Ljava/util/Map;Ljava/util/List;)Lorg/zwobble/mammoth/internal/html/HtmlNode;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ">;)",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;"
        }
    .end annotation

    .line 57
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/util/Lists;->list(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-static {p0, p1, p2}, Lorg/zwobble/mammoth/internal/html/Html;->collapsibleElement(Ljava/util/List;Ljava/util/Map;Ljava/util/List;)Lorg/zwobble/mammoth/internal/html/HtmlNode;

    move-result-object p0

    return-object p0
.end method

.method public static collapsibleElement(Ljava/util/List;)Lorg/zwobble/mammoth/internal/html/HtmlNode;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;"
        }
    .end annotation

    .line 49
    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Maps;->map()Ljava/util/Map;

    move-result-object v0

    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Lists;->list()Ljava/util/List;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lorg/zwobble/mammoth/internal/html/Html;->collapsibleElement(Ljava/util/List;Ljava/util/Map;Ljava/util/List;)Lorg/zwobble/mammoth/internal/html/HtmlNode;

    move-result-object p0

    return-object p0
.end method

.method public static collapsibleElement(Ljava/util/List;Ljava/util/Map;Ljava/util/List;)Lorg/zwobble/mammoth/internal/html/HtmlNode;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ">;)",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;"
        }
    .end annotation

    .line 61
    new-instance v0, Lorg/zwobble/mammoth/internal/html/HtmlElement;

    new-instance v1, Lorg/zwobble/mammoth/internal/html/HtmlTag;

    const/4 v2, 0x1

    const-string v3, ""

    invoke-direct {v1, p0, p1, v2, v3}, Lorg/zwobble/mammoth/internal/html/HtmlTag;-><init>(Ljava/util/List;Ljava/util/Map;ZLjava/lang/String;)V

    invoke-direct {v0, v1, p2}, Lorg/zwobble/mammoth/internal/html/HtmlElement;-><init>(Lorg/zwobble/mammoth/internal/html/HtmlTag;Ljava/util/List;)V

    return-object v0
.end method

.method private static collapsingAdd(Ljava/util/List;Lorg/zwobble/mammoth/internal/html/HtmlNode;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ">;",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ")V"
        }
    .end annotation

    .line 107
    invoke-static {p1}, Lorg/zwobble/mammoth/internal/html/Html;->collapse(Lorg/zwobble/mammoth/internal/html/HtmlNode;)Lorg/zwobble/mammoth/internal/html/HtmlNode;

    move-result-object p1

    .line 108
    invoke-static {p0, p1}, Lorg/zwobble/mammoth/internal/html/Html;->tryCollapse(Ljava/util/List;Lorg/zwobble/mammoth/internal/html/HtmlNode;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 109
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public static element(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/html/HtmlNode;
    .locals 1

    .line 29
    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Lists;->list()Ljava/util/List;

    move-result-object v0

    invoke-static {p0, v0}, Lorg/zwobble/mammoth/internal/html/Html;->element(Ljava/lang/String;Ljava/util/List;)Lorg/zwobble/mammoth/internal/html/HtmlNode;

    move-result-object p0

    return-object p0
.end method

.method public static element(Ljava/lang/String;Ljava/util/List;)Lorg/zwobble/mammoth/internal/html/HtmlNode;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ">;)",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;"
        }
    .end annotation

    .line 37
    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Maps;->map()Ljava/util/Map;

    move-result-object v0

    invoke-static {p0, v0, p1}, Lorg/zwobble/mammoth/internal/html/Html;->element(Ljava/lang/String;Ljava/util/Map;Ljava/util/List;)Lorg/zwobble/mammoth/internal/html/HtmlNode;

    move-result-object p0

    return-object p0
.end method

.method public static element(Ljava/lang/String;Ljava/util/Map;)Lorg/zwobble/mammoth/internal/html/HtmlNode;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;"
        }
    .end annotation

    .line 33
    invoke-static {}, Lorg/zwobble/mammoth/internal/util/Lists;->list()Ljava/util/List;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lorg/zwobble/mammoth/internal/html/Html;->element(Ljava/lang/String;Ljava/util/Map;Ljava/util/List;)Lorg/zwobble/mammoth/internal/html/HtmlNode;

    move-result-object p0

    return-object p0
.end method

.method public static element(Ljava/lang/String;Ljava/util/Map;Ljava/util/List;)Lorg/zwobble/mammoth/internal/html/HtmlNode;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ">;)",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;"
        }
    .end annotation

    .line 41
    new-instance v0, Lorg/zwobble/mammoth/internal/html/HtmlElement;

    new-instance v1, Lorg/zwobble/mammoth/internal/html/HtmlTag;

    invoke-static {p0}, Lorg/zwobble/mammoth/internal/util/Lists;->list(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    const/4 v2, 0x0

    const-string v3, ""

    invoke-direct {v1, p0, p1, v2, v3}, Lorg/zwobble/mammoth/internal/html/HtmlTag;-><init>(Ljava/util/List;Ljava/util/Map;ZLjava/lang/String;)V

    invoke-direct {v0, v1, p2}, Lorg/zwobble/mammoth/internal/html/HtmlElement;-><init>(Lorg/zwobble/mammoth/internal/html/HtmlTag;Ljava/util/List;)V

    return-object v0
.end method

.method private static isMatch(Lorg/zwobble/mammoth/internal/html/HtmlElement;Lorg/zwobble/mammoth/internal/html/HtmlElement;)Z
    .locals 2

    .line 157
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/html/HtmlElement;->getTagNames()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p0}, Lorg/zwobble/mammoth/internal/html/HtmlElement;->getTagName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 158
    invoke-virtual {p0}, Lorg/zwobble/mammoth/internal/html/HtmlElement;->getAttributes()Ljava/util/Map;

    move-result-object p0

    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/html/HtmlElement;->getAttributes()Ljava/util/Map;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$stripEmpty$1(Lorg/zwobble/mammoth/internal/html/HtmlNode;)Ljava/lang/Iterable;
    .locals 0

    .line 65
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/html/Html;->stripEmpty(Lorg/zwobble/mammoth/internal/html/HtmlNode;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$tryCollapse$2(Lorg/zwobble/mammoth/internal/html/HtmlNode;)Ljava/util/Optional;
    .locals 1

    .line 137
    const-class v0, Lorg/zwobble/mammoth/internal/html/HtmlElement;

    invoke-static {v0, p0}, Lorg/zwobble/mammoth/internal/util/Casts;->tryCast(Ljava/lang/Class;Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$tryCollapse$3(Lorg/zwobble/mammoth/internal/html/HtmlElement;Lorg/zwobble/mammoth/internal/html/HtmlElement;)Ljava/lang/Boolean;
    .locals 2

    .line 140
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/html/HtmlElement;->isCollapsible()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {p0, p1}, Lorg/zwobble/mammoth/internal/html/Html;->isMatch(Lorg/zwobble/mammoth/internal/html/HtmlElement;Lorg/zwobble/mammoth/internal/html/HtmlElement;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 141
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/html/HtmlElement;->getSeparator()Ljava/lang/String;

    move-result-object v0

    .line 142
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 143
    invoke-virtual {p0}, Lorg/zwobble/mammoth/internal/html/HtmlElement;->getChildren()Ljava/util/List;

    move-result-object v1

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/html/Html;->text(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/html/HtmlNode;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 145
    :cond_0
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/html/HtmlElement;->getChildren()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/zwobble/mammoth/internal/html/HtmlNode;

    .line 146
    invoke-virtual {p0}, Lorg/zwobble/mammoth/internal/html/HtmlElement;->getChildren()Ljava/util/List;

    move-result-object v1

    invoke-static {v1, v0}, Lorg/zwobble/mammoth/internal/html/Html;->collapsingAdd(Ljava/util/List;Lorg/zwobble/mammoth/internal/html/HtmlNode;)V

    goto :goto_0

    :cond_1
    const/4 p0, 0x1

    .line 148
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :cond_2
    const/4 p0, 0x0

    .line 150
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$write$0(Ljava/lang/StringBuilder;Lorg/zwobble/mammoth/internal/html/HtmlNode;)V
    .locals 0

    .line 20
    invoke-static {p1, p0}, Lorg/zwobble/mammoth/internal/html/HtmlWriter;->write(Lorg/zwobble/mammoth/internal/html/HtmlNode;Ljava/lang/StringBuilder;)V

    return-void
.end method

.method public static stripEmpty(Ljava/util/List;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ">;)",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ">;"
        }
    .end annotation

    .line 65
    new-instance v0, Lorg/zwobble/mammoth/internal/html/Html$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/html/Html$$ExternalSyntheticLambda3;-><init>()V

    invoke-static {p0, v0}, Lorg/zwobble/mammoth/internal/util/Lists;->eagerFlatMap(Ljava/lang/Iterable;Ljava/util/function/Function;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static stripEmpty(Lorg/zwobble/mammoth/internal/html/HtmlNode;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ")",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ">;"
        }
    .end annotation

    .line 69
    new-instance v0, Lorg/zwobble/mammoth/internal/html/Html$1;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/html/Html$1;-><init>()V

    invoke-interface {p0, v0}, Lorg/zwobble/mammoth/internal/html/HtmlNode;->accept(Lorg/zwobble/mammoth/internal/html/HtmlNode$Mapper;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public static text(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/html/HtmlNode;
    .locals 1

    .line 25
    new-instance v0, Lorg/zwobble/mammoth/internal/html/HtmlTextNode;

    invoke-direct {v0, p0}, Lorg/zwobble/mammoth/internal/html/HtmlTextNode;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private static tryCollapse(Ljava/util/List;Lorg/zwobble/mammoth/internal/html/HtmlNode;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ">;",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ")Z"
        }
    .end annotation

    .line 137
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/util/Lists;->tryGetLast(Ljava/util/List;)Ljava/util/Optional;

    move-result-object p0

    new-instance v0, Lorg/zwobble/mammoth/internal/html/Html$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/html/Html$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {p0, v0}, Ljava/util/Optional;->flatMap(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p0

    const-class v0, Lorg/zwobble/mammoth/internal/html/HtmlElement;

    .line 138
    invoke-static {v0, p1}, Lorg/zwobble/mammoth/internal/util/Casts;->tryCast(Ljava/lang/Class;Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    new-instance v0, Lorg/zwobble/mammoth/internal/html/Html$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/html/Html$$ExternalSyntheticLambda2;-><init>()V

    .line 136
    invoke-static {p0, p1, v0}, Lorg/zwobble/mammoth/internal/util/Optionals;->map(Ljava/util/Optional;Ljava/util/Optional;Ljava/util/function/BiFunction;)Ljava/util/Optional;

    move-result-object p0

    const/4 p1, 0x0

    .line 153
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public static write(Ljava/util/List;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/html/HtmlNode;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 19
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 20
    new-instance v1, Lorg/zwobble/mammoth/internal/html/Html$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0}, Lorg/zwobble/mammoth/internal/html/Html$$ExternalSyntheticLambda0;-><init>(Ljava/lang/StringBuilder;)V

    invoke-interface {p0, v1}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 21
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
