.class public Lorg/zwobble/mammoth/internal/docx/EmbeddedStyleMap;
.super Ljava/lang/Object;
.source "EmbeddedStyleMap.java"


# static fields
.field private static final ABSOLUTE_STYLE_MAP_PATH:Ljava/lang/String; = "/mammoth/style-map"

.field public static final CONTENT_TYPES_NAMESPACES:Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;

.field private static final CONTENT_TYPES_PATH:Ljava/lang/String; = "[Content_Types].xml"

.field public static final RELATIONSHIPS_NAMESPACES:Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;

.field private static final RELATIONSHIPS_PATH:Ljava/lang/String; = "word/_rels/document.xml.rels"

.field private static final STYLE_MAP_PATH:Ljava/lang/String; = "mammoth/style-map"


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 26
    invoke-static {}, Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;->builder()Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes$Builder;

    move-result-object v0

    const-string v1, "http://schemas.openxmlformats.org/package/2006/relationships"

    .line 27
    invoke-virtual {v0, v1}, Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes$Builder;->defaultPrefix(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes$Builder;

    move-result-object v0

    .line 28
    invoke-virtual {v0}, Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes$Builder;->build()Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;

    move-result-object v0

    sput-object v0, Lorg/zwobble/mammoth/internal/docx/EmbeddedStyleMap;->RELATIONSHIPS_NAMESPACES:Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;

    .line 30
    invoke-static {}, Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;->builder()Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes$Builder;

    move-result-object v0

    const-string v1, "http://schemas.openxmlformats.org/package/2006/content-types"

    .line 31
    invoke-virtual {v0, v1}, Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes$Builder;->defaultPrefix(Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes$Builder;

    move-result-object v0

    .line 32
    invoke-virtual {v0}, Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes$Builder;->build()Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;

    move-result-object v0

    sput-object v0, Lorg/zwobble/mammoth/internal/docx/EmbeddedStyleMap;->CONTENT_TYPES_NAMESPACES:Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static embedStyleMap(Lorg/zwobble/mammoth/internal/archives/MutableArchive;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 39
    const-string v0, "mammoth/style-map"

    invoke-interface {p0, v0, p1}, Lorg/zwobble/mammoth/internal/archives/MutableArchive;->writeEntry(Ljava/lang/String;Ljava/lang/String;)V

    .line 40
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/docx/EmbeddedStyleMap;->updateRelationships(Lorg/zwobble/mammoth/internal/archives/MutableArchive;)V

    .line 41
    invoke-static {p0}, Lorg/zwobble/mammoth/internal/docx/EmbeddedStyleMap;->updateContentTypes(Lorg/zwobble/mammoth/internal/archives/MutableArchive;)V

    return-void
.end method

.method static synthetic lambda$updateOrAddElement$0(Lorg/zwobble/mammoth/internal/xml/XmlElement;Ljava/lang/String;Lorg/zwobble/mammoth/internal/xml/XmlElement;)Ljava/lang/Boolean;
    .locals 2

    .line 71
    invoke-virtual {p2}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 72
    invoke-virtual {p2, p1}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getAttributeOrNone(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object p2

    invoke-virtual {p0, p1}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getAttributeOrNone(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/util/Optional;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 71
    :goto_0
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$updateOrAddElement$1(Lorg/zwobble/mammoth/internal/xml/XmlElement;Ljava/lang/String;Lorg/zwobble/mammoth/internal/xml/XmlNode;)Z
    .locals 1

    .line 74
    const-class v0, Lorg/zwobble/mammoth/internal/xml/XmlElement;

    .line 69
    invoke-static {v0, p2}, Lorg/zwobble/mammoth/internal/util/Casts;->tryCast(Ljava/lang/Class;Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p2

    new-instance v0, Lorg/zwobble/mammoth/internal/docx/EmbeddedStyleMap$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Lorg/zwobble/mammoth/internal/docx/EmbeddedStyleMap$$ExternalSyntheticLambda1;-><init>(Lorg/zwobble/mammoth/internal/xml/XmlElement;Ljava/lang/String;)V

    .line 70
    invoke-virtual {p2, v0}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p0

    const/4 p1, 0x0

    .line 74
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public static readStyleMap(Lorg/zwobble/mammoth/internal/archives/Archive;)Ljava/util/Optional;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/zwobble/mammoth/internal/archives/Archive;",
            ")",
            "Ljava/util/Optional<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 35
    const-string v0, "mammoth/style-map"

    invoke-interface {p0, v0}, Lorg/zwobble/mammoth/internal/archives/Archive;->tryGetInputStream(Ljava/lang/String;)Ljava/util/Optional;

    move-result-object p0

    new-instance v0, Lorg/zwobble/mammoth/internal/docx/EmbeddedStyleMap$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lorg/zwobble/mammoth/internal/docx/EmbeddedStyleMap$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {p0, v0}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object p0

    return-object p0
.end method

.method private static updateContentTypes(Lorg/zwobble/mammoth/internal/archives/MutableArchive;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 57
    new-instance v0, Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser;

    sget-object v1, Lorg/zwobble/mammoth/internal/docx/EmbeddedStyleMap;->CONTENT_TYPES_NAMESPACES:Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;

    invoke-direct {v0, v1}, Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser;-><init>(Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;)V

    .line 58
    const-string v2, "[Content_Types].xml"

    invoke-static {p0, v2}, Lorg/zwobble/mammoth/internal/archives/Archives;->getInputStream(Lorg/zwobble/mammoth/internal/archives/Archive;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3

    invoke-virtual {v0, v3}, Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser;->parseStream(Ljava/io/InputStream;)Lorg/zwobble/mammoth/internal/xml/XmlElement;

    move-result-object v0

    .line 59
    const-string v3, "ContentType"

    const-string v4, "text/prs.mammoth.style-map"

    const-string v5, "PartName"

    const-string v6, "/mammoth/style-map"

    invoke-static {v5, v6, v3, v4}, Lorg/zwobble/mammoth/internal/util/Maps;->map(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v3

    const-string v4, "Override"

    invoke-static {v4, v3}, Lorg/zwobble/mammoth/internal/xml/XmlNodes;->element(Ljava/lang/String;Ljava/util/Map;)Lorg/zwobble/mammoth/internal/xml/XmlElement;

    move-result-object v3

    .line 63
    invoke-static {v0, v3, v5}, Lorg/zwobble/mammoth/internal/docx/EmbeddedStyleMap;->updateOrAddElement(Lorg/zwobble/mammoth/internal/xml/XmlElement;Lorg/zwobble/mammoth/internal/xml/XmlElement;Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlElement;

    move-result-object v0

    .line 64
    invoke-static {v0, v1}, Lorg/zwobble/mammoth/internal/xml/XmlWriter;->toString(Lorg/zwobble/mammoth/internal/xml/XmlElement;Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v2, v0}, Lorg/zwobble/mammoth/internal/archives/MutableArchive;->writeEntry(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static updateOrAddElement(Lorg/zwobble/mammoth/internal/xml/XmlElement;Lorg/zwobble/mammoth/internal/xml/XmlElement;Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlElement;
    .locals 2

    .line 68
    invoke-virtual {p0}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getChildren()Ljava/util/List;

    move-result-object v0

    new-instance v1, Lorg/zwobble/mammoth/internal/docx/EmbeddedStyleMap$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1, p2}, Lorg/zwobble/mammoth/internal/docx/EmbeddedStyleMap$$ExternalSyntheticLambda0;-><init>(Lorg/zwobble/mammoth/internal/xml/XmlElement;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lorg/zwobble/mammoth/internal/util/Iterables;->findIndex(Ljava/lang/Iterable;Ljava/util/function/Predicate;)Ljava/util/OptionalInt;

    move-result-object p2

    .line 76
    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {p0}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getChildren()Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 78
    invoke-virtual {p2}, Ljava/util/OptionalInt;->isPresent()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 79
    invoke-virtual {p2}, Ljava/util/OptionalInt;->getAsInt()I

    move-result p2

    invoke-interface {v0, p2, p1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 81
    :cond_0
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 83
    :goto_0
    new-instance p1, Lorg/zwobble/mammoth/internal/xml/XmlElement;

    invoke-virtual {p0}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0}, Lorg/zwobble/mammoth/internal/xml/XmlElement;->getAttributes()Ljava/util/Map;

    move-result-object p0

    invoke-direct {p1, p2, p0, v0}, Lorg/zwobble/mammoth/internal/xml/XmlElement;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/util/List;)V

    return-object p1
.end method

.method private static updateRelationships(Lorg/zwobble/mammoth/internal/archives/MutableArchive;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 45
    new-instance v0, Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser;

    sget-object v1, Lorg/zwobble/mammoth/internal/docx/EmbeddedStyleMap;->RELATIONSHIPS_NAMESPACES:Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;

    invoke-direct {v0, v1}, Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser;-><init>(Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;)V

    .line 46
    const-string v2, "word/_rels/document.xml.rels"

    invoke-static {p0, v2}, Lorg/zwobble/mammoth/internal/archives/Archives;->getInputStream(Lorg/zwobble/mammoth/internal/archives/Archive;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3

    invoke-virtual {v0, v3}, Lorg/zwobble/mammoth/internal/xml/parsing/XmlParser;->parseStream(Ljava/io/InputStream;)Lorg/zwobble/mammoth/internal/xml/XmlElement;

    move-result-object v0

    .line 47
    const-string v7, "Target"

    const-string v8, "/mammoth/style-map"

    const-string v3, "Id"

    const-string v4, "rMammothStyleMap"

    const-string v5, "Type"

    const-string v6, "http://schemas.zwobble.org/mammoth/style-map"

    invoke-static/range {v3 .. v8}, Lorg/zwobble/mammoth/internal/util/Maps;->map(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v3

    const-string v4, "Relationship"

    invoke-static {v4, v3}, Lorg/zwobble/mammoth/internal/xml/XmlNodes;->element(Ljava/lang/String;Ljava/util/Map;)Lorg/zwobble/mammoth/internal/xml/XmlElement;

    move-result-object v3

    .line 52
    const-string v4, "Id"

    invoke-static {v0, v3, v4}, Lorg/zwobble/mammoth/internal/docx/EmbeddedStyleMap;->updateOrAddElement(Lorg/zwobble/mammoth/internal/xml/XmlElement;Lorg/zwobble/mammoth/internal/xml/XmlElement;Ljava/lang/String;)Lorg/zwobble/mammoth/internal/xml/XmlElement;

    move-result-object v0

    .line 53
    invoke-static {v0, v1}, Lorg/zwobble/mammoth/internal/xml/XmlWriter;->toString(Lorg/zwobble/mammoth/internal/xml/XmlElement;Lorg/zwobble/mammoth/internal/xml/NamespacePrefixes;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v2, v0}, Lorg/zwobble/mammoth/internal/archives/MutableArchive;->writeEntry(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
