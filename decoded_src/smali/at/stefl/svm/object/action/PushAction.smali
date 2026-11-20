.class public Lat/stefl/svm/object/action/PushAction;
.super Lat/stefl/svm/object/action/SVMAction;
.source "PushAction.java"


# instance fields
.field private flags:I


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

    .line 46
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readUnsignedShort()I

    move-result p1

    iput p1, p0, Lat/stefl/svm/object/action/PushAction;->flags:I

    return-void
.end method

.method public getFlags()I
    .locals 1

    .line 25
    iget v0, p0, Lat/stefl/svm/object/action/PushAction;->flags:I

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

    .line 40
    iget v0, p0, Lat/stefl/svm/object/action/PushAction;->flags:I

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnsignedShort(I)V

    return-void
.end method

.method public setFlags(I)V
    .locals 0

    .line 29
    invoke-static {p1}, Lat/stefl/commons/util/PrimitiveUtil;->checkUnsignedShort(I)V

    .line 30
    iput p1, p0, Lat/stefl/svm/object/action/PushAction;->flags:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 16
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "PushAction [flags="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 18
    iget v1, p0, Lat/stefl/svm/object/action/PushAction;->flags:I

    invoke-static {v1}, Ljava/lang/Integer;->toBinaryString(I)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x30

    const/16 v3, 0x10

    invoke-static {v1, v2, v3}, Lat/stefl/commons/util/string/StringUtil;->fillFront(Ljava/lang/String;CI)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 20
    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 21
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
