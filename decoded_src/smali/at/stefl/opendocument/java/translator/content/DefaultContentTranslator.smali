.class public abstract Lat/stefl/opendocument/java/translator/content/DefaultContentTranslator;
.super Lat/stefl/opendocument/java/translator/content/ContentTranslator;
.source "DefaultContentTranslator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<C:",
        "Lat/stefl/opendocument/java/translator/context/TranslationContext;",
        ">",
        "Lat/stefl/opendocument/java/translator/content/ContentTranslator<",
        "TC;>;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 12
    invoke-direct {p0}, Lat/stefl/opendocument/java/translator/content/ContentTranslator;-><init>()V

    .line 13
    new-instance v0, Lat/stefl/opendocument/java/translator/content/ParagraphTranslator;

    const-string v1, "p"

    invoke-direct {v0, v1}, Lat/stefl/opendocument/java/translator/content/ParagraphTranslator;-><init>(Ljava/lang/String;)V

    .line 14
    const-string v1, "text:p"

    invoke-virtual {p0, v1, v0}, Lat/stefl/opendocument/java/translator/content/DefaultContentTranslator;->addElementTranslator(Ljava/lang/String;Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;)V

    .line 15
    const-string v1, "text:h"

    invoke-virtual {p0, v1, v0}, Lat/stefl/opendocument/java/translator/content/DefaultContentTranslator;->addElementTranslator(Ljava/lang/String;Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;)V

    .line 17
    new-instance v0, Lat/stefl/opendocument/java/translator/content/SpanTranslator;

    invoke-direct {v0}, Lat/stefl/opendocument/java/translator/content/SpanTranslator;-><init>()V

    const-string v1, "text:span"

    invoke-virtual {p0, v1, v0}, Lat/stefl/opendocument/java/translator/content/DefaultContentTranslator;->addElementTranslator(Ljava/lang/String;Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;)V

    .line 18
    new-instance v0, Lat/stefl/opendocument/java/translator/content/LinkTranslator;

    invoke-direct {v0}, Lat/stefl/opendocument/java/translator/content/LinkTranslator;-><init>()V

    const-string v1, "text:a"

    invoke-virtual {p0, v1, v0}, Lat/stefl/opendocument/java/translator/content/DefaultContentTranslator;->addElementTranslator(Ljava/lang/String;Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;)V

    .line 20
    new-instance v0, Lat/stefl/opendocument/java/translator/content/SpaceTranslator;

    invoke-direct {v0}, Lat/stefl/opendocument/java/translator/content/SpaceTranslator;-><init>()V

    const-string v1, "text:s"

    invoke-virtual {p0, v1, v0}, Lat/stefl/opendocument/java/translator/content/DefaultContentTranslator;->addElementTranslator(Ljava/lang/String;Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;)V

    .line 21
    new-instance v0, Lat/stefl/opendocument/java/translator/content/TabTranslator;

    invoke-direct {v0}, Lat/stefl/opendocument/java/translator/content/TabTranslator;-><init>()V

    const-string v1, "text:tab"

    invoke-virtual {p0, v1, v0}, Lat/stefl/opendocument/java/translator/content/DefaultContentTranslator;->addElementTranslator(Ljava/lang/String;Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;)V

    .line 22
    const-string v0, "text:line-break"

    const-string v1, "br"

    invoke-virtual {p0, v0, v1}, Lat/stefl/opendocument/java/translator/content/DefaultContentTranslator;->addElementTranslator(Ljava/lang/String;Ljava/lang/String;)V

    .line 24
    new-instance v0, Lat/stefl/opendocument/java/translator/content/ImageTranslator;

    invoke-direct {v0}, Lat/stefl/opendocument/java/translator/content/ImageTranslator;-><init>()V

    const-string v1, "draw:image"

    invoke-virtual {p0, v1, v0}, Lat/stefl/opendocument/java/translator/content/DefaultContentTranslator;->addElementTranslator(Ljava/lang/String;Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;)V

    .line 25
    new-instance v0, Lat/stefl/opendocument/java/translator/content/FrameTranslator;

    invoke-direct {v0}, Lat/stefl/opendocument/java/translator/content/FrameTranslator;-><init>()V

    const-string v1, "draw:frame"

    invoke-virtual {p0, v1, v0}, Lat/stefl/opendocument/java/translator/content/DefaultContentTranslator;->addElementTranslator(Ljava/lang/String;Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;)V

    return-void
.end method


# virtual methods
.method public generateStyle(Ljava/io/Writer;Lat/stefl/opendocument/java/translator/context/TranslationContext;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/Writer;",
            "TC;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 30
    const-class v0, Lat/stefl/opendocument/java/translator/content/DefaultContentTranslator;

    invoke-static {v0, p1}, Lat/stefl/opendocument/java/translator/StyleScriptUtil;->pipeStyleResource(Ljava/lang/Class;Ljava/io/Writer;)V

    .line 32
    invoke-super {p0, p1, p2}, Lat/stefl/opendocument/java/translator/content/ContentTranslator;->generateStyle(Ljava/io/Writer;Lat/stefl/opendocument/java/translator/context/TranslationContext;)V

    return-void
.end method
