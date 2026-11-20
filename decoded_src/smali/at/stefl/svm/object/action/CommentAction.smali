.class public Lat/stefl/svm/object/action/CommentAction;
.super Lat/stefl/svm/object/action/SVMAction;
.source "CommentAction.java"


# instance fields
.field private comment:Ljava/lang/String;

.field private data:[B

.field private value:I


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

    .line 68
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readUnsignedShortPrefixedAsciiString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lat/stefl/svm/object/action/CommentAction;->comment:Ljava/lang/String;

    .line 69
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readInt()I

    move-result p2

    iput p2, p0, Lat/stefl/svm/object/action/CommentAction;->value:I

    .line 70
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readUnsignedInt()J

    move-result-wide p2

    long-to-int p2, p2

    .line 71
    invoke-virtual {p1, p2}, Lat/stefl/svm/io/SVMDataInputStream;->readFully(I)[B

    move-result-object p1

    iput-object p1, p0, Lat/stefl/svm/object/action/CommentAction;->data:[B

    return-void
.end method

.method public getComment()Ljava/lang/String;
    .locals 1

    .line 29
    iget-object v0, p0, Lat/stefl/svm/object/action/CommentAction;->comment:Ljava/lang/String;

    return-object v0
.end method

.method public getData()[B
    .locals 1

    .line 37
    iget-object v0, p0, Lat/stefl/svm/object/action/CommentAction;->data:[B

    return-object v0
.end method

.method public getValue()I
    .locals 1

    .line 33
    iget v0, p0, Lat/stefl/svm/object/action/CommentAction;->value:I

    return v0
.end method

.method protected getVersion()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method protected serializeContent(Lat/stefl/svm/io/SVMDataOutputStream;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 59
    iget-object v0, p0, Lat/stefl/svm/object/action/CommentAction;->comment:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnsignedShortPrefixedAsciiString(Ljava/lang/String;)V

    .line 60
    iget v0, p0, Lat/stefl/svm/object/action/CommentAction;->value:I

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeInt(I)V

    .line 61
    iget-object v0, p0, Lat/stefl/svm/object/action/CommentAction;->data:[B

    array-length v0, v0

    int-to-long v0, v0

    invoke-virtual {p1, v0, v1}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnsignedInt(J)V

    .line 62
    iget-object v0, p0, Lat/stefl/svm/object/action/CommentAction;->data:[B

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->write([B)V

    return-void
.end method

.method public setComment(Ljava/lang/String;)V
    .locals 0

    .line 41
    iput-object p1, p0, Lat/stefl/svm/object/action/CommentAction;->comment:Ljava/lang/String;

    return-void
.end method

.method public setData([B)V
    .locals 0

    .line 49
    iput-object p1, p0, Lat/stefl/svm/object/action/CommentAction;->data:[B

    return-void
.end method

.method public setValue(I)V
    .locals 0

    .line 45
    iput p1, p0, Lat/stefl/svm/object/action/CommentAction;->value:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 17
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CommentAction [comment="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 19
    iget-object v1, p0, Lat/stefl/svm/object/action/CommentAction;->comment:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 20
    const-string v1, ", value="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 21
    iget v1, p0, Lat/stefl/svm/object/action/CommentAction;->value:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 22
    const-string v1, ", data="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 23
    iget-object v1, p0, Lat/stefl/svm/object/action/CommentAction;->data:[B

    invoke-static {v1}, Lat/stefl/commons/util/array/ArrayUtil;->toHexString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 24
    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 25
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
