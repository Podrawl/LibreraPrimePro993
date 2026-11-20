.class public Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;
.super Lat/stefl/opendocument/java/translator/content/SpreadsheetTableElementTranslator;
.source "SpreadsheetTableTranslator.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$CachedCell;,
        Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$StyleAlterFilter;
    }
.end annotation


# static fields
.field private static final CELL_ELEMENT_NAME:Ljava/lang/String; = "table:table-cell"

.field private static final COLUMN_ELEMENT_NAME:Ljava/lang/String; = "table:table-column"

.field private static final ROW_ELEMENT_NAME:Ljava/lang/String; = "table:table-row"

.field private static final SHAPES_ELEMENT_NAME:Ljava/lang/String; = "table:shapes"

.field private static final TABLE_ELEMENT_NAME:Ljava/lang/String; = "table:table"

.field private static final TABLE_NAME_ATTRIBUTE_NAME:Ljava/lang/String; = "table:name"


# instance fields
.field private final cellTranslator:Lat/stefl/opendocument/java/translator/content/SpreadsheetTableCellTranslator;

.field private final columnTranslation:Lat/stefl/opendocument/java/translator/content/SpreadsheetTableColumnTranslator;

.field private final contentTranslator:Lat/stefl/opendocument/java/translator/content/ContentTranslator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lat/stefl/opendocument/java/translator/content/ContentTranslator<",
            "Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;",
            ">;"
        }
    .end annotation
.end field

.field private final currentColumnDefaultStyles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private currentColumnDefaultStylesIterator:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private currentTableDimension:Lat/stefl/commons/math/vector/Vector2i;

.field private final rowTranslation:Lat/stefl/opendocument/java/translator/content/SpreadsheetTableRowTranslator;

.field private final tmpRowHead:Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;

.field private final untilShapes:Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;


# direct methods
.method public constructor <init>(Lat/stefl/opendocument/java/translator/content/ContentTranslator;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lat/stefl/opendocument/java/translator/content/ContentTranslator<",
            "Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;",
            ">;)V"
        }
    .end annotation

    .line 155
    const-string v0, "table"

    invoke-direct {p0, v0}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableElementTranslator;-><init>(Ljava/lang/String;)V

    .line 137
    new-instance v0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableColumnTranslator;

    invoke-direct {v0}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableColumnTranslator;-><init>()V

    iput-object v0, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->columnTranslation:Lat/stefl/opendocument/java/translator/content/SpreadsheetTableColumnTranslator;

    .line 138
    new-instance v0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableRowTranslator;

    invoke-direct {v0}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableRowTranslator;-><init>()V

    iput-object v0, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->rowTranslation:Lat/stefl/opendocument/java/translator/content/SpreadsheetTableRowTranslator;

    .line 139
    new-instance v0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableCellTranslator;

    invoke-direct {v0}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableCellTranslator;-><init>()V

    iput-object v0, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->cellTranslator:Lat/stefl/opendocument/java/translator/content/SpreadsheetTableCellTranslator;

    .line 146
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->currentColumnDefaultStyles:Ljava/util/List;

    .line 149
    new-instance v0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;

    invoke-direct {v0}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;-><init>()V

    iput-object v0, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->untilShapes:Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;

    .line 151
    new-instance v0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;

    invoke-direct {v0}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;-><init>()V

    iput-object v0, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->tmpRowHead:Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;

    .line 157
    iput-object p1, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->contentTranslator:Lat/stefl/opendocument/java/translator/content/ContentTranslator;

    .line 159
    const-string p1, "table:name"

    invoke-virtual {p0, p1}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->addParseAttribute(Ljava/lang/String;)V

    .line 161
    const-string p1, "border"

    const-string v0, "0"

    invoke-virtual {p0, p1, v0}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->addNewAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 162
    const-string p1, "cellspacing"

    invoke-virtual {p0, p1, v0}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->addNewAttribute(Ljava/lang/String;Ljava/lang/String;)V

    .line 163
    const-string p1, "cellpadding"

    invoke-virtual {p0, p1, v0}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->addNewAttribute(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private addCurrentColumnDefaultStyleName(Ljava/lang/String;I)V
    .locals 2

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p2, :cond_0

    .line 200
    iget-object v1, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->currentColumnDefaultStyles:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private cacheCell(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Ljava/util/LinkedList;IZLat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;)I
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;",
            "Ljava/util/LinkedList<",
            "Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$CachedCell;",
            ">;IZ",
            "Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;",
            ")I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-lez p3, :cond_2

    .line 519
    new-instance v0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;

    invoke-direct {v0}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;-><init>()V

    .line 521
    iget-object v1, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->cellTranslator:Lat/stefl/opendocument/java/translator/content/SpreadsheetTableCellTranslator;

    invoke-virtual {v1, p1, v0, p5}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableCellTranslator;->translate(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    .line 522
    iget-object v1, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->cellTranslator:Lat/stefl/opendocument/java/translator/content/SpreadsheetTableCellTranslator;

    invoke-virtual {v1}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableCellTranslator;->getCurrentRepeated()I

    move-result v1

    if-le v1, p3, :cond_0

    if-eqz p4, :cond_1

    .line 526
    invoke-virtual {p5}, Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;->setOutputTruncated()V

    goto :goto_0

    :cond_0
    move p3, v1

    .line 529
    :cond_1
    :goto_0
    invoke-direct {p0, p1, v0, p5}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->translateCellContent(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;)V

    .line 530
    iget-object p4, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->cellTranslator:Lat/stefl/opendocument/java/translator/content/SpreadsheetTableCellTranslator;

    invoke-virtual {p4, p1, v0, p5}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableCellTranslator;->translate(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    .line 532
    iget-object p1, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->cellTranslator:Lat/stefl/opendocument/java/translator/content/SpreadsheetTableCellTranslator;

    invoke-static {p1, v0}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$CachedCell;->-$$Nest$sminstance(Lat/stefl/opendocument/java/translator/content/SpreadsheetTableCellTranslator;Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;)Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$CachedCell;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return p3

    .line 517
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method private getCurrentColumnDefaultStyle()Ljava/lang/String;
    .locals 2

    .line 181
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->currentColumnDefaultStylesIterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move-object v0, v1

    goto :goto_0

    .line 182
    :cond_0
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->currentColumnDefaultStylesIterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    :goto_0
    if-nez v0, :cond_1

    return-object v1

    :cond_1
    return-object v0
.end method

.method private resetColumnDefaultStyle()V
    .locals 1

    .line 174
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->currentColumnDefaultStyles:Ljava/util/List;

    .line 175
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    iput-object v0, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->currentColumnDefaultStylesIterator:Ljava/util/Iterator;

    return-void
.end method

.method private spanCurrentColumnDefaultStyle(I)V
    .locals 2

    if-ltz p1, :cond_3

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p1, :cond_2

    .line 192
    iget-object v1, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->currentColumnDefaultStylesIterator:Ljava/util/Iterator;

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 193
    :cond_0
    iget-object v1, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->currentColumnDefaultStylesIterator:Ljava/util/Iterator;

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->currentColumnDefaultStylesIterator:Ljava/util/Iterator;

    .line 194
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return-void

    .line 188
    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method private translateCell(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;IZLat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-lez p3, :cond_4

    .line 483
    new-instance v0, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;

    invoke-direct {v0}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;-><init>()V

    .line 484
    new-instance v1, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;

    .line 485
    invoke-direct {p0}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->getCurrentColumnDefaultStyle()Ljava/lang/String;

    move-result-object v2

    .line 484
    invoke-static {p2, p5, v2}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$StyleAlterFilter;->-$$Nest$sminstance(Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;Ljava/lang/String;)Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$StyleAlterFilter;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Lat/stefl/commons/lwxml/writer/LWXMLTeeWriter;-><init>(Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/commons/lwxml/writer/LWXMLWriter;)V

    .line 487
    iget-object v2, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->cellTranslator:Lat/stefl/opendocument/java/translator/content/SpreadsheetTableCellTranslator;

    invoke-virtual {v2, p1, v1, p5}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableCellTranslator;->translate(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    .line 488
    iget-object v2, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->cellTranslator:Lat/stefl/opendocument/java/translator/content/SpreadsheetTableCellTranslator;

    invoke-virtual {v2}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableCellTranslator;->getCurrentRepeated()I

    move-result v2

    if-le v2, p3, :cond_0

    if-eqz p4, :cond_1

    .line 492
    invoke-virtual {p5}, Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;->setOutputTruncated()V

    goto :goto_0

    :cond_0
    move p3, v2

    :cond_1
    :goto_0
    const/4 p4, 0x1

    if-ne p3, p4, :cond_2

    move-object v1, p2

    .line 497
    :cond_2
    invoke-direct {p0, p1, v1, p5}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->translateCellContent(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;)V

    .line 498
    iget-object v2, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->cellTranslator:Lat/stefl/opendocument/java/translator/content/SpreadsheetTableCellTranslator;

    invoke-virtual {v2, p1, v1, p5}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableCellTranslator;->translate(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    .line 500
    iget-object p1, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->cellTranslator:Lat/stefl/opendocument/java/translator/content/SpreadsheetTableCellTranslator;

    invoke-virtual {p1}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableCellTranslator;->getCurrentSpan()I

    move-result p1

    sub-int/2addr p1, p4

    invoke-direct {p0, p1}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->spanCurrentColumnDefaultStyle(I)V

    const/4 p1, 0x0

    :goto_1
    add-int/lit8 v1, p3, -0x1

    if-ge p1, v1, :cond_3

    .line 504
    invoke-direct {p0}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->getCurrentColumnDefaultStyle()Ljava/lang/String;

    move-result-object v1

    .line 503
    invoke-static {p2, p5, v1}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$StyleAlterFilter;->-$$Nest$sminstance(Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;Ljava/lang/String;)Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$StyleAlterFilter;

    move-result-object v1

    invoke-virtual {v0, v1}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->writeTo(Lat/stefl/commons/lwxml/writer/LWXMLWriter;)V

    .line 505
    iget-object v1, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->cellTranslator:Lat/stefl/opendocument/java/translator/content/SpreadsheetTableCellTranslator;

    invoke-virtual {v1}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableCellTranslator;->getCurrentSpan()I

    move-result v1

    sub-int/2addr v1, p4

    invoke-direct {p0, v1}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->spanCurrentColumnDefaultStyle(I)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    :cond_3
    return p3

    .line 481
    :cond_4
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method private translateCellContent(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 539
    invoke-virtual {p1}, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->touchEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    invoke-virtual {v0}, Lat/stefl/commons/lwxml/LWXMLEvent;->isEndElement()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 540
    const-string p1, "br"

    invoke-virtual {p2, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeStartElement(Ljava/lang/String;)V

    .line 541
    invoke-virtual {p2}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeEndEmptyElement()V

    return-void

    .line 545
    :cond_0
    new-instance v0, Lat/stefl/commons/lwxml/reader/LWXMLBranchReader;

    invoke-direct {v0, p1}, Lat/stefl/commons/lwxml/reader/LWXMLBranchReader;-><init>(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V

    .line 546
    iget-object v1, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->contentTranslator:Lat/stefl/opendocument/java/translator/content/ContentTranslator;

    invoke-virtual {v1, v0, p2, p3}, Lat/stefl/opendocument/java/translator/content/ContentTranslator;->translate(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    .line 547
    invoke-virtual {p1}, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->unreadEvent()V

    return-void
.end method

.method private translateCells(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/util/LinkedList;ZLat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;",
            "Lat/stefl/commons/lwxml/writer/LWXMLWriter;",
            "Ljava/util/LinkedList<",
            "Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$CachedCell;",
            ">;Z",
            "Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 415
    invoke-virtual {p5}, Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;->getSettings()Lat/stefl/opendocument/java/translator/settings/TranslationSettings;

    move-result-object v0

    invoke-virtual {v0}, Lat/stefl/opendocument/java/translator/settings/TranslationSettings;->getMaxTableDimension()Lat/stefl/commons/math/vector/Vector2i;

    move-result-object v0

    .line 416
    invoke-virtual {v0}, Lat/stefl/commons/math/vector/Vector2i;->getX()I

    move-result v0

    .line 417
    iget-object v1, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->currentTableDimension:Lat/stefl/commons/math/vector/Vector2i;

    invoke-virtual {v1}, Lat/stefl/commons/math/vector/Vector2i;->getX()I

    move-result v1

    const/4 v2, 0x0

    if-le v1, v0, :cond_0

    const/4 v1, 0x1

    move v7, v1

    move v1, v0

    goto :goto_0

    :cond_0
    move v7, v2

    .line 428
    :goto_0
    iget-object v3, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->currentTableDimension:Lat/stefl/commons/math/vector/Vector2i;

    invoke-virtual {v3}, Lat/stefl/commons/math/vector/Vector2i;->getX()I

    move-result v3

    const-string v4, "table:table-row"

    if-ge v2, v3, :cond_8

    .line 429
    invoke-virtual {p1}, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v3

    .line 431
    sget-object v5, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$1;->$SwitchMap$at$stefl$commons$lwxml$LWXMLEvent:[I

    invoke-virtual {v3}, Lat/stefl/commons/lwxml/LWXMLEvent;->ordinal()I

    move-result v3

    aget v3, v5, v3

    const/4 v5, 0x4

    if-eq v3, v5, :cond_4

    const/4 v5, 0x5

    if-eq v3, v5, :cond_1

    const/4 v5, 0x6

    if-eq v3, v5, :cond_1

    move-object v5, p2

    move-object v8, p5

    move-object p2, p1

    goto :goto_2

    .line 457
    :cond_1
    invoke-virtual {p1}, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->readValue()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_3

    .line 460
    invoke-virtual {v4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2

    goto :goto_1

    .line 464
    :cond_2
    new-instance p1, Lat/stefl/commons/lwxml/LWXMLIllegalElementException;

    invoke-direct {p1, p2}, Lat/stefl/commons/lwxml/LWXMLIllegalElementException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 461
    :cond_3
    :goto_1
    invoke-virtual {p1, p2}, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->unreadEvent(Ljava/lang/String;)V

    return-void

    .line 433
    :cond_4
    invoke-virtual {p1}, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->readValue()Ljava/lang/String;

    move-result-object v3

    .line 435
    const-string v5, "table:table-cell"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_7

    if-lt v2, v0, :cond_5

    .line 437
    invoke-virtual {p5}, Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;->setOutputTruncated()V

    goto :goto_3

    .line 441
    :cond_5
    invoke-virtual {p1, v3}, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->unreadEvent(Ljava/lang/String;)V

    if-eqz p4, :cond_6

    sub-int v6, v1, v2

    move-object v3, p0

    move-object v4, p1

    move-object v5, p3

    move-object v8, p5

    .line 444
    invoke-direct/range {v3 .. v8}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->cacheCell(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Ljava/util/LinkedList;IZLat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;)I

    move-result p1

    add-int/2addr v2, p1

    move-object v5, p2

    move-object p2, v4

    goto :goto_2

    :cond_6
    move-object v4, p1

    move-object v8, p5

    sub-int v6, v1, v2

    move-object v3, p0

    move-object v5, p2

    .line 447
    invoke-direct/range {v3 .. v8}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->translateCell(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;IZLat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;)I

    move-result p1

    move-object p2, v4

    add-int/2addr v2, p1

    goto :goto_2

    :cond_7
    move-object v5, p2

    move-object v8, p5

    move-object p2, p1

    .line 451
    invoke-static {p2}, Lat/stefl/commons/lwxml/LWXMLUtil;->flushBranch(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V

    :goto_2
    move-object p1, p2

    move-object p2, v5

    move-object p5, v8

    goto :goto_0

    :cond_8
    :goto_3
    move-object p2, p1

    .line 472
    invoke-static {p2, v4}, Lat/stefl/commons/lwxml/LWXMLUtil;->flushUntilEndElement(Lat/stefl/commons/lwxml/reader/LWXMLReader;Ljava/lang/String;)V

    .line 473
    invoke-virtual {p2, v4}, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->unreadEvent(Ljava/lang/String;)V

    return-void
.end method

.method private translateColumn(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 318
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->columnTranslation:Lat/stefl/opendocument/java/translator/content/SpreadsheetTableColumnTranslator;

    invoke-virtual {v0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableColumnTranslator;->translate(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    .line 320
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->columnTranslation:Lat/stefl/opendocument/java/translator/content/SpreadsheetTableColumnTranslator;

    .line 321
    invoke-virtual {v0}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableColumnTranslator;->getCurrentDefaultCellStyle()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->columnTranslation:Lat/stefl/opendocument/java/translator/content/SpreadsheetTableColumnTranslator;

    .line 322
    invoke-virtual {v1}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableColumnTranslator;->getCurrentSpan()I

    move-result v1

    .line 320
    invoke-direct {p0, v0, v1}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->addCurrentColumnDefaultStyleName(Ljava/lang/String;I)V

    .line 324
    invoke-virtual {p1}, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->touchEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v0

    invoke-virtual {v0}, Lat/stefl/commons/lwxml/LWXMLEvent;->isEndElement()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 326
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->columnTranslation:Lat/stefl/opendocument/java/translator/content/SpreadsheetTableColumnTranslator;

    invoke-virtual {v0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableColumnTranslator;->translate(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    return-void

    .line 324
    :cond_0
    new-instance p2, Lat/stefl/commons/lwxml/LWXMLIllegalEventException;

    invoke-direct {p2, p1}, Lat/stefl/commons/lwxml/LWXMLIllegalEventException;-><init>(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V

    throw p2
.end method

.method private translateColumns(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 280
    const-string v0, "colgroup"

    invoke-virtual {p2, v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeStartElement(Ljava/lang/String;)V

    .line 284
    :goto_0
    invoke-virtual {p1}, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v1

    .line 286
    sget-object v2, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$1;->$SwitchMap$at$stefl$commons$lwxml$LWXMLEvent:[I

    invoke-virtual {v1}, Lat/stefl/commons/lwxml/LWXMLEvent;->ordinal()I

    move-result v1

    aget v1, v2, v1

    const/4 v2, 0x4

    const-string v3, "table:table-column"

    if-eq v1, v2, :cond_1

    const/4 v2, 0x5

    if-eq v1, v2, :cond_0

    const/4 v2, 0x6

    if-eq v1, v2, :cond_3

    goto :goto_0

    .line 302
    :cond_0
    invoke-virtual {p1}, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->readValue()Ljava/lang/String;

    move-result-object p3

    .line 304
    invoke-virtual {p3, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 305
    invoke-virtual {p1, p3}, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->unreadEvent(Ljava/lang/String;)V

    goto :goto_1

    .line 288
    :cond_1
    invoke-virtual {p1}, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->readValue()Ljava/lang/String;

    move-result-object v1

    .line 290
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 291
    invoke-virtual {p1, v1}, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->unreadEvent(Ljava/lang/String;)V

    .line 292
    invoke-direct {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->translateColumn(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;)V

    goto :goto_0

    .line 293
    :cond_2
    const-string v2, "table:table-row"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 294
    invoke-virtual {p1, v1}, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->unreadEvent(Ljava/lang/String;)V

    .line 313
    :cond_3
    :goto_1
    invoke-virtual {p2, v0}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeEndElement(Ljava/lang/String;)V

    return-void

    .line 297
    :cond_4
    invoke-static {p1}, Lat/stefl/commons/lwxml/LWXMLUtil;->flushElement(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V

    goto :goto_0
.end method

.method private translateRow(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;ILat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;)I
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 368
    invoke-direct {p0}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->resetColumnDefaultStyle()V

    .line 370
    iget-object v3, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->rowTranslation:Lat/stefl/opendocument/java/translator/content/SpreadsheetTableRowTranslator;

    iget-object v4, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->tmpRowHead:Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;

    invoke-virtual {v3, p1, v4, p4}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableRowTranslator;->translate(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    .line 371
    iget-object v3, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->tmpRowHead:Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;

    invoke-virtual {v3}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->flush()V

    .line 373
    iget-object v3, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->rowTranslation:Lat/stefl/opendocument/java/translator/content/SpreadsheetTableRowTranslator;

    invoke-virtual {v3}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableRowTranslator;->getCurrentRepeated()I

    move-result v6

    const/4 v3, 0x1

    if-ne v6, v3, :cond_0

    .line 376
    iget-object v3, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->tmpRowHead:Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;

    invoke-virtual {v3, p2}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->writeTo(Lat/stefl/commons/lwxml/writer/LWXMLWriter;)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v5, p4

    .line 377
    invoke-direct/range {v0 .. v5}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->translateCells(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/util/LinkedList;ZLat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;)V

    .line 378
    iget-object v2, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->rowTranslation:Lat/stefl/opendocument/java/translator/content/SpreadsheetTableRowTranslator;

    invoke-virtual {v2, p1, p2, p4}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableRowTranslator;->translate(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    goto :goto_3

    .line 380
    :cond_0
    new-instance v3, Ljava/util/LinkedList;

    invoke-direct {v3}, Ljava/util/LinkedList;-><init>()V

    .line 381
    new-instance v7, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;

    invoke-direct {v7}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;-><init>()V

    const/4 v2, 0x0

    const/4 v4, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v5, p4

    .line 383
    invoke-direct/range {v0 .. v5}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->translateCells(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/util/LinkedList;ZLat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;)V

    .line 384
    iget-object v2, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->rowTranslation:Lat/stefl/opendocument/java/translator/content/SpreadsheetTableRowTranslator;

    invoke-virtual {v2, p1, v7, p4}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableRowTranslator;->translate(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    if-le v6, p3, :cond_1

    .line 388
    invoke-virtual {p4}, Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;->setOutputTruncated()V

    move v1, p3

    goto :goto_0

    :cond_1
    move v1, v6

    .line 391
    :goto_0
    invoke-virtual {p4}, Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;->getSettings()Lat/stefl/opendocument/java/translator/settings/TranslationSettings;

    move-result-object v2

    invoke-virtual {v2}, Lat/stefl/opendocument/java/translator/settings/TranslationSettings;->hasMaxRowRepetition()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 392
    invoke-virtual {p4}, Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;->getSettings()Lat/stefl/opendocument/java/translator/settings/TranslationSettings;

    move-result-object v2

    .line 393
    invoke-virtual {v2}, Lat/stefl/opendocument/java/translator/settings/TranslationSettings;->getMaxRowRepetition()I

    move-result v2

    if-le v1, v2, :cond_2

    .line 397
    invoke-virtual {p4}, Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;->setOutputTruncated()V

    move v6, v2

    goto :goto_1

    :cond_2
    move v6, v1

    :goto_1
    const/4 v1, 0x0

    :goto_2
    if-ge v1, v6, :cond_3

    .line 402
    iget-object v2, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->tmpRowHead:Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;

    invoke-virtual {v2, p2}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->writeTo(Lat/stefl/commons/lwxml/writer/LWXMLWriter;)V

    .line 403
    invoke-direct {p0, v3, p2, p4}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->writeRepeatCacheWriter(Ljava/util/LinkedList;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;)V

    .line 404
    invoke-virtual {v7, p2}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->writeTo(Lat/stefl/commons/lwxml/writer/LWXMLWriter;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 408
    :cond_3
    :goto_3
    iget-object v1, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->tmpRowHead:Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;

    invoke-virtual {v1}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->reset()V

    return v6
.end method

.method private translateRows(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 331
    invoke-virtual {p3}, Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;->getSettings()Lat/stefl/opendocument/java/translator/settings/TranslationSettings;

    move-result-object v0

    invoke-virtual {v0}, Lat/stefl/opendocument/java/translator/settings/TranslationSettings;->getMaxTableDimension()Lat/stefl/commons/math/vector/Vector2i;

    move-result-object v0

    invoke-virtual {v0}, Lat/stefl/commons/math/vector/Vector2i;->getY()I

    move-result v0

    .line 332
    iget-object v1, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->currentTableDimension:Lat/stefl/commons/math/vector/Vector2i;

    invoke-virtual {v1}, Lat/stefl/commons/math/vector/Vector2i;->getY()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v2, 0x0

    .line 336
    :cond_0
    :goto_0
    iget-object v3, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->currentTableDimension:Lat/stefl/commons/math/vector/Vector2i;

    invoke-virtual {v3}, Lat/stefl/commons/math/vector/Vector2i;->getY()I

    move-result v3

    const-string v4, "table:table"

    if-ge v2, v3, :cond_4

    .line 337
    invoke-virtual {p1}, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v3

    .line 339
    sget-object v5, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$1;->$SwitchMap$at$stefl$commons$lwxml$LWXMLEvent:[I

    invoke-virtual {v3}, Lat/stefl/commons/lwxml/LWXMLEvent;->ordinal()I

    move-result v3

    aget v3, v5, v3

    const/4 v5, 0x4

    if-eq v3, v5, :cond_2

    const/4 v5, 0x5

    if-eq v3, v5, :cond_1

    goto :goto_0

    .line 355
    :cond_1
    invoke-virtual {p1}, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->readValue()Ljava/lang/String;

    move-result-object v3

    .line 356
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    return-void

    .line 341
    :cond_2
    invoke-virtual {p1}, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->readValue()Ljava/lang/String;

    move-result-object v3

    .line 343
    const-string v5, "table:table-row"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    if-lt v2, v0, :cond_3

    .line 345
    invoke-virtual {p3}, Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;->setOutputTruncated()V

    goto :goto_1

    .line 349
    :cond_3
    invoke-virtual {p1, v3}, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->unreadEvent(Ljava/lang/String;)V

    sub-int v3, v1, v2

    .line 350
    invoke-direct {p0, p1, p2, v3, p3}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->translateRow(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;ILat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;)I

    move-result v3

    add-int/2addr v2, v3

    goto :goto_0

    .line 362
    :cond_4
    :goto_1
    invoke-static {p1, v4}, Lat/stefl/commons/lwxml/LWXMLUtil;->flushUntilEndElement(Lat/stefl/commons/lwxml/reader/LWXMLReader;Ljava/lang/String;)V

    return-void
.end method

.method private translateShapes(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 264
    invoke-virtual {p1}, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    .line 265
    invoke-virtual {p1}, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->readValue()Ljava/lang/String;

    move-result-object v0

    .line 267
    const-string v1, "table:shapes"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 268
    invoke-virtual {p1, v0}, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;->unreadEvent(Ljava/lang/String;)V

    return-void

    .line 272
    :cond_0
    invoke-static {p1}, Lat/stefl/commons/lwxml/LWXMLUtil;->flushStartElement(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V

    .line 273
    new-instance v0, Lat/stefl/commons/lwxml/reader/LWXMLBranchReader;

    invoke-direct {v0, p1}, Lat/stefl/commons/lwxml/reader/LWXMLBranchReader;-><init>(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V

    .line 275
    iget-object p1, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->contentTranslator:Lat/stefl/opendocument/java/translator/content/ContentTranslator;

    invoke-virtual {p1, v0, p2, p3}, Lat/stefl/opendocument/java/translator/content/ContentTranslator;->translate(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    return-void
.end method

.method private writeRepeatCacheWriter(Ljava/util/LinkedList;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/LinkedList<",
            "Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$CachedCell;",
            ">;",
            "Lat/stefl/commons/lwxml/writer/LWXMLWriter;",
            "Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 207
    invoke-virtual {p1}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$CachedCell;

    const/4 v1, 0x0

    .line 208
    :goto_1
    invoke-static {v0}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$CachedCell;->-$$Nest$fgetrepeat(Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$CachedCell;)I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 209
    invoke-direct {p0}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->getCurrentColumnDefaultStyle()Ljava/lang/String;

    move-result-object v2

    .line 210
    invoke-static {v0}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$CachedCell;->-$$Nest$fgetcell(Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$CachedCell;)Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;

    move-result-object v3

    invoke-static {p2, p3, v2}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$StyleAlterFilter;->-$$Nest$sminstance(Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;Ljava/lang/String;)Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$StyleAlterFilter;

    move-result-object v2

    invoke-virtual {v3, v2}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->writeTo(Lat/stefl/commons/lwxml/writer/LWXMLWriter;)V

    .line 212
    invoke-static {v0}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$CachedCell;->-$$Nest$fgetspan(Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator$CachedCell;)I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-direct {p0, v2}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->spanCurrentColumnDefaultStyle(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 215
    :cond_0
    invoke-direct {p0}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->resetColumnDefaultStyle()V

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public generateStyle(Ljava/io/Writer;Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 169
    const-class p2, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;

    .line 170
    invoke-static {p2, p1}, Lat/stefl/opendocument/java/translator/StyleScriptUtil;->pipeStyleResource(Ljava/lang/Class;Ljava/io/Writer;)V

    return-void
.end method

.method public bridge synthetic generateStyle(Ljava/io/Writer;Lat/stefl/opendocument/java/translator/context/TranslationContext;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 27
    check-cast p2, Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;

    invoke-virtual {p0, p1, p2}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->generateStyle(Ljava/io/Writer;Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;)V

    return-void
.end method

.method public translateAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 228
    iget-object p2, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->untilShapes:Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;

    invoke-super {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableElementTranslator;->translateAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    .line 230
    invoke-virtual {p3}, Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;->getDocument()Lat/stefl/opendocument/java/odf/OpenDocument;

    move-result-object p1

    check-cast p1, Lat/stefl/opendocument/java/odf/OpenDocumentSpreadsheet;

    invoke-virtual {p1}, Lat/stefl/opendocument/java/odf/OpenDocumentSpreadsheet;->getTableDimensionMap()Ljava/util/Map;

    move-result-object p1

    const-string p2, "table:name"

    .line 231
    invoke-virtual {p0, p2}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->getCurrentParsedAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lat/stefl/commons/math/vector/Vector2i;

    iput-object p1, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->currentTableDimension:Lat/stefl/commons/math/vector/Vector2i;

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

    .line 27
    check-cast p3, Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->translateAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;)V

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

    .line 27
    check-cast p1, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;

    check-cast p3, Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->translateAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;)V

    return-void
.end method

.method public translateChildren(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 244
    invoke-direct {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->translateShapes(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;)V

    .line 246
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->untilShapes:Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;

    invoke-virtual {v0, p2}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->writeTo(Lat/stefl/commons/lwxml/writer/LWXMLWriter;)V

    .line 247
    iget-object v0, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->untilShapes:Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;

    invoke-virtual {v0}, Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;->reset()V

    .line 253
    invoke-direct {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->translateColumns(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;)V

    .line 254
    invoke-direct {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->translateRows(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;)V

    .line 256
    iget-object p1, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->elementName:Ljava/lang/String;

    invoke-virtual {p2, p1}, Lat/stefl/commons/lwxml/writer/LWXMLWriter;->writeEndElement(Ljava/lang/String;)V

    .line 258
    iget-object p1, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->currentColumnDefaultStyles:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    const/4 p1, 0x0

    .line 259
    iput-object p1, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->currentColumnDefaultStylesIterator:Ljava/util/Iterator;

    return-void
.end method

.method public bridge synthetic translateChildren(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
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

    .line 27
    check-cast p3, Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->translateChildren(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;)V

    return-void
.end method

.method public bridge synthetic translateChildren(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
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

    .line 27
    check-cast p1, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;

    check-cast p3, Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->translateChildren(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;)V

    return-void
.end method

.method public translateEndAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 238
    iget-object p2, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->untilShapes:Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;

    invoke-super {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableElementTranslator;->translateEndAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    return-void
.end method

.method public bridge synthetic translateEndAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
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

    .line 27
    check-cast p3, Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->translateEndAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;)V

    return-void
.end method

.method public bridge synthetic translateEndAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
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

    .line 27
    check-cast p1, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;

    check-cast p3, Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->translateEndAttributeList(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;)V

    return-void
.end method

.method public translateEndElement(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 553
    new-instance p2, Lat/stefl/commons/lwxml/LWXMLIllegalEventException;

    invoke-direct {p2, p1}, Lat/stefl/commons/lwxml/LWXMLIllegalEventException;-><init>(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V

    throw p2
.end method

.method public bridge synthetic translateEndElement(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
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

    .line 27
    check-cast p3, Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->translateEndElement(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;)V

    return-void
.end method

.method public bridge synthetic translateEndElement(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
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

    .line 27
    check-cast p1, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;

    check-cast p3, Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->translateEndElement(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;)V

    return-void
.end method

.method public translateStartElement(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 222
    iget-object p2, p0, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->untilShapes:Lat/stefl/commons/lwxml/writer/LWXMLEventQueueWriter;

    invoke-super {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableElementTranslator;->translateStartElement(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V

    return-void
.end method

.method public bridge synthetic translateStartElement(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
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

    .line 27
    check-cast p3, Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->translateStartElement(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;)V

    return-void
.end method

.method public bridge synthetic translateStartElement(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Ljava/lang/Object;)V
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

    .line 27
    check-cast p1, Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;

    check-cast p3, Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;

    invoke-virtual {p0, p1, p2, p3}, Lat/stefl/opendocument/java/translator/content/SpreadsheetTableTranslator;->translateStartElement(Lat/stefl/commons/lwxml/reader/LWXMLPushbackReader;Lat/stefl/commons/lwxml/writer/LWXMLWriter;Lat/stefl/opendocument/java/translator/context/SpreadsheetTranslationContext;)V

    return-void
.end method
