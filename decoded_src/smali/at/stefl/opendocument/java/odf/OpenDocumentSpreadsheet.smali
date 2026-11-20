.class public final Lat/stefl/opendocument/java/odf/OpenDocumentSpreadsheet;
.super Lat/stefl/opendocument/java/odf/OpenDocument;
.source "OpenDocumentSpreadsheet.java"


# instance fields
.field private tableMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lat/stefl/commons/math/vector/Vector2i;",
            ">;"
        }
    .end annotation
.end field

.field private tableNames:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lat/stefl/opendocument/java/odf/OpenDocumentFile;)V
    .locals 0

    .line 18
    invoke-direct {p0, p1}, Lat/stefl/opendocument/java/odf/OpenDocument;-><init>(Lat/stefl/opendocument/java/odf/OpenDocumentFile;)V

    return-void
.end method


# virtual methods
.method public getDocumentType()Lat/stefl/opendocument/java/odf/OpenDocumentType;
    .locals 1

    .line 23
    sget-object v0, Lat/stefl/opendocument/java/odf/OpenDocumentType;->SPREADSHEET:Lat/stefl/opendocument/java/odf/OpenDocumentType;

    return-object v0
.end method

.method public getTableCount()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 28
    invoke-virtual {p0}, Lat/stefl/opendocument/java/odf/OpenDocumentSpreadsheet;->getTableDimensionMap()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    return v0
.end method

.method public getTableDimensionMap()Ljava/util/Map;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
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

    .line 33
    iget-object v0, p0, Lat/stefl/opendocument/java/odf/OpenDocumentSpreadsheet;->tableMap:Ljava/util/Map;

    if-nez v0, :cond_0

    .line 34
    new-instance v0, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;

    .line 35
    invoke-virtual {p0}, Lat/stefl/opendocument/java/odf/OpenDocumentSpreadsheet;->getContent()Ljava/io/InputStream;

    move-result-object v1

    invoke-direct {v0, v1}, Lat/stefl/commons/lwxml/reader/LWXMLStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-static {v0}, Lat/stefl/opendocument/java/odf/TableSizeUtil;->parseTableMap(Lat/stefl/commons/lwxml/reader/LWXMLReader;)Ljava/util/LinkedHashMap;

    move-result-object v0

    .line 34
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lat/stefl/opendocument/java/odf/OpenDocumentSpreadsheet;->tableMap:Ljava/util/Map;

    .line 38
    :cond_0
    iget-object v0, p0, Lat/stefl/opendocument/java/odf/OpenDocumentSpreadsheet;->tableMap:Ljava/util/Map;

    return-object v0
.end method

.method public getTableNames()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 42
    iget-object v0, p0, Lat/stefl/opendocument/java/odf/OpenDocumentSpreadsheet;->tableNames:Ljava/util/List;

    if-nez v0, :cond_0

    .line 43
    new-instance v0, Ljava/util/ArrayList;

    .line 44
    invoke-virtual {p0}, Lat/stefl/opendocument/java/odf/OpenDocumentSpreadsheet;->getTableDimensionMap()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 43
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lat/stefl/opendocument/java/odf/OpenDocumentSpreadsheet;->tableNames:Ljava/util/List;

    .line 47
    :cond_0
    iget-object v0, p0, Lat/stefl/opendocument/java/odf/OpenDocumentSpreadsheet;->tableNames:Ljava/util/List;

    return-object v0
.end method
