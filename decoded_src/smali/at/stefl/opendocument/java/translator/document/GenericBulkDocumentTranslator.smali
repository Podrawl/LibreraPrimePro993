.class public abstract Lat/stefl/opendocument/java/translator/document/GenericBulkDocumentTranslator;
.super Lat/stefl/opendocument/java/translator/document/GenericDocumentTranslator;
.source "GenericBulkDocumentTranslator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<D:",
        "Lat/stefl/opendocument/java/odf/OpenDocument;",
        "S:",
        "Lat/stefl/opendocument/java/translator/style/DocumentStyle;",
        "C:",
        "Lat/stefl/opendocument/java/translator/context/GenericTranslationContext<",
        "TD;TS;>;>",
        "Lat/stefl/opendocument/java/translator/document/GenericDocumentTranslator<",
        "TD;TS;TC;>;"
    }
.end annotation


# instance fields
.field private final contentElement:Ljava/lang/String;

.field private final subContentElement:Ljava/lang/String;

.field private final translator:Lat/stefl/opendocument/java/translator/document/GenericDocumentTranslator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lat/stefl/opendocument/java/translator/document/GenericDocumentTranslator<",
            "TD;TS;TC;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lat/stefl/opendocument/java/translator/document/GenericDocumentTranslator;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lat/stefl/opendocument/java/translator/document/GenericDocumentTranslator<",
            "TD;TS;TC;>;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 29
    invoke-direct {p0, p1}, Lat/stefl/opendocument/java/translator/document/GenericDocumentTranslator;-><init>(Lat/stefl/opendocument/java/translator/document/GenericDocumentTranslator;)V

    .line 31
    iput-object p1, p0, Lat/stefl/opendocument/java/translator/document/GenericBulkDocumentTranslator;->translator:Lat/stefl/opendocument/java/translator/document/GenericDocumentTranslator;

    .line 33
    iput-object p2, p0, Lat/stefl/opendocument/java/translator/document/GenericBulkDocumentTranslator;->contentElement:Ljava/lang/String;

    .line 34
    iput-object p3, p0, Lat/stefl/opendocument/java/translator/document/GenericBulkDocumentTranslator;->subContentElement:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected createContext()Lat/stefl/opendocument/java/translator/context/GenericTranslationContext;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TC;"
        }
    .end annotation

    .line 69
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/document/GenericBulkDocumentTranslator;->translator:Lat/stefl/opendocument/java/translator/document/GenericDocumentTranslator;

    invoke-virtual {v0}, Lat/stefl/opendocument/java/translator/document/GenericDocumentTranslator;->createContext()Lat/stefl/opendocument/java/translator/context/GenericTranslationContext;

    move-result-object v0

    return-object v0
.end method

.method public getTranslator()Lat/stefl/opendocument/java/translator/document/GenericDocumentTranslator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lat/stefl/opendocument/java/translator/document/GenericDocumentTranslator<",
            "TD;TS;TC;>;"
        }
    .end annotation

    .line 38
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/document/GenericBulkDocumentTranslator;->translator:Lat/stefl/opendocument/java/translator/document/GenericDocumentTranslator;

    return-object v0
.end method

.method public translate(Lat/stefl/opendocument/java/odf/OpenDocument;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/settings/TranslationSettings;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 44
    instance-of v0, p2, Lat/stefl/commons/lwxml/writer/LWXMLMultiWriter;

    if-eqz v0, :cond_0

    .line 47
    invoke-super {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/document/GenericDocumentTranslator;->translate(Lat/stefl/opendocument/java/odf/OpenDocument;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/settings/TranslationSettings;)V

    return-void

    .line 44
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "out is not an instance of LWXMLMultiWriter"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected translateContent(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/GenericTranslationContext;)V
    .locals 4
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

    .line 53
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/document/GenericBulkDocumentTranslator;->contentElement:Ljava/lang/String;

    invoke-static {p1, v0}, Lat/stefl/commons/lwxml/LWXMLUtil;->flushUntilStartElement(Lat/stefl/commons/lwxml/reader/LWXMLReader;Ljava/lang/String;)V

    .line 55
    new-instance v0, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;

    invoke-direct {v0, p1}, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;-><init>(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V

    .line 56
    new-instance p1, Lat/stefl/commons/lwxml/reader/LWXMLElementDelegationReader;

    invoke-direct {p1, v0}, Lat/stefl/commons/lwxml/reader/LWXMLElementDelegationReader;-><init>(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V

    .line 58
    check-cast p2, Lat/stefl/commons/lwxml/writer/LWXMLMultiWriter;

    invoke-virtual {p2}, Lat/stefl/commons/lwxml/writer/LWXMLMultiWriter;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    .line 59
    iget-object v2, p0, Lat/stefl/opendocument/java/translator/document/GenericBulkDocumentTranslator;->subContentElement:Ljava/lang/String;

    invoke-static {p1, v2}, Lat/stefl/commons/lwxml/LWXMLUtil;->flushUntilStartElement(Lat/stefl/commons/lwxml/reader/LWXMLReader;Ljava/lang/String;)V

    .line 60
    invoke-virtual {p1}, Lat/stefl/commons/lwxml/reader/LWXMLElementDelegationReader;->getElementReader()Lat/stefl/commons/lwxml/reader/LWXMLElementReader;

    move-result-object v2

    .line 61
    instance-of v3, v1, Lat/stefl/commons/lwxml/writer/LWXMLNullWriter;

    if-eqz v3, :cond_0

    goto :goto_0

    .line 62
    :cond_0
    iget-object v3, p0, Lat/stefl/opendocument/java/translator/document/GenericBulkDocumentTranslator;->subContentElement:Ljava/lang/String;

    invoke-virtual {v0, v3}, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->unreadEvent(Ljava/lang/String;)V

    .line 63
    iget-object v3, p0, Lat/stefl/opendocument/java/translator/document/GenericBulkDocumentTranslator;->contentTranslator:Lat/stefl/opendocument/java/translator/content/ContentTranslator;

    invoke-virtual {v3, v2, v1, p3}, Lat/stefl/opendocument/java/translator/content/ContentTranslator;->translate(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    return-void
.end method
