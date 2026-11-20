.class public Lat/stefl/svm/object/action/TextArrayAction;
.super Lat/stefl/svm/object/action/SVMAction;
.source "TextArrayAction.java"


# instance fields
.field private dxArray:[I

.field private index:I

.field private length:I

.field private startPoint:Lat/stefl/commons/math/vector/Vector2i;

.field private string:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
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

    .line 100
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readPoint()Lat/stefl/commons/math/vector/Vector2i;

    move-result-object p3

    iput-object p3, p0, Lat/stefl/svm/object/action/TextArrayAction;->startPoint:Lat/stefl/commons/math/vector/Vector2i;

    .line 101
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readUnicodeOrAsciiString()Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Lat/stefl/svm/object/action/TextArrayAction;->string:Ljava/lang/String;

    .line 102
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readUnsignedShort()I

    move-result p3

    iput p3, p0, Lat/stefl/svm/object/action/TextArrayAction;->index:I

    .line 103
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readUnsignedShort()I

    move-result p3

    iput p3, p0, Lat/stefl/svm/object/action/TextArrayAction;->length:I

    .line 106
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readInt()I

    move-result p3

    .line 107
    new-array p4, p3, [I

    iput-object p4, p0, Lat/stefl/svm/object/action/TextArrayAction;->dxArray:[I

    const/4 p4, 0x0

    :goto_0
    if-ge p4, p3, :cond_0

    .line 109
    iget-object v0, p0, Lat/stefl/svm/object/action/TextArrayAction;->dxArray:[I

    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readInt()I

    move-result v1

    aput v1, v0, p4

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_0
    const/4 p3, 0x2

    if-lt p2, p3, :cond_1

    .line 113
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readUnsignedShortPrefixedUTF16String()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lat/stefl/svm/object/action/TextArrayAction;->string:Ljava/lang/String;

    :cond_1
    return-void
.end method

.method public getDxArray()[I
    .locals 1

    .line 44
    iget-object v0, p0, Lat/stefl/svm/object/action/TextArrayAction;->dxArray:[I

    return-object v0
.end method

.method public getIndex()I
    .locals 1

    .line 48
    iget v0, p0, Lat/stefl/svm/object/action/TextArrayAction;->index:I

    return v0
.end method

.method public getLength()I
    .locals 1

    .line 52
    iget v0, p0, Lat/stefl/svm/object/action/TextArrayAction;->length:I

    return v0
.end method

.method public getStartPoint()Lat/stefl/commons/math/vector/Vector2i;
    .locals 1

    .line 36
    iget-object v0, p0, Lat/stefl/svm/object/action/TextArrayAction;->startPoint:Lat/stefl/commons/math/vector/Vector2i;

    return-object v0
.end method

.method public getString()Ljava/lang/String;
    .locals 1

    .line 40
    iget-object v0, p0, Lat/stefl/svm/object/action/TextArrayAction;->string:Ljava/lang/String;

    return-object v0
.end method

.method protected getVersion()I
    .locals 1

    const/4 v0, 0x2

    return v0
.end method

.method protected serializeContent(Lat/stefl/svm/io/SVMDataOutputStream;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 82
    iget-object v0, p0, Lat/stefl/svm/object/action/TextArrayAction;->startPoint:Lat/stefl/commons/math/vector/Vector2i;

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writePoint(Lat/stefl/commons/math/vector/Vector2i;)V

    .line 83
    iget-object v0, p0, Lat/stefl/svm/object/action/TextArrayAction;->string:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnicodeOrAsciiString(Ljava/lang/String;)V

    .line 84
    iget v0, p0, Lat/stefl/svm/object/action/TextArrayAction;->index:I

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnsignedShort(I)V

    .line 85
    iget v0, p0, Lat/stefl/svm/object/action/TextArrayAction;->length:I

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnsignedShort(I)V

    .line 88
    iget-object v0, p0, Lat/stefl/svm/object/action/TextArrayAction;->dxArray:[I

    array-length v0, v0

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeInt(I)V

    const/4 v0, 0x0

    .line 89
    :goto_0
    iget-object v1, p0, Lat/stefl/svm/object/action/TextArrayAction;->dxArray:[I

    array-length v2, v1

    if-ge v0, v2, :cond_0

    .line 90
    aget v1, v1, v0

    invoke-virtual {p1, v1}, Lat/stefl/svm/io/SVMDataOutputStream;->writeInt(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 94
    :cond_0
    iget-object v0, p0, Lat/stefl/svm/object/action/TextArrayAction;->string:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnsignedShortPrefixedUTF16String(Ljava/lang/String;)V

    return-void
.end method

.method public setDxArray([I)V
    .locals 0

    .line 64
    iput-object p1, p0, Lat/stefl/svm/object/action/TextArrayAction;->dxArray:[I

    return-void
.end method

.method public setIndex(I)V
    .locals 0

    .line 68
    iput p1, p0, Lat/stefl/svm/object/action/TextArrayAction;->index:I

    return-void
.end method

.method public setLength(I)V
    .locals 0

    .line 72
    iput p1, p0, Lat/stefl/svm/object/action/TextArrayAction;->length:I

    return-void
.end method

.method public setStartPoint(Lat/stefl/commons/math/vector/Vector2i;)V
    .locals 0

    .line 56
    iput-object p1, p0, Lat/stefl/svm/object/action/TextArrayAction;->startPoint:Lat/stefl/commons/math/vector/Vector2i;

    return-void
.end method

.method public setString(Ljava/lang/String;)V
    .locals 0

    .line 60
    iput-object p1, p0, Lat/stefl/svm/object/action/TextArrayAction;->string:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 20
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "TextArrayAction [startPoint="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 22
    iget-object v1, p0, Lat/stefl/svm/object/action/TextArrayAction;->startPoint:Lat/stefl/commons/math/vector/Vector2i;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 23
    const-string v1, ", string="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 24
    iget-object v1, p0, Lat/stefl/svm/object/action/TextArrayAction;->string:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 25
    const-string v1, ", dxArray="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 26
    iget-object v1, p0, Lat/stefl/svm/object/action/TextArrayAction;->dxArray:[I

    invoke-static {v1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 27
    const-string v1, ", index="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 28
    iget v1, p0, Lat/stefl/svm/object/action/TextArrayAction;->index:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 29
    const-string v1, ", length="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 30
    iget v1, p0, Lat/stefl/svm/object/action/TextArrayAction;->length:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 31
    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 32
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
