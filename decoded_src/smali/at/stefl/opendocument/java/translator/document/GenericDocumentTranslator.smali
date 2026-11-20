.class public abstract Lat/stefl/opendocument/java/translator/document/GenericDocumentTranslator;
.super Lat/stefl/opendocument/java/translator/document/DocumentTranslator;
.source "GenericDocumentTranslator.java"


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
        "Lat/stefl/opendocument/java/translator/document/DocumentTranslator;"
    }
.end annotation


# static fields
.field private static final AUTOMATIC_STYLES_ELEMENT_NAME:Ljava/lang/String; = "office:automatic-styles"


# instance fields
.field protected final contentTranslator:Lat/stefl/opendocument/java/translator/content/ContentTranslator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lat/stefl/opendocument/java/translator/content/ContentTranslator<",
            "TC;>;"
        }
    .end annotation
.end field

.field private currentContext:Lat/stefl/opendocument/java/translator/context/GenericTranslationContext;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TC;"
        }
    .end annotation
.end field

.field protected final styleTranslator:Lat/stefl/opendocument/java/translator/style/DocumentStyleTranslator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lat/stefl/opendocument/java/translator/style/DocumentStyleTranslator<",
            "TS;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lat/stefl/opendocument/java/translator/document/GenericDocumentTranslator;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lat/stefl/opendocument/java/translator/document/GenericDocumentTranslator<",
            "TD;TS;TC;>;)V"
        }
    .end annotation

    .line 40
    iget-object v0, p1, Lat/stefl/opendocument/java/translator/document/GenericDocumentTranslator;->styleTranslator:Lat/stefl/opendocument/java/translator/style/DocumentStyleTranslator;

    iget-object p1, p1, Lat/stefl/opendocument/java/translator/document/GenericDocumentTranslator;->contentTranslator:Lat/stefl/opendocument/java/translator/content/ContentTranslator;

    invoke-direct {p0, v0, p1}, Lat/stefl/opendocument/java/translator/document/GenericDocumentTranslator;-><init>(Lat/stefl/opendocument/java/translator/style/DocumentStyleTranslator;Lat/stefl/opendocument/java/translator/content/ContentTranslator;)V

    return-void
.end method

.method public constructor <init>(Lat/stefl/opendocument/java/translator/style/DocumentStyleTranslator;Lat/stefl/opendocument/java/translator/content/ContentTranslator;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lat/stefl/opendocument/java/translator/style/DocumentStyleTranslator<",
            "TS;>;",
            "Lat/stefl/opendocument/java/translator/content/ContentTranslator<",
            "TC;>;)V"
        }
    .end annotation

    .line 33
    invoke-direct {p0}, Lat/stefl/opendocument/java/translator/document/DocumentTranslator;-><init>()V

    .line 34
    iput-object p1, p0, Lat/stefl/opendocument/java/translator/document/GenericDocumentTranslator;->styleTranslator:Lat/stefl/opendocument/java/translator/style/DocumentStyleTranslator;

    .line 35
    iput-object p2, p0, Lat/stefl/opendocument/java/translator/document/GenericDocumentTranslator;->contentTranslator:Lat/stefl/opendocument/java/translator/content/ContentTranslator;

    return-void
.end method

.method private translateGeneric(Lat/stefl/opendocument/java/odf/OpenDocument;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/settings/TranslationSettings;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TD;",
            "Lat/stefl/commons/lwxml/writer/LWXMLWriter;",
            "Lat/stefl/opendocument/java/translator/settings/TranslationSettings;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 113
    invoke-virtual {p0}, Lat/stefl/opendocument/java/translator/document/GenericDocumentTranslator;->createContext()Lat/stefl/opendocument/java/translator/context/GenericTranslationContext;

    move-result-object v0

    iput-object v0, p0, Lat/stefl/opendocument/java/translator/document/GenericDocumentTranslator;->currentContext:Lat/stefl/opendocument/java/translator/context/GenericTranslationContext;

    .line 114
    invoke-virtual {v0, p1}, Lat/stefl/opendocument/java/translator/context/GenericTranslationContext;->setDocument(Lat/stefl/opendocument/java/odf/OpenDocument;)V

    .line 115
    invoke-virtual {v0, p3}, Lat/stefl/opendocument/java/translator/context/GenericTranslationContext;->setSettings(Lat/stefl/opendocument/java/translator/settings/TranslationSettings;)V

    .line 117
    new-instance p3, Lat/stefl/commons/io/CountingInputStream;

    .line 118
    invoke-virtual {p1}, Lat/stefl/opendocument/java/odf/OpenDocument;->getContent()Ljava/io/InputStream;

    move-result-object p1

    invoke-direct {p3, p1}, Lat/stefl/commons/io/CountingInputStream;-><init>(Ljava/io/InputStream;)V

    .line 119
    new-instance p1, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;

    invoke-direct {p1, p3}, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;-><init>(Ljava/io/InputStream;)V

    .line 120
    invoke-virtual {v0, p3}, Lat/stefl/opendocument/java/translator/context/GenericTranslationContext;->setCounter(Lat/stefl/commons/io/CountingInputStream;)V

    .line 122
    const-string v1, "html"

    invoke-virtual {p2, v1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeStartElement(Ljava/lang/String;)V

    .line 123
    const-string v2, "head"

    invoke-virtual {p2, v2}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeStartElement(Ljava/lang/String;)V

    .line 125
    invoke-virtual {p0, p1, p2, v0}, Lat/stefl/opendocument/java/translator/document/GenericDocumentTranslator;->translateHead(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/GenericTranslationContext;)V

    .line 127
    invoke-virtual {p2, v2}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeEndElement(Ljava/lang/String;)V

    .line 128
    const-string v2, "body"

    invoke-virtual {p2, v2}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeEmptyStartElement(Ljava/lang/String;)V

    .line 130
    invoke-virtual {p0, p1, p2, v0}, Lat/stefl/opendocument/java/translator/document/GenericDocumentTranslator;->translateContent(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/GenericTranslationContext;)V

    .line 132
    invoke-virtual {p2, v2}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeEndElement(Ljava/lang/String;)V

    .line 133
    invoke-virtual {p2, v1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeEndElement(Ljava/lang/String;)V

    .line 135
    invoke-virtual {p3}, Lat/stefl/commons/io/CountingInputStream;->close()V

    return-void
.end method


# virtual methods
.method protected abstract createContext()Lat/stefl/opendocument/java/translator/context/GenericTranslationContext;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TC;"
        }
    .end annotation
.end method

.method public getCurrentContext()Lat/stefl/opendocument/java/translator/context/TranslationContext;
    .locals 1

    .line 46
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/document/GenericDocumentTranslator;->currentContext:Lat/stefl/opendocument/java/translator/context/GenericTranslationContext;

    return-object v0
.end method

.method public translate(Lat/stefl/opendocument/java/odf/OpenDocument;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/settings/TranslationSettings;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 108
    invoke-direct {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/document/GenericDocumentTranslator;->translateGeneric(Lat/stefl/opendocument/java/odf/OpenDocument;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/settings/TranslationSettings;)V

    return-void
.end method

.method protected translateContent(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/GenericTranslationContext;)V
    .locals 1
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

    .line 99
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/document/GenericDocumentTranslator;->contentTranslator:Lat/stefl/opendocument/java/translator/content/ContentTranslator;

    invoke-virtual {v0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/ContentTranslator;->translate(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    return-void
.end method

.method protected translateHead(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/GenericTranslationContext;)V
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

    .line 65
    const-string v0, "base"

    invoke-virtual {p2, v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeStartElement(Ljava/lang/String;)V

    .line 66
    const-string v1, "target"

    const-string v2, "_blank"

    invoke-virtual {p2, v1, v2}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    invoke-virtual {p2, v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeEndElement(Ljava/lang/String;)V

    .line 69
    invoke-virtual {p0, p2}, Lat/stefl/opendocument/java/translator/document/GenericDocumentTranslator;->translateMeta(Lat/stefl/commons/lwxml/writer/LWXMLWriter;)V

    .line 71
    const-string v0, "title"

    invoke-virtual {p2, v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeStartElement(Ljava/lang/String;)V

    .line 72
    const-string v1, "odf2html"

    invoke-virtual {p2, v1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeCharacters(Ljava/lang/String;)V

    .line 73
    invoke-virtual {p2, v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeEndElement(Ljava/lang/String;)V

    .line 75
    const-string v0, "style"

    invoke-virtual {p2, v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeStartElement(Ljava/lang/String;)V

    .line 76
    const-string v1, "text/css"

    const-string v2, "type"

    invoke-virtual {p2, v2, v1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 77
    const-string v1, ""

    invoke-virtual {p2, v1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeCharacters(Ljava/lang/String;)V

    .line 78
    iget-object v3, p0, Lat/stefl/opendocument/java/translator/document/GenericDocumentTranslator;->contentTranslator:Lat/stefl/opendocument/java/translator/content/ContentTranslator;

    invoke-virtual {v3, p2, p3}, Lat/stefl/opendocument/java/translator/content/ContentTranslator;->generateStyle(Ljava/io/Writer;Lat/stefl/opendocument/java/translator/context/TranslationContext;)V

    .line 79
    new-instance v3, Lat/stefl/opendocument/java/css/StyleSheetWriter;

    invoke-direct {v3, p2}, Lat/stefl/opendocument/java/css/StyleSheetWriter;-><init>(Ljava/io/Writer;)V

    invoke-virtual {p0, p1, v3, p3}, Lat/stefl/opendocument/java/translator/document/GenericDocumentTranslator;->translateStyle(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/opendocument/java/css/StyleSheetWriter;Lat/stefl/opendocument/java/translator/context/GenericTranslationContext;)V

    .line 80
    invoke-virtual {p2, v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeEndElement(Ljava/lang/String;)V

    .line 82
    const-string p1, "script"

    invoke-virtual {p2, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeStartElement(Ljava/lang/String;)V

    .line 83
    const-string v0, "text/javascript"

    invoke-virtual {p2, v2, v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 84
    invoke-virtual {p2, v1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeCharacters(Ljava/lang/String;)V

    .line 85
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/document/GenericDocumentTranslator;->contentTranslator:Lat/stefl/opendocument/java/translator/content/ContentTranslator;

    invoke-virtual {v0, p2, p3}, Lat/stefl/opendocument/java/translator/content/ContentTranslator;->generateScript(Ljava/io/Writer;Lat/stefl/opendocument/java/translator/context/TranslationContext;)V

    .line 86
    invoke-virtual {p2, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeEndElement(Ljava/lang/String;)V

    return-void
.end method

.method protected translateMeta(Lat/stefl/commons/lwxml/writer/LWXMLWriter;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 91
    const-string v0, "meta"

    invoke-virtual {p1, v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeStartElement(Ljava/lang/String;)V

    .line 92
    const-string v1, "http-equiv"

    const-string v2, "Content-Type"

    invoke-virtual {p1, v1, v2}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 93
    const-string v1, "content"

    const-string v2, "text/html; charset=UTF-8"

    invoke-virtual {p1, v1, v2}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 94
    invoke-virtual {p1, v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeEndElement(Ljava/lang/String;)V

    return-void
.end method

.method protected translateStyle(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/opendocument/java/css/StyleSheetWriter;Lat/stefl/opendocument/java/translator/context/GenericTranslationContext;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lat/stefl/commons/lwxml/reader/LWXMLReader;",
            "Lat/stefl/opendocument/java/css/StyleSheetWriter;",
            "TC;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 51
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/document/GenericDocumentTranslator;->styleTranslator:Lat/stefl/opendocument/java/translator/style/DocumentStyleTranslator;

    invoke-virtual {v0, p2}, Lat/stefl/opendocument/java/translator/style/DocumentStyleTranslator;->newDocumentStyle(Lat/stefl/opendocument/java/css/StyleSheetWriter;)Lat/stefl/opendocument/java/translator/style/DocumentStyle;

    move-result-object p2

    .line 52
    invoke-virtual {p3, p2}, Lat/stefl/opendocument/java/translator/context/GenericTranslationContext;->setStyle(Lat/stefl/opendocument/java/translator/style/DocumentStyle;)V

    .line 54
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/document/GenericDocumentTranslator;->styleTranslator:Lat/stefl/opendocument/java/translator/style/DocumentStyleTranslator;

    invoke-virtual {p3}, Lat/stefl/opendocument/java/translator/context/GenericTranslationContext;->getDocument()Lat/stefl/opendocument/java/odf/OpenDocument;

    move-result-object v1

    invoke-virtual {p3}, Lat/stefl/opendocument/java/translator/context/GenericTranslationContext;->getStyle()Lat/stefl/opendocument/java/translator/style/DocumentStyle;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lat/stefl/opendocument/java/translator/style/DocumentStyleTranslator;->translate(Lat/stefl/opendocument/java/odf/OpenDocument;Lat/stefl/opendocument/java/translator/style/DocumentStyle;)V

    .line 56
    const-string v0, "office:automatic-styles"

    invoke-static {p1, v0}, Lat/stefl/commons/lwxml/LWXMLUtil;->flushUntilStartElement(Lat/stefl/commons/lwxml/reader/LWXMLReader;Ljava/lang/String;)V

    .line 57
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/document/GenericDocumentTranslator;->styleTranslator:Lat/stefl/opendocument/java/translator/style/DocumentStyleTranslator;

    new-instance v1, Lat/stefl/commons/lwxml/reader/LWXMLElementReader;

    invoke-direct {v1, p1}, Lat/stefl/commons/lwxml/reader/LWXMLElementReader;-><init>(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V

    .line 58
    invoke-virtual {p3}, Lat/stefl/opendocument/java/translator/context/GenericTranslationContext;->getStyle()Lat/stefl/opendocument/java/translator/style/DocumentStyle;

    move-result-object p1

    .line 57
    invoke-virtual {v0, v1, p1}, Lat/stefl/opendocument/java/translator/style/DocumentStyleTranslator;->translate(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/opendocument/java/translator/style/DocumentStyle;)V

    .line 60
    invoke-virtual {p2}, Lat/stefl/opendocument/java/translator/style/DocumentStyle;->close()V

    return-void
.end method
