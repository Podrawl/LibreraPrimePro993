.class public Lat/stefl/svm/object/action/UnsupportedAction;
.super Lat/stefl/svm/object/action/SVMAction;
.source "UnsupportedAction.java"


# instance fields
.field private actionType:Lat/stefl/svm/enumeration/ActionType;

.field private data:[B

.field private version:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Lat/stefl/svm/object/action/SVMAction;-><init>()V

    return-void
.end method


# virtual methods
.method protected deserializeContent(Lat/stefl/svm/io/SVMDataInputStream;IJ)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 67
    iput p2, p0, Lat/stefl/svm/object/action/UnsupportedAction;->version:I

    const-wide/32 v0, 0x7fffffff

    cmp-long p2, p3, v0

    if-gtz p2, :cond_0

    long-to-int p2, p3

    .line 70
    invoke-static {p1, p2}, Lat/stefl/commons/io/ByteStreamUtil;->readFully(Ljava/io/InputStream;I)[B

    move-result-object p1

    iput-object p1, p0, Lat/stefl/svm/object/action/UnsupportedAction;->data:[B

    return-void

    :cond_0
    const/4 p1, 0x0

    .line 72
    iput-object p1, p0, Lat/stefl/svm/object/action/UnsupportedAction;->data:[B

    return-void
.end method

.method public getActionType()Lat/stefl/svm/enumeration/ActionType;
    .locals 1

    .line 35
    iget-object v0, p0, Lat/stefl/svm/object/action/UnsupportedAction;->actionType:Lat/stefl/svm/enumeration/ActionType;

    return-object v0
.end method

.method public getData()[B
    .locals 1

    .line 44
    iget-object v0, p0, Lat/stefl/svm/object/action/UnsupportedAction;->data:[B

    return-object v0
.end method

.method public getVersion()I
    .locals 1

    .line 40
    iget v0, p0, Lat/stefl/svm/object/action/UnsupportedAction;->version:I

    return v0
.end method

.method protected serializeContent(Lat/stefl/svm/io/SVMDataOutputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
    iget-object v0, p0, Lat/stefl/svm/object/action/UnsupportedAction;->data:[B

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->write([B)V

    return-void
.end method

.method public setActionType(Lat/stefl/svm/enumeration/ActionType;)V
    .locals 0

    .line 48
    iput-object p1, p0, Lat/stefl/svm/object/action/UnsupportedAction;->actionType:Lat/stefl/svm/enumeration/ActionType;

    return-void
.end method

.method public setData([B)V
    .locals 0

    .line 56
    iput-object p1, p0, Lat/stefl/svm/object/action/UnsupportedAction;->data:[B

    return-void
.end method

.method public setVersion(I)V
    .locals 0

    .line 52
    iput p1, p0, Lat/stefl/svm/object/action/UnsupportedAction;->version:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 20
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UnsupportedAction [actionType="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 22
    iget-object v1, p0, Lat/stefl/svm/object/action/UnsupportedAction;->actionType:Lat/stefl/svm/enumeration/ActionType;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 23
    const-string v1, ", version="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 24
    iget v1, p0, Lat/stefl/svm/object/action/UnsupportedAction;->version:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 25
    const-string v1, ", length="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 26
    iget-object v1, p0, Lat/stefl/svm/object/action/UnsupportedAction;->data:[B

    array-length v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 27
    const-string v1, ", data="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 28
    iget-object v1, p0, Lat/stefl/svm/object/action/UnsupportedAction;->data:[B

    invoke-static {v1}, Lat/stefl/commons/util/array/ArrayUtil;->toHexString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 29
    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 30
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
