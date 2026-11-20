.class public Lat/stefl/opendocument/java/translator/content/DefaultStyledContentElementTranslator;
.super Lat/stefl/opendocument/java/translator/content/DefaultStyledElementTranslator;
.source "DefaultStyledContentElementTranslator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<C:",
        "Lat/stefl/opendocument/java/translator/context/TranslationContext;",
        ">",
        "Lat/stefl/opendocument/java/translator/content/DefaultStyledElementTranslator<",
        "TC;>;"
    }
.end annotation


# direct methods
.method public varargs constructor <init>(Ljava/lang/String;[Lat/stefl/opendocument/java/translator/content/StyleAttribute;)V
    .locals 0

    .line 16
    invoke-direct {p0, p1, p2}, Lat/stefl/opendocument/java/translator/content/DefaultStyledElementTranslator;-><init>(Ljava/lang/String;[Lat/stefl/opendocument/java/translator/content/StyleAttribute;)V

    return-void
.end method


# virtual methods
.method public translateAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/TranslationContext;)V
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

    .line 22
    invoke-super {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/DefaultStyledElementTranslator;->translateAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    .line 24
    invoke-virtual {p3}, Lat/stefl/opendocument/java/translator/context/TranslationContext;->getSettings()Lat/stefl/opendocument/java/translator/settings/TranslationSettings;

    move-result-object p1

    invoke-virtual {p1}, Lat/stefl/opendocument/java/translator/settings/TranslationSettings;->isBackTranslateable()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 26
    const-string p1, "contenteditable"

    const-string p3, "true"

    invoke-virtual {p2, p1, p3}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public bridge synthetic translateAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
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

    .line 11
    check-cast p3, Lat/stefl/opendocument/java/translator/context/TranslationContext;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/DefaultStyledContentElementTranslator;->translateAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/TranslationContext;)V

    return-void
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

    .line 11
    check-cast p1, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;

    check-cast p3, Lat/stefl/opendocument/java/translator/context/TranslationContext;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/DefaultStyledContentElementTranslator;->translateAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/TranslationContext;)V

    return-void
.end method

.method public translateChildren(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/TranslationContext;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 34
    invoke-static {p1}, Lat/stefl/commons/lwxml/LWXMLUtil;->isEmptyElement(Lat/stefl/commons/lwxml/reader/LWXMLReader;)Z

    move-result p3

    if-eqz p3, :cond_0

    .line 35
    const-string p1, "br"

    invoke-virtual {p2, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeEmptyElement(Ljava/lang/String;)V

    return-void

    .line 37
    :cond_0
    invoke-virtual {p1}, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->unreadEvent()V

    return-void
.end method

.method public bridge synthetic translateChildren(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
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

    .line 11
    check-cast p3, Lat/stefl/opendocument/java/translator/context/TranslationContext;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/DefaultStyledContentElementTranslator;->translateChildren(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/TranslationContext;)V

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

    .line 11
    check-cast p1, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;

    check-cast p3, Lat/stefl/opendocument/java/translator/context/TranslationContext;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/DefaultStyledContentElementTranslator;->translateChildren(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/TranslationContext;)V

    return-void
.end method

.method public translateContent(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/TranslationContext;)V
    .locals 1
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

    .line 44
    invoke-virtual {p3}, Lat/stefl/opendocument/java/translator/context/TranslationContext;->getSettings()Lat/stefl/opendocument/java/translator/settings/TranslationSettings;

    move-result-object v0

    invoke-virtual {v0}, Lat/stefl/opendocument/java/translator/settings/TranslationSettings;->isBackTranslateable()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 45
    invoke-static {p1, p2}, Lat/stefl/opendocument/java/translator/Retranslator;->writeEventNumber(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;)V

    .line 48
    :cond_0
    invoke-super {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/DefaultStyledElementTranslator;->translateContent(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    return-void
.end method

.method public bridge synthetic translateContent(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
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

    .line 11
    check-cast p3, Lat/stefl/opendocument/java/translator/context/TranslationContext;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/DefaultStyledContentElementTranslator;->translateContent(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/TranslationContext;)V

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

    .line 11
    check-cast p1, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;

    check-cast p3, Lat/stefl/opendocument/java/translator/context/TranslationContext;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/DefaultStyledContentElementTranslator;->translateContent(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/TranslationContext;)V

    return-void
.end method
