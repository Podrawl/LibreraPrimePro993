.class public Lat/stefl/commons/math/Rectangle;
.super Ljava/lang/Object;
.source "Rectangle.java"


# instance fields
.field private center:Lat/stefl/commons/math/vector/Vector2d;

.field private size:Lat/stefl/commons/math/vector/Vector2d;


# direct methods
.method public constructor <init>(Lat/stefl/commons/math/Rectangle;)V
    .locals 1

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    iget-object v0, p1, Lat/stefl/commons/math/Rectangle;->center:Lat/stefl/commons/math/vector/Vector2d;

    iput-object v0, p0, Lat/stefl/commons/math/Rectangle;->center:Lat/stefl/commons/math/vector/Vector2d;

    .line 51
    iget-object p1, p1, Lat/stefl/commons/math/Rectangle;->size:Lat/stefl/commons/math/vector/Vector2d;

    iput-object p1, p0, Lat/stefl/commons/math/Rectangle;->size:Lat/stefl/commons/math/vector/Vector2d;

    return-void
.end method

.method public constructor <init>(Lat/stefl/commons/math/vector/Vector2d;)V
    .locals 1

    .line 23
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector2d;-><init>()V

    invoke-direct {p0, v0, p1}, Lat/stefl/commons/math/Rectangle;-><init>(Lat/stefl/commons/math/vector/Vector2d;Lat/stefl/commons/math/vector/Vector2d;)V

    return-void
.end method

.method public constructor <init>(Lat/stefl/commons/math/vector/Vector2d;Lat/stefl/commons/math/vector/Vector2d;)V
    .locals 4

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    invoke-virtual {p2}, Lat/stefl/commons/math/vector/Vector2d;->getX()D

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmpg-double v0, v0, v2

    if-ltz v0, :cond_0

    invoke-virtual {p2}, Lat/stefl/commons/math/vector/Vector2d;->getY()D

    move-result-wide v0

    cmpg-double v0, v0, v2

    if-ltz v0, :cond_0

    .line 39
    iput-object p1, p0, Lat/stefl/commons/math/Rectangle;->center:Lat/stefl/commons/math/vector/Vector2d;

    .line 40
    iput-object p2, p0, Lat/stefl/commons/math/Rectangle;->size:Lat/stefl/commons/math/vector/Vector2d;

    return-void

    .line 36
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "The size cannot be negative."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public bottom()D
    .locals 6

    .line 172
    iget-object v0, p0, Lat/stefl/commons/math/Rectangle;->center:Lat/stefl/commons/math/vector/Vector2d;

    invoke-virtual {v0}, Lat/stefl/commons/math/vector/Vector2d;->getY()D

    move-result-wide v0

    iget-object v2, p0, Lat/stefl/commons/math/Rectangle;->size:Lat/stefl/commons/math/vector/Vector2d;

    invoke-virtual {v2}, Lat/stefl/commons/math/vector/Vector2d;->getY()D

    move-result-wide v2

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    div-double/2addr v2, v4

    add-double/2addr v0, v2

    return-wide v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-nez p1, :cond_1

    return v1

    .line 87
    :cond_1
    instance-of v2, p1, Lat/stefl/commons/math/Rectangle;

    if-nez v2, :cond_2

    return v1

    .line 88
    :cond_2
    check-cast p1, Lat/stefl/commons/math/Rectangle;

    .line 90
    iget-object v2, p0, Lat/stefl/commons/math/Rectangle;->center:Lat/stefl/commons/math/vector/Vector2d;

    iget-object v3, p1, Lat/stefl/commons/math/Rectangle;->center:Lat/stefl/commons/math/vector/Vector2d;

    invoke-virtual {v2, v3}, Lat/stefl/commons/math/vector/Vector2d;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    iget-object v2, p0, Lat/stefl/commons/math/Rectangle;->size:Lat/stefl/commons/math/vector/Vector2d;

    iget-object p1, p1, Lat/stefl/commons/math/Rectangle;->size:Lat/stefl/commons/math/vector/Vector2d;

    invoke-virtual {v2, p1}, Lat/stefl/commons/math/vector/Vector2d;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    return v0

    :cond_3
    return v1
.end method

.method public getCenter()Lat/stefl/commons/math/vector/Vector2d;
    .locals 1

    .line 109
    iget-object v0, p0, Lat/stefl/commons/math/Rectangle;->center:Lat/stefl/commons/math/vector/Vector2d;

    return-object v0
.end method

.method public getHeight()D
    .locals 2

    .line 136
    iget-object v0, p0, Lat/stefl/commons/math/Rectangle;->size:Lat/stefl/commons/math/vector/Vector2d;

    invoke-virtual {v0}, Lat/stefl/commons/math/vector/Vector2d;->getY()D

    move-result-wide v0

    return-wide v0
.end method

.method public getSize()Lat/stefl/commons/math/vector/Vector2d;
    .locals 1

    .line 118
    iget-object v0, p0, Lat/stefl/commons/math/Rectangle;->size:Lat/stefl/commons/math/vector/Vector2d;

    return-object v0
.end method

.method public getWidth()D
    .locals 2

    .line 127
    iget-object v0, p0, Lat/stefl/commons/math/Rectangle;->size:Lat/stefl/commons/math/vector/Vector2d;

    invoke-virtual {v0}, Lat/stefl/commons/math/vector/Vector2d;->getX()D

    move-result-wide v0

    return-wide v0
.end method

.method public hashCode()I
    .locals 3

    .line 100
    iget-object v0, p0, Lat/stefl/commons/math/Rectangle;->center:Lat/stefl/commons/math/vector/Vector2d;

    invoke-virtual {v0}, Lat/stefl/commons/math/vector/Vector2d;->hashCode()I

    move-result v0

    iget-object v1, p0, Lat/stefl/commons/math/Rectangle;->center:Lat/stefl/commons/math/vector/Vector2d;

    invoke-virtual {v1}, Lat/stefl/commons/math/vector/Vector2d;->hashCode()I

    move-result v1

    iget-object v2, p0, Lat/stefl/commons/math/Rectangle;->size:Lat/stefl/commons/math/vector/Vector2d;

    invoke-virtual {v2}, Lat/stefl/commons/math/vector/Vector2d;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/2addr v0, v1

    return v0
.end method

.method public intersects(Lat/stefl/commons/math/Rectangle;)Z
    .locals 3

    .line 208
    iget-object v0, p0, Lat/stefl/commons/math/Rectangle;->center:Lat/stefl/commons/math/vector/Vector2d;

    iget-object v1, p1, Lat/stefl/commons/math/Rectangle;->center:Lat/stefl/commons/math/vector/Vector2d;

    invoke-virtual {v0, v1}, Lat/stefl/commons/math/vector/Vector2d;->sub(Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector2d;

    move-result-object v0

    invoke-virtual {v0}, Lat/stefl/commons/math/vector/Vector2d;->abs()Lat/stefl/commons/math/vector/Vector2d;

    move-result-object v0

    .line 209
    iget-object v1, p0, Lat/stefl/commons/math/Rectangle;->size:Lat/stefl/commons/math/vector/Vector2d;

    iget-object p1, p1, Lat/stefl/commons/math/Rectangle;->size:Lat/stefl/commons/math/vector/Vector2d;

    invoke-virtual {v1, p1}, Lat/stefl/commons/math/vector/Vector2d;->add(Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector2d;

    move-result-object p1

    const-wide/high16 v1, 0x4000000000000000L    # 2.0

    invoke-virtual {p1, v1, v2}, Lat/stefl/commons/math/vector/Vector2d;->div(D)Lat/stefl/commons/math/vector/Vector2d;

    move-result-object p1

    .line 211
    invoke-virtual {v0, p1}, Lat/stefl/commons/math/vector/Vector2d;->lessThanOrEqual(Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector2b;

    move-result-object p1

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector2b;->all()Z

    move-result p1

    return p1
.end method

.method public intersects(Lat/stefl/commons/math/vector/Vector2d;)Z
    .locals 3

    .line 195
    iget-object v0, p0, Lat/stefl/commons/math/Rectangle;->center:Lat/stefl/commons/math/vector/Vector2d;

    invoke-virtual {p1, v0}, Lat/stefl/commons/math/vector/Vector2d;->sub(Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector2d;

    move-result-object p1

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector2d;->abs()Lat/stefl/commons/math/vector/Vector2d;

    move-result-object p1

    iget-object v0, p0, Lat/stefl/commons/math/Rectangle;->size:Lat/stefl/commons/math/vector/Vector2d;

    const-wide/high16 v1, 0x4000000000000000L    # 2.0

    invoke-virtual {v0, v1, v2}, Lat/stefl/commons/math/vector/Vector2d;->div(D)Lat/stefl/commons/math/vector/Vector2d;

    move-result-object v0

    invoke-virtual {p1, v0}, Lat/stefl/commons/math/vector/Vector2d;->lessThanOrEqual(Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector2b;

    move-result-object p1

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector2b;->all()Z

    move-result p1

    return p1
.end method

.method public left()D
    .locals 6

    .line 145
    iget-object v0, p0, Lat/stefl/commons/math/Rectangle;->center:Lat/stefl/commons/math/vector/Vector2d;

    invoke-virtual {v0}, Lat/stefl/commons/math/vector/Vector2d;->getX()D

    move-result-wide v0

    iget-object v2, p0, Lat/stefl/commons/math/Rectangle;->size:Lat/stefl/commons/math/vector/Vector2d;

    invoke-virtual {v2}, Lat/stefl/commons/math/vector/Vector2d;->getX()D

    move-result-wide v2

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    div-double/2addr v2, v4

    sub-double/2addr v0, v2

    return-wide v0
.end method

.method public leftTop()Lat/stefl/commons/math/vector/Vector2d;
    .locals 4

    .line 181
    iget-object v0, p0, Lat/stefl/commons/math/Rectangle;->center:Lat/stefl/commons/math/vector/Vector2d;

    iget-object v1, p0, Lat/stefl/commons/math/Rectangle;->size:Lat/stefl/commons/math/vector/Vector2d;

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    invoke-virtual {v1, v2, v3}, Lat/stefl/commons/math/vector/Vector2d;->div(D)Lat/stefl/commons/math/vector/Vector2d;

    move-result-object v1

    invoke-virtual {v0, v1}, Lat/stefl/commons/math/vector/Vector2d;->sub(Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector2d;

    move-result-object v0

    return-object v0
.end method

.method public right()D
    .locals 6

    .line 154
    iget-object v0, p0, Lat/stefl/commons/math/Rectangle;->center:Lat/stefl/commons/math/vector/Vector2d;

    invoke-virtual {v0}, Lat/stefl/commons/math/vector/Vector2d;->getX()D

    move-result-wide v0

    iget-object v2, p0, Lat/stefl/commons/math/Rectangle;->size:Lat/stefl/commons/math/vector/Vector2d;

    invoke-virtual {v2}, Lat/stefl/commons/math/vector/Vector2d;->getX()D

    move-result-wide v2

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    div-double/2addr v2, v4

    add-double/2addr v0, v2

    return-wide v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 62
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "{center: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 66
    iget-object v1, p0, Lat/stefl/commons/math/Rectangle;->center:Lat/stefl/commons/math/vector/Vector2d;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 67
    const-string v1, ", size: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 69
    iget-object v1, p0, Lat/stefl/commons/math/Rectangle;->size:Lat/stefl/commons/math/vector/Vector2d;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 70
    const-string/jumbo v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 72
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public top()D
    .locals 6

    .line 163
    iget-object v0, p0, Lat/stefl/commons/math/Rectangle;->center:Lat/stefl/commons/math/vector/Vector2d;

    invoke-virtual {v0}, Lat/stefl/commons/math/vector/Vector2d;->getY()D

    move-result-wide v0

    iget-object v2, p0, Lat/stefl/commons/math/Rectangle;->size:Lat/stefl/commons/math/vector/Vector2d;

    invoke-virtual {v2}, Lat/stefl/commons/math/vector/Vector2d;->getY()D

    move-result-wide v2

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    div-double/2addr v2, v4

    sub-double/2addr v0, v2

    return-wide v0
.end method
