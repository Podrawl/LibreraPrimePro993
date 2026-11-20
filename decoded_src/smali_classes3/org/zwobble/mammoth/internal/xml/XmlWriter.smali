.class public Lorg/zwobble/mammoth/internal/xml/XmlWriter;
.super Ljava/lang/Object;
.source "XmlWriter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/zwobble/mammoth/internal/xml/XmlWriter$XmlName;
    }
.end annotation


# instance fields
.field private final namespaces:Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;

.field private final writer:Ljavax/xml/stream/XMLStreamWriter;


# direct methods
.method private constructor <init>(Ljavax/xml/stream/XMLStreamWriter;Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;)V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Lorg/zwobble/mammoth/internal/xml/XmlWriter;->writer:Ljavax/xml/stream/XMLStreamWriter;

    .line 34
    iput-object p2, p0, Lorg/zwobble/mammoth/internal/xml/XmlWriter;->namespaces:Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;

    return-void
.end method

.method static synthetic access$000(Lorg/zwobble/mammoth/internal/xml/XmlWriter;Lorg/zwobble/mammoth/internal/xml/XmlElement;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    .line 12
    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/xml/XmlWriter;->writeStartElement(Lorg/zwobble/mammoth/internal/xml/XmlElement;)V

    return-void
.end method

.method static synthetic access$100(Lorg/zwobble/mammoth/internal/xml/XmlWriter;Lorg/zwobble/mammoth/internal/xml/XmlElement;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    .line 12
    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/xml/XmlWriter;->writeAttributes(Lorg/zwobble/mammoth/internal/xml/XmlElement;)V

    return-void
.end method

.method static synthetic access$200(Lorg/zwobble/mammoth/internal/xml/XmlWriter;Ljava/util/List;)V
    .locals 0

    .line 12
    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/xml/XmlWriter;->writeNodes(Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$300(Lorg/zwobble/mammoth/internal/xml/XmlWriter;)Ljavax/xml/stream/XMLStreamWriter;
    .locals 0

    .line 12
    iget-object p0, p0, Lorg/zwobble/mammoth/internal/xml/XmlWriter;->writer:Ljavax/xml/stream/XMLStreamWriter;

    return-object p0
.end method

.method private static createXmlWriter(Ljava/io/ByteArrayOutputStream;)Ljavax/xml/stream/XMLStreamWriter;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    .line 25
    invoke-static {}, Ljavax/xml/stream/XMLOutputFactory;->newInstance()Ljavax/xml/stream/XMLOutputFactory;

    move-result-object v0

    .line 26
    invoke-virtual {v0, p0}, Ljavax/xml/stream/XMLOutputFactory;->createXMLStreamWriter(Ljava/io/OutputStream;)Ljavax/xml/stream/XMLStreamWriter;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$readName$0(Ljava/lang/String;)Ljava/lang/RuntimeException;
    .locals 3

    .line 125
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Could not find namespace for prefix: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private readName(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlWriter$XmlName;
    .locals 4

    .line 118
    const-string v0, ":"

    const/4 v1, 0x2

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p1

    .line 119
    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v3, :cond_0

    .line 120
    new-instance v0, Lorg/zwobble/mammoth/internal/xml/XmlWriter$XmlName;

    iget-object v3, p0, Lorg/zwobble/mammoth/internal/xml/XmlWriter;->namespaces:Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;

    invoke-virtual {v3}, Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;->defaultNamespace()Ljava/util/Optional;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/zwobble/mammoth/internal/xml/NamespacePrefix;

    aget-object p1, p1, v2

    invoke-direct {v0, v3, p1, v1}, Lorg/zwobble/mammoth/internal/xml/XmlWriter$XmlName;-><init>(Lorg/zwobble/mammoth/internal/xml/NamespacePrefix;Ljava/lang/String;Lorg/zwobble/mammoth/internal/xml/XmlWriter$1;)V

    return-object v0

    .line 122
    :cond_0
    aget-object v0, p1, v2

    .line 123
    aget-object p1, p1, v3

    .line 124
    iget-object v2, p0, Lorg/zwobble/mammoth/internal/xml/XmlWriter;->namespaces:Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;

    invoke-virtual {v2, v0}, Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;->lookupPrefix(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object v2

    new-instance v3, Lorg/zwobble/mammoth/internal/xml/XmlWriter$$ExternalSyntheticLambda0;

    invoke-direct {v3, v0}, Lorg/zwobble/mammoth/internal/xml/XmlWriter$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;)V

    .line 125
    invoke-virtual {v2, v3}, Ljava/util/Optional;->orElseThrow(Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/zwobble/mammoth/internal/xml/NamespacePrefix;

    .line 126
    new-instance v2, Lorg/zwobble/mammoth/internal/xml/XmlWriter$XmlName;

    invoke-direct {v2, v0, p1, v1}, Lorg/zwobble/mammoth/internal/xml/XmlWriter$XmlName;-><init>(Lorg/zwobble/mammoth/internal/xml/NamespacePrefix;Ljava/lang/String;Lorg/zwobble/mammoth/internal/xml/XmlWriter$1;)V

    return-object v2
.end method

.method public static toString(Lorg/zwobble/mammoth/internal/xml/XmlElement;Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;)Ljava/lang/String;
    .locals 3

    .line 15
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 16
    new-instance v1, Lorg/zwobble/mammoth/internal/xml/XmlWriter;

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/xml/XmlWriter;->createXmlWriter(Ljava/io/ByteArrayOutputStream;)Ljavax/xml/stream/XMLStreamWriter;

    move-result-object v2

    invoke-direct {v1, v2, p1}, Lorg/zwobble/mammoth/internal/xml/XmlWriter;-><init>(Ljavax/xml/stream/XMLStreamWriter;Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;)V

    .line 17
    invoke-direct {v1, p0}, Lorg/zwobble/mammoth/internal/xml/XmlWriter;->writeDocument(Lorg/zwobble/mammoth/internal/xml/XmlElement;)V

    .line 18
    new-instance p0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p0, p1, v0}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_0
    .catch Ljavax/xml/stream/XMLStreamException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 20
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method private writeAttribute(Ljava/util/Map$Entry;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    .line 108
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-direct {p0, v0}, Lorg/zwobble/mammoth/internal/xml/XmlWriter;->readName(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlWriter$XmlName;

    move-result-object v0

    .line 109
    invoke-static {v0}, Lorg/zwobble/mammoth/internal/xml/XmlWriter$XmlName;->access$400(Lorg/zwobble/mammoth/internal/xml/XmlWriter$XmlName;)Lorg/zwobble/mammoth/internal/xml/NamespacePrefix;

    move-result-object v1

    invoke-virtual {v1}, Lorg/zwobble/mammoth/internal/xml/NamespacePrefix;->getPrefix()Ljava/util/Optional;

    move-result-object v1

    .line 110
    invoke-virtual {v1}, Ljava/util/Optional;->isPresent()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 111
    iget-object v2, p0, Lorg/zwobble/mammoth/internal/xml/XmlWriter;->writer:Ljavax/xml/stream/XMLStreamWriter;

    invoke-virtual {v1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/xml/XmlWriter$XmlName;->access$400(Lorg/zwobble/mammoth/internal/xml/XmlWriter$XmlName;)Lorg/zwobble/mammoth/internal/xml/NamespacePrefix;

    move-result-object v3

    invoke-virtual {v3}, Lorg/zwobble/mammoth/internal/xml/NamespacePrefix;->getUri()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/xml/XmlWriter$XmlName;->access$500(Lorg/zwobble/mammoth/internal/xml/XmlWriter$XmlName;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-interface {v2, v1, v3, v0, p1}, Ljavax/xml/stream/XMLStreamWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 113
    :cond_0
    iget-object v1, p0, Lorg/zwobble/mammoth/internal/xml/XmlWriter;->writer:Ljavax/xml/stream/XMLStreamWriter;

    invoke-static {v0}, Lorg/zwobble/mammoth/internal/xml/XmlWriter$XmlName;->access$500(Lorg/zwobble/mammoth/internal/xml/XmlWriter$XmlName;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-interface {v1, v0, p1}, Ljavax/xml/stream/XMLStreamWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private writeAttributes(Lorg/zwobble/mammoth/internal/xml/XmlElement;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    .line 102
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getAttributes()Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 103
    invoke-direct {p0, v0}, Lorg/zwobble/mammoth/internal/xml/XmlWriter;->writeAttribute(Ljava/util/Map$Entry;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private writeDocument(Lorg/zwobble/mammoth/internal/xml/XmlElement;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    .line 38
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/xml/XmlWriter;->writer:Ljavax/xml/stream/XMLStreamWriter;

    const-string v1, "UTF-8"

    const-string v2, "1.0"

    invoke-interface {v0, v1, v2}, Ljavax/xml/stream/XMLStreamWriter;->writeStartDocument(Ljava/lang/String;Ljava/lang/String;)V

    .line 39
    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/xml/XmlWriter;->writeStartElement(Lorg/zwobble/mammoth/internal/xml/XmlElement;)V

    .line 40
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/xml/XmlWriter;->namespaces:Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;

    invoke-direct {p0, v0}, Lorg/zwobble/mammoth/internal/xml/XmlWriter;->writeNamespaces(Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;)V

    .line 41
    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/xml/XmlWriter;->writeAttributes(Lorg/zwobble/mammoth/internal/xml/XmlElement;)V

    .line 42
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getChildren()Ljava/util/List;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/xml/XmlWriter;->writeNodes(Ljava/util/List;)V

    .line 43
    iget-object p1, p0, Lorg/zwobble/mammoth/internal/xml/XmlWriter;->writer:Ljavax/xml/stream/XMLStreamWriter;

    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamWriter;->writeEndElement()V

    .line 44
    iget-object p1, p0, Lorg/zwobble/mammoth/internal/xml/XmlWriter;->writer:Ljavax/xml/stream/XMLStreamWriter;

    invoke-interface {p1}, Ljavax/xml/stream/XMLStreamWriter;->writeEndDocument()V

    return-void
.end method

.method private writeNamespaces(Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    .line 81
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/zwobble/mammoth/internal/xml/NamespacePrefix;

    .line 82
    invoke-virtual {v0}, Lorg/zwobble/mammoth/internal/xml/NamespacePrefix;->getPrefix()Ljava/util/Optional;

    move-result-object v1

    .line 83
    invoke-virtual {v1}, Ljava/util/Optional;->isPresent()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 84
    iget-object v2, p0, Lorg/zwobble/mammoth/internal/xml/XmlWriter;->writer:Ljavax/xml/stream/XMLStreamWriter;

    invoke-virtual {v1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0}, Lorg/zwobble/mammoth/internal/xml/NamespacePrefix;->getUri()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v1, v0}, Ljavax/xml/stream/XMLStreamWriter;->writeNamespace(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 86
    :cond_0
    iget-object v1, p0, Lorg/zwobble/mammoth/internal/xml/XmlWriter;->writer:Ljavax/xml/stream/XMLStreamWriter;

    invoke-virtual {v0}, Lorg/zwobble/mammoth/internal/xml/NamespacePrefix;->getUri()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Ljavax/xml/stream/XMLStreamWriter;->writeDefaultNamespace(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private writeNode(Lorg/zwobble/mammoth/internal/xml/XmlNode;)V
    .locals 1

    .line 54
    new-instance v0, Lorg/zwobble/mammoth/internal/xml/XmlWriter$1;

    invoke-direct {v0, p0}, Lorg/zwobble/mammoth/internal/xml/XmlWriter$1;-><init>(Lorg/zwobble/mammoth/internal/xml/XmlWriter;)V

    invoke-interface {p1, v0}, Lorg/zwobble/mammoth/internal/xml/XmlNode;->accept(Lorg/zwobble/mammoth/internal/xml/XmlNodeVisitor;)Ljava/lang/Object;

    return-void
.end method

.method private writeNodes(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/zwobble/mammoth/internal/xml/XmlNode;",
            ">;)V"
        }
    .end annotation

    .line 48
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/zwobble/mammoth/internal/xml/XmlNode;

    .line 49
    invoke-direct {p0, v0}, Lorg/zwobble/mammoth/internal/xml/XmlWriter;->writeNode(Lorg/zwobble/mammoth/internal/xml/XmlNode;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private writeStartElement(Lorg/zwobble/mammoth/internal/xml/XmlElement;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/xml/stream/XMLStreamException;
        }
    .end annotation

    .line 92
    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lorg/zwobble/mammoth/internal/xml/XmlWriter;->readName(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlWriter$XmlName;

    move-result-object p1

    .line 93
    invoke-static {p1}, Lorg/zwobble/mammoth/internal/xml/XmlWriter$XmlName;->access$400(Lorg/zwobble/mammoth/internal/xml/XmlWriter$XmlName;)Lorg/zwobble/mammoth/internal/xml/NamespacePrefix;

    move-result-object v0

    invoke-virtual {v0}, Lorg/zwobble/mammoth/internal/xml/NamespacePrefix;->getPrefix()Ljava/util/Optional;

    move-result-object v0

    .line 94
    invoke-virtual {v0}, Ljava/util/Optional;->isPresent()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 95
    iget-object v1, p0, Lorg/zwobble/mammoth/internal/xml/XmlWriter;->writer:Ljavax/xml/stream/XMLStreamWriter;

    invoke-virtual {v0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {p1}, Lorg/zwobble/mammoth/internal/xml/XmlWriter$XmlName;->access$500(Lorg/zwobble/mammoth/internal/xml/XmlWriter$XmlName;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p1}, Lorg/zwobble/mammoth/internal/xml/XmlWriter$XmlName;->access$400(Lorg/zwobble/mammoth/internal/xml/XmlWriter$XmlName;)Lorg/zwobble/mammoth/internal/xml/NamespacePrefix;

    move-result-object p1

    invoke-virtual {p1}, Lorg/zwobble/mammoth/internal/xml/NamespacePrefix;->getUri()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, v0, v2, p1}, Ljavax/xml/stream/XMLStreamWriter;->writeStartElement(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 97
    :cond_0
    iget-object v0, p0, Lorg/zwobble/mammoth/internal/xml/XmlWriter;->writer:Ljavax/xml/stream/XMLStreamWriter;

    invoke-static {p1}, Lorg/zwobble/mammoth/internal/xml/XmlWriter$XmlName;->access$500(Lorg/zwobble/mammoth/internal/xml/XmlWriter$XmlName;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljavax/xml/stream/XMLStreamWriter;->writeStartElement(Ljava/lang/String;)V

    return-void
.end method
