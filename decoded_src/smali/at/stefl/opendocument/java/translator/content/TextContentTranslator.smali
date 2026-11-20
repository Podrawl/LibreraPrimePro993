.class public Lat/stefl/opendocument/java/translator/content/TextContentTranslator;
.super Lat/stefl/opendocument/java/translator/content/DefaultTextContentTranslator;
.source "TextContentTranslator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lat/stefl/opendocument/java/translator/content/DefaultTextContentTranslator<",
        "Lat/stefl/opendocument/java/translator/context/TextTranslationContext;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 8
    invoke-direct {p0}, Lat/stefl/opendocument/java/translator/content/DefaultTextContentTranslator;-><init>()V

    .line 9
    new-instance v0, Lat/stefl/opendocument/java/translator/content/ParagraphTranslator;

    const-string v1, "p"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lat/stefl/opendocument/java/translator/content/ParagraphTranslator;-><init>(Ljava/lang/String;Z)V

    .line 11
    const-string v1, "text:p"

    invoke-virtual {p0, v1, v0}, Lat/stefl/opendocument/java/translator/content/TextContentTranslator;->addElementTranslator(Ljava/lang/String;Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;)V

    .line 12
    const-string v1, "text:h"

    invoke-virtual {p0, v1, v0}, Lat/stefl/opendocument/java/translator/content/TextContentTranslator;->addElementTranslator(Ljava/lang/String;Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;)V

    .line 14
    new-instance v0, Lat/stefl/opendocument/java/translator/content/BookmarkTranslator;

    invoke-direct {v0}, Lat/stefl/opendocument/java/translator/content/BookmarkTranslator;-><init>()V

    .line 15
    const-string v1, "text:bookmark-start"

    invoke-virtual {p0, v1, v0}, Lat/stefl/opendocument/java/translator/content/TextContentTranslator;->addElementTranslator(Ljava/lang/String;Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;)V

    .line 16
    const-string v1, "text:bookmark-end"

    invoke-virtual {p0, v1, v0}, Lat/stefl/opendocument/java/translator/content/TextContentTranslator;->addElementTranslator(Ljava/lang/String;Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;)V

    .line 18
    new-instance v0, Lat/stefl/opendocument/java/translator/content/FrameTranslator;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lat/stefl/opendocument/java/translator/content/FrameTranslator;-><init>(Z)V

    const-string v1, "draw:frame"

    invoke-virtual {p0, v1, v0}, Lat/stefl/opendocument/java/translator/content/TextContentTranslator;->addElementTranslator(Ljava/lang/String;Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;)V

    return-void
.end method
