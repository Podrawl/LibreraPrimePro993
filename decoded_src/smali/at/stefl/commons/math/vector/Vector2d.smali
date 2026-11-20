.class public Lat/stefl/commons/math/vector/Vector2d;
.super Ljava/lang/Object;
.source "Vector2d.java"


# static fields
.field public static final NULL:Lat/stefl/commons/math/vector/Vector2d;

.field public static final X:Lat/stefl/commons/math/vector/Vector2d;

.field public static final Y:Lat/stefl/commons/math/vector/Vector2d;


# instance fields
.field private x:D

.field private y:D


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 9
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector2d;-><init>()V

    sput-object v0, Lat/stefl/commons/math/vector/Vector2d;->NULL:Lat/stefl/commons/math/vector/Vector2d;

    .line 10
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    const-wide/16 v3, 0x0

    invoke-direct {v0, v1, v2, v3, v4}, Lat/stefl/commons/math/vector/Vector2d;-><init>(DD)V

    sput-object v0, Lat/stefl/commons/math/vector/Vector2d;->X:Lat/stefl/commons/math/vector/Vector2d;

    .line 11
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    invoke-direct {v0, v3, v4, v1, v2}, Lat/stefl/commons/math/vector/Vector2d;-><init>(DD)V

    sput-object v0, Lat/stefl/commons/math/vector/Vector2d;->Y:Lat/stefl/commons/math/vector/Vector2d;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 17
    iput-wide v0, p0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    iput-wide v0, p0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    return-void
.end method

.method public constructor <init>(D)V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-wide p1, p0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    iput-wide p1, p0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    return-void
.end method

.method public constructor <init>(DD)V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-wide p1, p0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    .line 26
    iput-wide p3, p0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    return-void
.end method

.method public constructor <init>(Lat/stefl/commons/math/vector/Vector2i;)V
    .locals 4

    .line 49
    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector2i;->getX()I

    move-result v0

    int-to-double v0, v0

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector2i;->getY()I

    move-result p1

    int-to-double v2, p1

    invoke-direct {p0, v0, v1, v2, v3}, Lat/stefl/commons/math/vector/Vector2d;-><init>(DD)V

    return-void
.end method

.method public constructor <init>(Lat/stefl/commons/math/vector/Vector3d;)V
    .locals 4

    .line 45
    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector3d;->getX()D

    move-result-wide v0

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector3d;->getY()D

    move-result-wide v2

    invoke-direct {p0, v0, v1, v2, v3}, Lat/stefl/commons/math/vector/Vector2d;-><init>(DD)V

    return-void
.end method

.method public constructor <init>(Lat/stefl/commons/math/vector/Vector3i;)V
    .locals 4

    .line 53
    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector3i;->getX()I

    move-result v0

    int-to-double v0, v0

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector3i;->getY()I

    move-result p1

    int-to-double v2, p1

    invoke-direct {p0, v0, v1, v2, v3}, Lat/stefl/commons/math/vector/Vector2d;-><init>(DD)V

    return-void
.end method

.method public varargs constructor <init>([D)V
    .locals 3

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    array-length v0, p1

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_0

    .line 38
    aget-wide v0, p1, v1

    iput-wide v0, p0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    .line 39
    aget-wide v0, p1, v2

    iput-wide v0, p0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    return-void

    .line 35
    :cond_0
    aget-wide v0, p1, v1

    iput-wide v0, p0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    iput-wide v0, p0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    return-void

    :cond_1
    const-wide/16 v0, 0x0

    .line 32
    iput-wide v0, p0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    iput-wide v0, p0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    return-void
.end method


# virtual methods
.method public abs()Lat/stefl/commons/math/vector/Vector2d;
    .locals 5

    .line 144
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    invoke-static {v1, v2}, Ljava/lang/Math;->abs(D)D

    move-result-wide v1

    iget-wide v3, p0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    invoke-static {v3, v4}, Ljava/lang/Math;->abs(D)D

    move-result-wide v3

    invoke-direct {v0, v1, v2, v3, v4}, Lat/stefl/commons/math/vector/Vector2d;-><init>(DD)V

    return-object v0
.end method

.method public acos()Lat/stefl/commons/math/vector/Vector2d;
    .locals 3

    .line 224
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector2d;-><init>()V

    .line 226
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    invoke-static {v1, v2}, Ljava/lang/Math;->acos(D)D

    move-result-wide v1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    .line 227
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    invoke-static {v1, v2}, Ljava/lang/Math;->acos(D)D

    move-result-wide v1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    return-object v0
.end method

.method public add(D)Lat/stefl/commons/math/vector/Vector2d;
    .locals 3

    .line 251
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector2d;-><init>()V

    .line 253
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    add-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    .line 254
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    add-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    return-object v0
.end method

.method public add(Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector2d;
    .locals 5

    .line 260
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector2d;-><init>()V

    .line 262
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    iget-wide v3, p1, Lat/stefl/commons/math/vector/Vector2d;->x:D

    add-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    .line 263
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    iget-wide v3, p1, Lat/stefl/commons/math/vector/Vector2d;->y:D

    add-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    return-object v0
.end method

.method public asin()Lat/stefl/commons/math/vector/Vector2d;
    .locals 3

    .line 215
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector2d;-><init>()V

    .line 217
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    invoke-static {v1, v2}, Ljava/lang/Math;->asin(D)D

    move-result-wide v1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    .line 218
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    invoke-static {v1, v2}, Ljava/lang/Math;->asin(D)D

    move-result-wide v1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    return-object v0
.end method

.method public atan()Lat/stefl/commons/math/vector/Vector2d;
    .locals 3

    .line 233
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector2d;-><init>()V

    .line 235
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    invoke-static {v1, v2}, Ljava/lang/Math;->atan(D)D

    move-result-wide v1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    .line 236
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    invoke-static {v1, v2}, Ljava/lang/Math;->atan(D)D

    move-result-wide v1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    return-object v0
.end method

.method public atan2(Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector2d;
    .locals 5

    .line 242
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector2d;-><init>()V

    .line 244
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    iget-wide v3, p1, Lat/stefl/commons/math/vector/Vector2d;->x:D

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    .line 245
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    iget-wide v3, p1, Lat/stefl/commons/math/vector/Vector2d;->y:D

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    return-object v0
.end method

.method public cos()Lat/stefl/commons/math/vector/Vector2d;
    .locals 3

    .line 197
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector2d;-><init>()V

    .line 199
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    .line 200
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    return-object v0
.end method

.method public degrees()Lat/stefl/commons/math/vector/Vector2d;
    .locals 5

    .line 179
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector2d;-><init>()V

    .line 181
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    const-wide v3, 0x404ca5dc1a63c1f8L    # 57.29577951308232

    mul-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    .line 182
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    mul-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    return-object v0
.end method

.method public div(D)Lat/stefl/commons/math/vector/Vector2d;
    .locals 3

    .line 314
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector2d;-><init>()V

    .line 316
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    div-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    .line 317
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    div-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    return-object v0
.end method

.method public div(Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector2d;
    .locals 5

    .line 323
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector2d;-><init>()V

    .line 325
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    iget-wide v3, p1, Lat/stefl/commons/math/vector/Vector2d;->x:D

    div-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    .line 326
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    iget-wide v3, p1, Lat/stefl/commons/math/vector/Vector2d;->y:D

    div-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    return-object v0
.end method

.method public dot(Lat/stefl/commons/math/vector/Vector2d;)D
    .locals 6

    .line 332
    iget-wide v0, p0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    iget-wide v2, p1, Lat/stefl/commons/math/vector/Vector2d;->x:D

    mul-double/2addr v0, v2

    iget-wide v2, p0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    iget-wide v4, p1, Lat/stefl/commons/math/vector/Vector2d;->y:D

    mul-double/2addr v2, v4

    add-double/2addr v0, v2

    return-wide v0
.end method

.method public equal(Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector2b;
    .locals 8

    .line 128
    new-instance v0, Lat/stefl/commons/math/vector/Vector2b;

    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    iget-wide v3, p1, Lat/stefl/commons/math/vector/Vector2d;->x:D

    cmpl-double v1, v1, v3

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    iget-wide v4, p0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    iget-wide v6, p1, Lat/stefl/commons/math/vector/Vector2d;->y:D

    cmpl-double p1, v4, v6

    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    move v2, v3

    :goto_1
    invoke-direct {v0, v1, v2}, Lat/stefl/commons/math/vector/Vector2b;-><init>(ZZ)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 6

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    if-ne p1, p0, :cond_1

    return v1

    .line 66
    :cond_1
    instance-of v2, p1, Lat/stefl/commons/math/vector/Vector2d;

    if-nez v2, :cond_2

    return v0

    .line 67
    :cond_2
    check-cast p1, Lat/stefl/commons/math/vector/Vector2d;

    .line 69
    iget-wide v2, p0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    iget-wide v4, p1, Lat/stefl/commons/math/vector/Vector2d;->x:D

    cmpl-double v2, v2, v4

    if-nez v2, :cond_3

    iget-wide v2, p0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    iget-wide v4, p1, Lat/stefl/commons/math/vector/Vector2d;->y:D

    cmpl-double p1, v2, v4

    if-nez p1, :cond_3

    return v1

    :cond_3
    return v0
.end method

.method public getX()D
    .locals 2

    .line 80
    iget-wide v0, p0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    return-wide v0
.end method

.method public getXY()Lat/stefl/commons/math/vector/Vector2d;
    .locals 0

    return-object p0
.end method

.method public getY()D
    .locals 2

    .line 84
    iget-wide v0, p0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    return-wide v0
.end method

.method public getYX()Lat/stefl/commons/math/vector/Vector2d;
    .locals 5

    .line 92
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    iget-wide v3, p0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    invoke-direct {v0, v1, v2, v3, v4}, Lat/stefl/commons/math/vector/Vector2d;-><init>(DD)V

    return-object v0
.end method

.method public greaterThan(Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector2b;
    .locals 8

    .line 120
    new-instance v0, Lat/stefl/commons/math/vector/Vector2b;

    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    iget-wide v3, p1, Lat/stefl/commons/math/vector/Vector2d;->x:D

    cmpl-double v1, v1, v3

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-lez v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    iget-wide v4, p0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    iget-wide v6, p1, Lat/stefl/commons/math/vector/Vector2d;->y:D

    cmpl-double p1, v4, v6

    if-lez p1, :cond_1

    goto :goto_1

    :cond_1
    move v2, v3

    :goto_1
    invoke-direct {v0, v1, v2}, Lat/stefl/commons/math/vector/Vector2b;-><init>(ZZ)V

    return-object v0
.end method

.method public greaterThanOrEqual(Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector2b;
    .locals 8

    .line 124
    new-instance v0, Lat/stefl/commons/math/vector/Vector2b;

    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    iget-wide v3, p1, Lat/stefl/commons/math/vector/Vector2d;->x:D

    cmpl-double v1, v1, v3

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ltz v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    iget-wide v4, p0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    iget-wide v6, p1, Lat/stefl/commons/math/vector/Vector2d;->y:D

    cmpl-double p1, v4, v6

    if-ltz p1, :cond_1

    goto :goto_1

    :cond_1
    move v2, v3

    :goto_1
    invoke-direct {v0, v1, v2}, Lat/stefl/commons/math/vector/Vector2b;-><init>(ZZ)V

    return-object v0
.end method

.method public hashCode()I
    .locals 6

    .line 74
    iget-wide v0, p0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    invoke-static {v0, v1}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v0

    .line 75
    iget-wide v2, p0, Lat/stefl/commons/math/vector/Vector2d;->y:D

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
    .locals 4

    .line 136
    iget-wide v0, p0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    mul-double/2addr v0, v0

    iget-wide v2, p0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    mul-double/2addr v2, v2

    add-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    return-wide v0
.end method

.method public lessThan(Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector2b;
    .locals 8

    .line 112
    new-instance v0, Lat/stefl/commons/math/vector/Vector2b;

    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    iget-wide v3, p1, Lat/stefl/commons/math/vector/Vector2d;->x:D

    cmpg-double v1, v1, v3

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-gez v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    iget-wide v4, p0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    iget-wide v6, p1, Lat/stefl/commons/math/vector/Vector2d;->y:D

    cmpg-double p1, v4, v6

    if-gez p1, :cond_1

    goto :goto_1

    :cond_1
    move v2, v3

    :goto_1
    invoke-direct {v0, v1, v2}, Lat/stefl/commons/math/vector/Vector2b;-><init>(ZZ)V

    return-object v0
.end method

.method public lessThanOrEqual(Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector2b;
    .locals 8

    .line 116
    new-instance v0, Lat/stefl/commons/math/vector/Vector2b;

    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    iget-wide v3, p1, Lat/stefl/commons/math/vector/Vector2d;->x:D

    cmpg-double v1, v1, v3

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-gtz v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    iget-wide v4, p0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    iget-wide v6, p1, Lat/stefl/commons/math/vector/Vector2d;->y:D

    cmpg-double p1, v4, v6

    if-gtz p1, :cond_1

    goto :goto_1

    :cond_1
    move v2, v3

    :goto_1
    invoke-direct {v0, v1, v2}, Lat/stefl/commons/math/vector/Vector2b;-><init>(ZZ)V

    return-object v0
.end method

.method public max(Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector2d;
    .locals 7

    .line 152
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    iget-wide v3, p1, Lat/stefl/commons/math/vector/Vector2d;->x:D

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->max(DD)D

    move-result-wide v1

    iget-wide v3, p0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    iget-wide v5, p1, Lat/stefl/commons/math/vector/Vector2d;->y:D

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->max(DD)D

    move-result-wide v3

    invoke-direct {v0, v1, v2, v3, v4}, Lat/stefl/commons/math/vector/Vector2d;-><init>(DD)V

    return-object v0
.end method

.method public min(Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector2d;
    .locals 7

    .line 148
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    iget-wide v3, p1, Lat/stefl/commons/math/vector/Vector2d;->x:D

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->min(DD)D

    move-result-wide v1

    iget-wide v3, p0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    iget-wide v5, p1, Lat/stefl/commons/math/vector/Vector2d;->y:D

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->min(DD)D

    move-result-wide v3

    invoke-direct {v0, v1, v2, v3, v4}, Lat/stefl/commons/math/vector/Vector2d;-><init>(DD)V

    return-object v0
.end method

.method public mul(D)Lat/stefl/commons/math/vector/Vector2d;
    .locals 3

    .line 287
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector2d;-><init>()V

    .line 289
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    mul-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    .line 290
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    mul-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    return-object v0
.end method

.method public mul(Lat/stefl/commons/math/matrix/Matrix2d;)Lat/stefl/commons/math/vector/Vector2d;
    .locals 7

    .line 305
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector2d;-><init>()V

    .line 307
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    invoke-virtual {p1}, Lat/stefl/commons/math/matrix/Matrix2d;->getM00()D

    move-result-wide v3

    mul-double/2addr v1, v3

    iget-wide v3, p0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    invoke-virtual {p1}, Lat/stefl/commons/math/matrix/Matrix2d;->getM10()D

    move-result-wide v5

    mul-double/2addr v3, v5

    add-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    .line 308
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    invoke-virtual {p1}, Lat/stefl/commons/math/matrix/Matrix2d;->getM01()D

    move-result-wide v3

    mul-double/2addr v1, v3

    iget-wide v3, p0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    invoke-virtual {p1}, Lat/stefl/commons/math/matrix/Matrix2d;->getM11()D

    move-result-wide v5

    mul-double/2addr v3, v5

    add-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    return-object v0
.end method

.method public mul(Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector2d;
    .locals 5

    .line 296
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector2d;-><init>()V

    .line 298
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    iget-wide v3, p1, Lat/stefl/commons/math/vector/Vector2d;->x:D

    mul-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    .line 299
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    iget-wide v3, p1, Lat/stefl/commons/math/vector/Vector2d;->y:D

    mul-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    return-object v0
.end method

.method public negate()Lat/stefl/commons/math/vector/Vector2d;
    .locals 5

    .line 140
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    neg-double v1, v1

    iget-wide v3, p0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    neg-double v3, v3

    invoke-direct {v0, v1, v2, v3, v4}, Lat/stefl/commons/math/vector/Vector2d;-><init>(DD)V

    return-object v0
.end method

.method public normalize()Lat/stefl/commons/math/vector/Vector2d;
    .locals 7

    .line 164
    invoke-virtual {p0}, Lat/stefl/commons/math/vector/Vector2d;->length()D

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmpl-double v2, v0, v2

    if-nez v2, :cond_0

    .line 165
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector2d;-><init>()V

    return-object v0

    .line 166
    :cond_0
    new-instance v2, Lat/stefl/commons/math/vector/Vector2d;

    iget-wide v3, p0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    div-double/2addr v3, v0

    iget-wide v5, p0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    div-double/2addr v5, v0

    invoke-direct {v2, v3, v4, v5, v6}, Lat/stefl/commons/math/vector/Vector2d;-><init>(DD)V

    return-object v2
.end method

.method public notEqual(Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector2b;
    .locals 8

    .line 132
    new-instance v0, Lat/stefl/commons/math/vector/Vector2b;

    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    iget-wide v3, p1, Lat/stefl/commons/math/vector/Vector2d;->x:D

    cmpl-double v1, v1, v3

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    iget-wide v4, p0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    iget-wide v6, p1, Lat/stefl/commons/math/vector/Vector2d;->y:D

    cmpl-double p1, v4, v6

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    move v2, v3

    :goto_1
    invoke-direct {v0, v1, v2}, Lat/stefl/commons/math/vector/Vector2b;-><init>(ZZ)V

    return-object v0
.end method

.method public radians()Lat/stefl/commons/math/vector/Vector2d;
    .locals 5

    .line 170
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector2d;-><init>()V

    .line 172
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    const-wide v3, 0x3f91df46a2529d39L    # 0.017453292519943295

    mul-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    .line 173
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    mul-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    return-object v0
.end method

.method public setX(D)Lat/stefl/commons/math/vector/Vector2d;
    .locals 3

    .line 96
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    invoke-direct {v0, p1, p2, v1, v2}, Lat/stefl/commons/math/vector/Vector2d;-><init>(DD)V

    return-object v0
.end method

.method public setXY(Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector2d;
    .locals 0

    return-object p1
.end method

.method public setY(D)Lat/stefl/commons/math/vector/Vector2d;
    .locals 3

    .line 100
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    invoke-direct {v0, v1, v2, p1, p2}, Lat/stefl/commons/math/vector/Vector2d;-><init>(DD)V

    return-object v0
.end method

.method public setYX(Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector2d;
    .locals 5

    .line 108
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    iget-wide v1, p1, Lat/stefl/commons/math/vector/Vector2d;->y:D

    iget-wide v3, p1, Lat/stefl/commons/math/vector/Vector2d;->x:D

    invoke-direct {v0, v1, v2, v3, v4}, Lat/stefl/commons/math/vector/Vector2d;-><init>(DD)V

    return-object v0
.end method

.method public sin()Lat/stefl/commons/math/vector/Vector2d;
    .locals 3

    .line 188
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector2d;-><init>()V

    .line 190
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    .line 191
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    return-object v0
.end method

.method public sub(D)Lat/stefl/commons/math/vector/Vector2d;
    .locals 3

    .line 269
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector2d;-><init>()V

    .line 271
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    sub-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    .line 272
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    sub-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    return-object v0
.end method

.method public sub(Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector2d;
    .locals 5

    .line 278
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector2d;-><init>()V

    .line 280
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    iget-wide v3, p1, Lat/stefl/commons/math/vector/Vector2d;->x:D

    sub-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    .line 281
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    iget-wide v3, p1, Lat/stefl/commons/math/vector/Vector2d;->y:D

    sub-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    return-object v0
.end method

.method public tan()Lat/stefl/commons/math/vector/Vector2d;
    .locals 3

    .line 206
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector2d;-><init>()V

    .line 208
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    invoke-static {v1, v2}, Ljava/lang/Math;->tan(D)D

    move-result-wide v1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    .line 209
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    invoke-static {v1, v2}, Ljava/lang/Math;->tan(D)D

    move-result-wide v1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 59
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public turnLeft()Lat/stefl/commons/math/vector/Vector2d;
    .locals 5

    .line 156
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    neg-double v1, v1

    iget-wide v3, p0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    invoke-direct {v0, v1, v2, v3, v4}, Lat/stefl/commons/math/vector/Vector2d;-><init>(DD)V

    return-object v0
.end method

.method public turnRight()Lat/stefl/commons/math/vector/Vector2d;
    .locals 5

    .line 160
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector2d;->y:D

    iget-wide v3, p0, Lat/stefl/commons/math/vector/Vector2d;->x:D

    neg-double v3, v3

    invoke-direct {v0, v1, v2, v3, v4}, Lat/stefl/commons/math/vector/Vector2d;-><init>(DD)V

    return-object v0
.end method
