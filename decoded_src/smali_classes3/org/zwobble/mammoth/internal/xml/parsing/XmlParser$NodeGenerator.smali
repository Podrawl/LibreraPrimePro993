.class Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser$NodeGenerator;
.super Ljava/lang/Object;
.source "XmlParser.java"

# interfaces
.implements Lorg/zwobble/mammoth/internal/xml/parsing/SimpleSaxHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "NodeGenerator"
.end annotation


# instance fields
.field private final elementStack:Ljava/util/Deque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Deque<",
            "Lorg/zwobble/mammoth/internal/xml/parsing/XmlElementBuilder;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser;


# direct methods
.method public static synthetic $r8$lambda$WL4PcN7H1P7vKv4IyoLSVOkWwdc(Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser$NodeGenerator;Lorg/zwobble/mammoth/internal/xml/parsing/ElementName;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser$NodeGenerator;->readName(Lorg/zwobble/mammoth/internal/xml/parsing/ElementName;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser;)V
    .locals 0

    .line 37
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser$NodeGenerator;->this$0:Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    new-instance p1, Ljava/util/ArrayDeque;

    invoke-direct {p1}, Ljava/util/ArrayDeque;-><init>()V

    iput-object p1, p0, Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser$NodeGenerator;->elementStack:Ljava/util/Deque;

    return-void
.end method

.method static synthetic lambda$readName$0(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 57
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ":"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$readName$1(Lorg/zwobble/mammoth/internal/xml/parsing/ElementName;Lorg/zwobble/mammoth/internal/xml/NamespacePrefix;)Ljava/lang/String;
    .locals 2

    .line 57
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/xml/NamespacePrefix;->getPrefix()Ljava/util/Optional;

    move-result-object p1

    new-instance v1, Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser$NodeGenerator$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser$NodeGenerator$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {p1, v1}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p1

    const-string v1, ""

    invoke-virtual {p1, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p0}, Lorg/zwobble/mammoth/internal/xml/parsing/ElementName;->getLocalName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$readName$2(Lorg/zwobble/mammoth/internal/xml/parsing/ElementName;)Ljava/lang/String;
    .locals 2

    .line 58
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lorg/zwobble/mammoth/internal/xml/parsing/ElementName;->getUri()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lorg/zwobble/mammoth/internal/xml/parsing/ElementName;->getLocalName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private readName(Lorg/zwobble/mammoth/internal/xml/parsing/ElementName;)Ljava/lang/String;
    .locals 2

    .line 53
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/xml/parsing/ElementName;->getUri()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/util/Strings;->isNullOrEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 54
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/xml/parsing/ElementName;->getLocalName()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 56
    :cond_0
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser$NodeGenerator;->this$0:Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser;

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser;->access$000(Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser;)Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;

    move-result-object v0

    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/xml/parsing/ElementName;->getUri()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;->lookupUri(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object v0

    new-instance v1, Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser$NodeGenerator$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1}, Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser$NodeGenerator$$ExternalSyntheticLambda0;-><init>(Lorg/zwobble/mammoth/internal/xml/parsing/ElementName;)V

    .line 57
    invoke-virtual {v0, v1}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v0

    new-instance v1, Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser$NodeGenerator$$ExternalSyntheticLambda1;

    invoke-direct {v1, p1}, Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser$NodeGenerator$$ExternalSyntheticLambda1;-><init>(Lorg/zwobble/mammoth/internal/xml/parsing/ElementName;)V

    .line 58
    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElseGet(Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method


# virtual methods
.method public characters(Ljava/lang/String;)V
    .locals 2

    .line 73
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser$NodeGenerator;->elementStack:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->getLast()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/zwobble/mammoth/internal/xml/parsing/XmlElementBuilder;

    new-instance v1, Lorg/zwobble/mammoth/internal/xml/XmlTextNode;

    invoke-direct {v1, p1}, Lorg/zwobble/mammoth/internal/xml/XmlTextNode;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lorg/zwobble/mammoth/internal/xml/parsing/XmlElementBuilder;->addChild(Lorg/zwobble/mammoth/internal/xml/XmlNode;)V

    return-void
.end method

.method public endElement()V
    .locals 2

    .line 65
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser$NodeGenerator;->elementStack:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    .line 66
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser$NodeGenerator;->elementStack:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->removeLast()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/zwobble/mammoth/internal/xml/parsing/XmlElementBuilder;

    .line 67
    iget-object v1, p0, Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser$NodeGenerator;->elementStack:Ljava/util/Deque;

    invoke-interface {v1}, Ljava/util/Deque;->getLast()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/zwobble/mammoth/internal/xml/parsing/XmlElementBuilder;

    invoke-virtual {v0}, Lorg/zwobble/mammoth/internal/xml/parsing/XmlElementBuilder;->build()Lorg/zwobble/mammoth/internal/xml/XmlElement;

    move-result-object v0

    invoke-virtual {v1, v0}, Lorg/zwobble/mammoth/internal/xml/parsing/XmlElementBuilder;->addChild(Lorg/zwobble/mammoth/internal/xml/XmlNode;)V

    :cond_0
    return-void
.end method

.method public getRoot()Lorg/zwobble/mammoth/internal/xml/XmlElement;
    .locals 1

    .line 42
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser$NodeGenerator;->elementStack:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->getFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/zwobble/mammoth/internal/xml/parsing/XmlElementBuilder;

    invoke-virtual {v0}, Lorg/zwobble/mammoth/internal/xml/parsing/XmlElementBuilder;->build()Lorg/zwobble/mammoth/internal/xml/XmlElement;

    move-result-object v0

    return-object v0
.end method

.method public startElement(Lorg/zwobble/mammoth/internal/xml/parsing/ElementName;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/xml/parsing/ElementName;",
            "Ljava/util/Map<",
            "Lorg/zwobble/mammoth/internal/xml/parsing/ElementName;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 47
    new-instance v0, Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser$NodeGenerator$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser$NodeGenerator$$ExternalSyntheticLambda3;-><init>(Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser$NodeGenerator;)V

    invoke-static {p2, v0}, Lorg/zwobble/mammoth/internal/util/Maps;->eagerMapKeys(Ljava/util/Map;Ljava/util/function/Function;)Ljava/util/Map;

    move-result-object p2

    .line 48
    new-instance v0, Lorg/zwobble/mammoth/internal/xml/parsing/XmlElementBuilder;

    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser$NodeGenerator;->readName(Lorg/zwobble/mammoth/internal/xml/parsing/ElementName;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1, p2}, Lorg/zwobble/mammoth/internal/xml/parsing/XmlElementBuilder;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    .line 49
    iget-object p1, p0, Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser$NodeGenerator;->elementStack:Ljava/util/Deque;

    invoke-interface {p1, v0}, Ljava/util/Deque;->add(Ljava/lang/Object;)Z

    return-void
.end method
