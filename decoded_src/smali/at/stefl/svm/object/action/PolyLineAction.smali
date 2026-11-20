.class public Lat/stefl/svm/object/action/PolyLineAction;
.super Lat/stefl/svm/object/action/SVMAction;
.source "PolyLineAction.java"


# instance fields
.field private lineInfo:Lat/stefl/svm/object/basic/LineInfo;

.field private simplePolygon:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lat/stefl/commons/math/vector/Vector2i;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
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

    .line 64
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readPolygon()Ljava/util/List;

    move-result-object p3

    iput-object p3, p0, Lat/stefl/svm/object/action/PolyLineAction;->simplePolygon:Ljava/util/List;

    const/4 p3, 0x2

    if-lt p2, p3, :cond_0

    .line 67
    new-instance p3, Lat/stefl/svm/object/basic/LineInfo;

    invoke-direct {p3}, Lat/stefl/svm/object/basic/LineInfo;-><init>()V

    iput-object p3, p0, Lat/stefl/svm/object/action/PolyLineAction;->lineInfo:Lat/stefl/svm/object/basic/LineInfo;

    .line 68
    invoke-virtual {p3, p1}, Lat/stefl/svm/object/basic/LineInfo;->deserialize(Lat/stefl/svm/io/SVMDataInputStream;)Lat/stefl/svm/object/SVMVersionObject;

    const/4 p3, 0x3

    if-lt p2, p3, :cond_0

    .line 71
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readBoolean()Z

    :cond_0
    return-void
.end method

.method public getLineInfo()Lat/stefl/svm/object/basic/LineInfo;
    .locals 1

    .line 33
    iget-object v0, p0, Lat/stefl/svm/object/action/PolyLineAction;->lineInfo:Lat/stefl/svm/object/basic/LineInfo;

    return-object v0
.end method

.method public getSimplePolygon()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lat/stefl/commons/math/vector/Vector2i;",
            ">;"
        }
    .end annotation

    .line 29
    iget-object v0, p0, Lat/stefl/svm/object/action/PolyLineAction;->simplePolygon:Ljava/util/List;

    return-object v0
.end method

.method protected getVersion()I
    .locals 1

    const/4 v0, 0x3

    return v0
.end method

.method protected serializeContent(Lat/stefl/svm/io/SVMDataOutputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 51
    iget-object v0, p0, Lat/stefl/svm/object/action/PolyLineAction;->simplePolygon:Ljava/util/List;

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writePolygon(Ljava/util/List;)V

    .line 54
    iget-object v0, p0, Lat/stefl/svm/object/action/PolyLineAction;->lineInfo:Lat/stefl/svm/object/basic/LineInfo;

    invoke-virtual {v0, p1}, Lat/stefl/svm/object/basic/LineInfo;->serialize(Lat/stefl/svm/io/SVMDataOutputStream;)V

    const/4 v0, 0x0

    .line 58
    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeBoolean(Z)V

    return-void
.end method

.method public setLineInfo(Lat/stefl/svm/object/basic/LineInfo;)V
    .locals 0

    .line 41
    iput-object p1, p0, Lat/stefl/svm/object/action/PolyLineAction;->lineInfo:Lat/stefl/svm/object/basic/LineInfo;

    return-void
.end method

.method public setSimplePolygon(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lat/stefl/commons/math/vector/Vector2i;",
            ">;)V"
        }
    .end annotation

    .line 37
    iput-object p1, p0, Lat/stefl/svm/object/action/PolyLineAction;->simplePolygon:Ljava/util/List;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 19
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "PolyLineAction [simplePolygon="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 21
    iget-object v1, p0, Lat/stefl/svm/object/action/PolyLineAction;->simplePolygon:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 22
    const-string v1, ", lineInfo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 23
    iget-object v1, p0, Lat/stefl/svm/object/action/PolyLineAction;->lineInfo:Lat/stefl/svm/object/basic/LineInfo;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 24
    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 25
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
