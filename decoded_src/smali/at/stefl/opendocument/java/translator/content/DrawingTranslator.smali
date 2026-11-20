.class public Lat/stefl/opendocument/java/translator/content/DrawingTranslator;
.super Lat/stefl/opendocument/java/translator/content/DefaultStyledElementTranslator;
.source "DrawingTranslator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lat/stefl/opendocument/java/translator/content/DefaultStyledElementTranslator<",
        "Lat/stefl/opendocument/java/translator/context/TranslationContext;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v0, 0x0

    .line 13
    new-array v0, v0, [Lat/stefl/opendocument/java/translator/content/StyleAttribute;

    const-string v1, "svg"

    invoke-direct {p0, v1, v0}, Lat/stefl/opendocument/java/translator/content/DefaultStyledElementTranslator;-><init>(Ljava/lang/String;[Lat/stefl/opendocument/java/translator/content/StyleAttribute;)V

    .line 15
    const-string v0, "svg:x"

    const-string/jumbo v1, "x"

    invoke-virtual {p0, v0, v1}, Lat/stefl/opendocument/java/translator/content/DrawingTranslator;->addAttributeTranslator(Ljava/lang/String;Ljava/lang/String;)Z

    .line 16
    const-string v0, "svg:y"

    const-string/jumbo v1, "y"

    invoke-virtual {p0, v0, v1}, Lat/stefl/opendocument/java/translator/content/DrawingTranslator;->addAttributeTranslator(Ljava/lang/String;Ljava/lang/String;)Z

    .line 17
    const-string v0, "svg:width"

    const-string/jumbo v1, "width"

    invoke-virtual {p0, v0, v1}, Lat/stefl/opendocument/java/translator/content/DrawingTranslator;->addAttributeTranslator(Ljava/lang/String;Ljava/lang/String;)Z

    .line 18
    const-string v0, "svg:height"

    const-string v1, "height"

    invoke-virtual {p0, v0, v1}, Lat/stefl/opendocument/java/translator/content/DrawingTranslator;->addAttributeTranslator(Ljava/lang/String;Ljava/lang/String;)Z

    return-void
.end method


# virtual methods
.method public translateEndElement(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/TranslationContext;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 39
    const-string v0, "rect"

    invoke-virtual {p2, v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeEndElement(Ljava/lang/String;)V

    .line 40
    invoke-super {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/DefaultStyledElementTranslator;->translateEndElement(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    return-void
.end method

.method public bridge synthetic translateEndElement(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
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

    .line 9
    check-cast p3, Lat/stefl/opendocument/java/translator/context/TranslationContext;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/DrawingTranslator;->translateEndElement(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/TranslationContext;)V

    return-void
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

    .line 9
    check-cast p1, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;

    check-cast p3, Lat/stefl/opendocument/java/translator/context/TranslationContext;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/DrawingTranslator;->translateEndElement(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/TranslationContext;)V

    return-void
.end method

.method public translateStartElement(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/TranslationContext;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 24
    invoke-super {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/DefaultStyledElementTranslator;->translateStartElement(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    .line 25
    const-string/jumbo p3, "xmlns"

    const-string v0, "http://www.w3.org/2000/svg"

    invoke-virtual {p2, p3, v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 26
    const-string p3, "version"

    const-string v0, "1.1"

    invoke-virtual {p2, p3, v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 28
    invoke-virtual {p1}, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->readValue()Ljava/lang/String;

    move-result-object p1

    .line 29
    const-string p3, "draw:rect"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_0

    .line 30
    const-string p1, "rect"

    invoke-virtual {p2, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeStartElement(Ljava/lang/String;)V

    return-void

    .line 31
    :cond_0
    const-string p3, "draw:ellipse"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 32
    const-string p1, "ellipse"

    invoke-virtual {p2, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeStartElement(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public bridge synthetic translateStartElement(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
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

    .line 9
    check-cast p3, Lat/stefl/opendocument/java/translator/context/TranslationContext;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/DrawingTranslator;->translateStartElement(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/TranslationContext;)V

    return-void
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

    .line 9
    check-cast p1, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;

    check-cast p3, Lat/stefl/opendocument/java/translator/context/TranslationContext;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/DrawingTranslator;->translateStartElement(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/TranslationContext;)V

    return-void
.end method
