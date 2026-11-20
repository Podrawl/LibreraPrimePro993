.class public Lat/stefl/opendocument/java/translator/document/PresentationTranslator;
.super Lat/stefl/opendocument/java/translator/document/GenericDocumentTranslator;
.source "PresentationTranslator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lat/stefl/opendocument/java/translator/document/GenericDocumentTranslator<",
        "Lat/stefl/opendocument/java/odf/OpenDocumentPresentation;",
        "Lat/stefl/opendocument/java/translator/style/PresentationStyle;",
        "Lat/stefl/opendocument/java/translator/context/PresentationTranslationContext;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 17
    new-instance v0, Lat/stefl/opendocument/java/translator/style/PresentationStyleTranslator;

    invoke-direct {v0}, Lat/stefl/opendocument/java/translator/style/PresentationStyleTranslator;-><init>()V

    new-instance v1, Lat/stefl/opendocument/java/translator/content/PresentationContentTranslator;

    invoke-direct {v1}, Lat/stefl/opendocument/java/translator/content/PresentationContentTranslator;-><init>()V

    invoke-direct {p0, v0, v1}, Lat/stefl/opendocument/java/translator/document/GenericDocumentTranslator;-><init>(Lat/stefl/opendocument/java/translator/style/DocumentStyleTranslator;Lat/stefl/opendocument/java/translator/content/ContentTranslator;)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic createContext()Lat/stefl/opendocument/java/translator/context/GenericTranslationContext;
    .locals 1

    .line 12
    invoke-virtual {p0}, Lat/stefl/opendocument/java/translator/document/PresentationTranslator;->createContext()Lat/stefl/opendocument/java/translator/context/PresentationTranslationContext;

    move-result-object v0

    return-object v0
.end method

.method protected createContext()Lat/stefl/opendocument/java/translator/context/PresentationTranslationContext;
    .locals 1

    .line 34
    new-instance v0, Lat/stefl/opendocument/java/translator/context/PresentationTranslationContext;

    invoke-direct {v0}, Lat/stefl/opendocument/java/translator/context/PresentationTranslationContext;-><init>()V

    return-object v0
.end method

.method protected translateMeta(Lat/stefl/commons/lwxml/writer/LWXMLWriter;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 23
    invoke-super {p0, p1}, Lat/stefl/opendocument/java/translator/document/GenericDocumentTranslator;->translateMeta(Lat/stefl/commons/lwxml/writer/LWXMLWriter;)V

    .line 25
    const-string v0, "meta"

    invoke-virtual {p1, v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeStartElement(Ljava/lang/String;)V

    .line 26
    const-string v1, "name"

    const-string v2, "viewport"

    invoke-virtual {p1, v1, v2}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 27
    const-string v1, "content"

    const-string/jumbo v2, "width=device-width; initial-scale=1.0; user-scalable=yes"

    invoke-virtual {p1, v1, v2}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 29
    invoke-virtual {p1, v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeEndElement(Ljava/lang/String;)V

    return-void
.end method
