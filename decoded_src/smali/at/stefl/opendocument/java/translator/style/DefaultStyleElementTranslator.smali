.class public Lat/stefl/opendocument/java/translator/style/DefaultStyleElementTranslator;
.super Lat/stefl/opendocument/java/translator/style/StyleElementTranslator;
.source "DefaultStyleElementTranslator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lat/stefl/opendocument/java/translator/style/StyleElementTranslator<",
        "Lat/stefl/opendocument/java/translator/style/DocumentStyle;",
        ">;"
    }
.end annotation


# static fields
.field private static final DEFAULT_PARENT_ATTRIBUTES:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final DIRECTION_SUFFIXES:[Ljava/lang/String;

.field private static final FAMILY_ATTRIBUTE_NAME:Ljava/lang/String; = "style:family"

.field private static final NAME_ATTRIBUTE_NAME:Ljava/lang/String; = "style:name"

.field private static final PARENT_ATTRIBUTE_NAME:Ljava/lang/String; = "style:parent-style-name"


# instance fields
.field private final attributeTranslatorMap:Lat/stefl/commons/io/StreamableStringMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lat/stefl/commons/io/StreamableStringMap<",
            "Lat/stefl/opendocument/java/translator/style/property/PropertyTranslator;",
            ">;"
        }
    .end annotation
.end field

.field private final parentAttributes:Ljava/util/Set;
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
    .locals 6

    const/4 v0, 0x5

    .line 23
    new-array v0, v0, [Ljava/lang/String;

    const-string v1, ""

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "-top"

    const/4 v3, 0x1

    aput-object v1, v0, v3

    const-string v1, "-right"

    const/4 v4, 0x2

    aput-object v1, v0, v4

    const/4 v1, 0x3

    const-string v5, "-bottom"

    aput-object v5, v0, v1

    const/4 v1, 0x4

    const-string v5, "-left"

    aput-object v5, v0, v1

    sput-object v0, Lat/stefl/opendocument/java/translator/style/DefaultStyleElementTranslator;->DIRECTION_SUFFIXES:[Ljava/lang/String;

    .line 30
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0, v4}, Ljava/util/LinkedHashSet;-><init>(I)V

    new-array v1, v4, [Ljava/lang/String;

    const-string v4, "style:family"

    aput-object v4, v1, v2

    const-string v2, "style:parent-style-name"

    aput-object v2, v1, v3

    .line 31
    invoke-static {v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toCollection(Ljava/util/Collection;[Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    sput-object v0, Lat/stefl/opendocument/java/translator/style/DefaultStyleElementTranslator;->DEFAULT_PARENT_ATTRIBUTES:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 41
    sget-object v0, Lat/stefl/opendocument/java/translator/style/DefaultStyleElementTranslator;->DEFAULT_PARENT_ATTRIBUTES:Ljava/util/Set;

    invoke-direct {p0, v0}, Lat/stefl/opendocument/java/translator/style/DefaultStyleElementTranslator;-><init>(Ljava/util/Set;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/Set;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 44
    invoke-direct {p0}, Lat/stefl/opendocument/java/translator/style/StyleElementTranslator;-><init>()V

    .line 50
    new-instance v0, Lat/stefl/commons/io/StreamableStringMap;

    invoke-direct {v0}, Lat/stefl/commons/io/StreamableStringMap;-><init>()V

    iput-object v0, p0, Lat/stefl/opendocument/java/translator/style/DefaultStyleElementTranslator;->attributeTranslatorMap:Lat/stefl/commons/io/StreamableStringMap;

    .line 45
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0, p1}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lat/stefl/opendocument/java/translator/style/DefaultStyleElementTranslator;->parentAttributes:Ljava/util/Set;

    return-void
.end method

.method private static getToAttributeNameByColon(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/16 v0, 0x3a

    .line 35
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    return-object p0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    .line 37
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public addDirectionPropertyTranslator(Ljava/lang/String;)V
    .locals 1

    .line 78
    invoke-static {p1}, Lat/stefl/opendocument/java/translator/style/DefaultStyleElementTranslator;->getToAttributeNameByColon(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 77
    invoke-virtual {p0, p1, v0}, Lat/stefl/opendocument/java/translator/style/DefaultStyleElementTranslator;->addDirectionPropertyTranslator(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public addDirectionPropertyTranslator(Ljava/lang/String;Lat/stefl/opendocument/java/translator/style/property/PropertyTranslator;)V
    .locals 5

    .line 71
    sget-object v0, Lat/stefl/opendocument/java/translator/style/DefaultStyleElementTranslator;->DIRECTION_SUFFIXES:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 72
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3, p2}, Lat/stefl/opendocument/java/translator/style/DefaultStyleElementTranslator;->addPropertyTranslator(Ljava/lang/String;Lat/stefl/opendocument/java/translator/style/property/PropertyTranslator;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public addDirectionPropertyTranslator(Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    .line 82
    sget-object v0, Lat/stefl/opendocument/java/translator/style/DefaultStyleElementTranslator;->DIRECTION_SUFFIXES:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 83
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v4, v3}, Lat/stefl/opendocument/java/translator/style/DefaultStyleElementTranslator;->addPropertyTranslator(Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public addParentAttribute(Ljava/lang/String;)V
    .locals 1

    .line 89
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/style/DefaultStyleElementTranslator;->parentAttributes:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addPropertyTranslator(Ljava/lang/String;)V
    .locals 1

    .line 53
    invoke-static {p1}, Lat/stefl/opendocument/java/translator/style/DefaultStyleElementTranslator;->getToAttributeNameByColon(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lat/stefl/opendocument/java/translator/style/DefaultStyleElementTranslator;->addPropertyTranslator(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public addPropertyTranslator(Ljava/lang/String;Lat/stefl/opendocument/java/translator/style/property/PropertyTranslator;)V
    .locals 1

    .line 63
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 64
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 66
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/style/DefaultStyleElementTranslator;->attributeTranslatorMap:Lat/stefl/commons/io/StreamableStringMap;

    invoke-virtual {v0, p1, p2}, Lat/stefl/commons/io/StreamableStringMap;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public addPropertyTranslator(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 57
    new-instance v0, Lat/stefl/opendocument/java/translator/style/property/StaticGeneralPropertyTranslator;

    invoke-direct {v0, p2}, Lat/stefl/opendocument/java/translator/style/property/StaticGeneralPropertyTranslator;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1, v0}, Lat/stefl/opendocument/java/translator/style/DefaultStyleElementTranslator;->addPropertyTranslator(Ljava/lang/String;Lat/stefl/opendocument/java/translator/style/property/PropertyTranslator;)V

    return-void
.end method

.method protected getParentStyles(Ljava/util/Map;)Ljava/util/Set;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 115
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 116
    iget-object v1, p0, Lat/stefl/opendocument/java/translator/style/DefaultStyleElementTranslator;->parentAttributes:Ljava/util/Set;

    invoke-static {p1, v1, v0}, Lat/stefl/commons/util/collection/CollectionUtil;->getNotNull(Ljava/util/Map;Ljava/util/Collection;Ljava/util/Collection;)V

    return-object v0
.end method

.method protected getStyleName(Ljava/util/Map;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 107
    const-string v0, "style:name"

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 108
    const-string v1, "style:family"

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-nez v0, :cond_0

    return-object p1

    :cond_0
    return-object v0
.end method

.method public removeDirectionPropertyTranslator(Ljava/lang/String;)V
    .locals 5

    .line 97
    sget-object v0, Lat/stefl/opendocument/java/translator/style/DefaultStyleElementTranslator;->DIRECTION_SUFFIXES:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 98
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lat/stefl/opendocument/java/translator/style/DefaultStyleElementTranslator;->removePropertyTranslator(Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public removeParentAttribute(Ljava/lang/String;)V
    .locals 1

    .line 103
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/style/DefaultStyleElementTranslator;->parentAttributes:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public removePropertyTranslator(Ljava/lang/String;)V
    .locals 1

    .line 93
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/style/DefaultStyleElementTranslator;->attributeTranslatorMap:Lat/stefl/commons/io/StreamableStringMap;

    invoke-virtual {v0, p1}, Lat/stefl/commons/io/StreamableStringMap;->remove(Ljava/lang/String;)Ljava/lang/Object;

    return-void
.end method

.method public translate(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/opendocument/java/translator/style/DocumentStyle;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 123
    invoke-static {p1}, Lat/stefl/commons/lwxml/LWXMLUtil;->parseAllAttributes(Lat/stefl/commons/lwxml/reader/LWXMLReader;)Ljava/util/Map;

    move-result-object v0

    .line 125
    invoke-virtual {p0, v0}, Lat/stefl/opendocument/java/translator/style/DefaultStyleElementTranslator;->getStyleName(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 127
    :cond_0
    invoke-virtual {p0, v0}, Lat/stefl/opendocument/java/translator/style/DefaultStyleElementTranslator;->getParentStyles(Ljava/util/Map;)Ljava/util/Set;

    move-result-object v0

    .line 128
    invoke-virtual {p2, v1, v0}, Lat/stefl/opendocument/java/translator/style/DocumentStyle;->addStyleInheritance(Ljava/lang/String;Ljava/util/Set;)V

    .line 130
    invoke-virtual {p2, v1}, Lat/stefl/opendocument/java/translator/style/DocumentStyle;->writeClass(Ljava/lang/String;)V

    .line 134
    :cond_1
    :goto_0
    invoke-virtual {p1}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    .line 136
    sget-object v1, Lat/stefl/opendocument/java/translator/style/DefaultStyleElementTranslator$1;->$SwitchMap$at$stefl$commons$lwxml$LWXMLEvent:[I

    invoke-virtual {v0}, Lat/stefl/commons/lwxml/LWXMLEvent;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2

    goto :goto_0

    :cond_2
    :goto_1
    return-void

    .line 138
    :cond_3
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/style/DefaultStyleElementTranslator;->attributeTranslatorMap:Lat/stefl/commons/io/StreamableStringMap;

    .line 139
    invoke-virtual {v0, p1}, Lat/stefl/commons/io/StreamableStringMap;->match(Ljava/io/Reader;)Lat/stefl/commons/util/collection/OrderedPair;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 142
    invoke-virtual {v0}, Lat/stefl/commons/util/collection/OrderedPair;->getElement1()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 143
    invoke-virtual {v0}, Lat/stefl/commons/util/collection/OrderedPair;->getElement2()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lat/stefl/opendocument/java/translator/style/property/PropertyTranslator;

    .line 145
    invoke-virtual {p1}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readFollowingValue()Ljava/lang/String;

    move-result-object v2

    .line 146
    invoke-interface {v0, v1, v2}, Lat/stefl/opendocument/java/translator/style/property/PropertyTranslator;->translate(Ljava/lang/String;Ljava/lang/String;)Lat/stefl/opendocument/java/css/StyleProperty;

    move-result-object v0

    if-nez v0, :cond_4

    goto :goto_0

    .line 149
    :cond_4
    invoke-virtual {p2, v0}, Lat/stefl/opendocument/java/translator/style/DocumentStyle;->writeProperty(Lat/stefl/opendocument/java/css/StyleProperty;)V

    goto :goto_0
.end method
