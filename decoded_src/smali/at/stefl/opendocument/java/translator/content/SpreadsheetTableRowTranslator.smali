.class public Lat/stefl/opendocument/java/translator/content/SpreadsheetTableRowTranslator;
.super Lat/stefl/opendocument/java/translator/content/SpreadsheetTableElementTranslator;
.source "SpreadsheetTableRowTranslator.java"


# static fields
.field private static final ROWS_REPEATED_ATTRIBUTE_NAME:Ljava/lang/String; = "table:number-rows-repeated"


# instance fields
.field private currentRepeated:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 18
    const-string v0, "tr"

    invoke-direct {p0, v0}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableElementTranslator;-><init>(Ljava/lang/String;)V

    .line 20
    const-string v0, "table:number-rows-repeated"

    invoke-virtual {p0, v0}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableRowTranslator;->addParseAttribute(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getCurrentRepeated()I
    .locals 1

    .line 24
    iget v0, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableRowTranslator;->currentRepeated:I

    return v0
.end method

.method public translateAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 30
    invoke-super {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableElementTranslator;->translateAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    .line 32
    const-string p1, "table:number-rows-repeated"

    .line 33
    invoke-virtual {p0, p1}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableRowTranslator;->getCurrentParsedAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    .line 32
    invoke-static {p1, p2}, Lat/stefl/commons/util/NumberUtil;->parseInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableRowTranslator;->currentRepeated:I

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

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableRowTranslator;->translateAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;)V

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

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableRowTranslator;->translateAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;)V

    return-void
.end method
