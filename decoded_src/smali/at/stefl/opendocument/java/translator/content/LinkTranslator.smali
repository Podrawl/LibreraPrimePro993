.class public Lat/stefl/opendocument/java/translator/content/LinkTranslator;
.super Lat/stefl/opendocument/java/translator/content/DefaultStyledContentElementTranslator;
.source "LinkTranslator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lat/stefl/opendocument/java/translator/content/DefaultStyledContentElementTranslator<",
        "Lat/stefl/opendocument/java/translator/context/TranslationContext;",
        ">;"
    }
.end annotation


# static fields
.field private static final HREF_ATTRIBUTE:Ljava/lang/String; = "xlink:href"


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v0, 0x0

    .line 15
    new-array v0, v0, [Lat/stefl/opendocument/java/translator/content/StyleAttribute;

    const-string v1, "a"

    invoke-direct {p0, v1, v0}, Lat/stefl/opendocument/java/translator/content/DefaultStyledContentElementTranslator;-><init>(Ljava/lang/String;[Lat/stefl/opendocument/java/translator/content/StyleAttribute;)V

    .line 17
    const-string v0, "href"

    const-string/jumbo v1, "xlink:href"

    invoke-virtual {p0, v1, v0}, Lat/stefl/opendocument/java/translator/content/LinkTranslator;->addAttributeTranslator(Ljava/lang/String;Ljava/lang/String;)Z

    .line 18
    invoke-virtual {p0, v1}, Lat/stefl/opendocument/java/translator/content/LinkTranslator;->addParseAttribute(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public translateAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/TranslationContext;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 24
    invoke-super {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/DefaultStyledContentElementTranslator;->translateAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/TranslationContext;)V

    .line 26
    const-string/jumbo p1, "xlink:href"

    invoke-virtual {p0, p1}, Lat/stefl/opendocument/java/translator/content/LinkTranslator;->getCurrentParsedAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 28
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string p3, "#"

    invoke-virtual {p1, p3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1

    :goto_0
    return-void

    .line 29
    :cond_1
    const-string p1, "target"

    const-string p3, "_self"

    invoke-virtual {p2, p1, p3}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;)V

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

    .line 9
    check-cast p3, Lat/stefl/opendocument/java/translator/context/TranslationContext;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/LinkTranslator;->translateAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/TranslationContext;)V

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

    .line 9
    check-cast p1, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;

    check-cast p3, Lat/stefl/opendocument/java/translator/context/TranslationContext;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/LinkTranslator;->translateAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/TranslationContext;)V

    return-void
.end method
