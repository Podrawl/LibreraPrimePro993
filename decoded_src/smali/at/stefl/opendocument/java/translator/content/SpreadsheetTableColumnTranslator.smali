.class public Lat/stefl/opendocument/java/translator/content/SpreadsheetTableColumnTranslator;
.super Lat/stefl/opendocument/java/translator/content/SpreadsheetTableElementTranslator;
.source "SpreadsheetTableColumnTranslator.java"


# static fields
.field private static final COLUMNS_REPEATED_ATTRIBUTE_NAME:Ljava/lang/String; = "table:number-columns-repeated"

.field private static final DEFAULT_CELL_STYLE_ATTRIBUTE_NAME:Ljava/lang/String; = "table:default-cell-style-name"


# instance fields
.field private currentDefaultCellStyle:Ljava/lang/String;

.field private currentSpan:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 20
    const-string v0, "col"

    invoke-direct {p0, v0}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableElementTranslator;-><init>(Ljava/lang/String;)V

    .line 22
    const-string v0, "span"

    const-string v1, "table:number-columns-repeated"

    invoke-virtual {p0, v1, v0}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableColumnTranslator;->addAttributeTranslator(Ljava/lang/String;Ljava/lang/String;)Z

    .line 24
    invoke-virtual {p0, v1}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableColumnTranslator;->addParseAttribute(Ljava/lang/String;)V

    .line 25
    const-string v0, "table:default-cell-style-name"

    invoke-virtual {p0, v0}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableColumnTranslator;->addParseAttribute(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getCurrentDefaultCellStyle()Ljava/lang/String;
    .locals 1

    .line 33
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableColumnTranslator;->currentDefaultCellStyle:Ljava/lang/String;

    return-object v0
.end method

.method public getCurrentSpan()I
    .locals 1

    .line 29
    iget v0, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableColumnTranslator;->currentSpan:I

    return v0
.end method

.method public translateAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 39
    invoke-super {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableElementTranslator;->translateAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    .line 41
    const-string p1, "table:number-columns-repeated"

    .line 42
    invoke-virtual {p0, p1}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableColumnTranslator;->getCurrentParsedAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    .line 41
    invoke-static {p1, p2}, Lat/stefl/commons/util/NumberUtil;->parseInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableColumnTranslator;->currentSpan:I

    .line 44
    const-string p1, "table:default-cell-style-name"

    invoke-virtual {p0, p1}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableColumnTranslator;->getCurrentParsedAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableColumnTranslator;->currentDefaultCellStyle:Ljava/lang/String;

    return-void
.end method

.method public bridge synthetic translateAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 10
    check-cast p3, Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableColumnTranslator;->translateAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;)V

    return-void
.end method

.method public bridge synthetic translateAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 10
    check-cast p1, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;

    check-cast p3, Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableColumnTranslator;->translateAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;)V

    return-void
.end method
