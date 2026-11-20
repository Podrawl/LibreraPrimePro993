.class public Lat/stefl/svm/object/basic/MapMode;
.super Lat/stefl/svm/object/SVMVersionObject;
.source "MapMode.java"


# instance fields
.field private origin:Lat/stefl/commons/math/vector/Vector2i;

.field private scaleX:Lat/stefl/svm/object/Fraction;

.field private scaleY:Lat/stefl/svm/object/Fraction;

.field private simple:Z

.field private unit:I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 12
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

    .line 95
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readUnsignedShort()I

    move-result p2

    iput p2, p0, Lat/stefl/svm/object/basic/MapMode;->unit:I

    .line 96
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readPoint()Lat/stefl/commons/math/vector/Vector2i;

    move-result-object p2

    iput-object p2, p0, Lat/stefl/svm/object/basic/MapMode;->origin:Lat/stefl/commons/math/vector/Vector2i;

    .line 97
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readFraction()Lat/stefl/svm/object/Fraction;

    move-result-object p2

    iput-object p2, p0, Lat/stefl/svm/object/basic/MapMode;->scaleX:Lat/stefl/svm/object/Fraction;

    .line 98
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readFraction()Lat/stefl/svm/object/Fraction;

    move-result-object p2

    iput-object p2, p0, Lat/stefl/svm/object/basic/MapMode;->scaleY:Lat/stefl/svm/object/Fraction;

    .line 99
    invoke-virtual {p1}, Lat/stefl/svm/io/SVMDataInputStream;->readBoolean()Z

    move-result p1

    iput-boolean p1, p0, Lat/stefl/svm/object/basic/MapMode;->simple:Z

    return-void
.end method

.method public getOrigin()Lat/stefl/commons/math/vector/Vector2i;
    .locals 1

    .line 42
    iget-object v0, p0, Lat/stefl/svm/object/basic/MapMode;->origin:Lat/stefl/commons/math/vector/Vector2i;

    return-object v0
.end method

.method public getScaleX()Lat/stefl/svm/object/Fraction;
    .locals 1

    .line 46
    iget-object v0, p0, Lat/stefl/svm/object/basic/MapMode;->scaleX:Lat/stefl/svm/object/Fraction;

    return-object v0
.end method

.method public getScaleY()Lat/stefl/svm/object/Fraction;
    .locals 1

    .line 50
    iget-object v0, p0, Lat/stefl/svm/object/basic/MapMode;->scaleY:Lat/stefl/svm/object/Fraction;

    return-object v0
.end method

.method public getUnit()I
    .locals 1

    .line 38
    iget v0, p0, Lat/stefl/svm/object/basic/MapMode;->unit:I

    return v0
.end method

.method public getVersion()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public isSimple()Z
    .locals 1

    .line 54
    iget-boolean v0, p0, Lat/stefl/svm/object/basic/MapMode;->simple:Z

    return v0
.end method

.method protected serializeContent(Lat/stefl/svm/io/SVMDataOutputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 85
    iget v0, p0, Lat/stefl/svm/object/basic/MapMode;->unit:I

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeUnsignedShort(I)V

    .line 86
    iget-object v0, p0, Lat/stefl/svm/object/basic/MapMode;->origin:Lat/stefl/commons/math/vector/Vector2i;

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writePoint(Lat/stefl/commons/math/vector/Vector2i;)V

    .line 87
    iget-object v0, p0, Lat/stefl/svm/object/basic/MapMode;->scaleX:Lat/stefl/svm/object/Fraction;

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeFraction(Lat/stefl/svm/object/Fraction;)V

    .line 88
    iget-object v0, p0, Lat/stefl/svm/object/basic/MapMode;->scaleY:Lat/stefl/svm/object/Fraction;

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeFraction(Lat/stefl/svm/object/Fraction;)V

    .line 89
    iget-boolean v0, p0, Lat/stefl/svm/object/basic/MapMode;->simple:Z

    invoke-virtual {p1, v0}, Lat/stefl/svm/io/SVMDataOutputStream;->writeBoolean(Z)V

    return-void
.end method

.method public setOrigin(Lat/stefl/commons/math/vector/Vector2i;)V
    .locals 0

    .line 63
    iput-object p1, p0, Lat/stefl/svm/object/basic/MapMode;->origin:Lat/stefl/commons/math/vector/Vector2i;

    return-void
.end method

.method public setScaleX(Lat/stefl/svm/object/Fraction;)V
    .locals 0

    .line 67
    iput-object p1, p0, Lat/stefl/svm/object/basic/MapMode;->scaleX:Lat/stefl/svm/object/Fraction;

    return-void
.end method

.method public setScaleY(Lat/stefl/svm/object/Fraction;)V
    .locals 0

    .line 71
    iput-object p1, p0, Lat/stefl/svm/object/basic/MapMode;->scaleY:Lat/stefl/svm/object/Fraction;

    return-void
.end method

.method public setSimple(Z)V
    .locals 0

    .line 75
    iput-boolean p1, p0, Lat/stefl/svm/object/basic/MapMode;->simple:Z

    return-void
.end method

.method public setUnit(I)V
    .locals 0

    .line 58
    invoke-static {p1}, Lat/stefl/commons/util/PrimitiveUtil;->checkUnsignedShort(I)V

    .line 59
    iput p1, p0, Lat/stefl/svm/object/basic/MapMode;->unit:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 22
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "MapMode [unit="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 24
    iget v1, p0, Lat/stefl/svm/object/basic/MapMode;->unit:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 25
    const-string v1, ", origin="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 26
    iget-object v1, p0, Lat/stefl/svm/object/basic/MapMode;->origin:Lat/stefl/commons/math/vector/Vector2i;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 27
    const-string v1, ", scaleX="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 28
    iget-object v1, p0, Lat/stefl/svm/object/basic/MapMode;->scaleX:Lat/stefl/svm/object/Fraction;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 29
    const-string v1, ", scaleY="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 30
    iget-object v1, p0, Lat/stefl/svm/object/basic/MapMode;->scaleY:Lat/stefl/svm/object/Fraction;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 31
    const-string v1, ", isSimple="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 32
    iget-boolean v1, p0, Lat/stefl/svm/object/basic/MapMode;->simple:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 33
    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 34
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
