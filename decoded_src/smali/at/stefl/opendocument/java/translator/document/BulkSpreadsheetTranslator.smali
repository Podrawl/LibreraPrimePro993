.class public Lat/stefl/opendocument/java/translator/document/BulkSpreadsheetTranslator;
.super Lat/stefl/opendocument/java/translator/document/GenericBulkDocumentTranslator;
.source "BulkSpreadsheetTranslator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lat/stefl/opendocument/java/translator/document/GenericBulkDocumentTranslator<",
        "Lat/stefl/opendocument/java/odf/OpenDocumentSpreadsheet;",
        "Lat/stefl/opendocument/java/translator/style/SpreadsheetStyle;",
        "Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;",
        ">;"
    }
.end annotation


# static fields
.field private static final CONTENT_ELEMENT:Ljava/lang/String; = "office:spreadsheet"

.field private static final TABLE_ELEMENT:Ljava/lang/String; = "table:table"


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 15
    new-instance v0, Lat/stefl/opendocument/java/translator/document/SpreadsheetTranslator;

    invoke-direct {v0}, Lat/stefl/opendocument/java/translator/document/SpreadsheetTranslator;-><init>()V

    invoke-direct {p0, v0}, Lat/stefl/opendocument/java/translator/document/BulkSpreadsheetTranslator;-><init>(Lat/stefl/opendocument/java/translator/document/SpreadsheetTranslator;)V

    return-void
.end method

.method public constructor <init>(Lat/stefl/opendocument/java/translator/document/SpreadsheetTranslator;)V
    .locals 2

    .line 19
    const-string v0, "office:spreadsheet"

    const-string v1, "table:table"

    invoke-direct {p0, p1, v0, v1}, Lat/stefl/opendocument/java/translator/document/GenericBulkDocumentTranslator;-><init>(Lat/stefl/opendocument/java/translator/document/GenericDocumentTranslator;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
