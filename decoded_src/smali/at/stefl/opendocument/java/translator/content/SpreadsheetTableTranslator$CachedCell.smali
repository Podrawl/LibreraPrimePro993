.class Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$CachedCell;
.super Ljava/lang/Object;
.source "SpreadsheetTableTranslator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CachedCell"
.end annotation


# instance fields
.field private final cell:Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;

.field private final repeat:I

.field private final span:I


# direct methods
.method static bridge synthetic -$$Nest$fgetcell(Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$CachedCell;)Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;
    .locals 0

    iget-object p0, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$CachedCell;->cell:Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetrepeat(Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$CachedCell;)I
    .locals 0

    iget p0, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$CachedCell;->repeat:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetspan(Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$CachedCell;)I
    .locals 0

    iget p0, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$CachedCell;->span:I

    return p0
.end method

.method static bridge synthetic -$$Nest$sminstance(Lat/stefl/opendocument/java/translator/content/SpreadsheetTableCellTranslator;Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;)Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$CachedCell;
    .locals 0

    invoke-static {p0, p1}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$CachedCell;->instance(Lat/stefl/opendocument/java/translator/content/SpreadsheetTableCellTranslator;Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;)Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$CachedCell;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(IILat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;)V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput p1, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$CachedCell;->repeat:I

    .line 44
    iput p2, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$CachedCell;->span:I

    .line 45
    iput-object p3, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$CachedCell;->cell:Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;

    return-void
.end method

.method private static instance(Lat/stefl/opendocument/java/translator/content/SpreadsheetTableCellTranslator;Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;)Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$CachedCell;
    .locals 2

    .line 34
    new-instance v0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$CachedCell;

    invoke-virtual {p0}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableCellTranslator;->getCurrentRepeated()I

    move-result v1

    .line 35
    invoke-virtual {p0}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableCellTranslator;->getCurrentSpan()I

    move-result p0

    invoke-direct {v0, v1, p0, p1}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$CachedCell;-><init>(IILat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;)V

    return-object v0
.end method
