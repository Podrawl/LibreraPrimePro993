.class public abstract Lat/stefl/svm/object/action/ColorAction;
.super Lat/stefl/svm/object/action/SVMAction;
.source "ColorAction.java"


# instance fields
.field private color:Lat/stefl/svm/object/Color;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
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

    .line 44
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readColorInt()Lat/stefl/svm/object/Color;

    move-result-object p1

    iput-object p1, p0, Lat/stefl/svm/object/action/ColorAction;->color:Lat/stefl/svm/object/Color;

    return-void
.end method

.method public getColor()Lat/stefl/svm/object/Color;
    .locals 1

    .line 24
    iget-object v0, p0, Lat/stefl/svm/object/action/ColorAction;->color:Lat/stefl/svm/object/Color;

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

    .line 38
    iget-object v0, p0, Lat/stefl/svm/object/action/ColorAction;->color:Lat/stefl/svm/object/Color;

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeColorInt(Lat/stefl/svm/object/Color;)V

    return-void
.end method

.method public setColor(Lat/stefl/svm/object/Color;)V
    .locals 0

    .line 28
    iput-object p1, p0, Lat/stefl/svm/object/action/ColorAction;->color:Lat/stefl/svm/object/Color;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 15
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 16
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 17
    const-string v1, " [color="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 18
    iget-object v1, p0, Lat/stefl/svm/object/action/ColorAction;->color:Lat/stefl/svm/object/Color;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 19
    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 20
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
