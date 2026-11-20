.class public Lat/stefl/svm/object/action/PolyPolygonAction;
.super Lat/stefl/svm/object/action/SVMAction;
.source "PolyPolygonAction.java"


# instance fields
.field private simplePolyPolygon:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Lat/stefl/commons/math/vector/Vector2i;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Lat/stefl/svm/object/action/SVMAction;-><init>()V

    return-void
.end method


# virtual methods
.method protected deserializeContent(Lat/stefl/svm/io/SVMDataInputStream;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 48
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readPolyPolygon()Ljava/util/List;

    move-result-object p3

    iput-object p3, p0, Lat/stefl/svm/object/action/PolyPolygonAction;->simplePolyPolygon:Ljava/util/List;

    const/4 p3, 0x2

    if-lt p2, p3, :cond_0

    .line 51
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readUnsignedShort()I

    move-result p1

    const/4 p2, 0x0

    :goto_0
    if-ge p2, p1, :cond_0

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public getSimplePolyPolygon()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Lat/stefl/commons/math/vector/Vector2i;",
            ">;>;"
        }
    .end annotation

    .line 24
    iget-object v0, p0, Lat/stefl/svm/object/action/PolyPolygonAction;->simplePolyPolygon:Ljava/util/List;

    return-object v0
.end method

.method protected getVersion()I
    .locals 1

    const/4 v0, 0x2

    return v0
.end method

.method protected serializeContent(Lat/stefl/svm/io/SVMDataOutputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 38
    iget-object v0, p0, Lat/stefl/svm/object/action/PolyPolygonAction;->simplePolyPolygon:Ljava/util/List;

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writePolyPolygon(Ljava/util/List;)V

    const/4 v0, 0x0

    .line 42
    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnsignedShort(I)V

    return-void
.end method

.method public setSimplePolyPolygon(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Lat/stefl/commons/math/vector/Vector2i;",
            ">;>;)V"
        }
    .end annotation

    .line 28
    iput-object p1, p0, Lat/stefl/svm/object/action/PolyPolygonAction;->simplePolyPolygon:Ljava/util/List;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 16
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "PolyPolygonAction [simplePolyPolygon="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 18
    iget-object v1, p0, Lat/stefl/svm/object/action/PolyPolygonAction;->simplePolyPolygon:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 19
    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 20
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
