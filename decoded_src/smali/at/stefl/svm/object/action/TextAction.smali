.class public Lat/stefl/svm/object/action/TextAction;
.super Lat/stefl/svm/object/action/SVMAction;
.source "TextAction.java"


# instance fields
.field private index:I

.field private length:I

.field private point:Lat/stefl/commons/math/vector/Vector2i;

.field private string:Ljava/lang/String;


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

    .line 82
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readPoint()Lat/stefl/commons/math/vector/Vector2i;

    move-result-object p3

    iput-object p3, p0, Lat/stefl/svm/object/action/TextAction;->point:Lat/stefl/commons/math/vector/Vector2i;

    .line 83
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readUnicodeOrAsciiString()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lat/stefl/svm/object/action/TextAction;->string:Ljava/lang/String;

    .line 84
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readUnsignedShort()I

    move-result p3

    iput p3, p0, Lat/stefl/svm/object/action/TextAction;->index:I

    .line 85
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readUnsignedShort()I

    move-result p3

    iput p3, p0, Lat/stefl/svm/object/action/TextAction;->length:I

    const/4 p3, 0x2

    if-lt p2, p3, :cond_0

    .line 88
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readUnsignedShortPrefixedUTF16String()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lat/stefl/svm/object/action/TextAction;->string:Ljava/lang/String;

    :cond_0
    return-void
.end method

.method public getIndex()I
    .locals 1

    .line 40
    iget v0, p0, Lat/stefl/svm/object/action/TextAction;->index:I

    return v0
.end method

.method public getLength()I
    .locals 1

    .line 44
    iget v0, p0, Lat/stefl/svm/object/action/TextAction;->length:I

    return v0
.end method

.method public getPoint()Lat/stefl/commons/math/vector/Vector2i;
    .locals 1

    .line 32
    iget-object v0, p0, Lat/stefl/svm/object/action/TextAction;->point:Lat/stefl/commons/math/vector/Vector2i;

    return-object v0
.end method

.method public getString()Ljava/lang/String;
    .locals 1

    .line 36
    iget-object v0, p0, Lat/stefl/svm/object/action/TextAction;->string:Ljava/lang/String;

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

    .line 70
    iget-object v0, p0, Lat/stefl/svm/object/action/TextAction;->point:Lat/stefl/commons/math/vector/Vector2i;

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writePoint(Lat/stefl/commons/math/vector/Vector2i;)V

    .line 71
    iget-object v0, p0, Lat/stefl/svm/object/action/TextAction;->string:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnicodeOrAsciiString(Ljava/lang/String;)V

    .line 72
    iget v0, p0, Lat/stefl/svm/object/action/TextAction;->index:I

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnsignedShort(I)V

    .line 73
    iget v0, p0, Lat/stefl/svm/object/action/TextAction;->length:I

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnsignedShort(I)V

    .line 76
    iget-object v0, p0, Lat/stefl/svm/object/action/TextAction;->string:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnsignedShortPrefixedUTF16String(Ljava/lang/String;)V

    return-void
.end method

.method public setIndex(I)V
    .locals 0

    .line 56
    iput p1, p0, Lat/stefl/svm/object/action/TextAction;->index:I

    return-void
.end method

.method public setLength(I)V
    .locals 0

    .line 60
    iput p1, p0, Lat/stefl/svm/object/action/TextAction;->length:I

    return-void
.end method

.method public setPoint(Lat/stefl/commons/math/vector/Vector2i;)V
    .locals 0

    .line 48
    iput-object p1, p0, Lat/stefl/svm/object/action/TextAction;->point:Lat/stefl/commons/math/vector/Vector2i;

    return-void
.end method

.method public setString(Ljava/lang/String;)V
    .locals 0

    .line 52
    iput-object p1, p0, Lat/stefl/svm/object/action/TextAction;->string:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 18
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "TextAction [point="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 20
    iget-object v1, p0, Lat/stefl/svm/object/action/TextAction;->point:Lat/stefl/commons/math/vector/Vector2i;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 21
    const-string v1, ", string="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 22
    iget-object v1, p0, Lat/stefl/svm/object/action/TextAction;->string:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 23
    const-string v1, ", index="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 24
    iget v1, p0, Lat/stefl/svm/object/action/TextAction;->index:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 25
    const-string v1, ", length="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 26
    iget v1, p0, Lat/stefl/svm/object/action/TextAction;->length:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 27
    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 28
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
