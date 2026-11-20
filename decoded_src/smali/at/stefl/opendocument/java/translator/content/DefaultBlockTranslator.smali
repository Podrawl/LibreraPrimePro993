.class public Lat/stefl/opendocument/java/translator/content/DefaultBlockTranslator;
.super Lat/stefl/opendocument/java/translator/content/DefaultElementTranslator;
.source "DefaultBlockTranslator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<C:",
        "Lat/stefl/opendocument/java/translator/context/TranslationContext;",
        ">",
        "Lat/stefl/opendocument/java/translator/content/DefaultElementTranslator<",
        "TC;>;"
    }
.end annotation


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 14
    invoke-direct {p0, p1}, Lat/stefl/opendocument/java/translator/content/DefaultElementTranslator;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public translateChildren(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/TranslationContext;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 21
    invoke-static {p1}, Lat/stefl/commons/lwxml/LWXMLUtil;->isEmptyElement(Lat/stefl/commons/lwxml/reader/LWXMLReader;)Z

    move-result p3

    if-eqz p3, :cond_0

    .line 22
    const-string p1, "br"

    invoke-virtual {p2, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeEmptyElement(Ljava/lang/String;)V

    return-void

    .line 24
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

    .line 10
    check-cast p3, Lat/stefl/opendocument/java/translator/context/TranslationContext;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/DefaultBlockTranslator;->translateChildren(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/TranslationContext;)V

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

    .line 10
    check-cast p1, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;

    check-cast p3, Lat/stefl/opendocument/java/translator/context/TranslationContext;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/DefaultBlockTranslator;->translateChildren(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/TranslationContext;)V

    return-void
.end method
