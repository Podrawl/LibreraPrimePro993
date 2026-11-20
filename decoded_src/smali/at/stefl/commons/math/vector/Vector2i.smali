.class public Lat/stefl/commons/math/vector/Vector2i;
.super Ljava/lang/Object;
.source "Vector2i.java"


# static fields
.field public static final NULL:Lat/stefl/commons/math/vector/Vector2i;

.field public static final X:Lat/stefl/commons/math/vector/Vector2i;

.field public static final Y:Lat/stefl/commons/math/vector/Vector2i;


# instance fields
.field private x:I

.field private y:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 5
    new-instance v0, Lat/stefl/commons/math/vector/Vector2i;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector2i;-><init>()V

    sput-object v0, Lat/stefl/commons/math/vector/Vector2i;->NULL:Lat/stefl/commons/math/vector/Vector2i;

    .line 6
    new-instance v0, Lat/stefl/commons/math/vector/Vector2i;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lat/stefl/commons/math/vector/Vector2i;-><init>(II)V

    sput-object v0, Lat/stefl/commons/math/vector/Vector2i;->X:Lat/stefl/commons/math/vector/Vector2i;

    .line 7
    new-instance v0, Lat/stefl/commons/math/vector/Vector2i;

    invoke-direct {v0, v2, v1}, Lat/stefl/commons/math/vector/Vector2i;-><init>(II)V

    sput-object v0, Lat/stefl/commons/math/vector/Vector2i;->Y:Lat/stefl/commons/math/vector/Vector2i;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 0

    .line 15
    invoke-direct {p0, p1, p1}, Lat/stefl/commons/math/vector/Vector2i;-><init>(II)V

    return-void
.end method

.method public constructor <init>(II)V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput p1, p0, Lat/stefl/commons/math/vector/Vector2i;->x:I

    .line 20
    iput p2, p0, Lat/stefl/commons/math/vector/Vector2i;->y:I

    return-void
.end method

.method public constructor <init>(Lat/stefl/commons/math/vector/Vector2d;)V
    .locals 3

    .line 28
    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector2d;->getX()D

    move-result-wide v0

    double-to-int v0, v0

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector2d;->getY()D

    move-result-wide v1

    double-to-int p1, v1

    invoke-direct {p0, v0, p1}, Lat/stefl/commons/math/vector/Vector2i;-><init>(II)V

    return-void
.end method

.method public constructor <init>(Lat/stefl/commons/math/vector/Vector3d;)V
    .locals 3

    .line 32
    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector3d;->getX()D

    move-result-wide v0

    double-to-int v0, v0

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector3d;->getY()D

    move-result-wide v1

    double-to-int p1, v1

    invoke-direct {p0, v0, p1}, Lat/stefl/commons/math/vector/Vector2i;-><init>(II)V

    return-void
.end method

.method public constructor <init>(Lat/stefl/commons/math/vector/Vector3i;)V
    .locals 1

    .line 24
    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector3i;->getX()I

    move-result v0

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector3i;->getY()I

    move-result p1

    invoke-direct {p0, v0, p1}, Lat/stefl/commons/math/vector/Vector2i;-><init>(II)V

    return-void
.end method


# virtual methods
.method public abs()Lat/stefl/commons/math/vector/Vector2i;
    .locals 3

    .line 123
    new-instance v0, Lat/stefl/commons/math/vector/Vector2i;

    iget v1, p0, Lat/stefl/commons/math/vector/Vector2i;->x:I

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    iget v2, p0, Lat/stefl/commons/math/vector/Vector2i;->y:I

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    invoke-direct {v0, v1, v2}, Lat/stefl/commons/math/vector/Vector2i;-><init>(II)V

    return-object v0
.end method

.method public add(I)Lat/stefl/commons/math/vector/Vector2i;
    .locals 2

    .line 143
    new-instance v0, Lat/stefl/commons/math/vector/Vector2i;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector2i;-><init>()V

    .line 145
    iget v1, p0, Lat/stefl/commons/math/vector/Vector2i;->x:I

    add-int/2addr v1, p1

    iput v1, v0, Lat/stefl/commons/math/vector/Vector2i;->x:I

    .line 146
    iget v1, p0, Lat/stefl/commons/math/vector/Vector2i;->y:I

    add-int/2addr v1, p1

    iput v1, v0, Lat/stefl/commons/math/vector/Vector2i;->y:I

    return-object v0
.end method

.method public add(Lat/stefl/commons/math/vector/Vector2i;)Lat/stefl/commons/math/vector/Vector2i;
    .locals 3

    .line 152
    new-instance v0, Lat/stefl/commons/math/vector/Vector2i;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector2i;-><init>()V

    .line 154
    iget v1, p0, Lat/stefl/commons/math/vector/Vector2i;->x:I

    iget v2, p1, Lat/stefl/commons/math/vector/Vector2i;->x:I

    add-int/2addr v1, v2

    iput v1, v0, Lat/stefl/commons/math/vector/Vector2i;->x:I

    .line 155
    iget v1, p0, Lat/stefl/commons/math/vector/Vector2i;->y:I

    iget p1, p1, Lat/stefl/commons/math/vector/Vector2i;->y:I

    add-int/2addr v1, p1

    iput v1, v0, Lat/stefl/commons/math/vector/Vector2i;->y:I

    return-object v0
.end method

.method public div(I)Lat/stefl/commons/math/vector/Vector2i;
    .locals 2

    .line 207
    new-instance v0, Lat/stefl/commons/math/vector/Vector2i;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector2i;-><init>()V

    .line 209
    iget v1, p0, Lat/stefl/commons/math/vector/Vector2i;->x:I

    div-int/2addr v1, p1

    iput v1, v0, Lat/stefl/commons/math/vector/Vector2i;->x:I

    .line 210
    iget v1, p0, Lat/stefl/commons/math/vector/Vector2i;->y:I

    div-int/2addr v1, p1

    iput v1, v0, Lat/stefl/commons/math/vector/Vector2i;->y:I

    return-object v0
.end method

.method public div(Lat/stefl/commons/math/vector/Vector2i;)Lat/stefl/commons/math/vector/Vector2i;
    .locals 3

    .line 216
    new-instance v0, Lat/stefl/commons/math/vector/Vector2i;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector2i;-><init>()V

    .line 218
    iget v1, p0, Lat/stefl/commons/math/vector/Vector2i;->x:I

    iget v2, p1, Lat/stefl/commons/math/vector/Vector2i;->x:I

    div-int/2addr v1, v2

    iput v1, v0, Lat/stefl/commons/math/vector/Vector2i;->x:I

    .line 219
    iget v1, p0, Lat/stefl/commons/math/vector/Vector2i;->y:I

    iget p1, p1, Lat/stefl/commons/math/vector/Vector2i;->y:I

    div-int/2addr v1, p1

    iput v1, v0, Lat/stefl/commons/math/vector/Vector2i;->y:I

    return-object v0
.end method

.method public dot(Lat/stefl/commons/math/vector/Vector2i;)D
    .locals 2

    .line 225
    iget v0, p0, Lat/stefl/commons/math/vector/Vector2i;->x:I

    iget v1, p1, Lat/stefl/commons/math/vector/Vector2i;->x:I

    mul-int/2addr v0, v1

    iget v1, p0, Lat/stefl/commons/math/vector/Vector2i;->y:I

    iget p1, p1, Lat/stefl/commons/math/vector/Vector2i;->y:I

    mul-int/2addr v1, p1

    add-int/2addr v0, v1

    int-to-double v0, v0

    return-wide v0
.end method

.method public equal(Lat/stefl/commons/math/vector/Vector2i;)Lat/stefl/commons/math/vector/Vector2b;
    .locals 5

    .line 107
    new-instance v0, Lat/stefl/commons/math/vector/Vector2b;

    iget v1, p0, Lat/stefl/commons/math/vector/Vector2i;->x:I

    iget v2, p1, Lat/stefl/commons/math/vector/Vector2i;->x:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-ne v1, v2, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v4

    :goto_0
    iget v2, p0, Lat/stefl/commons/math/vector/Vector2i;->y:I

    iget p1, p1, Lat/stefl/commons/math/vector/Vector2i;->y:I

    if-ne v2, p1, :cond_1

    goto :goto_1

    :cond_1
    move v3, v4

    :goto_1
    invoke-direct {v0, v1, v3}, Lat/stefl/commons/math/vector/Vector2b;-><init>(ZZ)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    if-ne p1, p0, :cond_1

    return v1

    .line 45
    :cond_1
    instance-of v2, p1, Lat/stefl/commons/math/vector/Vector2i;

    if-nez v2, :cond_2

    return v0

    .line 46
    :cond_2
    check-cast p1, Lat/stefl/commons/math/vector/Vector2i;

    .line 48
    iget v2, p0, Lat/stefl/commons/math/vector/Vector2i;->x:I

    iget v3, p1, Lat/stefl/commons/math/vector/Vector2i;->x:I

    if-ne v2, v3, :cond_3

    iget v2, p0, Lat/stefl/commons/math/vector/Vector2i;->y:I

    iget p1, p1, Lat/stefl/commons/math/vector/Vector2i;->y:I

    if-ne v2, p1, :cond_3

    return v1

    :cond_3
    return v0
.end method

.method public getAsVector2d()Lat/stefl/commons/math/vector/Vector2d;
    .locals 1

    .line 229
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    invoke-direct {v0, p0}, Lat/stefl/commons/math/vector/Vector2d;-><init>(Lat/stefl/commons/math/vector/Vector2i;)V

    return-object v0
.end method

.method public getX()I
    .locals 1

    .line 59
    iget v0, p0, Lat/stefl/commons/math/vector/Vector2i;->x:I

    return v0
.end method

.method public getXY()Lat/stefl/commons/math/vector/Vector2i;
    .locals 0

    return-object p0
.end method

.method public getY()I
    .locals 1

    .line 63
    iget v0, p0, Lat/stefl/commons/math/vector/Vector2i;->y:I

    return v0
.end method

.method public getYX()Lat/stefl/commons/math/vector/Vector2i;
    .locals 3

    .line 71
    new-instance v0, Lat/stefl/commons/math/vector/Vector2i;

    iget v1, p0, Lat/stefl/commons/math/vector/Vector2i;->y:I

    iget v2, p0, Lat/stefl/commons/math/vector/Vector2i;->x:I

    invoke-direct {v0, v1, v2}, Lat/stefl/commons/math/vector/Vector2i;-><init>(II)V

    return-object v0
.end method

.method public greaterThan(Lat/stefl/commons/math/vector/Vector2i;)Lat/stefl/commons/math/vector/Vector2b;
    .locals 5

    .line 99
    new-instance v0, Lat/stefl/commons/math/vector/Vector2b;

    iget v1, p0, Lat/stefl/commons/math/vector/Vector2i;->x:I

    iget v2, p1, Lat/stefl/commons/math/vector/Vector2i;->x:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-le v1, v2, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v4

    :goto_0
    iget v2, p0, Lat/stefl/commons/math/vector/Vector2i;->y:I

    iget p1, p1, Lat/stefl/commons/math/vector/Vector2i;->y:I

    if-le v2, p1, :cond_1

    goto :goto_1

    :cond_1
    move v3, v4

    :goto_1
    invoke-direct {v0, v1, v3}, Lat/stefl/commons/math/vector/Vector2b;-><init>(ZZ)V

    return-object v0
.end method

.method public greaterThanOrEqual(Lat/stefl/commons/math/vector/Vector2i;)Lat/stefl/commons/math/vector/Vector2b;
    .locals 5

    .line 103
    new-instance v0, Lat/stefl/commons/math/vector/Vector2b;

    iget v1, p0, Lat/stefl/commons/math/vector/Vector2i;->x:I

    iget v2, p1, Lat/stefl/commons/math/vector/Vector2i;->x:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-lt v1, v2, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v4

    :goto_0
    iget v2, p0, Lat/stefl/commons/math/vector/Vector2i;->y:I

    iget p1, p1, Lat/stefl/commons/math/vector/Vector2i;->y:I

    if-lt v2, p1, :cond_1

    goto :goto_1

    :cond_1
    move v3, v4

    :goto_1
    invoke-direct {v0, v1, v3}, Lat/stefl/commons/math/vector/Vector2b;-><init>(ZZ)V

    return-object v0
.end method

.method public hashCode()I
    .locals 6

    .line 53
    iget v0, p0, Lat/stefl/commons/math/vector/Vector2i;->x:I

    int-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v0

    .line 54
    iget v2, p0, Lat/stefl/commons/math/vector/Vector2i;->y:I

    int-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v2

    const-wide/16 v4, 0x25

    mul-long/2addr v2, v4

    add-long/2addr v0, v2

    long-to-int v2, v0

    const/16 v3, 0x20

    shr-long/2addr v0, v3

    long-to-int v0, v0

    xor-int/2addr v0, v2

    return v0
.end method

.method public length()D
    .locals 2

    .line 115
    iget v0, p0, Lat/stefl/commons/math/vector/Vector2i;->x:I

    mul-int/2addr v0, v0

    iget v1, p0, Lat/stefl/commons/math/vector/Vector2i;->y:I

    mul-int/2addr v1, v1

    add-int/2addr v0, v1

    int-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    return-wide v0
.end method

.method public lessThan(Lat/stefl/commons/math/vector/Vector2i;)Lat/stefl/commons/math/vector/Vector2b;
    .locals 5

    .line 91
    new-instance v0, Lat/stefl/commons/math/vector/Vector2b;

    iget v1, p0, Lat/stefl/commons/math/vector/Vector2i;->x:I

    iget v2, p1, Lat/stefl/commons/math/vector/Vector2i;->x:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-ge v1, v2, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v4

    :goto_0
    iget v2, p0, Lat/stefl/commons/math/vector/Vector2i;->y:I

    iget p1, p1, Lat/stefl/commons/math/vector/Vector2i;->y:I

    if-ge v2, p1, :cond_1

    goto :goto_1

    :cond_1
    move v3, v4

    :goto_1
    invoke-direct {v0, v1, v3}, Lat/stefl/commons/math/vector/Vector2b;-><init>(ZZ)V

    return-object v0
.end method

.method public lessThanOrEqual(Lat/stefl/commons/math/vector/Vector2i;)Lat/stefl/commons/math/vector/Vector2b;
    .locals 5

    .line 95
    new-instance v0, Lat/stefl/commons/math/vector/Vector2b;

    iget v1, p0, Lat/stefl/commons/math/vector/Vector2i;->x:I

    iget v2, p1, Lat/stefl/commons/math/vector/Vector2i;->x:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-gt v1, v2, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v4

    :goto_0
    iget v2, p0, Lat/stefl/commons/math/vector/Vector2i;->y:I

    iget p1, p1, Lat/stefl/commons/math/vector/Vector2i;->y:I

    if-gt v2, p1, :cond_1

    goto :goto_1

    :cond_1
    move v3, v4

    :goto_1
    invoke-direct {v0, v1, v3}, Lat/stefl/commons/math/vector/Vector2b;-><init>(ZZ)V

    return-object v0
.end method

.method public max(Lat/stefl/commons/math/vector/Vector2i;)Lat/stefl/commons/math/vector/Vector2i;
    .locals 3

    .line 131
    new-instance v0, Lat/stefl/commons/math/vector/Vector2i;

    iget v1, p0, Lat/stefl/commons/math/vector/Vector2i;->x:I

    iget v2, p1, Lat/stefl/commons/math/vector/Vector2i;->x:I

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    iget v2, p0, Lat/stefl/commons/math/vector/Vector2i;->y:I

    iget p1, p1, Lat/stefl/commons/math/vector/Vector2i;->y:I

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-direct {v0, v1, p1}, Lat/stefl/commons/math/vector/Vector2i;-><init>(II)V

    return-object v0
.end method

.method public min(Lat/stefl/commons/math/vector/Vector2i;)Lat/stefl/commons/math/vector/Vector2i;
    .locals 3

    .line 127
    new-instance v0, Lat/stefl/commons/math/vector/Vector2i;

    iget v1, p0, Lat/stefl/commons/math/vector/Vector2i;->x:I

    iget v2, p1, Lat/stefl/commons/math/vector/Vector2i;->x:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    iget v2, p0, Lat/stefl/commons/math/vector/Vector2i;->y:I

    iget p1, p1, Lat/stefl/commons/math/vector/Vector2i;->y:I

    invoke-static {v2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-direct {v0, v1, p1}, Lat/stefl/commons/math/vector/Vector2i;-><init>(II)V

    return-object v0
.end method

.method public mul(I)Lat/stefl/commons/math/vector/Vector2i;
    .locals 2

    .line 179
    new-instance v0, Lat/stefl/commons/math/vector/Vector2i;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector2i;-><init>()V

    .line 181
    iget v1, p0, Lat/stefl/commons/math/vector/Vector2i;->x:I

    mul-int/2addr v1, p1

    iput v1, v0, Lat/stefl/commons/math/vector/Vector2i;->x:I

    .line 182
    iget v1, p0, Lat/stefl/commons/math/vector/Vector2i;->y:I

    mul-int/2addr v1, p1

    iput v1, v0, Lat/stefl/commons/math/vector/Vector2i;->y:I

    return-object v0
.end method

.method public mul(Lat/stefl/commons/math/vector/Vector2i;)Lat/stefl/commons/math/vector/Vector2i;
    .locals 3

    .line 188
    new-instance v0, Lat/stefl/commons/math/vector/Vector2i;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector2i;-><init>()V

    .line 190
    iget v1, p0, Lat/stefl/commons/math/vector/Vector2i;->x:I

    iget v2, p1, Lat/stefl/commons/math/vector/Vector2i;->x:I

    mul-int/2addr v1, v2

    iput v1, v0, Lat/stefl/commons/math/vector/Vector2i;->x:I

    .line 191
    iget v1, p0, Lat/stefl/commons/math/vector/Vector2i;->y:I

    iget p1, p1, Lat/stefl/commons/math/vector/Vector2i;->y:I

    mul-int/2addr v1, p1

    iput v1, v0, Lat/stefl/commons/math/vector/Vector2i;->y:I

    return-object v0
.end method

.method public negate()Lat/stefl/commons/math/vector/Vector2i;
    .locals 3

    .line 119
    new-instance v0, Lat/stefl/commons/math/vector/Vector2i;

    iget v1, p0, Lat/stefl/commons/math/vector/Vector2i;->x:I

    neg-int v1, v1

    iget v2, p0, Lat/stefl/commons/math/vector/Vector2i;->y:I

    neg-int v2, v2

    invoke-direct {v0, v1, v2}, Lat/stefl/commons/math/vector/Vector2i;-><init>(II)V

    return-object v0
.end method

.method public notEqual(Lat/stefl/commons/math/vector/Vector2i;)Lat/stefl/commons/math/vector/Vector2b;
    .locals 5

    .line 111
    new-instance v0, Lat/stefl/commons/math/vector/Vector2b;

    iget v1, p0, Lat/stefl/commons/math/vector/Vector2i;->x:I

    iget v2, p1, Lat/stefl/commons/math/vector/Vector2i;->x:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eq v1, v2, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v4

    :goto_0
    iget v2, p0, Lat/stefl/commons/math/vector/Vector2i;->y:I

    iget p1, p1, Lat/stefl/commons/math/vector/Vector2i;->y:I

    if-eq v2, p1, :cond_1

    goto :goto_1

    :cond_1
    move v3, v4

    :goto_1
    invoke-direct {v0, v1, v3}, Lat/stefl/commons/math/vector/Vector2b;-><init>(ZZ)V

    return-object v0
.end method

.method public setX(I)Lat/stefl/commons/math/vector/Vector2i;
    .locals 2

    .line 75
    new-instance v0, Lat/stefl/commons/math/vector/Vector2i;

    iget v1, p0, Lat/stefl/commons/math/vector/Vector2i;->y:I

    invoke-direct {v0, p1, v1}, Lat/stefl/commons/math/vector/Vector2i;-><init>(II)V

    return-object v0
.end method

.method public setXY(Lat/stefl/commons/math/vector/Vector2i;)Lat/stefl/commons/math/vector/Vector2i;
    .locals 0

    return-object p1
.end method

.method public setY(I)Lat/stefl/commons/math/vector/Vector2i;
    .locals 2

    .line 79
    new-instance v0, Lat/stefl/commons/math/vector/Vector2i;

    iget v1, p0, Lat/stefl/commons/math/vector/Vector2i;->x:I

    invoke-direct {v0, v1, p1}, Lat/stefl/commons/math/vector/Vector2i;-><init>(II)V

    return-object v0
.end method

.method public setYX(Lat/stefl/commons/math/vector/Vector2i;)Lat/stefl/commons/math/vector/Vector2i;
    .locals 2

    .line 87
    new-instance v0, Lat/stefl/commons/math/vector/Vector2i;

    iget v1, p1, Lat/stefl/commons/math/vector/Vector2i;->y:I

    iget p1, p1, Lat/stefl/commons/math/vector/Vector2i;->x:I

    invoke-direct {v0, v1, p1}, Lat/stefl/commons/math/vector/Vector2i;-><init>(II)V

    return-object v0
.end method

.method public sub(I)Lat/stefl/commons/math/vector/Vector2i;
    .locals 2

    .line 161
    new-instance v0, Lat/stefl/commons/math/vector/Vector2i;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector2i;-><init>()V

    .line 163
    iget v1, p0, Lat/stefl/commons/math/vector/Vector2i;->x:I

    sub-int/2addr v1, p1

    iput v1, v0, Lat/stefl/commons/math/vector/Vector2i;->x:I

    .line 164
    iget v1, p0, Lat/stefl/commons/math/vector/Vector2i;->y:I

    sub-int/2addr v1, p1

    iput v1, v0, Lat/stefl/commons/math/vector/Vector2i;->y:I

    return-object v0
.end method

.method public sub(Lat/stefl/commons/math/vector/Vector2i;)Lat/stefl/commons/math/vector/Vector2i;
    .locals 3

    .line 170
    new-instance v0, Lat/stefl/commons/math/vector/Vector2i;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector2i;-><init>()V

    .line 172
    iget v1, p0, Lat/stefl/commons/math/vector/Vector2i;->x:I

    iget v2, p1, Lat/stefl/commons/math/vector/Vector2i;->x:I

    sub-int/2addr v1, v2

    iput v1, v0, Lat/stefl/commons/math/vector/Vector2i;->x:I

    .line 173
    iget v1, p0, Lat/stefl/commons/math/vector/Vector2i;->y:I

    iget p1, p1, Lat/stefl/commons/math/vector/Vector2i;->y:I

    sub-int/2addr v1, p1

    iput v1, v0, Lat/stefl/commons/math/vector/Vector2i;->y:I

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 37
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lat/stefl/commons/math/vector/Vector2i;->x:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lat/stefl/commons/math/vector/Vector2i;->y:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public turnLeft()Lat/stefl/commons/math/vector/Vector2i;
    .locals 3

    .line 135
    new-instance v0, Lat/stefl/commons/math/vector/Vector2i;

    iget v1, p0, Lat/stefl/commons/math/vector/Vector2i;->y:I

    neg-int v1, v1

    iget v2, p0, Lat/stefl/commons/math/vector/Vector2i;->x:I

    invoke-direct {v0, v1, v2}, Lat/stefl/commons/math/vector/Vector2i;-><init>(II)V

    return-object v0
.end method

.method public turnRight()Lat/stefl/commons/math/vector/Vector2i;
    .locals 3

    .line 139
    new-instance v0, Lat/stefl/commons/math/vector/Vector2i;

    iget v1, p0, Lat/stefl/commons/math/vector/Vector2i;->y:I

    iget v2, p0, Lat/stefl/commons/math/vector/Vector2i;->x:I

    neg-int v2, v2

    invoke-direct {v0, v1, v2}, Lat/stefl/commons/math/vector/Vector2i;-><init>(II)V

    return-object v0
.end method
