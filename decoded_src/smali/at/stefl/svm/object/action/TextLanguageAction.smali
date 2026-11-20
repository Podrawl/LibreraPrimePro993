.class public Lat/stefl/svm/object/action/TextLanguageAction;
.super Lat/stefl/svm/object/action/SVMAction;
.source "TextLanguageAction.java"


# instance fields
.field private language:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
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

    .line 42
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readUnsignedShort()I

    move-result p1

    iput p1, p0, Lat/stefl/svm/object/action/TextLanguageAction;->language:I

    return-void
.end method

.method public getLanguage()I
    .locals 1

    .line 22
    iget v0, p0, Lat/stefl/svm/object/action/TextLanguageAction;->language:I

    return v0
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

    .line 36
    iget v0, p0, Lat/stefl/svm/object/action/TextLanguageAction;->language:I

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnsignedShort(I)V

    return-void
.end method

.method public setLanguage(I)V
    .locals 0

    .line 26
    iput p1, p0, Lat/stefl/svm/object/action/TextLanguageAction;->language:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 14
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "TextLanguageAction [language="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 16
    iget v1, p0, Lat/stefl/svm/object/action/TextLanguageAction;->language:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 17
    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 18
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
