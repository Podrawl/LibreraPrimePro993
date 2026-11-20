.class public Lat/stefl/opendocument/java/translator/content/SpreadsheetContentTranslator;
.super Lat/stefl/opendocument/java/translator/content/DefaultContentTranslator;
.source "SpreadsheetContentTranslator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lat/stefl/opendocument/java/translator/content/DefaultContentTranslator<",
        "Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 8
    invoke-direct {p0}, Lat/stefl/opendocument/java/translator/content/DefaultContentTranslator;-><init>()V

    .line 9
    new-instance v0, Lat/stefl/opendocument/java/translator/content/DefaultNothingTranslator;

    invoke-direct {v0}, Lat/stefl/opendocument/java/translator/content/DefaultNothingTranslator;-><init>()V

    const-string v1, "table:tracked-changes"

    invoke-virtual {p0, v1, v0}, Lat/stefl/opendocument/java/translator/content/SpreadsheetContentTranslator;->addElementTranslator(Ljava/lang/String;Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;)V

    .line 11
    new-instance v0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;

    invoke-direct {v0, p0}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;-><init>(Lat/stefl/opendocument/java/translator/content/ContentTranslator;)V

    const-string v1, "table:table"

    invoke-virtual {p0, v1, v0}, Lat/stefl/opendocument/java/translator/content/SpreadsheetContentTranslator;->addElementTranslator(Ljava/lang/String;Lat/stefl/commons/lwxml/translator/LWXMLElementTranslator;)V

    return-void
.end method
