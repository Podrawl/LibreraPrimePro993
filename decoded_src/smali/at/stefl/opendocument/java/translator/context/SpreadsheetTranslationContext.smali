.class public Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;
.super Lat/stefl/opendocument/java/translator/context/GenericTranslationContext;
.source "SpreadsheetTranslationContext.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lat/stefl/opendocument/java/translator/context/GenericTranslationContext<",
        "Lat/stefl/opendocument/java/odf/OpenDocumentSpreadsheet;",
        "Lat/stefl/opendocument/java/translator/style/SpreadsheetStyle;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 10
    const-class v0, Lat/stefl/opendocument/java/odf/OpenDocumentSpreadsheet;

    const-class v1, Lat/stefl/opendocument/java/translator/style/SpreadsheetStyle;

    invoke-direct {p0, v0, v1}, Lat/stefl/opendocument/java/translator/context/GenericTranslationContext;-><init>(Ljava/lang/Class;Ljava/lang/Class;)V

    return-void
.end method
