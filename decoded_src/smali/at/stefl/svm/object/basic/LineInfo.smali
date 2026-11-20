.class public Lat/stefl/svm/object/basic/LineInfo;
.super Lat/stefl/svm/object/SVMVersionObject;
.source "LineInfo.java"


# instance fields
.field private dashCount:I

.field private dashLength:I

.field private distance:I

.field private dotCount:I

.field private dotLength:I

.field private lineJoin:I

.field private lineStyle:I

.field private width:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Lat/stefl/svm/object/SVMVersionObject;-><init>()V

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

    .line 142
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readUnsignedShort()I

    move-result p3

    iput p3, p0, Lat/stefl/svm/object/basic/LineInfo;->lineStyle:I

    .line 143
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readInt()I

    move-result p3

    iput p3, p0, Lat/stefl/svm/object/basic/LineInfo;->width:I

    const/4 p3, 0x2

    if-lt p2, p3, :cond_0

    .line 146
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readUnsignedShort()I

    move-result p3

    iput p3, p0, Lat/stefl/svm/object/basic/LineInfo;->dashCount:I

    .line 147
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readInt()I

    move-result p3

    iput p3, p0, Lat/stefl/svm/object/basic/LineInfo;->dashLength:I

    .line 148
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readUnsignedShort()I

    move-result p3

    iput p3, p0, Lat/stefl/svm/object/basic/LineInfo;->dotCount:I

    .line 149
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readInt()I

    move-result p3

    iput p3, p0, Lat/stefl/svm/object/basic/LineInfo;->dotLength:I

    .line 150
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readInt()I

    move-result p3

    iput p3, p0, Lat/stefl/svm/object/basic/LineInfo;->distance:I

    const/4 p3, 0x3

    if-lt p2, p3, :cond_0

    .line 153
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readUnsignedShort()I

    move-result p1

    iput p1, p0, Lat/stefl/svm/object/basic/LineInfo;->lineJoin:I

    :cond_0
    return-void
.end method

.method public getDashCount()I
    .locals 1

    .line 57
    iget v0, p0, Lat/stefl/svm/object/basic/LineInfo;->dashCount:I

    return v0
.end method

.method public getDashLength()I
    .locals 1

    .line 61
    iget v0, p0, Lat/stefl/svm/object/basic/LineInfo;->dashLength:I

    return v0
.end method

.method public getDistance()I
    .locals 1

    .line 73
    iget v0, p0, Lat/stefl/svm/object/basic/LineInfo;->distance:I

    return v0
.end method

.method public getDotCount()I
    .locals 1

    .line 65
    iget v0, p0, Lat/stefl/svm/object/basic/LineInfo;->dotCount:I

    return v0
.end method

.method public getDotLength()I
    .locals 1

    .line 69
    iget v0, p0, Lat/stefl/svm/object/basic/LineInfo;->dotLength:I

    return v0
.end method

.method public getLineJoin()I
    .locals 1

    .line 77
    iget v0, p0, Lat/stefl/svm/object/basic/LineInfo;->lineJoin:I

    return v0
.end method

.method public getLineStyle()I
    .locals 1

    .line 49
    iget v0, p0, Lat/stefl/svm/object/basic/LineInfo;->lineStyle:I

    return v0
.end method

.method public getVersion()I
    .locals 1

    const/4 v0, 0x3

    return v0
.end method

.method public getWidth()I
    .locals 1

    .line 53
    iget v0, p0, Lat/stefl/svm/object/basic/LineInfo;->width:I

    return v0
.end method

.method protected serializeContent(Lat/stefl/svm/io/SVMDataOutputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 123
    iget v0, p0, Lat/stefl/svm/object/basic/LineInfo;->lineStyle:I

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnsignedShort(I)V

    .line 124
    iget v0, p0, Lat/stefl/svm/object/basic/LineInfo;->width:I

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeInt(I)V

    .line 127
    iget v0, p0, Lat/stefl/svm/object/basic/LineInfo;->dashCount:I

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnsignedShort(I)V

    .line 128
    iget v0, p0, Lat/stefl/svm/object/basic/LineInfo;->dashLength:I

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeInt(I)V

    .line 129
    iget v0, p0, Lat/stefl/svm/object/basic/LineInfo;->dotCount:I

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnsignedShort(I)V

    .line 130
    iget v0, p0, Lat/stefl/svm/object/basic/LineInfo;->dotLength:I

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeInt(I)V

    .line 131
    iget v0, p0, Lat/stefl/svm/object/basic/LineInfo;->distance:I

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeInt(I)V

    .line 134
    iget v0, p0, Lat/stefl/svm/object/basic/LineInfo;->lineJoin:I

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnsignedShort(I)V

    return-void
.end method

.method public setDashCount(I)V
    .locals 0

    .line 90
    invoke-static {p1}, Lat/stefl/commons/util/PrimitiveUtil;->checkUnsignedShort(I)V

    .line 91
    iput p1, p0, Lat/stefl/svm/object/basic/LineInfo;->dashCount:I

    return-void
.end method

.method public setDashLength(I)V
    .locals 0

    .line 95
    iput p1, p0, Lat/stefl/svm/object/basic/LineInfo;->dashLength:I

    return-void
.end method

.method public setDistance(I)V
    .locals 0

    .line 108
    iput p1, p0, Lat/stefl/svm/object/basic/LineInfo;->distance:I

    return-void
.end method

.method public setDotCount(I)V
    .locals 0

    .line 99
    invoke-static {p1}, Lat/stefl/commons/util/PrimitiveUtil;->checkUnsignedShort(I)V

    .line 100
    iput p1, p0, Lat/stefl/svm/object/basic/LineInfo;->dotCount:I

    return-void
.end method

.method public setDotLength(I)V
    .locals 0

    .line 104
    iput p1, p0, Lat/stefl/svm/object/basic/LineInfo;->dotLength:I

    return-void
.end method

.method public setLineJoin(I)V
    .locals 0

    .line 112
    invoke-static {p1}, Lat/stefl/commons/util/PrimitiveUtil;->checkUnsignedShort(I)V

    .line 113
    iput p1, p0, Lat/stefl/svm/object/basic/LineInfo;->lineJoin:I

    return-void
.end method

.method public setLineStyle(I)V
    .locals 0

    .line 81
    invoke-static {p1}, Lat/stefl/commons/util/PrimitiveUtil;->checkUnsignedShort(I)V

    .line 82
    iput p1, p0, Lat/stefl/svm/object/basic/LineInfo;->lineStyle:I

    return-void
.end method

.method public setWidth(I)V
    .locals 0

    .line 86
    iput p1, p0, Lat/stefl/svm/object/basic/LineInfo;->width:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 27
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "LineInfo [lineStyle="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 29
    iget v1, p0, Lat/stefl/svm/object/basic/LineInfo;->lineStyle:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 30
    const-string v1, ", width="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 31
    iget v1, p0, Lat/stefl/svm/object/basic/LineInfo;->width:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 32
    const-string v1, ", dashCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 33
    iget v1, p0, Lat/stefl/svm/object/basic/LineInfo;->dashCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 34
    const-string v1, ", dashLength="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 35
    iget v1, p0, Lat/stefl/svm/object/basic/LineInfo;->dashLength:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 36
    const-string v1, ", dotCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 37
    iget v1, p0, Lat/stefl/svm/object/basic/LineInfo;->dotCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 38
    const-string v1, ", dotLength="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 39
    iget v1, p0, Lat/stefl/svm/object/basic/LineInfo;->dotLength:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 40
    const-string v1, ", distance="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 41
    iget v1, p0, Lat/stefl/svm/object/basic/LineInfo;->distance:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 42
    const-string v1, ", lineJoin="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 43
    iget v1, p0, Lat/stefl/svm/object/basic/LineInfo;->lineJoin:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 44
    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 45
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
