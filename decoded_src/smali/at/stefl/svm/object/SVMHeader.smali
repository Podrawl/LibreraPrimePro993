.class public Lat/stefl/svm/object/SVMHeader;
.super Lat/stefl/svm/object/SVMVersionObject;
.source "SVMHeader.java"


# instance fields
.field private actionCount:J

.field private compressionMode:J

.field private mapMode:Lat/stefl/svm/object/basic/MapMode;

.field private renderGraphicReplacements:S

.field private size:Lat/stefl/commons/math/vector/Vector2i;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Lat/stefl/svm/object/SVMVersionObject;-><init>()V

    return-void
.end method


# virtual methods
.method public deserialize(Lat/stefl/svm/io/SVMDataInputStream;)Lat/stefl/svm/object/SVMHeader;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 82
    invoke-super {p0, p1}, Lat/stefl/svm/object/SVMVersionObject;->deserialize(Lat/stefl/svm/io/SVMDataInputStream;)Lat/stefl/svm/object/SVMVersionObject;

    move-result-object p1

    check-cast p1, Lat/stefl/svm/object/SVMHeader;

    return-object p1
.end method

.method public bridge synthetic deserialize(Lat/stefl/svm/io/SVMDataInputStream;)Lat/stefl/svm/object/SVMObject;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 11
    invoke-virtual {p0, p1}, Lat/stefl/svm/object/SVMHeader;->deserialize(Lat/stefl/svm/io/SVMDataInputStream;)Lat/stefl/svm/object/SVMHeader;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic deserialize(Lat/stefl/svm/io/SVMDataInputStream;)Lat/stefl/svm/object/SVMVersionObject;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 11
    invoke-virtual {p0, p1}, Lat/stefl/svm/object/SVMHeader;->deserialize(Lat/stefl/svm/io/SVMDataInputStream;)Lat/stefl/svm/object/SVMHeader;

    move-result-object p1

    return-object p1
.end method

.method protected deserializeContent(Lat/stefl/svm/io/SVMDataInputStream;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 104
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readUnsignedInt()J

    move-result-wide p3

    iput-wide p3, p0, Lat/stefl/svm/object/SVMHeader;->compressionMode:J

    .line 105
    new-instance p3, Lat/stefl/svm/object/basic/MapMode;

    invoke-direct {p3}, Lat/stefl/svm/object/basic/MapMode;-><init>()V

    iput-object p3, p0, Lat/stefl/svm/object/SVMHeader;->mapMode:Lat/stefl/svm/object/basic/MapMode;

    .line 106
    invoke-virtual {p3, p1}, Lat/stefl/svm/object/basic/MapMode;->deserialize(Lat/stefl/svm/io/SVMDataInputStream;)Lat/stefl/svm/object/SVMVersionObject;

    .line 107
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readSize()Lat/stefl/commons/math/vector/Vector2i;

    move-result-object p3

    iput-object p3, p0, Lat/stefl/svm/object/SVMHeader;->size:Lat/stefl/commons/math/vector/Vector2i;

    .line 108
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readUnsignedInt()J

    move-result-wide p3

    iput-wide p3, p0, Lat/stefl/svm/object/SVMHeader;->actionCount:J

    const/4 p3, 0x2

    if-lt p2, p3, :cond_0

    .line 111
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readUnsignedByte()S

    move-result p1

    iput-short p1, p0, Lat/stefl/svm/object/SVMHeader;->renderGraphicReplacements:S

    :cond_0
    return-void
.end method

.method public getActionCount()J
    .locals 2

    .line 50
    iget-wide v0, p0, Lat/stefl/svm/object/SVMHeader;->actionCount:J

    return-wide v0
.end method

.method public getCompressionMode()J
    .locals 2

    .line 38
    iget-wide v0, p0, Lat/stefl/svm/object/SVMHeader;->compressionMode:J

    return-wide v0
.end method

.method public getMapMode()Lat/stefl/svm/object/basic/MapMode;
    .locals 1

    .line 42
    iget-object v0, p0, Lat/stefl/svm/object/SVMHeader;->mapMode:Lat/stefl/svm/object/basic/MapMode;

    return-object v0
.end method

.method public getRenderGraphicReplacements()S
    .locals 1

    .line 54
    iget-short v0, p0, Lat/stefl/svm/object/SVMHeader;->renderGraphicReplacements:S

    return v0
.end method

.method public getSize()Lat/stefl/commons/math/vector/Vector2i;
    .locals 1

    .line 46
    iget-object v0, p0, Lat/stefl/svm/object/SVMHeader;->size:Lat/stefl/commons/math/vector/Vector2i;

    return-object v0
.end method

.method public getVersion()I
    .locals 1

    const/4 v0, 0x2

    return v0
.end method

.method protected serializeContent(Lat/stefl/svm/io/SVMDataOutputStream;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 92
    iget-wide v0, p0, Lat/stefl/svm/object/SVMHeader;->compressionMode:J

    invoke-virtual {p1, v0, v1}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnsignedInt(J)V

    .line 93
    iget-object v0, p0, Lat/stefl/svm/object/SVMHeader;->mapMode:Lat/stefl/svm/object/basic/MapMode;

    invoke-virtual {v0, p1}, Lat/stefl/svm/object/basic/MapMode;->serialize(Lat/stefl/svm/io/SVMDataOutputStream;)V

    .line 94
    iget-object v0, p0, Lat/stefl/svm/object/SVMHeader;->size:Lat/stefl/commons/math/vector/Vector2i;

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeSize(Lat/stefl/commons/math/vector/Vector2i;)V

    .line 95
    iget-wide v0, p0, Lat/stefl/svm/object/SVMHeader;->actionCount:J

    invoke-virtual {p1, v0, v1}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnsignedInt(J)V

    .line 98
    iget-short v0, p0, Lat/stefl/svm/object/SVMHeader;->renderGraphicReplacements:S

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnsignedByte(S)V

    return-void
.end method

.method public setActionCount(J)V
    .locals 2

    .line 71
    iget-wide v0, p0, Lat/stefl/svm/object/SVMHeader;->compressionMode:J

    invoke-static {v0, v1}, Lat/stefl/commons/util/PrimitiveUtil;->checkUnsignedInt(J)V

    .line 72
    iput-wide p1, p0, Lat/stefl/svm/object/SVMHeader;->actionCount:J

    return-void
.end method

.method public setCompressionMode(J)V
    .locals 0

    .line 58
    invoke-static {p1, p2}, Lat/stefl/commons/util/PrimitiveUtil;->checkUnsignedInt(J)V

    .line 59
    iput-wide p1, p0, Lat/stefl/svm/object/SVMHeader;->compressionMode:J

    return-void
.end method

.method public setMapMode(Lat/stefl/svm/object/basic/MapMode;)V
    .locals 0

    .line 63
    iput-object p1, p0, Lat/stefl/svm/object/SVMHeader;->mapMode:Lat/stefl/svm/object/basic/MapMode;

    return-void
.end method

.method public setRenderGraphicReplacements(S)V
    .locals 0

    .line 76
    invoke-static {p1}, Lat/stefl/commons/util/PrimitiveUtil;->checkUnsignedShort(I)V

    .line 77
    iput-short p1, p0, Lat/stefl/svm/object/SVMHeader;->renderGraphicReplacements:S

    return-void
.end method

.method public setSize(Lat/stefl/commons/math/vector/Vector2i;)V
    .locals 0

    .line 67
    iput-object p1, p0, Lat/stefl/svm/object/SVMHeader;->size:Lat/stefl/commons/math/vector/Vector2i;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 22
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "MetaHeader [compressionMode="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 24
    iget-wide v1, p0, Lat/stefl/svm/object/SVMHeader;->compressionMode:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 25
    const-string v1, ", mapMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 26
    iget-object v1, p0, Lat/stefl/svm/object/SVMHeader;->mapMode:Lat/stefl/svm/object/basic/MapMode;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 27
    const-string v1, ", size="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 28
    iget-object v1, p0, Lat/stefl/svm/object/SVMHeader;->size:Lat/stefl/commons/math/vector/Vector2i;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 29
    const-string v1, ", actionCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 30
    iget-wide v1, p0, Lat/stefl/svm/object/SVMHeader;->actionCount:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 31
    const-string v1, ", renderGraphicReplacements="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 32
    iget-short v1, p0, Lat/stefl/svm/object/SVMHeader;->renderGraphicReplacements:S

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 33
    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 34
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
