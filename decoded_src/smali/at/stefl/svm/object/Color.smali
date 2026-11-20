.class public Lat/stefl/svm/object/Color;
.super Ljava/lang/Object;
.source "Color.java"


# instance fields
.field private final argb:I


# direct methods
.method public constructor <init>(I)V
    .locals 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, -0x1000000

    or-int/2addr p1, v0

    .line 8
    iput p1, p0, Lat/stefl/svm/object/Color;->argb:I

    return-void
.end method

.method public constructor <init>(III)V
    .locals 1

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x10

    const/high16 v0, -0x1000000

    or-int/2addr p1, v0

    and-int/lit16 p2, p2, 0xff

    shl-int/lit8 p2, p2, 0x8

    or-int/2addr p1, p2

    and-int/lit16 p2, p3, 0xff

    or-int/2addr p1, p2

    .line 12
    iput p1, p0, Lat/stefl/svm/object/Color;->argb:I

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    if-ne p1, p0, :cond_1

    return v1

    .line 27
    :cond_1
    instance-of v2, p1, Lat/stefl/svm/object/Color;

    if-nez v2, :cond_2

    return v0

    .line 29
    :cond_2
    iget v2, p0, Lat/stefl/svm/object/Color;->argb:I

    check-cast p1, Lat/stefl/svm/object/Color;

    iget p1, p1, Lat/stefl/svm/object/Color;->argb:I

    if-ne v2, p1, :cond_3

    return v1

    :cond_3
    return v0
.end method

.method public getARGB()I
    .locals 1

    .line 38
    iget v0, p0, Lat/stefl/svm/object/Color;->argb:I

    return v0
.end method

.method public getAlpha()I
    .locals 1

    .line 42
    iget v0, p0, Lat/stefl/svm/object/Color;->argb:I

    shr-int/lit8 v0, v0, 0x18

    and-int/lit16 v0, v0, 0xff

    return v0
.end method

.method public getBlue()I
    .locals 1

    .line 54
    iget v0, p0, Lat/stefl/svm/object/Color;->argb:I

    and-int/lit16 v0, v0, 0xff

    return v0
.end method

.method public getGreen()I
    .locals 1

    .line 50
    iget v0, p0, Lat/stefl/svm/object/Color;->argb:I

    shr-int/lit8 v0, v0, 0x8

    and-int/lit16 v0, v0, 0xff

    return v0
.end method

.method public getRed()I
    .locals 1

    .line 46
    iget v0, p0, Lat/stefl/svm/object/Color;->argb:I

    shr-int/lit8 v0, v0, 0x10

    and-int/lit16 v0, v0, 0xff

    return v0
.end method

.method public hashCode()I
    .locals 1

    .line 34
    iget v0, p0, Lat/stefl/svm/object/Color;->argb:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 18
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[r="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lat/stefl/svm/object/Color;->getRed()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", g="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lat/stefl/svm/object/Color;->getGreen()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", b="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lat/stefl/svm/object/Color;->getBlue()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
