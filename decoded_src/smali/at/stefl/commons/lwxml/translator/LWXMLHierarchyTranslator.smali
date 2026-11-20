.class public Lat/stefl/commons/lwxml/translator/LWXMLHierarchyTranslator;
.super Ljava/lang/Object;
.source "LWXMLHierarchyTranslator.java"

# interfaces
.implements Lat/stefl/commons/lwxml/translator/LWXMLTranslator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<C:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lat/stefl/commons/lwxml/translator/LWXMLTranslator<",
        "Lat/stefl/commons/lwxml/reader/LWXMLReader;",
        "Lat/stefl/commons/lwxml/writer/LWXMLWriter;",
        "TC;>;"
    }
.end annotation


# instance fields
.field private elementTranslators:Lat/stefl/commons/io/StreamableStringMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lat/stefl/commons/io/StreamableStringMap<",
            "Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator<",
            "-",
            "Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;",
            "-",
            "Lat/stefl/commons/lwxml/writer/LWXMLWriter;",
            "-TC;>;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    new-instance v0, Lat/stefl/commons/io/StreamableStringMap;

    invoke-direct {v0}, Lat/stefl/commons/io/StreamableStringMap;-><init>()V

    iput-object v0, p0, Lat/stefl/commons/lwxml/translator/LWXMLHierarchyTranslator;->elementTranslators:Lat/stefl/commons/io/StreamableStringMap;

    return-void
.end method


# virtual methods
.method public addElementTranslator(Ljava/lang/String;Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator<",
            "-",
            "Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;",
            "-",
            "Lat/stefl/commons/lwxml/writer/LWXMLWriter;",
            "-TC;>;)V"
        }
    .end annotation

    .line 24
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 25
    iget-object v0, p0, Lat/stefl/commons/lwxml/translator/LWXMLHierarchyTranslator;->elementTranslators:Lat/stefl/commons/io/StreamableStringMap;

    invoke-virtual {v0, p1, p2}, Lat/stefl/commons/io/StreamableStringMap;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public addElementTranslator(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 29
    new-instance v0, Lat/stefl/commons/lwxml/translator/LWXMLElementReplacement;

    invoke-direct {v0, p2}, Lat/stefl/commons/lwxml/translator/LWXMLElementReplacement;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1, v0}, Lat/stefl/commons/lwxml/translator/LWXMLHierarchyTranslator;->addElementTranslator(Ljava/lang/String;Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;)V

    return-void
.end method

.method public elementTranslators()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator<",
            "-",
            "Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;",
            "-",
            "Lat/stefl/commons/lwxml/writer/LWXMLWriter;",
            "-TC;>;>;"
        }
    .end annotation

    .line 38
    iget-object v0, p0, Lat/stefl/commons/lwxml/translator/LWXMLHierarchyTranslator;->elementTranslators:Lat/stefl/commons/io/StreamableStringMap;

    invoke-virtual {v0}, Lat/stefl/commons/io/StreamableStringMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableCollection(Ljava/util/Collection;)Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method

.method public removeElementTranslator(Ljava/lang/String;)V
    .locals 1

    .line 34
    iget-object v0, p0, Lat/stefl/commons/lwxml/translator/LWXMLHierarchyTranslator;->elementTranslators:Lat/stefl/commons/io/StreamableStringMap;

    invoke-virtual {v0, p1}, Lat/stefl/commons/io/StreamableStringMap;->remove(Ljava/lang/String;)Ljava/lang/Object;

    return-void
.end method

.method public translate(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lat/stefl/commons/lwxml/reader/LWXMLReader;",
            "Lat/stefl/commons/lwxml/writer/LWXMLWriter;",
            "TC;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 44
    new-instance v0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;

    invoke-direct {v0, p1}, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;-><init>(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V

    .line 47
    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    const/4 v1, 0x0

    move-object v2, v1

    .line 51
    :goto_0
    invoke-virtual {v0}, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v3

    .line 52
    sget-object v4, Lat/stefl/commons/lwxml/LWXMLEvent;->END_DOCUMENT:Lat/stefl/commons/lwxml/LWXMLEvent;

    if-ne v3, v4, :cond_0

    return-void

    .line 54
    :cond_0
    sget-object v4, Lat/stefl/commons/lwxml/translator/LWXMLHierarchyTranslator$1;->$SwitchMap$at$stefl$commons$lwxml$LWXMLEvent:[I

    invoke-virtual {v3}, Lat/stefl/commons/lwxml/LWXMLEvent;->ordinal()I

    move-result v5

    aget v4, v4, v5

    const/4 v5, 0x3

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-eq v4, v7, :cond_3

    if-eq v4, v6, :cond_4

    if-eq v4, v5, :cond_3

    const/4 v3, 0x4

    if-eq v4, v3, :cond_1

    goto :goto_0

    .line 84
    :cond_1
    invoke-interface {p1}, Ljava/util/Deque;->peek()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;

    if-nez v3, :cond_2

    goto :goto_0

    .line 86
    :cond_2
    invoke-interface {v3, v0, p2, p3}, Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;->translateContent(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    goto :goto_0

    .line 57
    :cond_3
    iget-object v2, p0, Lat/stefl/commons/lwxml/translator/LWXMLHierarchyTranslator;->elementTranslators:Lat/stefl/commons/io/StreamableStringMap;

    invoke-virtual {v2, v0}, Lat/stefl/commons/io/StreamableStringMap;->match(Ljava/io/Reader;)Lat/stefl/commons/util/collection/OrderedPair;

    move-result-object v2

    :cond_4
    if-nez v2, :cond_5

    goto :goto_0

    .line 61
    :cond_5
    sget-object v4, Lat/stefl/commons/lwxml/translator/LWXMLHierarchyTranslator$1;->$SwitchMap$at$stefl$commons$lwxml$LWXMLEvent:[I

    invoke-virtual {v3}, Lat/stefl/commons/lwxml/LWXMLEvent;->ordinal()I

    move-result v3

    aget v3, v4, v3

    if-eq v3, v7, :cond_7

    if-eq v3, v6, :cond_6

    if-eq v3, v5, :cond_6

    goto :goto_2

    .line 68
    :cond_6
    invoke-interface {p1}, Ljava/util/Deque;->pop()Ljava/lang/Object;

    goto :goto_2

    :cond_7
    if-nez v2, :cond_8

    move-object v3, v1

    goto :goto_1

    .line 64
    :cond_8
    invoke-virtual {v2}, Lat/stefl/commons/util/collection/OrderedPair;->getElement2()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;

    .line 63
    :goto_1
    invoke-interface {p1, v3}, Ljava/util/Deque;->push(Ljava/lang/Object;)V

    .line 74
    :goto_2
    invoke-virtual {v2}, Lat/stefl/commons/util/collection/OrderedPair;->getElement1()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 76
    invoke-virtual {v2}, Lat/stefl/commons/util/collection/OrderedPair;->getElement2()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;

    .line 78
    invoke-virtual {v0, v3}, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->unreadEvent(Ljava/lang/String;)V

    .line 79
    invoke-interface {v4, v0, p2, p3}, Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;->translate(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    goto :goto_0
.end method
