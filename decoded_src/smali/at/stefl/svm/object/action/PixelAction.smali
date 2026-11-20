.class public Lat/stefl/svm/object/action/PixelAction;
.super Lat/stefl/svm/object/action/SVMAction;
.source "PixelAction.java"


# instance fields
.field private color:Lat/stefl/svm/object/Color;

.field private point:Lat/stefl/commons/math/vector/Vector2i;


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

    .line 56
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readPoint()Lat/stefl/commons/math/vector/Vector2i;

    move-result-object p2

    iput-object p2, p0, Lat/stefl/svm/object/action/PixelAction;->point:Lat/stefl/commons/math/vector/Vector2i;

    .line 57
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readColorInt()Lat/stefl/svm/object/Color;

    move-result-object p1

    iput-object p1, p0, Lat/stefl/svm/object/action/PixelAction;->color:Lat/stefl/svm/object/Color;

    return-void
.end method

.method public getColorDefinition()Lat/stefl/svm/object/Color;
    .locals 1

    .line 31
    iget-object v0, p0, Lat/stefl/svm/object/action/PixelAction;->color:Lat/stefl/svm/object/Color;

    return-object v0
.end method

.method public getPoint()Lat/stefl/commons/math/vector/Vector2i;
    .locals 1

    .line 27
    iget-object v0, p0, Lat/stefl/svm/object/action/PixelAction;->point:Lat/stefl/commons/math/vector/Vector2i;

    return-object v0
.end method

.method protected getVersion()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method protected serializeContent(Lat/stefl/svm/io/SVMDataOutputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 49
    iget-object v0, p0, Lat/stefl/svm/object/action/PixelAction;->point:Lat/stefl/commons/math/vector/Vector2i;

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writePoint(Lat/stefl/commons/math/vector/Vector2i;)V

    .line 50
    iget-object v0, p0, Lat/stefl/svm/object/action/PixelAction;->color:Lat/stefl/svm/object/Color;

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeColorInt(Lat/stefl/svm/object/Color;)V

    return-void
.end method

.method public setColorDefinition(Lat/stefl/svm/object/Color;)V
    .locals 0

    .line 39
    iput-object p1, p0, Lat/stefl/svm/object/action/PixelAction;->color:Lat/stefl/svm/object/Color;

    return-void
.end method

.method public setPoint(Lat/stefl/commons/math/vector/Vector2i;)V
    .locals 0

    .line 35
    iput-object p1, p0, Lat/stefl/svm/object/action/PixelAction;->point:Lat/stefl/commons/math/vector/Vector2i;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 17
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "PixelAction [point="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 19
    iget-object v1, p0, Lat/stefl/svm/object/action/PixelAction;->point:Lat/stefl/commons/math/vector/Vector2i;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 20
    const-string v1, ", color="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 21
    iget-object v1, p0, Lat/stefl/svm/object/action/PixelAction;->color:Lat/stefl/svm/object/Color;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 22
    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 23
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
