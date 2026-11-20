.class public Lat/stefl/opendocument/java/translator/content/SpreadsheetTableCellTranslator;
.super Lat/stefl/opendocument/java/translator/content/SpreadsheetTableElementTranslator;
.source "SpreadsheetTableCellTranslator.java"


# static fields
.field private static final COLUMNS_REPEATED_ATTRIBUTE_NAME:Ljava/lang/String; = "table:number-columns-repeated"

.field private static final COLUMNS_SPANNED_ATTRIBUTE_NAME:Ljava/lang/String; = "table:number-columns-spanned"

.field private static final ROWS_SPANNED_ATTRIBUTE_NAME:Ljava/lang/String; = "table:number-rows-spanned"

.field private static final STYLE_ATTRIBUTE_NAME:Ljava/lang/String; = "table:style-name"


# instance fields
.field private currentRepeated:I

.field private currentSpan:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 22
    const-string v0, "td"

    invoke-direct {p0, v0}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableElementTranslator;-><init>(Ljava/lang/String;)V

    .line 24
    const-string v0, "table:style-name"

    invoke-virtual {p0, v0}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableCellTranslator;->addParseAttribute(Ljava/lang/String;)V

    .line 25
    const-string v0, "table:number-columns-repeated"

    invoke-virtual {p0, v0}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableCellTranslator;->addParseAttribute(Ljava/lang/String;)V

    .line 26
    const-string v0, "table:number-columns-spanned"

    invoke-virtual {p0, v0}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableCellTranslator;->addParseAttribute(Ljava/lang/String;)V

    .line 27
    const-string v0, "table:number-rows-spanned"

    invoke-virtual {p0, v0}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableCellTranslator;->addParseAttribute(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getCurrentRepeated()I
    .locals 1

    .line 31
    iget v0, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableCellTranslator;->currentRepeated:I

    return v0
.end method

.method public getCurrentSpan()I
    .locals 1

    .line 35
    iget v0, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableCellTranslator;->currentSpan:I

    return v0
.end method

.method public getCurrentWidth()I
    .locals 2

    .line 39
    iget v0, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableCellTranslator;->currentRepeated:I

    iget v1, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableCellTranslator;->currentSpan:I

    mul-int/2addr v0, v1

    return v0
.end method

.method public translateAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 45
    invoke-super {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableElementTranslator;->translateAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    .line 47
    const-string p1, "table:number-columns-repeated"

    .line 48
    invoke-virtual {p0, p1}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableCellTranslator;->getCurrentParsedAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 p3, 0x1

    .line 47
    invoke-static {p1, p3}, Lat/stefl/commons/util/NumberUtil;->parseInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableCellTranslator;->currentRepeated:I

    .line 49
    const-string p1, "table:number-columns-spanned"

    .line 50
    invoke-virtual {p0, p1}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableCellTranslator;->getCurrentParsedAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 49
    invoke-static {p1, p3}, Lat/stefl/commons/util/NumberUtil;->parseInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableCellTranslator;->currentSpan:I

    .line 51
    const-string p1, "table:number-rows-spanned"

    .line 52
    invoke-virtual {p0, p1}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableCellTranslator;->getCurrentParsedAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 51
    invoke-static {p1, p3}, Lat/stefl/commons/util/NumberUtil;->parseInt(Ljava/lang/String;I)I

    move-result p1

    .line 54
    iget v0, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableCellTranslator;->currentSpan:I

    const-string v1, ""

    if-le v0, p3, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableCellTranslator;->currentSpan:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "colspan"

    invoke-virtual {p2, v2, v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    if-le p1, p3, :cond_1

    .line 55
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p3, "rowspan"

    invoke-virtual {p2, p3, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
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

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableCellTranslator;->translateAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;)V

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

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableCellTranslator;->translateAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;)V

    return-void
.end method
