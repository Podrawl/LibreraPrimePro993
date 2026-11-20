.class public Lat/stefl/opendocument/java/translator/content/DefaultTextContentTranslator;
.super Lat/stefl/opendocument/java/translator/content/DefaultContentTranslator;
.source "DefaultTextContentTranslator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<C:",
        "Lat/stefl/opendocument/java/translator/context/TranslationContext;",
        ">",
        "Lat/stefl/opendocument/java/translator/content/DefaultContentTranslator<",
        "TC;>;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 8
    invoke-direct {p0}, Lat/stefl/opendocument/java/translator/content/DefaultContentTranslator;-><init>()V

    .line 10
    const-string v0, "text:list"

    const-string v1, "ul"

    invoke-virtual {p0, v0, v1}, Lat/stefl/opendocument/java/translator/content/DefaultTextContentTranslator;->addElementTranslator(Ljava/lang/String;Ljava/lang/String;)V

    .line 11
    const-string v0, "text:list-item"

    const-string v1, "li"

    invoke-virtual {p0, v0, v1}, Lat/stefl/opendocument/java/translator/content/DefaultTextContentTranslator;->addElementTranslator(Ljava/lang/String;Ljava/lang/String;)V

    .line 13
    new-instance v0, Lat/stefl/opendocument/java/translator/content/SimpleTableTranslator;

    invoke-direct {v0}, Lat/stefl/opendocument/java/translator/content/SimpleTableTranslator;-><init>()V

    const-string v1, "table:table"

    invoke-virtual {p0, v1, v0}, Lat/stefl/opendocument/java/translator/content/DefaultTextContentTranslator;->addElementTranslator(Ljava/lang/String;Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;)V

    .line 14
    new-instance v0, Lat/stefl/opendocument/java/translator/content/SimpleTableElementTranslator;

    const-string v1, "col"

    invoke-direct {v0, v1}, Lat/stefl/opendocument/java/translator/content/SimpleTableElementTranslator;-><init>(Ljava/lang/String;)V

    const-string v1, "table:table-column"

    invoke-virtual {p0, v1, v0}, Lat/stefl/opendocument/java/translator/content/DefaultTextContentTranslator;->addElementTranslator(Ljava/lang/String;Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;)V

    .line 16
    new-instance v0, Lat/stefl/opendocument/java/translator/content/SimpleTableElementTranslator;

    const-string v1, "tr"

    invoke-direct {v0, v1}, Lat/stefl/opendocument/java/translator/content/SimpleTableElementTranslator;-><init>(Ljava/lang/String;)V

    const-string v1, "table:table-row"

    invoke-virtual {p0, v1, v0}, Lat/stefl/opendocument/java/translator/content/DefaultTextContentTranslator;->addElementTranslator(Ljava/lang/String;Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;)V

    .line 18
    new-instance v0, Lat/stefl/opendocument/java/translator/content/SimpleTableCellTranslator;

    invoke-direct {v0}, Lat/stefl/opendocument/java/translator/content/SimpleTableCellTranslator;-><init>()V

    const-string v1, "table:table-cell"

    invoke-virtual {p0, v1, v0}, Lat/stefl/opendocument/java/translator/content/DefaultTextContentTranslator;->addElementTranslator(Ljava/lang/String;Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;)V

    .line 21
    new-instance v0, Lat/stefl/opendocument/java/translator/content/DrawingTranslator;

    invoke-direct {v0}, Lat/stefl/opendocument/java/translator/content/DrawingTranslator;-><init>()V

    .line 22
    const-string v1, "draw:rect"

    invoke-virtual {p0, v1, v0}, Lat/stefl/opendocument/java/translator/content/DefaultTextContentTranslator;->addElementTranslator(Ljava/lang/String;Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;)V

    .line 23
    const-string v1, "draw:ellipse"

    invoke-virtual {p0, v1, v0}, Lat/stefl/opendocument/java/translator/content/DefaultTextContentTranslator;->addElementTranslator(Ljava/lang/String;Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;)V

    return-void
.end method
