.class public Lat/stefl/opendocument/java/translator/content/PresentationContentTranslator;
.super Lat/stefl/opendocument/java/translator/content/DefaultTextContentTranslator;
.source "PresentationContentTranslator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lat/stefl/opendocument/java/translator/content/DefaultTextContentTranslator<",
        "Lat/stefl/opendocument/java/translator/context/PresentationTranslationContext;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 8
    invoke-direct {p0}, Lat/stefl/opendocument/java/translator/content/DefaultTextContentTranslator;-><init>()V

    .line 9
    new-instance v0, Lat/stefl/opendocument/java/translator/content/ParagraphTranslator;

    const-string v1, "span"

    invoke-direct {v0, v1}, Lat/stefl/opendocument/java/translator/content/ParagraphTranslator;-><init>(Ljava/lang/String;)V

    .line 11
    const-string v1, "text:p"

    invoke-virtual {p0, v1, v0}, Lat/stefl/opendocument/java/translator/content/PresentationContentTranslator;->addElementTranslator(Ljava/lang/String;Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;)V

    .line 12
    const-string v1, "text:h"

    invoke-virtual {p0, v1, v0}, Lat/stefl/opendocument/java/translator/content/PresentationContentTranslator;->addElementTranslator(Ljava/lang/String;Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;)V

    .line 14
    new-instance v0, Lat/stefl/opendocument/java/translator/content/PresentationPageTranslator;

    invoke-direct {v0}, Lat/stefl/opendocument/java/translator/content/PresentationPageTranslator;-><init>()V

    const-string v1, "draw:page"

    invoke-virtual {p0, v1, v0}, Lat/stefl/opendocument/java/translator/content/PresentationContentTranslator;->addElementTranslator(Ljava/lang/String;Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;)V

    .line 15
    new-instance v0, Lat/stefl/opendocument/java/translator/content/FrameTranslator;

    invoke-direct {v0}, Lat/stefl/opendocument/java/translator/content/FrameTranslator;-><init>()V

    const-string v1, "draw:custom-shape"

    invoke-virtual {p0, v1, v0}, Lat/stefl/opendocument/java/translator/content/PresentationContentTranslator;->addElementTranslator(Ljava/lang/String;Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;)V

    .line 16
    new-instance v0, Lat/stefl/opendocument/java/translator/content/TextBoxTranslator;

    invoke-direct {v0}, Lat/stefl/opendocument/java/translator/content/TextBoxTranslator;-><init>()V

    const-string v1, "draw:text-box"

    invoke-virtual {p0, v1, v0}, Lat/stefl/opendocument/java/translator/content/PresentationContentTranslator;->addElementTranslator(Ljava/lang/String;Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;)V

    .line 17
    new-instance v0, Lat/stefl/opendocument/java/translator/content/DefaultNothingTranslator;

    invoke-direct {v0}, Lat/stefl/opendocument/java/translator/content/DefaultNothingTranslator;-><init>()V

    const-string v1, "presentation:notes"

    invoke-virtual {p0, v1, v0}, Lat/stefl/opendocument/java/translator/content/PresentationContentTranslator;->addElementTranslator(Ljava/lang/String;Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;)V

    return-void
.end method
