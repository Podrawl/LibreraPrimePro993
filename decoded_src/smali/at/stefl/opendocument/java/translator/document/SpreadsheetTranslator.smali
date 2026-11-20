.class public Lat/stefl/opendocument/java/translator/document/SpreadsheetTranslator;
.super Lat/stefl/opendocument/java/translator/document/GenericDocumentTranslator;
.source "SpreadsheetTranslator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lat/stefl/opendocument/java/translator/document/GenericDocumentTranslator<",
        "Lat/stefl/opendocument/java/odf/OpenDocumentSpreadsheet;",
        "Lat/stefl/opendocument/java/translator/style/SpreadsheetStyle;",
        "Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 14
    new-instance v0, Lat/stefl/opendocument/java/translator/style/SpreadsheetStyleTranslator;

    invoke-direct {v0}, Lat/stefl/opendocument/java/translator/style/SpreadsheetStyleTranslator;-><init>()V

    new-instance v1, Lat/stefl/opendocument/java/translator/content/SpreadsheetContentTranslator;

    invoke-direct {v1}, Lat/stefl/opendocument/java/translator/content/SpreadsheetContentTranslator;-><init>()V

    invoke-direct {p0, v0, v1}, Lat/stefl/opendocument/java/translator/document/GenericDocumentTranslator;-><init>(Lat/stefl/opendocument/java/translator/style/DocumentStyleTranslator;Lat/stefl/opendocument/java/translator/content/ContentTranslator;)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic createContext()Lat/stefl/opendocument/java/translator/context/GenericTranslationContext;
    .locals 1

    .line 9
    invoke-virtual {p0}, Lat/stefl/opendocument/java/translator/document/SpreadsheetTranslator;->createContext()Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;

    move-result-object v0

    return-object v0
.end method

.method protected createContext()Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;
    .locals 1

    .line 20
    new-instance v0, Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;

    invoke-direct {v0}, Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;-><init>()V

    return-object v0
.end method
