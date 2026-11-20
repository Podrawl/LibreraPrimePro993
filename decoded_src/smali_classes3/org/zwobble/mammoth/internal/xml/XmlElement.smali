.class public Lorg/zwobble/mammoth/internal/xml/XmlElement;
.super Ljava/lang/Object;
.source "XmlElement.java"

# interfaces
.implements Lorg/zwobble/mammoth/internal/xml/XmlNode;
.implements Lorg/zwobble/mammoth/internal/xml/XmlElementLike;


# instance fields
.field private final attributes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final children:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/xml/XmlNode;",
            ">;"
        }
    .end annotation
.end field

.field private final name:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/util/Map;Ljava/util/List;)V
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
            "Lorg/zwobble/mammoth/internal/xml/XmlNode;",
            ">;)V"
        }
    .end annotation

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/xml/XmlElement;->name:Ljava/lang/String;

    .line 20
    iput-object p2, p0, Lorg/zwobble/mammoth/internal/xml/XmlElement;->attributes:Ljava/util/Map;

    .line 21
    iput-object p3, p0, Lorg/zwobble/mammoth/internal/xml/XmlElement;->children:Ljava/util/List;

    return-void
.end method

.method private findChildrenIterable(Ljava/lang/String;)Ljava/lang/Iterable;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/Iterable<",
            "Lorg/zwobble/mammoth/internal/xml/XmlElement;",
            ">;"
        }
    .end annotation

    .line 82
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/xml/XmlElement;->children:Ljava/util/List;

    const-class v1, Lorg/zwobble/mammoth/internal/xml/XmlElement;

    .line 83
    invoke-static {v0, v1}, Lorg/zwobble/mammoth/internal/util/Iterables;->lazyFilter(Ljava/lang/Iterable;Ljava/lang/Class;)Ljava/lang/Iterable;

    move-result-object v0

    new-instance v1, Lorg/zwobble/mammoth/internal/xml/XmlElement$$ExternalSyntheticLambda2;

    invoke-direct {v1, p1}, Lorg/zwobble/mammoth/internal/xml/XmlElement$$ExternalSyntheticLambda2;-><init>(Ljava/lang/String;)V

    .line 82
    invoke-static {v0, v1}, Lorg/zwobble/mammoth/internal/util/Iterables;->lazyFilter(Ljava/lang/Iterable;Ljava/util/function/Predicate;)Ljava/lang/Iterable;

    move-result-object p1

    return-object p1
.end method

.method static synthetic lambda$findChildrenIterable$1(Ljava/lang/String;Lorg/zwobble/mammoth/internal/xml/XmlElement;)Z
    .locals 0

    .line 84
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$getAttribute$0(Ljava/lang/String;)Ljava/lang/RuntimeException;
    .locals 3

    .line 34
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Element has no \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "\' attribute"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public accept(Lorg/zwobble/mammoth/internal/xml/XmlNodeVisitor;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lorg/zwobble/mammoth/internal/xml/XmlNodeVisitor<",
            "TT;>;)TT;"
        }
    .end annotation

    .line 49
    invoke-interface {p1, p0}, Lorg/zwobble/mammoth/internal/xml/XmlNodeVisitor;->visit(Lorg/zwobble/mammoth/internal/xml/XmlElement;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public findChild(Ljava/lang/String;)Ljava/util/Optional;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Optional<",
            "Lorg/zwobble/mammoth/internal/xml/XmlElement;",
            ">;"
        }
    .end annotation

    .line 68
    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->findChildrenIterable(Ljava/lang/String;)Ljava/lang/Iterable;

    move-result-object p1

    invoke-static {p1}, Lorg/zwobble/mammoth/internal/util/Iterables;->getFirst(Ljava/lang/Iterable;)Ljava/util/Optional;

    move-result-object p1

    return-object p1
.end method

.method public findChildOrEmpty(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlElementLike;
    .locals 1

    .line 78
    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->findChildrenIterable(Ljava/lang/String;)Ljava/lang/Iterable;

    move-result-object p1

    sget-object v0, Lorg/zwobble/mammoth/internal/xml/NullXmlElement;->INSTANCE:Lorg/zwobble/mammoth/internal/xml/XmlElementLike;

    invoke-static {p1, v0}, Lorg/zwobble/mammoth/internal/util/Iterables;->getFirst(Ljava/lang/Iterable;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/zwobble/mammoth/internal/xml/XmlElementLike;

    return-object p1
.end method

.method public findChildren(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlElementList;
    .locals 1

    .line 64
    new-instance v0, Lorg/zwobble/mammoth/internal/xml/XmlElementList;

    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->findChildrenIterable(Ljava/lang/String;)Ljava/lang/Iterable;

    move-result-object p1

    invoke-static {p1}, Lorg/zwobble/mammoth/internal/util/Lists;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/zwobble/mammoth/internal/xml/XmlElementList;-><init>(Ljava/util/List;)V

    return-object v0
.end method

.method public getAttribute(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 33
    invoke-virtual {p0, p1}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getAttributeOrNone(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object v0

    new-instance v1, Lorg/zwobble/mammoth/internal/xml/XmlElement$$ExternalSyntheticLambda1;

    invoke-direct {v1, p1}, Lorg/zwobble/mammoth/internal/xml/XmlElement$$ExternalSyntheticLambda1;-><init>(Ljava/lang/String;)V

    .line 34
    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElseThrow(Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public getAttributeOrNone(Ljava/lang/String;)Ljava/util/Optional;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 39
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/xml/XmlElement;->attributes:Ljava/util/Map;

    invoke-static {v0, p1}, Lorg/zwobble/mammoth/internal/util/Maps;->lookup(Ljava/util/Map;Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p1

    return-object p1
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

    .line 29
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/xml/XmlElement;->attributes:Ljava/util/Map;

    return-object v0
.end method

.method public getChildren()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/xml/XmlNode;",
            ">;"
        }
    .end annotation

    .line 54
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/xml/XmlElement;->children:Ljava/util/List;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 25
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/xml/XmlElement;->name:Ljava/lang/String;

    return-object v0
.end method

.method public hasChild(Ljava/lang/String;)Z
    .locals 0

    .line 73
    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->findChildrenIterable(Ljava/lang/String;)Ljava/lang/Iterable;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    return p1
.end method

.method public innerText()Ljava/lang/String;
    .locals 2

    .line 44
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/xml/XmlElement;->children:Ljava/util/List;

    new-instance v1, Lorg/zwobble/mammoth/internal/xml/XmlElement$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lorg/zwobble/mammoth/internal/xml/XmlElement$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0, v1}, Lorg/zwobble/mammoth/internal/util/Iterables;->lazyMap(Ljava/lang/Iterable;Ljava/util/function/Function;)Ljava/lang/Iterable;

    move-result-object v0

    const-string v1, ""

    invoke-static {v1, v0}, Lkotlin/UByte$$ExternalSyntheticBackport0;->m(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 59
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "XmlElement(name="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/xml/XmlElement;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", attributes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/xml/XmlElement;->attributes:Ljava/util/Map;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", children="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lorg/zwobble/mammoth/internal/xml/XmlElement;->children:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
