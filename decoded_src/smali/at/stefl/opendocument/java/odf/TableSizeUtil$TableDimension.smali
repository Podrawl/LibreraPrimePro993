.class Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;
.super Ljava/lang/Object;
.source "TableSizeUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lat/stefl/opendocument/java/odf/TableSizeUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "TableDimension"
.end annotation


# instance fields
.field private collapsedColumns:I

.field private collapsedRows:I

.field private columns:I

.field private empty:Z

.field private rows:I


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 20
    iput-boolean v0, p0, Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;->empty:Z

    return-void
.end method

.method synthetic constructor <init>(Lat/stefl/opendocument/java/odf/TableSizeUtil-IA;)V
    .locals 0

    invoke-direct {p0}, Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;-><init>()V

    return-void
.end method


# virtual methods
.method public addCell(Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;)V
    .locals 3

    .line 45
    iget-boolean v0, p1, Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;->empty:Z

    if-eqz v0, :cond_0

    .line 46
    iget v0, p0, Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;->collapsedColumns:I

    iget p1, p1, Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;->columns:I

    add-int/2addr v0, p1

    iput v0, p0, Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;->collapsedColumns:I

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 48
    iput-boolean v0, p0, Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;->empty:Z

    .line 50
    iget v1, p0, Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;->columns:I

    iget v2, p0, Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;->collapsedColumns:I

    iget p1, p1, Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;->columns:I

    add-int/2addr v2, p1

    add-int/2addr v1, v2

    iput v1, p0, Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;->columns:I

    .line 52
    iput v0, p0, Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;->collapsedColumns:I

    return-void
.end method

.method public addRow(Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;)V
    .locals 3

    .line 57
    iget-boolean v0, p1, Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;->empty:Z

    if-eqz v0, :cond_0

    .line 58
    iget v0, p0, Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;->collapsedColumns:I

    iget v1, p1, Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;->columns:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;->collapsedColumns:I

    .line 59
    iget v0, p0, Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;->collapsedRows:I

    iget p1, p1, Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;->rows:I

    add-int/2addr v0, p1

    iput v0, p0, Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;->collapsedRows:I

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 61
    iput-boolean v0, p0, Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;->empty:Z

    .line 63
    iget v1, p0, Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;->columns:I

    iget v2, p1, Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;->columns:I

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, p0, Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;->columns:I

    .line 64
    iget v1, p0, Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;->rows:I

    iget v2, p0, Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;->collapsedRows:I

    iget p1, p1, Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;->rows:I

    add-int/2addr v2, p1

    add-int/2addr v1, v2

    iput v1, p0, Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;->rows:I

    .line 66
    iput v0, p0, Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;->collapsedColumns:I

    .line 67
    iput v0, p0, Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;->collapsedRows:I

    return-void
.end method

.method public getTableSize()Lat/stefl/commons/math/vector/Vector2i;
    .locals 3

    .line 29
    new-instance v0, Lat/stefl/commons/math/vector/Vector2i;

    iget v1, p0, Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;->columns:I

    iget v2, p0, Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;->rows:I

    invoke-direct {v0, v1, v2}, Lat/stefl/commons/math/vector/Vector2i;-><init>(II)V

    return-object v0
.end method

.method public setColumns(I)V
    .locals 0

    .line 37
    iput p1, p0, Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;->columns:I

    return-void
.end method

.method public setEmpty(Z)V
    .locals 0

    .line 33
    iput-boolean p1, p0, Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;->empty:Z

    return-void
.end method

.method public setRows(I)V
    .locals 0

    .line 41
    iput p1, p0, Lat/stefl/opendocument/java/odf/TableSizeUtil$TableDimension;->rows:I

    return-void
.end method
