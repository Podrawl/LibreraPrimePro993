.class public Lat/stefl/svm/object/action/LineAction;
.super Lat/stefl/svm/object/action/SVMAction;
.source "LineAction.java"


# instance fields
.field private endPoint:Lat/stefl/commons/math/vector/Vector2i;

.field private lineInfo:Lat/stefl/svm/object/basic/LineInfo;

.field private startPoint:Lat/stefl/commons/math/vector/Vector2i;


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

    .line 70
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readPoint()Lat/stefl/commons/math/vector/Vector2i;

    move-result-object p3

    iput-object p3, p0, Lat/stefl/svm/object/action/LineAction;->startPoint:Lat/stefl/commons/math/vector/Vector2i;

    .line 71
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readPoint()Lat/stefl/commons/math/vector/Vector2i;

    move-result-object p3

    iput-object p3, p0, Lat/stefl/svm/object/action/LineAction;->endPoint:Lat/stefl/commons/math/vector/Vector2i;

    const/4 p3, 0x2

    if-lt p2, p3, :cond_0

    .line 74
    new-instance p2, Lat/stefl/svm/object/basic/LineInfo;

    invoke-direct {p2}, Lat/stefl/svm/object/basic/LineInfo;-><init>()V

    iput-object p2, p0, Lat/stefl/svm/object/action/LineAction;->lineInfo:Lat/stefl/svm/object/basic/LineInfo;

    .line 75
    invoke-virtual {p2, p1}, Lat/stefl/svm/object/basic/LineInfo;->deserialize(Lat/stefl/svm/io/SVMDataInputStream;)Lat/stefl/svm/object/SVMVersionObject;

    :cond_0
    return-void
.end method

.method public getEndPoint()Lat/stefl/commons/math/vector/Vector2i;
    .locals 1

    .line 38
    iget-object v0, p0, Lat/stefl/svm/object/action/LineAction;->endPoint:Lat/stefl/commons/math/vector/Vector2i;

    return-object v0
.end method

.method public getLineInfo()Lat/stefl/svm/object/basic/LineInfo;
    .locals 1

    .line 30
    iget-object v0, p0, Lat/stefl/svm/object/action/LineAction;->lineInfo:Lat/stefl/svm/object/basic/LineInfo;

    return-object v0
.end method

.method public getStartPoint()Lat/stefl/commons/math/vector/Vector2i;
    .locals 1

    .line 34
    iget-object v0, p0, Lat/stefl/svm/object/action/LineAction;->startPoint:Lat/stefl/commons/math/vector/Vector2i;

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

    .line 60
    iget-object v0, p0, Lat/stefl/svm/object/action/LineAction;->startPoint:Lat/stefl/commons/math/vector/Vector2i;

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writePoint(Lat/stefl/commons/math/vector/Vector2i;)V

    .line 61
    iget-object v0, p0, Lat/stefl/svm/object/action/LineAction;->endPoint:Lat/stefl/commons/math/vector/Vector2i;

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writePoint(Lat/stefl/commons/math/vector/Vector2i;)V

    .line 64
    iget-object v0, p0, Lat/stefl/svm/object/action/LineAction;->lineInfo:Lat/stefl/svm/object/basic/LineInfo;

    invoke-virtual {v0, p1}, Lat/stefl/svm/object/basic/LineInfo;->serialize(Lat/stefl/svm/io/SVMDataOutputStream;)V

    return-void
.end method

.method public setEndPoint(Lat/stefl/commons/math/vector/Vector2i;)V
    .locals 0

    .line 50
    iput-object p1, p0, Lat/stefl/svm/object/action/LineAction;->endPoint:Lat/stefl/commons/math/vector/Vector2i;

    return-void
.end method

.method public setLineInfo(Lat/stefl/svm/object/basic/LineInfo;)V
    .locals 0

    .line 42
    iput-object p1, p0, Lat/stefl/svm/object/action/LineAction;->lineInfo:Lat/stefl/svm/object/basic/LineInfo;

    return-void
.end method

.method public setStartPoint(Lat/stefl/commons/math/vector/Vector2i;)V
    .locals 0

    .line 46
    iput-object p1, p0, Lat/stefl/svm/object/action/LineAction;->startPoint:Lat/stefl/commons/math/vector/Vector2i;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 18
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "LineAction [lineInfo="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 20
    iget-object v1, p0, Lat/stefl/svm/object/action/LineAction;->lineInfo:Lat/stefl/svm/object/basic/LineInfo;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 21
    const-string v1, ", startPoint="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 22
    iget-object v1, p0, Lat/stefl/svm/object/action/LineAction;->startPoint:Lat/stefl/commons/math/vector/Vector2i;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 23
    const-string v1, ", endPoint="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 24
    iget-object v1, p0, Lat/stefl/svm/object/action/LineAction;->endPoint:Lat/stefl/commons/math/vector/Vector2i;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 25
    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 26
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
