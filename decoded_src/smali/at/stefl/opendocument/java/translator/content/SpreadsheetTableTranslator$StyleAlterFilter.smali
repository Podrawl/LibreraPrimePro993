.class Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$StyleAlterFilter;
.super Lat/stefl/commons/lwxml/writer/LWXMLFilterWriter;
.source "SpreadsheetTableTranslator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "StyleAlterFilter"
.end annotation


# static fields
.field private static final STYLE_ATTRIBUTE:Ljava/lang/String; = "class"


# instance fields
.field private done:Z

.field private match:I

.field private nomatch:Z

.field private final style:Ljava/lang/String;

.field private styled:Z


# direct methods
.method static bridge synthetic -$$Nest$sminstance(Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;Ljava/lang/String;)Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$StyleAlterFilter;
    .locals 0

    invoke-static {p0, p1, p2}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$StyleAlterFilter;->instance(Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;Ljava/lang/String;)Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$StyleAlterFilter;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/String;)V
    .locals 0

    .line 66
    invoke-direct {p0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLFilterWriter;-><init>(Lat/stefl/commons/lwxml/writer/LWXMLWriter;)V

    .line 68
    iput-object p2, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$StyleAlterFilter;->style:Ljava/lang/String;

    return-void
.end method

.method private static instance(Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;Ljava/lang/String;)Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$StyleAlterFilter;
    .locals 0

    .line 54
    invoke-virtual {p1}, Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;->getStyle()Lat/stefl/opendocument/java/translator/style/DocumentStyle;

    move-result-object p1

    check-cast p1, Lat/stefl/opendocument/java/translator/style/SpreadsheetStyle;

    invoke-virtual {p1, p2}, Lat/stefl/opendocument/java/translator/style/SpreadsheetStyle;->getStyleReference(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 55
    new-instance p2, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$StyleAlterFilter;

    invoke-direct {p2, p0, p1}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$StyleAlterFilter;-><init>(Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/String;)V

    return-object p2
.end method


# virtual methods
.method public write(I)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 96
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$StyleAlterFilter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {v0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->write(I)V

    .line 98
    iget-boolean v0, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$StyleAlterFilter;->done:Z

    iget-boolean v1, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$StyleAlterFilter;->nomatch:Z

    or-int/2addr v0, v1

    if-eqz v0, :cond_0

    goto :goto_0

    .line 100
    :cond_0
    invoke-virtual {p0}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$StyleAlterFilter;->getCurrentEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    sget-object v1, Lat/stefl/commons/lwxml/LWXMLEvent;->ATTRIBUTE_NAME:Lat/stefl/commons/lwxml/LWXMLEvent;

    if-ne v0, v1, :cond_2

    .line 101
    iget v0, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$StyleAlterFilter;->match:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    const-string v2, "class"

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-gt v0, v3, :cond_1

    iget v0, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$StyleAlterFilter;->match:I

    .line 102
    invoke-virtual {v2, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-ne p1, v0, :cond_1

    .line 103
    iget p1, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$StyleAlterFilter;->match:I

    add-int/2addr p1, v1

    iput p1, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$StyleAlterFilter;->match:I

    return-void

    :cond_1
    const/4 p1, 0x0

    .line 105
    iput p1, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$StyleAlterFilter;->match:I

    .line 106
    iput-boolean v1, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$StyleAlterFilter;->nomatch:Z

    :cond_2
    :goto_0
    return-void
.end method

.method public write([CII)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 113
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$StyleAlterFilter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {v0, p1, p2, p3}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->write([CII)V

    .line 115
    iget-boolean v0, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$StyleAlterFilter;->done:Z

    iget-boolean v1, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$StyleAlterFilter;->nomatch:Z

    or-int/2addr v0, v1

    if-eqz v0, :cond_0

    goto :goto_0

    .line 117
    :cond_0
    invoke-virtual {p0}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$StyleAlterFilter;->getCurrentEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    sget-object v1, Lat/stefl/commons/lwxml/LWXMLEvent;->ATTRIBUTE_NAME:Lat/stefl/commons/lwxml/LWXMLEvent;

    if-ne v0, v1, :cond_2

    .line 118
    iget v0, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$StyleAlterFilter;->match:I

    add-int/2addr v0, p3

    const-string v1, "class"

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-gt v0, v2, :cond_1

    iget v0, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$StyleAlterFilter;->match:I

    .line 119
    invoke-static {v1, v0, p1, p2, p3}, Lat/stefl/commons/util/string/CharSequenceUtil;->equals(Ljava/lang/CharSequence;I[CII)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 121
    iget p1, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$StyleAlterFilter;->match:I

    add-int/2addr p1, p3

    iput p1, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$StyleAlterFilter;->match:I

    return-void

    :cond_1
    const/4 p1, 0x0

    .line 123
    iput p1, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$StyleAlterFilter;->match:I

    const/4 p1, 0x1

    .line 124
    iput-boolean p1, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$StyleAlterFilter;->nomatch:Z

    :cond_2
    :goto_0
    return-void
.end method

.method public writeEvent(Lat/stefl/commons/lwxml/LWXMLEvent;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 73
    iget-boolean v0, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$StyleAlterFilter;->done:Z

    if-nez v0, :cond_5

    .line 74
    sget-object v0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$1;->$SwitchMap$at$stefl$commons$lwxml$LWXMLEvent:[I

    invoke-virtual {p1}, Lat/stefl/commons/lwxml/LWXMLEvent;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_4

    const/4 v3, 0x2

    const-string v4, "class"

    if-eq v0, v3, :cond_2

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 82
    :cond_0
    iget-boolean v0, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$StyleAlterFilter;->styled:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$StyleAlterFilter;->style:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$StyleAlterFilter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    iget-object v1, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$StyleAlterFilter;->style:Ljava/lang/String;

    invoke-virtual {v0, v4, v1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 84
    :cond_1
    iput-boolean v2, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$StyleAlterFilter;->done:Z

    goto :goto_0

    .line 79
    :cond_2
    iget v0, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$StyleAlterFilter;->match:I

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v3

    if-lt v0, v3, :cond_3

    move v1, v2

    :cond_3
    iput-boolean v1, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$StyleAlterFilter;->styled:Z

    goto :goto_0

    .line 76
    :cond_4
    iput-boolean v1, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$StyleAlterFilter;->nomatch:Z

    .line 91
    :cond_5
    :goto_0
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$StyleAlterFilter;->out:Lat/stefl/commons/lwxml/writer/LWXMLWriter;

    invoke-virtual {v0, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeEvent(Lat/stefl/commons/lwxml/LWXMLEvent;)V

    return-void
.end method
