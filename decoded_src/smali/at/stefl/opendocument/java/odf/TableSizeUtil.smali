.class public Lat/stefl/opendocument/java/odf/TableSizeUtil;
.super Ljava/lang/Object;
.source "TableSizeUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;
    }
.end annotation


# static fields
.field private static final CELL_ATTRIBUTES:Lat/stefl/commons/io/StreamableStringSet;

.field private static final CELL_ELEMENT_NAME:Ljava/lang/String; = "table:table-cell"

.field private static final COLUMNS_REPEATED_ATTRIBUTE_NAME:Ljava/lang/String; = "table:number-columns-repeated"

.field private static final COLUMNS_SPANNED_ATTRIBUTE_NAME:Ljava/lang/String; = "table:number-columns-spanned"

.field private static final ROWS_REPEATED_ATTRIBUTE_NAME:Ljava/lang/String; = "table:number-rows-repeated"

.field private static final ROW_ELEMENT_NAME:Ljava/lang/String; = "table:table-row"

.field private static final TABLE_ELEMENT_NAME:Ljava/lang/String; = "table:table"

.field private static final TABLE_NAME_ATTRIBUTE:Ljava/lang/String; = "table:name"


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 81
    new-instance v0, Lat/stefl/commons/io/StreamableStringSet;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lat/stefl/commons/io/StreamableStringSet;-><init>(I)V

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "table:number-columns-repeated"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "table:number-columns-spanned"

    aput-object v3, v1, v2

    .line 82
    invoke-static {v0, v1}, Lat/stefl/commons/util/array/ArrayUtil;->toCollection(Ljava/util/Collection;[Ljava/lang/Object;)Ljava/util/Collection;

    move-result-object v0

    check-cast v0, Lat/stefl/commons/io/StreamableStringSet;

    sput-object v0, Lat/stefl/opendocument/java/odf/TableSizeUtil;->CELL_ATTRIBUTES:Lat/stefl/commons/io/StreamableStringSet;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 180
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static parseCell(Lat/stefl/commons/lwxml/reader/LWXMLReader;)Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 164
    new-instance v0, Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;-><init>(Lat/stefl/opendocument/java/odf/TableSizeUtil-IA;)V

    .line 166
    sget-object v1, Lat/stefl/opendocument/java/odf/TableSizeUtil;->CELL_ATTRIBUTES:Lat/stefl/commons/io/StreamableStringSet;

    invoke-static {p0, v1}, Lat/stefl/commons/lwxml/LWXMLUtil;->parseAttributes(Lat/stefl/commons/lwxml/reader/LWXMLReader;Lat/stefl/commons/io/StreamableStringSet;)Ljava/util/HashMap;

    move-result-object v1

    .line 168
    const-string v2, "table:number-columns-repeated"

    .line 169
    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const/4 v3, 0x1

    .line 168
    invoke-static {v2, v3}, Lat/stefl/commons/util/NumberUtil;->parseInt(Ljava/lang/String;I)I

    move-result v2

    .line 170
    const-string v4, "table:number-columns-spanned"

    .line 171
    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 170
    invoke-static {v1, v3}, Lat/stefl/commons/util/NumberUtil;->parseInt(Ljava/lang/String;I)I

    move-result v1

    mul-int/2addr v2, v1

    .line 174
    invoke-virtual {v0, v2}, Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;->setColumns(I)V

    .line 175
    invoke-static {p0}, Lat/stefl/opendocument/java/odf/OpenDocumentUtil;->isEmptyElement(Lat/stefl/commons/lwxml/reader/LWXMLReader;)Z

    move-result p0

    invoke-virtual {v0, p0}, Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;->setEmpty(Z)V

    return-object v0
.end method

.method private static parseRow(Lat/stefl/commons/lwxml/reader/LWXMLReader;)Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 137
    new-instance v0, Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;-><init>(Lat/stefl/opendocument/java/odf/TableSizeUtil-IA;)V

    .line 139
    const-string v1, "table:number-rows-repeated"

    invoke-static {p0, v1}, Lat/stefl/commons/lwxml/LWXMLUtil;->parseSingleAttribute(Lat/stefl/commons/lwxml/reader/LWXMLReader;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lat/stefl/commons/util/NumberUtil;->parseInt(Ljava/lang/String;I)I

    move-result v1

    .line 141
    invoke-virtual {v0, v1}, Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;->setRows(I)V

    .line 144
    new-instance v1, Lat/stefl/commons/lwxml/reader/LWXMLElementDelegationReader;

    invoke-direct {v1, p0}, Lat/stefl/commons/lwxml/reader/LWXMLElementDelegationReader;-><init>(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V

    .line 147
    :goto_0
    invoke-virtual {v1}, Lat/stefl/commons/lwxml/reader/LWXMLElementDelegationReader;->readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object p0

    .line 149
    sget-object v3, Lat/stefl/opendocument/java/odf/TableSizeUtil$1;->$SwitchMap$at$stefl$commons$lwxml$LWXMLEvent:[I

    invoke-virtual {p0}, Lat/stefl/commons/lwxml/LWXMLEvent;->ordinal()I

    move-result p0

    aget p0, v3, p0

    if-eq p0, v2, :cond_1

    const/4 v3, 0x2

    if-eq p0, v3, :cond_0

    goto :goto_0

    :cond_0
    return-object v0

    .line 151
    :cond_1
    invoke-virtual {v1}, Lat/stefl/commons/lwxml/reader/LWXMLElementDelegationReader;->readValue()Ljava/lang/String;

    move-result-object p0

    const-string v3, "table:table-cell"

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    goto :goto_0

    .line 152
    :cond_2
    invoke-virtual {v1}, Lat/stefl/commons/lwxml/reader/LWXMLElementDelegationReader;->getElementReader()Lat/stefl/commons/lwxml/reader/LWXMLElementReader;

    move-result-object p0

    invoke-static {p0}, Lat/stefl/opendocument/java/odf/TableSizeUtil;->parseCell(Lat/stefl/commons/lwxml/reader/LWXMLReader;)Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;

    move-result-object p0

    .line 153
    invoke-virtual {v0, p0}, Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;->addCell(Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;)V

    goto :goto_0
.end method

.method private static parseTableDimension(Lat/stefl/commons/lwxml/reader/LWXMLReader;Ljava/util/Map;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lat/stefl/commons/lwxml/reader/LWXMLReader;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lat/stefl/commons/math/vector/Vector2i;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 111
    new-instance v0, Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;-><init>(Lat/stefl/opendocument/java/odf/TableSizeUtil-IA;)V

    .line 113
    const-string v1, "table:name"

    invoke-static {p0, v1}, Lat/stefl/commons/lwxml/LWXMLUtil;->parseSingleAttribute(Lat/stefl/commons/lwxml/reader/LWXMLReader;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 116
    new-instance v2, Lat/stefl/commons/lwxml/reader/LWXMLElementDelegationReader;

    invoke-direct {v2, p0}, Lat/stefl/commons/lwxml/reader/LWXMLElementDelegationReader;-><init>(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V

    .line 119
    :goto_0
    invoke-virtual {v2}, Lat/stefl/commons/lwxml/reader/LWXMLElementDelegationReader;->readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object p0

    .line 121
    sget-object v3, Lat/stefl/opendocument/java/odf/TableSizeUtil$1;->$SwitchMap$at$stefl$commons$lwxml$LWXMLEvent:[I

    invoke-virtual {p0}, Lat/stefl/commons/lwxml/LWXMLEvent;->ordinal()I

    move-result p0

    aget p0, v3, p0

    const/4 v3, 0x1

    if-eq p0, v3, :cond_1

    const/4 v3, 0x2

    if-eq p0, v3, :cond_0

    goto :goto_0

    .line 128
    :cond_0
    invoke-virtual {v0}, Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;->getTableSize()Lat/stefl/commons/math/vector/Vector2i;

    move-result-object p0

    invoke-interface {p1, v1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 123
    :cond_1
    invoke-virtual {v2}, Lat/stefl/commons/lwxml/reader/LWXMLElementDelegationReader;->readValue()Ljava/lang/String;

    move-result-object p0

    const-string v3, "table:table-row"

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    goto :goto_0

    .line 124
    :cond_2
    invoke-virtual {v2}, Lat/stefl/commons/lwxml/reader/LWXMLElementDelegationReader;->getElementReader()Lat/stefl/commons/lwxml/reader/LWXMLElementReader;

    move-result-object p0

    invoke-static {p0}, Lat/stefl/opendocument/java/odf/TableSizeUtil;->parseRow(Lat/stefl/commons/lwxml/reader/LWXMLReader;)Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;

    move-result-object p0

    .line 125
    invoke-virtual {v0, p0}, Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;->addRow(Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;)V

    goto :goto_0
.end method

.method public static parseTableMap(Lat/stefl/commons/lwxml/reader/LWXMLReader;)Ljava/util/LinkedHashMap;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lat/stefl/commons/lwxml/reader/LWXMLReader;",
            ")",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Lat/stefl/commons/math/vector/Vector2i;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 88
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 91
    new-instance v1, Lat/stefl/commons/lwxml/reader/LWXMLElementDelegationReader;

    invoke-direct {v1, p0}, Lat/stefl/commons/lwxml/reader/LWXMLElementDelegationReader;-><init>(Lat/stefl/commons/lwxml/reader/LWXMLReader;)V

    .line 94
    :cond_0
    :goto_0
    invoke-virtual {v1}, Lat/stefl/commons/lwxml/reader/LWXMLElementDelegationReader;->readEvent()Lat/stefl/commons/lwxml/LWXMLEvent;

    move-result-object v2

    .line 96
    sget-object v3, Lat/stefl/opendocument/java/odf/TableSizeUtil$1;->$SwitchMap$at$stefl$commons$lwxml$LWXMLEvent:[I

    invoke-virtual {v2}, Lat/stefl/commons/lwxml/LWXMLEvent;->ordinal()I

    move-result v2

    aget v2, v3, v2

    const/4 v3, 0x1

    if-eq v2, v3, :cond_2

    const/4 v3, 0x2

    if-eq v2, v3, :cond_1

    goto :goto_0

    :cond_1
    return-object v0

    .line 98
    :cond_2
    invoke-virtual {p0}, Lat/stefl/commons/lwxml/reader/LWXMLReader;->readValue()Ljava/lang/String;

    move-result-object v2

    const-string v3, "table:table"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 99
    invoke-virtual {v1}, Lat/stefl/commons/lwxml/reader/LWXMLElementDelegationReader;->getElementReader()Lat/stefl/commons/lwxml/reader/LWXMLElementReader;

    move-result-object v2

    .line 98
    invoke-static {v2, v0}, Lat/stefl/opendocument/java/odf/TableSizeUtil;->parseTableDimension(Lat/stefl/commons/lwxml/reader/LWXMLReader;Ljava/util/Map;)V

    goto :goto_0
.end method
