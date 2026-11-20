.class public Lat/stefl/commons/math/vector/Vector3d;
.super Ljava/lang/Object;
.source "Vector3d.java"


# static fields
.field public static final NULL:Lat/stefl/commons/math/vector/Vector3d;

.field public static final X:Lat/stefl/commons/math/vector/Vector3d;

.field public static final Y:Lat/stefl/commons/math/vector/Vector3d;

.field public static final Z:Lat/stefl/commons/math/vector/Vector3d;


# instance fields
.field private x:D

.field private y:D

.field private z:D


# direct methods
.method static constructor <clinit>()V
    .locals 10

    .line 8
    new-instance v0, Lat/stefl/commons/math/vector/Vector3d;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector3d;-><init>()V

    sput-object v0, Lat/stefl/commons/math/vector/Vector3d;->NULL:Lat/stefl/commons/math/vector/Vector3d;

    .line 9
    new-instance v1, Lat/stefl/commons/math/vector/Vector3d;

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    invoke-direct/range {v1 .. v7}, Lat/stefl/commons/math/vector/Vector3d;-><init>(DDD)V

    sput-object v1, Lat/stefl/commons/math/vector/Vector3d;->X:Lat/stefl/commons/math/vector/Vector3d;

    .line 10
    new-instance v2, Lat/stefl/commons/math/vector/Vector3d;

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    const-wide/16 v7, 0x0

    const-wide/16 v3, 0x0

    invoke-direct/range {v2 .. v8}, Lat/stefl/commons/math/vector/Vector3d;-><init>(DDD)V

    sput-object v2, Lat/stefl/commons/math/vector/Vector3d;->Y:Lat/stefl/commons/math/vector/Vector3d;

    .line 11
    new-instance v3, Lat/stefl/commons/math/vector/Vector3d;

    const-wide/16 v6, 0x0

    const-wide/high16 v8, 0x3ff0000000000000L    # 1.0

    const-wide/16 v4, 0x0

    invoke-direct/range {v3 .. v9}, Lat/stefl/commons/math/vector/Vector3d;-><init>(DDD)V

    sput-object v3, Lat/stefl/commons/math/vector/Vector3d;->Z:Lat/stefl/commons/math/vector/Vector3d;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(D)V
    .locals 7

    move-wide v3, p1

    move-wide v5, p1

    move-object v0, p0

    move-wide v1, p1

    .line 20
    invoke-direct/range {v0 .. v6}, Lat/stefl/commons/math/vector/Vector3d;-><init>(DDD)V

    return-void
.end method

.method public constructor <init>(DD)V
    .locals 7

    const-wide/16 v5, 0x0

    move-object v0, p0

    move-wide v1, p1

    move-wide v3, p3

    .line 24
    invoke-direct/range {v0 .. v6}, Lat/stefl/commons/math/vector/Vector3d;-><init>(DDD)V

    return-void
.end method

.method public constructor <init>(DDD)V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-wide p1, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    .line 29
    iput-wide p3, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    .line 30
    iput-wide p5, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    return-void
.end method

.method public constructor <init>(DLat/stefl/commons/math/vector/Vector2d;)V
    .locals 0

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    iput-wide p1, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    .line 62
    invoke-virtual {p3}, Lat/stefl/commons/math/vector/Vector2d;->getX()D

    move-result-wide p1

    iput-wide p1, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    .line 63
    invoke-virtual {p3}, Lat/stefl/commons/math/vector/Vector2d;->getY()D

    move-result-wide p1

    iput-wide p1, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    return-void
.end method

.method public constructor <init>(Lat/stefl/commons/math/vector/Vector2d;D)V
    .locals 2

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector2d;->getX()D

    move-result-wide v0

    iput-wide v0, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    .line 56
    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector2d;->getY()D

    move-result-wide v0

    iput-wide v0, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    .line 57
    iput-wide p2, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    return-void
.end method

.method public constructor <init>(Lat/stefl/commons/math/vector/Vector3i;)V
    .locals 8

    .line 67
    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector3i;->getX()I

    move-result v0

    int-to-double v2, v0

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector3i;->getY()I

    move-result v0

    int-to-double v4, v0

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector3i;->getZ()I

    move-result p1

    int-to-double v6, p1

    move-object v1, p0

    invoke-direct/range {v1 .. v7}, Lat/stefl/commons/math/vector/Vector3d;-><init>(DDD)V

    return-void
.end method

.method public varargs constructor <init>([D)V
    .locals 7

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    array-length v0, p1

    const-wide/16 v1, 0x0

    if-eqz v0, :cond_2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eq v0, v4, :cond_1

    const/4 v5, 0x2

    if-eq v0, v5, :cond_0

    .line 47
    aget-wide v0, p1, v3

    iput-wide v0, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    .line 48
    aget-wide v0, p1, v4

    iput-wide v0, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    .line 49
    aget-wide v0, p1, v5

    iput-wide v0, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    return-void

    .line 42
    :cond_0
    aget-wide v5, p1, v3

    iput-wide v5, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    .line 43
    aget-wide v3, p1, v4

    iput-wide v3, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    .line 44
    iput-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    return-void

    .line 39
    :cond_1
    aget-wide v0, p1, v3

    iput-wide v0, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    iput-wide v0, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    iput-wide v0, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    return-void

    .line 36
    :cond_2
    iput-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    iput-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    iput-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    return-void
.end method


# virtual methods
.method public abs()Lat/stefl/commons/math/vector/Vector3d;
    .locals 7

    .line 246
    new-instance v0, Lat/stefl/commons/math/vector/Vector3d;

    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    invoke-static {v1, v2}, Ljava/lang/Math;->abs(D)D

    move-result-wide v1

    iget-wide v3, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    invoke-static {v3, v4}, Ljava/lang/Math;->abs(D)D

    move-result-wide v3

    iget-wide v5, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    invoke-static {v5, v6}, Ljava/lang/Math;->abs(D)D

    move-result-wide v5

    invoke-direct/range {v0 .. v6}, Lat/stefl/commons/math/vector/Vector3d;-><init>(DDD)V

    return-object v0
.end method

.method public acos()Lat/stefl/commons/math/vector/Vector3d;
    .locals 3

    .line 326
    new-instance v0, Lat/stefl/commons/math/vector/Vector3d;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector3d;-><init>()V

    .line 328
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    invoke-static {v1, v2}, Ljava/lang/Math;->acos(D)D

    move-result-wide v1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    .line 329
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    invoke-static {v1, v2}, Ljava/lang/Math;->acos(D)D

    move-result-wide v1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    .line 330
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    invoke-static {v1, v2}, Ljava/lang/Math;->acos(D)D

    move-result-wide v1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    return-object v0
.end method

.method public add(D)Lat/stefl/commons/math/vector/Vector3d;
    .locals 3

    .line 356
    new-instance v0, Lat/stefl/commons/math/vector/Vector3d;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector3d;-><init>()V

    .line 358
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    add-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    .line 359
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    add-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    .line 360
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    add-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    return-object v0
.end method

.method public add(Lat/stefl/commons/math/vector/Vector3d;)Lat/stefl/commons/math/vector/Vector3d;
    .locals 5

    .line 366
    new-instance v0, Lat/stefl/commons/math/vector/Vector3d;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector3d;-><init>()V

    .line 368
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    iget-wide v3, p1, Lat/stefl/commons/math/vector/Vector3d;->x:D

    add-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    .line 369
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    iget-wide v3, p1, Lat/stefl/commons/math/vector/Vector3d;->y:D

    add-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    .line 370
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    iget-wide v3, p1, Lat/stefl/commons/math/vector/Vector3d;->z:D

    add-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    return-object v0
.end method

.method public asin()Lat/stefl/commons/math/vector/Vector3d;
    .locals 3

    .line 316
    new-instance v0, Lat/stefl/commons/math/vector/Vector3d;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector3d;-><init>()V

    .line 318
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    invoke-static {v1, v2}, Ljava/lang/Math;->asin(D)D

    move-result-wide v1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    .line 319
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    invoke-static {v1, v2}, Ljava/lang/Math;->asin(D)D

    move-result-wide v1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    .line 320
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    invoke-static {v1, v2}, Ljava/lang/Math;->asin(D)D

    move-result-wide v1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    return-object v0
.end method

.method public atan()Lat/stefl/commons/math/vector/Vector3d;
    .locals 3

    .line 336
    new-instance v0, Lat/stefl/commons/math/vector/Vector3d;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector3d;-><init>()V

    .line 338
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    invoke-static {v1, v2}, Ljava/lang/Math;->atan(D)D

    move-result-wide v1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    .line 339
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    invoke-static {v1, v2}, Ljava/lang/Math;->atan(D)D

    move-result-wide v1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    .line 340
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    invoke-static {v1, v2}, Ljava/lang/Math;->atan(D)D

    move-result-wide v1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    return-object v0
.end method

.method public atan2(Lat/stefl/commons/math/vector/Vector3d;)Lat/stefl/commons/math/vector/Vector3d;
    .locals 5

    .line 346
    new-instance v0, Lat/stefl/commons/math/vector/Vector3d;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector3d;-><init>()V

    .line 348
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    iget-wide v3, p1, Lat/stefl/commons/math/vector/Vector3d;->x:D

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    .line 349
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    iget-wide v3, p1, Lat/stefl/commons/math/vector/Vector3d;->y:D

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    .line 350
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    iget-wide v3, p1, Lat/stefl/commons/math/vector/Vector3d;->z:D

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    return-object v0
.end method

.method public cos()Lat/stefl/commons/math/vector/Vector3d;
    .locals 3

    .line 296
    new-instance v0, Lat/stefl/commons/math/vector/Vector3d;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector3d;-><init>()V

    .line 298
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    .line 299
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    .line 300
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    return-object v0
.end method

.method public cross(Lat/stefl/commons/math/vector/Vector3d;)Lat/stefl/commons/math/vector/Vector3d;
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 450
    new-instance v2, Lat/stefl/commons/math/vector/Vector3d;

    iget-wide v3, v0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    iget-wide v5, v1, Lat/stefl/commons/math/vector/Vector3d;->z:D

    mul-double v7, v3, v5

    iget-wide v9, v0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    iget-wide v11, v1, Lat/stefl/commons/math/vector/Vector3d;->y:D

    mul-double v13, v9, v11

    sub-double/2addr v7, v13

    iget-wide v13, v1, Lat/stefl/commons/math/vector/Vector3d;->x:D

    mul-double/2addr v9, v13

    move-object v15, v2

    iget-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    mul-double/2addr v5, v1

    sub-double/2addr v9, v5

    mul-double/2addr v1, v11

    mul-double/2addr v3, v13

    sub-double/2addr v1, v3

    move-wide v4, v7

    move-wide v6, v1

    move-wide v2, v4

    move-wide v4, v9

    move-object v1, v15

    invoke-direct/range {v1 .. v7}, Lat/stefl/commons/math/vector/Vector3d;-><init>(DDD)V

    return-object v15
.end method

.method public degrees()Lat/stefl/commons/math/vector/Vector3d;
    .locals 5

    .line 276
    new-instance v0, Lat/stefl/commons/math/vector/Vector3d;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector3d;-><init>()V

    .line 278
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    const-wide v3, 0x404ca5dc1a63c1f8L    # 57.29577951308232

    mul-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    .line 279
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    mul-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    .line 280
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    mul-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    return-object v0
.end method

.method public div(D)Lat/stefl/commons/math/vector/Vector3d;
    .locals 3

    .line 426
    new-instance v0, Lat/stefl/commons/math/vector/Vector3d;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector3d;-><init>()V

    .line 428
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    div-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    .line 429
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    div-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    .line 430
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    div-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    return-object v0
.end method

.method public div(Lat/stefl/commons/math/vector/Vector3d;)Lat/stefl/commons/math/vector/Vector3d;
    .locals 5

    .line 436
    new-instance v0, Lat/stefl/commons/math/vector/Vector3d;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector3d;-><init>()V

    .line 438
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    iget-wide v3, p1, Lat/stefl/commons/math/vector/Vector3d;->x:D

    div-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    .line 439
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    iget-wide v3, p1, Lat/stefl/commons/math/vector/Vector3d;->y:D

    div-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    .line 440
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    iget-wide v3, p1, Lat/stefl/commons/math/vector/Vector3d;->z:D

    div-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    return-object v0
.end method

.method public dot(Lat/stefl/commons/math/vector/Vector3d;)D
    .locals 6

    .line 446
    iget-wide v0, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    iget-wide v2, p1, Lat/stefl/commons/math/vector/Vector3d;->x:D

    mul-double/2addr v0, v2

    iget-wide v2, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    iget-wide v4, p1, Lat/stefl/commons/math/vector/Vector3d;->y:D

    mul-double/2addr v2, v4

    add-double/2addr v0, v2

    iget-wide v2, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    iget-wide v4, p1, Lat/stefl/commons/math/vector/Vector3d;->z:D

    mul-double/2addr v2, v4

    add-double/2addr v0, v2

    return-wide v0
.end method

.method public equal(Lat/stefl/commons/math/vector/Vector3d;)Lat/stefl/commons/math/vector/Vector3b;
    .locals 9

    .line 230
    new-instance v0, Lat/stefl/commons/math/vector/Vector3b;

    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    iget-wide v3, p1, Lat/stefl/commons/math/vector/Vector3d;->x:D

    cmpl-double v1, v1, v3

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    iget-wide v4, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    iget-wide v6, p1, Lat/stefl/commons/math/vector/Vector3d;->y:D

    cmpl-double v4, v4, v6

    if-nez v4, :cond_1

    move v4, v2

    goto :goto_1

    :cond_1
    move v4, v3

    :goto_1
    iget-wide v5, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    iget-wide v7, p1, Lat/stefl/commons/math/vector/Vector3d;->z:D

    cmpl-double p1, v5, v7

    if-nez p1, :cond_2

    goto :goto_2

    :cond_2
    move v2, v3

    :goto_2
    invoke-direct {v0, v1, v4, v2}, Lat/stefl/commons/math/vector/Vector3b;-><init>(ZZZ)V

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

    .line 79
    :cond_1
    instance-of v2, p1, Lat/stefl/commons/math/vector/Vector3d;

    if-nez v2, :cond_2

    return v0

    .line 80
    :cond_2
    check-cast p1, Lat/stefl/commons/math/vector/Vector3d;

    .line 82
    iget-wide v2, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    iget-wide v4, p1, Lat/stefl/commons/math/vector/Vector3d;->x:D

    cmpl-double v2, v2, v4

    if-nez v2, :cond_3

    iget-wide v2, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    iget-wide v4, p1, Lat/stefl/commons/math/vector/Vector3d;->y:D

    cmpl-double v2, v2, v4

    if-nez v2, :cond_3

    iget-wide v2, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    iget-wide v4, p1, Lat/stefl/commons/math/vector/Vector3d;->z:D

    cmpl-double p1, v2, v4

    if-nez p1, :cond_3

    return v1

    :cond_3
    return v0
.end method

.method public getAsVector3i()Lat/stefl/commons/math/vector/Vector3i;
    .locals 1

    .line 455
    new-instance v0, Lat/stefl/commons/math/vector/Vector3i;

    invoke-direct {v0, p0}, Lat/stefl/commons/math/vector/Vector3i;-><init>(Lat/stefl/commons/math/vector/Vector3d;)V

    return-object v0
.end method

.method public getX()D
    .locals 2

    .line 94
    iget-wide v0, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    return-wide v0
.end method

.method public getXY()Lat/stefl/commons/math/vector/Vector2d;
    .locals 5

    .line 106
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    iget-wide v3, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    invoke-direct {v0, v1, v2, v3, v4}, Lat/stefl/commons/math/vector/Vector2d;-><init>(DD)V

    return-object v0
.end method

.method public getXYZ()Lat/stefl/commons/math/vector/Vector3d;
    .locals 0

    return-object p0
.end method

.method public getXZ()Lat/stefl/commons/math/vector/Vector2d;
    .locals 5

    .line 110
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    iget-wide v3, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    invoke-direct {v0, v1, v2, v3, v4}, Lat/stefl/commons/math/vector/Vector2d;-><init>(DD)V

    return-object v0
.end method

.method public getXZY()Lat/stefl/commons/math/vector/Vector3d;
    .locals 7

    .line 134
    new-instance v0, Lat/stefl/commons/math/vector/Vector3d;

    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    iget-wide v3, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    iget-wide v5, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    invoke-direct/range {v0 .. v6}, Lat/stefl/commons/math/vector/Vector3d;-><init>(DDD)V

    return-object v0
.end method

.method public getY()D
    .locals 2

    .line 98
    iget-wide v0, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    return-wide v0
.end method

.method public getYX()Lat/stefl/commons/math/vector/Vector2d;
    .locals 5

    .line 114
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    iget-wide v3, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    invoke-direct {v0, v1, v2, v3, v4}, Lat/stefl/commons/math/vector/Vector2d;-><init>(DD)V

    return-object v0
.end method

.method public getYXZ()Lat/stefl/commons/math/vector/Vector3d;
    .locals 7

    .line 138
    new-instance v0, Lat/stefl/commons/math/vector/Vector3d;

    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    iget-wide v3, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    iget-wide v5, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    invoke-direct/range {v0 .. v6}, Lat/stefl/commons/math/vector/Vector3d;-><init>(DDD)V

    return-object v0
.end method

.method public getYZ()Lat/stefl/commons/math/vector/Vector2d;
    .locals 5

    .line 118
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    iget-wide v3, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    invoke-direct {v0, v1, v2, v3, v4}, Lat/stefl/commons/math/vector/Vector2d;-><init>(DD)V

    return-object v0
.end method

.method public getYZX()Lat/stefl/commons/math/vector/Vector3d;
    .locals 7

    .line 142
    new-instance v0, Lat/stefl/commons/math/vector/Vector3d;

    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    iget-wide v3, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    iget-wide v5, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    invoke-direct/range {v0 .. v6}, Lat/stefl/commons/math/vector/Vector3d;-><init>(DDD)V

    return-object v0
.end method

.method public getZ()D
    .locals 2

    .line 102
    iget-wide v0, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    return-wide v0
.end method

.method public getZX()Lat/stefl/commons/math/vector/Vector2d;
    .locals 5

    .line 122
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    iget-wide v3, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    invoke-direct {v0, v1, v2, v3, v4}, Lat/stefl/commons/math/vector/Vector2d;-><init>(DD)V

    return-object v0
.end method

.method public getZXY()Lat/stefl/commons/math/vector/Vector3d;
    .locals 7

    .line 146
    new-instance v0, Lat/stefl/commons/math/vector/Vector3d;

    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    iget-wide v3, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    iget-wide v5, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    invoke-direct/range {v0 .. v6}, Lat/stefl/commons/math/vector/Vector3d;-><init>(DDD)V

    return-object v0
.end method

.method public getZY()Lat/stefl/commons/math/vector/Vector2d;
    .locals 5

    .line 126
    new-instance v0, Lat/stefl/commons/math/vector/Vector2d;

    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    iget-wide v3, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    invoke-direct {v0, v1, v2, v3, v4}, Lat/stefl/commons/math/vector/Vector2d;-><init>(DD)V

    return-object v0
.end method

.method public getZYX()Lat/stefl/commons/math/vector/Vector3d;
    .locals 7

    .line 150
    new-instance v0, Lat/stefl/commons/math/vector/Vector3d;

    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    iget-wide v3, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    iget-wide v5, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    invoke-direct/range {v0 .. v6}, Lat/stefl/commons/math/vector/Vector3d;-><init>(DDD)V

    return-object v0
.end method

.method public greaterThan(Lat/stefl/commons/math/vector/Vector3d;)Lat/stefl/commons/math/vector/Vector3b;
    .locals 9

    .line 222
    new-instance v0, Lat/stefl/commons/math/vector/Vector3b;

    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    iget-wide v3, p1, Lat/stefl/commons/math/vector/Vector3d;->x:D

    cmpl-double v1, v1, v3

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-lez v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    iget-wide v4, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    iget-wide v6, p1, Lat/stefl/commons/math/vector/Vector3d;->y:D

    cmpl-double v4, v4, v6

    if-lez v4, :cond_1

    move v4, v2

    goto :goto_1

    :cond_1
    move v4, v3

    :goto_1
    iget-wide v5, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    iget-wide v7, p1, Lat/stefl/commons/math/vector/Vector3d;->z:D

    cmpl-double p1, v5, v7

    if-lez p1, :cond_2

    goto :goto_2

    :cond_2
    move v2, v3

    :goto_2
    invoke-direct {v0, v1, v4, v2}, Lat/stefl/commons/math/vector/Vector3b;-><init>(ZZZ)V

    return-object v0
.end method

.method public greaterThanOrEqual(Lat/stefl/commons/math/vector/Vector3d;)Lat/stefl/commons/math/vector/Vector3b;
    .locals 9

    .line 226
    new-instance v0, Lat/stefl/commons/math/vector/Vector3b;

    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    iget-wide v3, p1, Lat/stefl/commons/math/vector/Vector3d;->x:D

    cmpl-double v1, v1, v3

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ltz v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    iget-wide v4, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    iget-wide v6, p1, Lat/stefl/commons/math/vector/Vector3d;->y:D

    cmpl-double v4, v4, v6

    if-ltz v4, :cond_1

    move v4, v2

    goto :goto_1

    :cond_1
    move v4, v3

    :goto_1
    iget-wide v5, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    iget-wide v7, p1, Lat/stefl/commons/math/vector/Vector3d;->z:D

    cmpl-double p1, v5, v7

    if-ltz p1, :cond_2

    goto :goto_2

    :cond_2
    move v2, v3

    :goto_2
    invoke-direct {v0, v1, v4, v2}, Lat/stefl/commons/math/vector/Vector3b;-><init>(ZZZ)V

    return-object v0
.end method

.method public hashCode()I
    .locals 6

    .line 87
    iget-wide v0, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    invoke-static {v0, v1}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v0

    .line 88
    iget-wide v2, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    invoke-static {v2, v3}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v2

    const-wide/16 v4, 0x25

    mul-long/2addr v2, v4

    add-long/2addr v0, v2

    .line 89
    iget-wide v2, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    invoke-static {v2, v3}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v2

    const-wide/16 v4, 0x29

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

    .line 238
    iget-wide v0, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    mul-double/2addr v0, v0

    iget-wide v2, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    mul-double/2addr v2, v2

    add-double/2addr v0, v2

    iget-wide v2, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    mul-double/2addr v2, v2

    add-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    return-wide v0
.end method

.method public lessThan(Lat/stefl/commons/math/vector/Vector3d;)Lat/stefl/commons/math/vector/Vector3b;
    .locals 9

    .line 214
    new-instance v0, Lat/stefl/commons/math/vector/Vector3b;

    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    iget-wide v3, p1, Lat/stefl/commons/math/vector/Vector3d;->x:D

    cmpg-double v1, v1, v3

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-gez v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    iget-wide v4, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    iget-wide v6, p1, Lat/stefl/commons/math/vector/Vector3d;->y:D

    cmpg-double v4, v4, v6

    if-gez v4, :cond_1

    move v4, v2

    goto :goto_1

    :cond_1
    move v4, v3

    :goto_1
    iget-wide v5, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    iget-wide v7, p1, Lat/stefl/commons/math/vector/Vector3d;->z:D

    cmpg-double p1, v5, v7

    if-gez p1, :cond_2

    goto :goto_2

    :cond_2
    move v2, v3

    :goto_2
    invoke-direct {v0, v1, v4, v2}, Lat/stefl/commons/math/vector/Vector3b;-><init>(ZZZ)V

    return-object v0
.end method

.method public lessThanOrEqual(Lat/stefl/commons/math/vector/Vector3d;)Lat/stefl/commons/math/vector/Vector3b;
    .locals 9

    .line 218
    new-instance v0, Lat/stefl/commons/math/vector/Vector3b;

    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    iget-wide v3, p1, Lat/stefl/commons/math/vector/Vector3d;->x:D

    cmpg-double v1, v1, v3

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-gtz v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    iget-wide v4, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    iget-wide v6, p1, Lat/stefl/commons/math/vector/Vector3d;->y:D

    cmpg-double v4, v4, v6

    if-gtz v4, :cond_1

    move v4, v2

    goto :goto_1

    :cond_1
    move v4, v3

    :goto_1
    iget-wide v5, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    iget-wide v7, p1, Lat/stefl/commons/math/vector/Vector3d;->z:D

    cmpg-double p1, v5, v7

    if-gtz p1, :cond_2

    goto :goto_2

    :cond_2
    move v2, v3

    :goto_2
    invoke-direct {v0, v1, v4, v2}, Lat/stefl/commons/math/vector/Vector3b;-><init>(ZZZ)V

    return-object v0
.end method

.method public max(Lat/stefl/commons/math/vector/Vector3d;)Lat/stefl/commons/math/vector/Vector3d;
    .locals 9

    .line 255
    new-instance v0, Lat/stefl/commons/math/vector/Vector3d;

    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    iget-wide v3, p1, Lat/stefl/commons/math/vector/Vector3d;->x:D

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->max(DD)D

    move-result-wide v1

    iget-wide v3, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    iget-wide v5, p1, Lat/stefl/commons/math/vector/Vector3d;->y:D

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->max(DD)D

    move-result-wide v3

    iget-wide v5, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    iget-wide v7, p1, Lat/stefl/commons/math/vector/Vector3d;->z:D

    .line 256
    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->max(DD)D

    move-result-wide v5

    invoke-direct/range {v0 .. v6}, Lat/stefl/commons/math/vector/Vector3d;-><init>(DDD)V

    return-object v0
.end method

.method public min(Lat/stefl/commons/math/vector/Vector3d;)Lat/stefl/commons/math/vector/Vector3d;
    .locals 9

    .line 250
    new-instance v0, Lat/stefl/commons/math/vector/Vector3d;

    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    iget-wide v3, p1, Lat/stefl/commons/math/vector/Vector3d;->x:D

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->min(DD)D

    move-result-wide v1

    iget-wide v3, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    iget-wide v5, p1, Lat/stefl/commons/math/vector/Vector3d;->y:D

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->min(DD)D

    move-result-wide v3

    iget-wide v5, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    iget-wide v7, p1, Lat/stefl/commons/math/vector/Vector3d;->z:D

    .line 251
    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->min(DD)D

    move-result-wide v5

    invoke-direct/range {v0 .. v6}, Lat/stefl/commons/math/vector/Vector3d;-><init>(DDD)V

    return-object v0
.end method

.method public mul(D)Lat/stefl/commons/math/vector/Vector3d;
    .locals 3

    .line 396
    new-instance v0, Lat/stefl/commons/math/vector/Vector3d;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector3d;-><init>()V

    .line 398
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    mul-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    .line 399
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    mul-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    .line 400
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    mul-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    return-object v0
.end method

.method public mul(Lat/stefl/commons/math/matrix/Matrix3d;)Lat/stefl/commons/math/vector/Vector3d;
    .locals 7

    .line 416
    new-instance v0, Lat/stefl/commons/math/vector/Vector3d;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector3d;-><init>()V

    .line 418
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    invoke-virtual {p1}, Lat/stefl/commons/math/matrix/Matrix3d;->getM00()D

    move-result-wide v3

    mul-double/2addr v1, v3

    iget-wide v3, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    invoke-virtual {p1}, Lat/stefl/commons/math/matrix/Matrix3d;->getM10()D

    move-result-wide v5

    mul-double/2addr v3, v5

    add-double/2addr v1, v3

    iget-wide v3, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    invoke-virtual {p1}, Lat/stefl/commons/math/matrix/Matrix3d;->getM20()D

    move-result-wide v5

    mul-double/2addr v3, v5

    add-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    .line 419
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    invoke-virtual {p1}, Lat/stefl/commons/math/matrix/Matrix3d;->getM01()D

    move-result-wide v3

    mul-double/2addr v1, v3

    iget-wide v3, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    invoke-virtual {p1}, Lat/stefl/commons/math/matrix/Matrix3d;->getM11()D

    move-result-wide v5

    mul-double/2addr v3, v5

    add-double/2addr v1, v3

    iget-wide v3, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    invoke-virtual {p1}, Lat/stefl/commons/math/matrix/Matrix3d;->getM21()D

    move-result-wide v5

    mul-double/2addr v3, v5

    add-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    .line 420
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    invoke-virtual {p1}, Lat/stefl/commons/math/matrix/Matrix3d;->getM02()D

    move-result-wide v3

    mul-double/2addr v1, v3

    iget-wide v3, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    invoke-virtual {p1}, Lat/stefl/commons/math/matrix/Matrix3d;->getM12()D

    move-result-wide v5

    mul-double/2addr v3, v5

    add-double/2addr v1, v3

    iget-wide v3, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    invoke-virtual {p1}, Lat/stefl/commons/math/matrix/Matrix3d;->getM22()D

    move-result-wide v5

    mul-double/2addr v3, v5

    add-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    return-object v0
.end method

.method public mul(Lat/stefl/commons/math/vector/Vector3d;)Lat/stefl/commons/math/vector/Vector3d;
    .locals 5

    .line 406
    new-instance v0, Lat/stefl/commons/math/vector/Vector3d;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector3d;-><init>()V

    .line 408
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    iget-wide v3, p1, Lat/stefl/commons/math/vector/Vector3d;->x:D

    mul-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    .line 409
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    iget-wide v3, p1, Lat/stefl/commons/math/vector/Vector3d;->y:D

    mul-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    .line 410
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    iget-wide v3, p1, Lat/stefl/commons/math/vector/Vector3d;->z:D

    mul-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    return-object v0
.end method

.method public negate()Lat/stefl/commons/math/vector/Vector3d;
    .locals 7

    .line 242
    new-instance v0, Lat/stefl/commons/math/vector/Vector3d;

    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    neg-double v1, v1

    iget-wide v3, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    neg-double v3, v3

    iget-wide v5, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    neg-double v5, v5

    invoke-direct/range {v0 .. v6}, Lat/stefl/commons/math/vector/Vector3d;-><init>(DDD)V

    return-object v0
.end method

.method public normalize()Lat/stefl/commons/math/vector/Vector3d;
    .locals 10

    .line 260
    invoke-virtual {p0}, Lat/stefl/commons/math/vector/Vector3d;->length()D

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmpl-double v2, v0, v2

    if-nez v2, :cond_0

    .line 261
    new-instance v0, Lat/stefl/commons/math/vector/Vector3d;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector3d;-><init>()V

    return-object v0

    :cond_0
    move-wide v2, v0

    .line 262
    new-instance v1, Lat/stefl/commons/math/vector/Vector3d;

    iget-wide v4, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    div-double/2addr v4, v2

    iget-wide v6, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    div-double/2addr v6, v2

    iget-wide v8, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    div-double/2addr v8, v2

    move-wide v2, v4

    move-wide v4, v6

    move-wide v6, v8

    invoke-direct/range {v1 .. v7}, Lat/stefl/commons/math/vector/Vector3d;-><init>(DDD)V

    return-object v1
.end method

.method public notEqual(Lat/stefl/commons/math/vector/Vector3d;)Lat/stefl/commons/math/vector/Vector3b;
    .locals 9

    .line 234
    new-instance v0, Lat/stefl/commons/math/vector/Vector3b;

    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    iget-wide v3, p1, Lat/stefl/commons/math/vector/Vector3d;->x:D

    cmpl-double v1, v1, v3

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    iget-wide v4, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    iget-wide v6, p1, Lat/stefl/commons/math/vector/Vector3d;->y:D

    cmpl-double v4, v4, v6

    if-eqz v4, :cond_1

    move v4, v2

    goto :goto_1

    :cond_1
    move v4, v3

    :goto_1
    iget-wide v5, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    iget-wide v7, p1, Lat/stefl/commons/math/vector/Vector3d;->z:D

    cmpl-double p1, v5, v7

    if-eqz p1, :cond_2

    goto :goto_2

    :cond_2
    move v2, v3

    :goto_2
    invoke-direct {v0, v1, v4, v2}, Lat/stefl/commons/math/vector/Vector3b;-><init>(ZZZ)V

    return-object v0
.end method

.method public radians()Lat/stefl/commons/math/vector/Vector3d;
    .locals 5

    .line 266
    new-instance v0, Lat/stefl/commons/math/vector/Vector3d;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector3d;-><init>()V

    .line 268
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    const-wide v3, 0x3f91df46a2529d39L    # 0.017453292519943295

    mul-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    .line 269
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    mul-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    .line 270
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    mul-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    return-object v0
.end method

.method public setX(D)Lat/stefl/commons/math/vector/Vector3d;
    .locals 7

    .line 154
    new-instance v0, Lat/stefl/commons/math/vector/Vector3d;

    iget-wide v3, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    iget-wide v5, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    move-wide v1, p1

    invoke-direct/range {v0 .. v6}, Lat/stefl/commons/math/vector/Vector3d;-><init>(DDD)V

    return-object v0
.end method

.method public setXY(Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector3d;
    .locals 3

    .line 166
    new-instance v0, Lat/stefl/commons/math/vector/Vector3d;

    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    invoke-direct {v0, p1, v1, v2}, Lat/stefl/commons/math/vector/Vector3d;-><init>(Lat/stefl/commons/math/vector/Vector2d;D)V

    return-object v0
.end method

.method public setXYZ(Lat/stefl/commons/math/vector/Vector3d;)Lat/stefl/commons/math/vector/Vector3d;
    .locals 0

    return-object p1
.end method

.method public setXZ(Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector3d;
    .locals 7

    .line 170
    new-instance v0, Lat/stefl/commons/math/vector/Vector3d;

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector2d;->getX()D

    move-result-wide v1

    iget-wide v3, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector2d;->getY()D

    move-result-wide v5

    invoke-direct/range {v0 .. v6}, Lat/stefl/commons/math/vector/Vector3d;-><init>(DDD)V

    return-object v0
.end method

.method public setXZY(Lat/stefl/commons/math/vector/Vector3d;)Lat/stefl/commons/math/vector/Vector3d;
    .locals 7

    .line 194
    new-instance v0, Lat/stefl/commons/math/vector/Vector3d;

    iget-wide v1, p1, Lat/stefl/commons/math/vector/Vector3d;->x:D

    iget-wide v3, p1, Lat/stefl/commons/math/vector/Vector3d;->z:D

    iget-wide v5, p1, Lat/stefl/commons/math/vector/Vector3d;->y:D

    invoke-direct/range {v0 .. v6}, Lat/stefl/commons/math/vector/Vector3d;-><init>(DDD)V

    return-object v0
.end method

.method public setY(D)Lat/stefl/commons/math/vector/Vector3d;
    .locals 7

    .line 158
    new-instance v0, Lat/stefl/commons/math/vector/Vector3d;

    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    iget-wide v5, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    move-wide v3, p1

    invoke-direct/range {v0 .. v6}, Lat/stefl/commons/math/vector/Vector3d;-><init>(DDD)V

    return-object v0
.end method

.method public setYX(Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector3d;
    .locals 7

    .line 174
    new-instance v0, Lat/stefl/commons/math/vector/Vector3d;

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector2d;->getY()D

    move-result-wide v1

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector2d;->getX()D

    move-result-wide v3

    iget-wide v5, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    invoke-direct/range {v0 .. v6}, Lat/stefl/commons/math/vector/Vector3d;-><init>(DDD)V

    return-object v0
.end method

.method public setYXZ(Lat/stefl/commons/math/vector/Vector3d;)Lat/stefl/commons/math/vector/Vector3d;
    .locals 7

    .line 198
    new-instance v0, Lat/stefl/commons/math/vector/Vector3d;

    iget-wide v1, p1, Lat/stefl/commons/math/vector/Vector3d;->y:D

    iget-wide v3, p1, Lat/stefl/commons/math/vector/Vector3d;->x:D

    iget-wide v5, p1, Lat/stefl/commons/math/vector/Vector3d;->z:D

    invoke-direct/range {v0 .. v6}, Lat/stefl/commons/math/vector/Vector3d;-><init>(DDD)V

    return-object v0
.end method

.method public setYZ(Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector3d;
    .locals 3

    .line 178
    new-instance v0, Lat/stefl/commons/math/vector/Vector3d;

    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    invoke-direct {v0, v1, v2, p1}, Lat/stefl/commons/math/vector/Vector3d;-><init>(DLat/stefl/commons/math/vector/Vector2d;)V

    return-object v0
.end method

.method public setYZX(Lat/stefl/commons/math/vector/Vector3d;)Lat/stefl/commons/math/vector/Vector3d;
    .locals 7

    .line 202
    new-instance v0, Lat/stefl/commons/math/vector/Vector3d;

    iget-wide v1, p1, Lat/stefl/commons/math/vector/Vector3d;->y:D

    iget-wide v3, p1, Lat/stefl/commons/math/vector/Vector3d;->z:D

    iget-wide v5, p1, Lat/stefl/commons/math/vector/Vector3d;->x:D

    invoke-direct/range {v0 .. v6}, Lat/stefl/commons/math/vector/Vector3d;-><init>(DDD)V

    return-object v0
.end method

.method public setZ(D)Lat/stefl/commons/math/vector/Vector3d;
    .locals 7

    .line 162
    new-instance v0, Lat/stefl/commons/math/vector/Vector3d;

    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    iget-wide v3, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    move-wide v5, p1

    invoke-direct/range {v0 .. v6}, Lat/stefl/commons/math/vector/Vector3d;-><init>(DDD)V

    return-object v0
.end method

.method public setZX(Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector3d;
    .locals 7

    .line 182
    new-instance v0, Lat/stefl/commons/math/vector/Vector3d;

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector2d;->getY()D

    move-result-wide v1

    iget-wide v3, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector2d;->getX()D

    move-result-wide v5

    invoke-direct/range {v0 .. v6}, Lat/stefl/commons/math/vector/Vector3d;-><init>(DDD)V

    return-object v0
.end method

.method public setZXY(Lat/stefl/commons/math/vector/Vector3d;)Lat/stefl/commons/math/vector/Vector3d;
    .locals 7

    .line 206
    new-instance v0, Lat/stefl/commons/math/vector/Vector3d;

    iget-wide v1, p1, Lat/stefl/commons/math/vector/Vector3d;->z:D

    iget-wide v3, p1, Lat/stefl/commons/math/vector/Vector3d;->x:D

    iget-wide v5, p1, Lat/stefl/commons/math/vector/Vector3d;->y:D

    invoke-direct/range {v0 .. v6}, Lat/stefl/commons/math/vector/Vector3d;-><init>(DDD)V

    return-object v0
.end method

.method public setZY(Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector3d;
    .locals 7

    .line 186
    new-instance v0, Lat/stefl/commons/math/vector/Vector3d;

    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector2d;->getY()D

    move-result-wide v3

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector2d;->getX()D

    move-result-wide v5

    invoke-direct/range {v0 .. v6}, Lat/stefl/commons/math/vector/Vector3d;-><init>(DDD)V

    return-object v0
.end method

.method public setZYX(Lat/stefl/commons/math/vector/Vector3d;)Lat/stefl/commons/math/vector/Vector3d;
    .locals 7

    .line 210
    new-instance v0, Lat/stefl/commons/math/vector/Vector3d;

    iget-wide v1, p1, Lat/stefl/commons/math/vector/Vector3d;->z:D

    iget-wide v3, p1, Lat/stefl/commons/math/vector/Vector3d;->y:D

    iget-wide v5, p1, Lat/stefl/commons/math/vector/Vector3d;->x:D

    invoke-direct/range {v0 .. v6}, Lat/stefl/commons/math/vector/Vector3d;-><init>(DDD)V

    return-object v0
.end method

.method public sin()Lat/stefl/commons/math/vector/Vector3d;
    .locals 3

    .line 286
    new-instance v0, Lat/stefl/commons/math/vector/Vector3d;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector3d;-><init>()V

    .line 288
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    .line 289
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    .line 290
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    return-object v0
.end method

.method public sub(D)Lat/stefl/commons/math/vector/Vector3d;
    .locals 3

    .line 376
    new-instance v0, Lat/stefl/commons/math/vector/Vector3d;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector3d;-><init>()V

    .line 378
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    sub-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    .line 379
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    sub-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    .line 380
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    sub-double/2addr v1, p1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    return-object v0
.end method

.method public sub(Lat/stefl/commons/math/vector/Vector3d;)Lat/stefl/commons/math/vector/Vector3d;
    .locals 5

    .line 386
    new-instance v0, Lat/stefl/commons/math/vector/Vector3d;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector3d;-><init>()V

    .line 388
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    iget-wide v3, p1, Lat/stefl/commons/math/vector/Vector3d;->x:D

    sub-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    .line 389
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    iget-wide v3, p1, Lat/stefl/commons/math/vector/Vector3d;->y:D

    sub-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    .line 390
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    iget-wide v3, p1, Lat/stefl/commons/math/vector/Vector3d;->z:D

    sub-double/2addr v1, v3

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    return-object v0
.end method

.method public tan()Lat/stefl/commons/math/vector/Vector3d;
    .locals 3

    .line 306
    new-instance v0, Lat/stefl/commons/math/vector/Vector3d;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector3d;-><init>()V

    .line 308
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    invoke-static {v1, v2}, Ljava/lang/Math;->tan(D)D

    move-result-wide v1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    .line 309
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    invoke-static {v1, v2}, Ljava/lang/Math;->tan(D)D

    move-result-wide v1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    .line 310
    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    invoke-static {v1, v2}, Ljava/lang/Math;->tan(D)D

    move-result-wide v1

    iput-wide v1, v0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 72
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->x:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v2, p0, Lat/stefl/commons/math/vector/Vector3d;->y:D

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lat/stefl/commons/math/vector/Vector3d;->z:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
