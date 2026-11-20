.class public Lat/stefl/opendocument/java/translator/content/SimpleTableTranslator;
.super Lat/stefl/opendocument/java/translator/content/SimpleTableElementTranslator;
.source "SimpleTableTranslator.java"


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 12
    const-string v0, "table"

    invoke-direct {p0, v0}, Lat/stefl/opendocument/java/translator/content/SimpleTableElementTranslator;-><init>(Ljava/lang/String;)V

    .line 14
    const-string v0, "border"

    const-string v1, "0"

    invoke-virtual {p0, v0, v1}, Lat/stefl/opendocument/java/translator/content/SimpleTableTranslator;->addNewAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 15
    const-string v0, "cellspacing"

    invoke-virtual {p0, v0, v1}, Lat/stefl/opendocument/java/translator/content/SimpleTableTranslator;->addNewAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 16
    const-string v0, "cellpadding"

    invoke-virtual {p0, v0, v1}, Lat/stefl/opendocument/java/translator/content/SimpleTableTranslator;->addNewAttribute(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public generateStyle(Ljava/io/Writer;Lat/stefl/opendocument/java/translator/context/TranslationContext;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 22
    const-class p2, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;

    .line 23
    invoke-static {p2, p1}, Lat/stefl/opendocument/java/translator/StyleScriptUtil;->pipeStyleResource(Ljava/lang/Class;Ljava/io/Writer;)V

    return-void
.end method
