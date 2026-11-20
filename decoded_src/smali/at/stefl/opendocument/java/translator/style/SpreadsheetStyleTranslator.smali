.class public Lat/stefl/opendocument/java/translator/style/SpreadsheetStyleTranslator;
.super Lat/stefl/opendocument/java/translator/style/DocumentStyleTranslator;
.source "SpreadsheetStyleTranslator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lat/stefl/opendocument/java/translator/style/DocumentStyleTranslator<",
        "Lat/stefl/opendocument/java/translator/style/SpreadsheetStyle;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Lat/stefl/opendocument/java/translator/style/DocumentStyleTranslator;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic newDocumentStyle(Lat/stefl/opendocument/java/css/StyleSheetWriter;)Lat/stefl/opendocument/java/translator/style/DocumentStyle;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 7
    invoke-virtual {p0, p1}, Lat/stefl/opendocument/java/translator/style/SpreadsheetStyleTranslator;->newDocumentStyle(Lat/stefl/opendocument/java/css/StyleSheetWriter;)Lat/stefl/opendocument/java/translator/style/SpreadsheetStyle;

    move-result-object p1

    return-object p1
.end method

.method public newDocumentStyle(Lat/stefl/opendocument/java/css/StyleSheetWriter;)Lat/stefl/opendocument/java/translator/style/SpreadsheetStyle;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 13
    new-instance v0, Lat/stefl/opendocument/java/translator/style/SpreadsheetStyle;

    invoke-direct {v0, p1}, Lat/stefl/opendocument/java/translator/style/SpreadsheetStyle;-><init>(Lat/stefl/opendocument/java/css/StyleSheetWriter;)V

    return-object v0
.end method
