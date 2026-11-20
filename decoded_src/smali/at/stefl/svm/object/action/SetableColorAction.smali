.class public abstract Lat/stefl/svm/object/action/SetableColorAction;
.super Lat/stefl/svm/object/action/ColorAction;
.source "SetableColorAction.java"


# instance fields
.field private set:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Lat/stefl/svm/object/action/ColorAction;-><init>()V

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

    .line 41
    invoke-super {p0, p1, p2, p3, p4}, Lat/stefl/svm/object/action/ColorAction;->deserializeContent(Lat/stefl/svm/io/SVMDataInputStream;IJ)V

    .line 42
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readBoolean()Z

    move-result p1

    iput-boolean p1, p0, Lat/stefl/svm/object/action/SetableColorAction;->set:Z

    return-void
.end method

.method public isSet()Z
    .locals 1

    .line 25
    iget-boolean v0, p0, Lat/stefl/svm/object/action/SetableColorAction;->set:Z

    return v0
.end method

.method protected serializeContent(Lat/stefl/svm/io/SVMDataOutputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 34
    invoke-super {p0, p1}, Lat/stefl/svm/object/action/ColorAction;->serializeContent(Lat/stefl/svm/io/SVMDataOutputStream;)V

    .line 35
    iget-boolean v0, p0, Lat/stefl/svm/object/action/SetableColorAction;->set:Z

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeBoolean(Z)V

    return-void
.end method

.method public setSet(Z)V
    .locals 0

    .line 29
    iput-boolean p1, p0, Lat/stefl/svm/object/action/SetableColorAction;->set:Z

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 14
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 15
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 16
    const-string v1, " [color="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 17
    invoke-virtual {p0}, Lat/stefl/svm/object/action/SetableColorAction;->getColor()Lat/stefl/svm/object/Color;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 18
    const-string v1, ", set="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 19
    iget-boolean v1, p0, Lat/stefl/svm/object/action/SetableColorAction;->set:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 20
    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 21
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
