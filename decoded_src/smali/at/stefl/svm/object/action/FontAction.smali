.class public Lat/stefl/svm/object/action/FontAction;
.super Lat/stefl/svm/object/action/SVMAction;
.source "FontAction.java"


# instance fields
.field private fontDefinition:Lat/stefl/svm/object/basic/FontDefinition;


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

    .line 43
    new-instance p2, Lat/stefl/svm/object/basic/FontDefinition;

    invoke-direct {p2}, Lat/stefl/svm/object/basic/FontDefinition;-><init>()V

    iput-object p2, p0, Lat/stefl/svm/object/action/FontAction;->fontDefinition:Lat/stefl/svm/object/basic/FontDefinition;

    .line 44
    invoke-virtual {p2, p1}, Lat/stefl/svm/object/basic/FontDefinition;->deserialize(Lat/stefl/svm/io/SVMDataInputStream;)Lat/stefl/svm/object/SVMVersionObject;

    return-void
.end method

.method public getFontDefinition()Lat/stefl/svm/object/basic/FontDefinition;
    .locals 1

    .line 23
    iget-object v0, p0, Lat/stefl/svm/object/action/FontAction;->fontDefinition:Lat/stefl/svm/object/basic/FontDefinition;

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

    .line 37
    iget-object v0, p0, Lat/stefl/svm/object/action/FontAction;->fontDefinition:Lat/stefl/svm/object/basic/FontDefinition;

    invoke-virtual {v0, p1}, Lat/stefl/svm/object/basic/FontDefinition;->serialize(Lat/stefl/svm/io/SVMDataOutputStream;)V

    return-void
.end method

.method public setFontDefinition(Lat/stefl/svm/object/basic/FontDefinition;)V
    .locals 0

    .line 27
    iput-object p1, p0, Lat/stefl/svm/object/action/FontAction;->fontDefinition:Lat/stefl/svm/object/basic/FontDefinition;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 15
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "FontAction [fontDefinition="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 17
    iget-object v1, p0, Lat/stefl/svm/object/action/FontAction;->fontDefinition:Lat/stefl/svm/object/basic/FontDefinition;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 18
    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 19
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
