.class public abstract Lat/stefl/commons/lwxml/translator/LWXMLDefaultElementTranslator;
.super Ljava/lang/Object;
.source "LWXMLDefaultElementTranslator.java"

# interfaces
.implements Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<C:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator<",
        "Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;",
        "Lat/stefl/commons/lwxml/writer/LWXMLWriter;",
        "TC;>;"
    }
.end annotation


# instance fields
.field private final attributeTranslatorMap:Lat/stefl/commons/io/StreamableStringMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lat/stefl/commons/io/StreamableStringMap<",
            "Lat/stefl/commons/lwxml/translator/LWXMLSimpleAttributeTranslator<",
            "-TC;>;>;"
        }
    .end annotation
.end field

.field private final complexAttributeTranslatorMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lat/stefl/commons/lwxml/translator/LWXMLComplexAttributeTranslator<",
            "-TC;>;[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final currentParsedAttributes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final newAttributes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final parseAttributes:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    new-instance v0, Lat/stefl/commons/io/StreamableStringMap;

    invoke-direct {v0}, Lat/stefl/commons/io/StreamableStringMap;-><init>()V

    iput-object v0, p0, Lat/stefl/commons/lwxml/translator/LWXMLDefaultElementTranslator;->attributeTranslatorMap:Lat/stefl/commons/io/StreamableStringMap;

    .line 22
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lat/stefl/commons/lwxml/translator/LWXMLDefaultElementTranslator;->complexAttributeTranslatorMap:Ljava/util/Map;

    .line 24
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lat/stefl/commons/lwxml/translator/LWXMLDefaultElementTranslator;->parseAttributes:Ljava/util/Set;

    .line 25
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lat/stefl/commons/lwxml/translator/LWXMLDefaultElementTranslator;->currentParsedAttributes:Ljava/util/Map;

    .line 27
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lat/stefl/commons/lwxml/translator/LWXMLDefaultElementTranslator;->newAttributes:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public addAttributeTranslator(Ljava/lang/String;Lat/stefl/commons/lwxml/translator/LWXMLSimpleAttributeTranslator;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lat/stefl/commons/lwxml/translator/LWXMLSimpleAttributeTranslator<",
            "-TC;>;)Z"
        }
    .end annotation

    .line 44
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 45
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 47
    iget-object v0, p0, Lat/stefl/commons/lwxml/translator/LWXMLDefaultElementTranslator;->attributeTranslatorMap:Lat/stefl/commons/io/StreamableStringMap;

    invoke-virtual {v0, p1, p2}, Lat/stefl/commons/io/StreamableStringMap;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x1

    return p1
.end method

.method public addAttributeTranslator(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1

    .line 38
    new-instance v0, Lat/stefl/commons/lwxml/translator/LWXMLStaticAttributeTranslator;

    invoke-direct {v0, p2}, Lat/stefl/commons/lwxml/translator/LWXMLStaticAttributeTranslator;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1, v0}, Lat/stefl/commons/lwxml/translator/LWXMLDefaultElementTranslator;->addAttributeTranslator(Ljava/lang/String;Lat/stefl/commons/lwxml/translator/LWXMLSimpleAttributeTranslator;)Z

    move-result p1

    return p1
.end method

.method public varargs addComplexAttributeTranslator(Lat/stefl/commons/lwxml/translator/LWXMLComplexAttributeTranslator;[Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lat/stefl/commons/lwxml/translator/LWXMLComplexAttributeTranslator<",
            "-TC;>;[",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 54
    iget-object v0, p0, Lat/stefl/commons/lwxml/translator/LWXMLDefaultElementTranslator;->complexAttributeTranslatorMap:Ljava/util/Map;

    invoke-virtual {p2}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    array-length p1, p2

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p1, :cond_0

    aget-object v1, p2, v0

    .line 57
    invoke-virtual {p0, v1}, Lat/stefl/commons/lwxml/translator/LWXMLDefaultElementTranslator;->addParseAttribute(Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public addNewAttribute(Lat/stefl/commons/lwxml/LWXMLAttribute;)V
    .locals 2

    .line 69
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 71
    iget-object v0, p0, Lat/stefl/commons/lwxml/translator/LWXMLDefaultElementTranslator;->newAttributes:Ljava/util/Map;

    invoke-virtual {p1}, Lat/stefl/commons/lwxml/LWXMLAttribute;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lat/stefl/commons/lwxml/LWXMLAttribute;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public addNewAttribute(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 75
    new-instance v0, Lat/stefl/commons/lwxml/LWXMLAttribute;

    invoke-direct {v0, p1, p2}, Lat/stefl/commons/lwxml/LWXMLAttribute;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lat/stefl/commons/lwxml/translator/LWXMLDefaultElementTranslator;->addNewAttribute(Lat/stefl/commons/lwxml/LWXMLAttribute;)V

    return-void
.end method

.method public addParseAttribute(Ljava/lang/String;)V
    .locals 2

    .line 61
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 63
    iget-object v0, p0, Lat/stefl/commons/lwxml/translator/LWXMLDefaultElementTranslator;->parseAttributes:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 64
    iget-object v0, p0, Lat/stefl/commons/lwxml/translator/LWXMLDefaultElementTranslator;->attributeTranslatorMap:Lat/stefl/commons/io/StreamableStringMap;

    invoke-virtual {v0, p1}, Lat/stefl/commons/io/StreamableStringMap;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lat/stefl/commons/lwxml/translator/LWXMLDefaultElementTranslator;->attributeTranslatorMap:Lat/stefl/commons/io/StreamableStringMap;

    const/4 v1, 0x0

    .line 65
    invoke-virtual {v0, p1, v1}, Lat/stefl/commons/io/StreamableStringMap;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public getCurrentParsedAttribute(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 34
    iget-object v0, p0, Lat/stefl/commons/lwxml/translator/LWXMLDefaultElementTranslator;->currentParsedAttributes:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method public getCurrentParsedAttributes()Ljava/util/Map;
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

    .line 30
    iget-object v0, p0, Lat/stefl/commons/lwxml/translator/LWXMLDefaultElementTranslator;->currentParsedAttributes:Ljava/util/Map;

    return-object v0
.end method

.method public removeAttributeTranslator(Ljava/lang/String;)V
    .locals 1

    .line 79
    iget-object v0, p0, Lat/stefl/commons/lwxml/translator/LWXMLDefaultElementTranslator;->attributeTranslatorMap:Lat/stefl/commons/io/StreamableStringMap;

    invoke-virtual {v0, p1}, Lat/stefl/commons/io/StreamableStringMap;->remove(Ljava/lang/String;)Ljava/lang/Object;

    return-void
.end method

.method public removeNewAttribute(Ljava/lang/String;)V
    .locals 1

    .line 87
    iget-object v0, p0, Lat/stefl/commons/lwxml/translator/LWXMLDefaultElementTranslator;->newAttributes:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public removeParseAttribute(Ljava/lang/String;)V
    .locals 1

    .line 83
    iget-object v0, p0, Lat/stefl/commons/lwxml/translator/LWXMLDefaultElementTranslator;->parseAttributes:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public final translate(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;",
            "Lat/stefl/commons/lwxml/writer/LWXMLWriter;",
            "TC;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 93
    invoke-virtual {p1}, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    .line 95
    sget-object v1, Lat/stefl/commons/lwxml/translator/LWXMLDefaultElementTranslator$1;->$SwitchMap$at$stefl$commons$lwxml$LWXMLEvent:[I

    invoke-virtual {v0}, Lat/stefl/commons/lwxml/LWXMLEvent;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x1

    if-eq v1, v2, :cond_2

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1

    const/4 v2, 0x3

    if-ne v1, v2, :cond_0

    goto :goto_0

    .line 108
    :cond_0
    new-instance p1, Lat/stefl/commons/lwxml/LWXMLIllegalEventException;

    invoke-direct {p1, v0}, Lat/stefl/commons/lwxml/LWXMLIllegalEventException;-><init>(Lat/stefl/commons/lwxml/LWXMLEvent;)V

    throw p1

    .line 105
    :cond_1
    :goto_0
    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/commons/lwxml/translator/LWXMLDefaultElementTranslator;->translateEndElement(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    return-void

    .line 97
    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/commons/lwxml/translator/LWXMLDefaultElementTranslator;->translateStartElement(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    .line 98
    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/commons/lwxml/translator/LWXMLDefaultElementTranslator;->translateAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    .line 99
    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/commons/lwxml/translator/LWXMLDefaultElementTranslator;->translateEndAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    .line 100
    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/commons/lwxml/translator/LWXMLDefaultElementTranslator;->translateChildren(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    .line 101
    iget-object p1, p0, Lat/stefl/commons/lwxml/translator/LWXMLDefaultElementTranslator;->currentParsedAttributes:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public bridge synthetic translate(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 18
    check-cast p1, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/commons/lwxml/translator/LWXMLDefaultElementTranslator;->translate(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    return-void
.end method

.method public translateAttribute(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;",
            "Lat/stefl/commons/lwxml/writer/LWXMLWriter;",
            "TC;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 119
    iget-object v0, p0, Lat/stefl/commons/lwxml/translator/LWXMLDefaultElementTranslator;->attributeTranslatorMap:Lat/stefl/commons/io/StreamableStringMap;

    .line 120
    invoke-virtual {v0, p1}, Lat/stefl/commons/io/StreamableStringMap;->match(Ljava/io/Reader;)Lat/stefl/commons/util/collection/OrderedPair;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 123
    :cond_0
    invoke-virtual {v0}, Lat/stefl/commons/util/collection/OrderedPair;->getElement1()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 124
    invoke-virtual {p1}, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->readFollowingValue()Ljava/lang/String;

    move-result-object p1

    .line 126
    iget-object v2, p0, Lat/stefl/commons/lwxml/translator/LWXMLDefaultElementTranslator;->parseAttributes:Ljava/util/Set;

    invoke-interface {v2, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lat/stefl/commons/lwxml/translator/LWXMLDefaultElementTranslator;->currentParsedAttributes:Ljava/util/Map;

    .line 127
    invoke-interface {v2, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 130
    :cond_1
    invoke-virtual {v0}, Lat/stefl/commons/util/collection/OrderedPair;->getElement2()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lat/stefl/commons/lwxml/translator/LWXMLSimpleAttributeTranslator;

    if-nez v0, :cond_2

    :goto_0
    return-void

    .line 132
    :cond_2
    new-instance v2, Lat/stefl/commons/lwxml/LWXMLAttribute;

    invoke-direct {v2, v1, p1}, Lat/stefl/commons/lwxml/LWXMLAttribute;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v2, p2, p3}, Lat/stefl/commons/lwxml/translator/LWXMLSimpleAttributeTranslator;->translate(Lat/stefl/commons/lwxml/LWXMLAttribute;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    return-void
.end method

.method public bridge synthetic translateAttribute(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 18
    check-cast p1, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/commons/lwxml/translator/LWXMLDefaultElementTranslator;->translateAttribute(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    return-void
.end method

.method public translateAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;",
            "Lat/stefl/commons/lwxml/writer/LWXMLWriter;",
            "TC;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 139
    iget-object v0, p0, Lat/stefl/commons/lwxml/translator/LWXMLDefaultElementTranslator;->newAttributes:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 140
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p2, v2, v1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 144
    :cond_0
    :goto_1
    invoke-virtual {p1}, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    .line 146
    sget-object v1, Lat/stefl/commons/lwxml/translator/LWXMLDefaultElementTranslator$1;->$SwitchMap$at$stefl$commons$lwxml$LWXMLEvent:[I

    invoke-virtual {v0}, Lat/stefl/commons/lwxml/LWXMLEvent;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x4

    if-eq v1, v2, :cond_5

    const/4 v2, 0x5

    if-eq v1, v2, :cond_0

    const/4 p1, 0x6

    if-ne v1, p1, :cond_4

    .line 158
    iget-object p1, p0, Lat/stefl/commons/lwxml/translator/LWXMLDefaultElementTranslator;->complexAttributeTranslatorMap:Ljava/util/Map;

    .line 159
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    .line 158
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 161
    new-instance v1, Ljava/util/HashMap;

    .line 162
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    array-length v2, v2

    invoke-direct {v1, v2}, Ljava/util/HashMap;-><init>(I)V

    .line 164
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    array-length v3, v2

    const/4 v4, 0x0

    :goto_3
    if-ge v4, v3, :cond_2

    aget-object v5, v2, v4

    .line 165
    iget-object v6, p0, Lat/stefl/commons/lwxml/translator/LWXMLDefaultElementTranslator;->currentParsedAttributes:Ljava/util/Map;

    invoke-interface {v6, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    if-nez v6, :cond_1

    goto :goto_4

    .line 167
    :cond_1
    invoke-interface {v1, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 170
    :cond_2
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lat/stefl/commons/lwxml/translator/LWXMLComplexAttributeTranslator;

    invoke-interface {v0, v1, p2, p3}, Lat/stefl/commons/lwxml/translator/LWXMLComplexAttributeTranslator;->translate(Ljava/util/Map;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    goto :goto_2

    :cond_3
    return-void

    .line 154
    :cond_4
    new-instance p1, Lat/stefl/commons/lwxml/LWXMLIllegalEventException;

    invoke-direct {p1, v0}, Lat/stefl/commons/lwxml/LWXMLIllegalEventException;-><init>(Lat/stefl/commons/lwxml/LWXMLEvent;)V

    throw p1

    .line 148
    :cond_5
    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/commons/lwxml/translator/LWXMLDefaultElementTranslator;->translateAttribute(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    goto :goto_1
.end method

.method public bridge synthetic translateAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 18
    check-cast p1, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/commons/lwxml/translator/LWXMLDefaultElementTranslator;->translateAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    return-void
.end method

.method public translateChildren(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;",
            "Lat/stefl/commons/lwxml/writer/LWXMLWriter;",
            "TC;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public bridge synthetic translateChildren(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 18
    check-cast p1, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/commons/lwxml/translator/LWXMLDefaultElementTranslator;->translateChildren(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    return-void
.end method

.method public translateContent(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;",
            "Lat/stefl/commons/lwxml/writer/LWXMLWriter;",
            "TC;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 187
    sget-object p3, Lat/stefl/commons/lwxml/LWXMLEvent;->CHARACTERS:Lat/stefl/commons/lwxml/LWXMLEvent;

    invoke-virtual {p2, p3}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeEvent(Lat/stefl/commons/lwxml/LWXMLEvent;)V

    .line 188
    invoke-virtual {p2, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->write(Ljava/io/Reader;)I

    return-void
.end method

.method public bridge synthetic translateContent(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 18
    check-cast p1, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/commons/lwxml/translator/LWXMLDefaultElementTranslator;->translateContent(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    return-void
.end method

.method public translateEndAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;",
            "Lat/stefl/commons/lwxml/writer/LWXMLWriter;",
            "TC;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 177
    sget-object p1, Lat/stefl/commons/lwxml/LWXMLEvent;->END_ATTRIBUTE_LIST:Lat/stefl/commons/lwxml/LWXMLEvent;

    invoke-virtual {p2, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeEvent(Lat/stefl/commons/lwxml/LWXMLEvent;)V

    return-void
.end method

.method public bridge synthetic translateEndAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 18
    check-cast p1, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/commons/lwxml/translator/LWXMLDefaultElementTranslator;->translateEndAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    return-void
.end method

.method public abstract translateEndElement(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;",
            "Lat/stefl/commons/lwxml/writer/LWXMLWriter;",
            "TC;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public bridge synthetic translateEndElement(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 18
    check-cast p1, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/commons/lwxml/translator/LWXMLDefaultElementTranslator;->translateEndElement(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    return-void
.end method

.method public abstract translateStartElement(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;",
            "Lat/stefl/commons/lwxml/writer/LWXMLWriter;",
            "TC;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public bridge synthetic translateStartElement(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 18
    check-cast p1, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/commons/lwxml/translator/LWXMLDefaultElementTranslator;->translateStartElement(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    return-void
.end method
