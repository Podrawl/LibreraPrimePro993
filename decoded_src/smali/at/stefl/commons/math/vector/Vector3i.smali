.class public Lat/stefl/commons/math/vector/Vector3i;
.super Ljava/lang/Object;
.source "Vector3i.java"


# static fields
.field public static final NULL:Lat/stefl/commons/math/vector/Vector3i;

.field public static final X:Lat/stefl/commons/math/vector/Vector3i;

.field public static final Y:Lat/stefl/commons/math/vector/Vector3i;

.field public static final Z:Lat/stefl/commons/math/vector/Vector3i;


# instance fields
.field private x:I

.field private y:I

.field private z:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 5
    new-instance v0, Lat/stefl/commons/math/vector/Vector3i;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector3i;-><init>()V

    sput-object v0, Lat/stefl/commons/math/vector/Vector3i;->NULL:Lat/stefl/commons/math/vector/Vector3i;

    .line 6
    new-instance v0, Lat/stefl/commons/math/vector/Vector3i;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lat/stefl/commons/math/vector/Vector3i;-><init>(III)V

    sput-object v0, Lat/stefl/commons/math/vector/Vector3i;->X:Lat/stefl/commons/math/vector/Vector3i;

    .line 7
    new-instance v0, Lat/stefl/commons/math/vector/Vector3i;

    invoke-direct {v0, v2, v1, v2}, Lat/stefl/commons/math/vector/Vector3i;-><init>(III)V

    sput-object v0, Lat/stefl/commons/math/vector/Vector3i;->Y:Lat/stefl/commons/math/vector/Vector3i;

    .line 8
    new-instance v0, Lat/stefl/commons/math/vector/Vector3i;

    invoke-direct {v0, v2, v2, v1}, Lat/stefl/commons/math/vector/Vector3i;-><init>(III)V

    sput-object v0, Lat/stefl/commons/math/vector/Vector3i;->Z:Lat/stefl/commons/math/vector/Vector3i;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 0

    .line 17
    invoke-direct {p0, p1, p1, p1}, Lat/stefl/commons/math/vector/Vector3i;-><init>(III)V

    return-void
.end method

.method public constructor <init>(II)V
    .locals 1

    const/4 v0, 0x0

    .line 21
    invoke-direct {p0, p1, p2, v0}, Lat/stefl/commons/math/vector/Vector3i;-><init>(III)V

    return-void
.end method

.method public constructor <init>(III)V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput p1, p0, Lat/stefl/commons/math/vector/Vector3i;->x:I

    .line 26
    iput p2, p0, Lat/stefl/commons/math/vector/Vector3i;->y:I

    .line 27
    iput p3, p0, Lat/stefl/commons/math/vector/Vector3i;->z:I

    return-void
.end method

.method public constructor <init>(ILat/stefl/commons/math/vector/Vector2i;)V
    .locals 1

    .line 35
    invoke-virtual {p2}, Lat/stefl/commons/math/vector/Vector2i;->getX()I

    move-result v0

    invoke-virtual {p2}, Lat/stefl/commons/math/vector/Vector2i;->getY()I

    move-result p2

    invoke-direct {p0, p1, v0, p2}, Lat/stefl/commons/math/vector/Vector3i;-><init>(III)V

    return-void
.end method

.method public constructor <init>(Lat/stefl/commons/math/vector/Vector2i;I)V
    .locals 1

    .line 31
    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector2i;->getX()I

    move-result v0

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector2i;->getY()I

    move-result p1

    invoke-direct {p0, v0, p1, p2}, Lat/stefl/commons/math/vector/Vector3i;-><init>(III)V

    return-void
.end method

.method public constructor <init>(Lat/stefl/commons/math/vector/Vector3d;)V
    .locals 4

    .line 39
    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector3d;->getX()D

    move-result-wide v0

    double-to-int v0, v0

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector3d;->getY()D

    move-result-wide v1

    double-to-int v1, v1

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector3d;->getZ()D

    move-result-wide v2

    double-to-int p1, v2

    invoke-direct {p0, v0, v1, p1}, Lat/stefl/commons/math/vector/Vector3i;-><init>(III)V

    return-void
.end method


# virtual methods
.method public abs()Lat/stefl/commons/math/vector/Vector3i;
    .locals 4

    .line 218
    new-instance v0, Lat/stefl/commons/math/vector/Vector3i;

    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->x:I

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    iget v2, p0, Lat/stefl/commons/math/vector/Vector3i;->y:I

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    iget v3, p0, Lat/stefl/commons/math/vector/Vector3i;->z:I

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    invoke-direct {v0, v1, v2, v3}, Lat/stefl/commons/math/vector/Vector3i;-><init>(III)V

    return-object v0
.end method

.method public add(I)Lat/stefl/commons/math/vector/Vector3i;
    .locals 2

    .line 232
    new-instance v0, Lat/stefl/commons/math/vector/Vector3i;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector3i;-><init>()V

    .line 234
    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->x:I

    add-int/2addr v1, p1

    iput v1, v0, Lat/stefl/commons/math/vector/Vector3i;->x:I

    .line 235
    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->y:I

    add-int/2addr v1, p1

    iput v1, v0, Lat/stefl/commons/math/vector/Vector3i;->y:I

    .line 236
    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->z:I

    add-int/2addr v1, p1

    iput v1, v0, Lat/stefl/commons/math/vector/Vector3i;->z:I

    return-object v0
.end method

.method public add(Lat/stefl/commons/math/vector/Vector3i;)Lat/stefl/commons/math/vector/Vector3i;
    .locals 3

    .line 242
    new-instance v0, Lat/stefl/commons/math/vector/Vector3i;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector3i;-><init>()V

    .line 244
    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->x:I

    iget v2, p1, Lat/stefl/commons/math/vector/Vector3i;->x:I

    add-int/2addr v1, v2

    iput v1, v0, Lat/stefl/commons/math/vector/Vector3i;->x:I

    .line 245
    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->y:I

    iget v2, p1, Lat/stefl/commons/math/vector/Vector3i;->y:I

    add-int/2addr v1, v2

    iput v1, v0, Lat/stefl/commons/math/vector/Vector3i;->y:I

    .line 246
    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->z:I

    iget p1, p1, Lat/stefl/commons/math/vector/Vector3i;->z:I

    add-int/2addr v1, p1

    iput v1, v0, Lat/stefl/commons/math/vector/Vector3i;->z:I

    return-object v0
.end method

.method public cross(Lat/stefl/commons/math/vector/Vector3i;)Lat/stefl/commons/math/vector/Vector3i;
    .locals 7

    .line 327
    new-instance v0, Lat/stefl/commons/math/vector/Vector3i;

    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->y:I

    iget v2, p1, Lat/stefl/commons/math/vector/Vector3i;->z:I

    mul-int v3, v1, v2

    iget v4, p0, Lat/stefl/commons/math/vector/Vector3i;->z:I

    iget v5, p1, Lat/stefl/commons/math/vector/Vector3i;->y:I

    mul-int v6, v4, v5

    sub-int/2addr v3, v6

    iget p1, p1, Lat/stefl/commons/math/vector/Vector3i;->x:I

    mul-int/2addr v4, p1

    iget v6, p0, Lat/stefl/commons/math/vector/Vector3i;->x:I

    mul-int/2addr v2, v6

    sub-int/2addr v4, v2

    mul-int/2addr v6, v5

    mul-int/2addr v1, p1

    sub-int/2addr v6, v1

    invoke-direct {v0, v3, v4, v6}, Lat/stefl/commons/math/vector/Vector3i;-><init>(III)V

    return-object v0
.end method

.method public div(I)Lat/stefl/commons/math/vector/Vector3i;
    .locals 2

    .line 303
    new-instance v0, Lat/stefl/commons/math/vector/Vector3i;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector3i;-><init>()V

    .line 305
    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->x:I

    div-int/2addr v1, p1

    iput v1, v0, Lat/stefl/commons/math/vector/Vector3i;->x:I

    .line 306
    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->y:I

    div-int/2addr v1, p1

    iput v1, v0, Lat/stefl/commons/math/vector/Vector3i;->y:I

    .line 307
    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->z:I

    div-int/2addr v1, p1

    iput v1, v0, Lat/stefl/commons/math/vector/Vector3i;->z:I

    return-object v0
.end method

.method public div(Lat/stefl/commons/math/vector/Vector3i;)Lat/stefl/commons/math/vector/Vector3i;
    .locals 3

    .line 313
    new-instance v0, Lat/stefl/commons/math/vector/Vector3i;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector3i;-><init>()V

    .line 315
    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->x:I

    iget v2, p1, Lat/stefl/commons/math/vector/Vector3i;->x:I

    div-int/2addr v1, v2

    iput v1, v0, Lat/stefl/commons/math/vector/Vector3i;->x:I

    .line 316
    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->y:I

    iget v2, p1, Lat/stefl/commons/math/vector/Vector3i;->y:I

    div-int/2addr v1, v2

    iput v1, v0, Lat/stefl/commons/math/vector/Vector3i;->y:I

    .line 317
    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->z:I

    iget p1, p1, Lat/stefl/commons/math/vector/Vector3i;->z:I

    div-int/2addr v1, p1

    iput v1, v0, Lat/stefl/commons/math/vector/Vector3i;->z:I

    return-object v0
.end method

.method public dot(Lat/stefl/commons/math/vector/Vector3i;)D
    .locals 3

    .line 323
    iget v0, p0, Lat/stefl/commons/math/vector/Vector3i;->x:I

    iget v1, p1, Lat/stefl/commons/math/vector/Vector3i;->x:I

    mul-int/2addr v0, v1

    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->y:I

    iget v2, p1, Lat/stefl/commons/math/vector/Vector3i;->y:I

    mul-int/2addr v1, v2

    add-int/2addr v0, v1

    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->z:I

    iget p1, p1, Lat/stefl/commons/math/vector/Vector3i;->z:I

    mul-int/2addr v1, p1

    add-int/2addr v0, v1

    int-to-double v0, v0

    return-wide v0
.end method

.method public equal(Lat/stefl/commons/math/vector/Vector3i;)Lat/stefl/commons/math/vector/Vector3b;
    .locals 6

    .line 202
    new-instance v0, Lat/stefl/commons/math/vector/Vector3b;

    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->x:I

    iget v2, p1, Lat/stefl/commons/math/vector/Vector3i;->x:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-ne v1, v2, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v4

    :goto_0
    iget v2, p0, Lat/stefl/commons/math/vector/Vector3i;->y:I

    iget v5, p1, Lat/stefl/commons/math/vector/Vector3i;->y:I

    if-ne v2, v5, :cond_1

    move v2, v3

    goto :goto_1

    :cond_1
    move v2, v4

    :goto_1
    iget v5, p0, Lat/stefl/commons/math/vector/Vector3i;->z:I

    iget p1, p1, Lat/stefl/commons/math/vector/Vector3i;->z:I

    if-ne v5, p1, :cond_2

    goto :goto_2

    :cond_2
    move v3, v4

    :goto_2
    invoke-direct {v0, v1, v2, v3}, Lat/stefl/commons/math/vector/Vector3b;-><init>(ZZZ)V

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

    .line 51
    :cond_1
    instance-of v2, p1, Lat/stefl/commons/math/vector/Vector3i;

    if-nez v2, :cond_2

    return v0

    .line 52
    :cond_2
    check-cast p1, Lat/stefl/commons/math/vector/Vector3i;

    .line 54
    iget v2, p0, Lat/stefl/commons/math/vector/Vector3i;->x:I

    iget v3, p1, Lat/stefl/commons/math/vector/Vector3i;->x:I

    if-ne v2, v3, :cond_3

    iget v2, p0, Lat/stefl/commons/math/vector/Vector3i;->y:I

    iget v3, p1, Lat/stefl/commons/math/vector/Vector3i;->y:I

    if-ne v2, v3, :cond_3

    iget v2, p0, Lat/stefl/commons/math/vector/Vector3i;->z:I

    iget p1, p1, Lat/stefl/commons/math/vector/Vector3i;->z:I

    if-ne v2, p1, :cond_3

    return v1

    :cond_3
    return v0
.end method

.method public getAsVector3d()Lat/stefl/commons/math/vector/Vector3d;
    .locals 1

    .line 332
    new-instance v0, Lat/stefl/commons/math/vector/Vector3d;

    invoke-direct {v0, p0}, Lat/stefl/commons/math/vector/Vector3d;-><init>(Lat/stefl/commons/math/vector/Vector3i;)V

    return-object v0
.end method

.method public getX()I
    .locals 1

    .line 66
    iget v0, p0, Lat/stefl/commons/math/vector/Vector3i;->x:I

    return v0
.end method

.method public getXY()Lat/stefl/commons/math/vector/Vector2i;
    .locals 3

    .line 78
    new-instance v0, Lat/stefl/commons/math/vector/Vector2i;

    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->x:I

    iget v2, p0, Lat/stefl/commons/math/vector/Vector3i;->y:I

    invoke-direct {v0, v1, v2}, Lat/stefl/commons/math/vector/Vector2i;-><init>(II)V

    return-object v0
.end method

.method public getXYZ()Lat/stefl/commons/math/vector/Vector3i;
    .locals 0

    return-object p0
.end method

.method public getXZ()Lat/stefl/commons/math/vector/Vector2i;
    .locals 3

    .line 82
    new-instance v0, Lat/stefl/commons/math/vector/Vector2i;

    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->x:I

    iget v2, p0, Lat/stefl/commons/math/vector/Vector3i;->z:I

    invoke-direct {v0, v1, v2}, Lat/stefl/commons/math/vector/Vector2i;-><init>(II)V

    return-object v0
.end method

.method public getXZY()Lat/stefl/commons/math/vector/Vector3i;
    .locals 4

    .line 106
    new-instance v0, Lat/stefl/commons/math/vector/Vector3i;

    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->x:I

    iget v2, p0, Lat/stefl/commons/math/vector/Vector3i;->z:I

    iget v3, p0, Lat/stefl/commons/math/vector/Vector3i;->y:I

    invoke-direct {v0, v1, v2, v3}, Lat/stefl/commons/math/vector/Vector3i;-><init>(III)V

    return-object v0
.end method

.method public getY()I
    .locals 1

    .line 70
    iget v0, p0, Lat/stefl/commons/math/vector/Vector3i;->y:I

    return v0
.end method

.method public getYX()Lat/stefl/commons/math/vector/Vector2i;
    .locals 3

    .line 86
    new-instance v0, Lat/stefl/commons/math/vector/Vector2i;

    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->y:I

    iget v2, p0, Lat/stefl/commons/math/vector/Vector3i;->x:I

    invoke-direct {v0, v1, v2}, Lat/stefl/commons/math/vector/Vector2i;-><init>(II)V

    return-object v0
.end method

.method public getYXZ()Lat/stefl/commons/math/vector/Vector3i;
    .locals 4

    .line 110
    new-instance v0, Lat/stefl/commons/math/vector/Vector3i;

    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->y:I

    iget v2, p0, Lat/stefl/commons/math/vector/Vector3i;->x:I

    iget v3, p0, Lat/stefl/commons/math/vector/Vector3i;->z:I

    invoke-direct {v0, v1, v2, v3}, Lat/stefl/commons/math/vector/Vector3i;-><init>(III)V

    return-object v0
.end method

.method public getYZ()Lat/stefl/commons/math/vector/Vector2i;
    .locals 3

    .line 90
    new-instance v0, Lat/stefl/commons/math/vector/Vector2i;

    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->y:I

    iget v2, p0, Lat/stefl/commons/math/vector/Vector3i;->z:I

    invoke-direct {v0, v1, v2}, Lat/stefl/commons/math/vector/Vector2i;-><init>(II)V

    return-object v0
.end method

.method public getYZX()Lat/stefl/commons/math/vector/Vector3i;
    .locals 4

    .line 114
    new-instance v0, Lat/stefl/commons/math/vector/Vector3i;

    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->y:I

    iget v2, p0, Lat/stefl/commons/math/vector/Vector3i;->z:I

    iget v3, p0, Lat/stefl/commons/math/vector/Vector3i;->x:I

    invoke-direct {v0, v1, v2, v3}, Lat/stefl/commons/math/vector/Vector3i;-><init>(III)V

    return-object v0
.end method

.method public getZ()I
    .locals 1

    .line 74
    iget v0, p0, Lat/stefl/commons/math/vector/Vector3i;->z:I

    return v0
.end method

.method public getZX()Lat/stefl/commons/math/vector/Vector2i;
    .locals 3

    .line 94
    new-instance v0, Lat/stefl/commons/math/vector/Vector2i;

    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->z:I

    iget v2, p0, Lat/stefl/commons/math/vector/Vector3i;->x:I

    invoke-direct {v0, v1, v2}, Lat/stefl/commons/math/vector/Vector2i;-><init>(II)V

    return-object v0
.end method

.method public getZXY()Lat/stefl/commons/math/vector/Vector3i;
    .locals 4

    .line 118
    new-instance v0, Lat/stefl/commons/math/vector/Vector3i;

    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->z:I

    iget v2, p0, Lat/stefl/commons/math/vector/Vector3i;->x:I

    iget v3, p0, Lat/stefl/commons/math/vector/Vector3i;->y:I

    invoke-direct {v0, v1, v2, v3}, Lat/stefl/commons/math/vector/Vector3i;-><init>(III)V

    return-object v0
.end method

.method public getZY()Lat/stefl/commons/math/vector/Vector2i;
    .locals 3

    .line 98
    new-instance v0, Lat/stefl/commons/math/vector/Vector2i;

    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->z:I

    iget v2, p0, Lat/stefl/commons/math/vector/Vector3i;->y:I

    invoke-direct {v0, v1, v2}, Lat/stefl/commons/math/vector/Vector2i;-><init>(II)V

    return-object v0
.end method

.method public getZYX()Lat/stefl/commons/math/vector/Vector3i;
    .locals 4

    .line 122
    new-instance v0, Lat/stefl/commons/math/vector/Vector3i;

    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->z:I

    iget v2, p0, Lat/stefl/commons/math/vector/Vector3i;->y:I

    iget v3, p0, Lat/stefl/commons/math/vector/Vector3i;->x:I

    invoke-direct {v0, v1, v2, v3}, Lat/stefl/commons/math/vector/Vector3i;-><init>(III)V

    return-object v0
.end method

.method public greaterThan(Lat/stefl/commons/math/vector/Vector3i;)Lat/stefl/commons/math/vector/Vector3b;
    .locals 6

    .line 194
    new-instance v0, Lat/stefl/commons/math/vector/Vector3b;

    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->x:I

    iget v2, p1, Lat/stefl/commons/math/vector/Vector3i;->x:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-le v1, v2, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v4

    :goto_0
    iget v2, p0, Lat/stefl/commons/math/vector/Vector3i;->y:I

    iget v5, p1, Lat/stefl/commons/math/vector/Vector3i;->y:I

    if-le v2, v5, :cond_1

    move v2, v3

    goto :goto_1

    :cond_1
    move v2, v4

    :goto_1
    iget v5, p0, Lat/stefl/commons/math/vector/Vector3i;->z:I

    iget p1, p1, Lat/stefl/commons/math/vector/Vector3i;->z:I

    if-le v5, p1, :cond_2

    goto :goto_2

    :cond_2
    move v3, v4

    :goto_2
    invoke-direct {v0, v1, v2, v3}, Lat/stefl/commons/math/vector/Vector3b;-><init>(ZZZ)V

    return-object v0
.end method

.method public greaterThanOrEqual(Lat/stefl/commons/math/vector/Vector3i;)Lat/stefl/commons/math/vector/Vector3b;
    .locals 6

    .line 198
    new-instance v0, Lat/stefl/commons/math/vector/Vector3b;

    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->x:I

    iget v2, p1, Lat/stefl/commons/math/vector/Vector3i;->x:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-lt v1, v2, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v4

    :goto_0
    iget v2, p0, Lat/stefl/commons/math/vector/Vector3i;->y:I

    iget v5, p1, Lat/stefl/commons/math/vector/Vector3i;->y:I

    if-lt v2, v5, :cond_1

    move v2, v3

    goto :goto_1

    :cond_1
    move v2, v4

    :goto_1
    iget v5, p0, Lat/stefl/commons/math/vector/Vector3i;->z:I

    iget p1, p1, Lat/stefl/commons/math/vector/Vector3i;->z:I

    if-lt v5, p1, :cond_2

    goto :goto_2

    :cond_2
    move v3, v4

    :goto_2
    invoke-direct {v0, v1, v2, v3}, Lat/stefl/commons/math/vector/Vector3b;-><init>(ZZZ)V

    return-object v0
.end method

.method public hashCode()I
    .locals 6

    .line 59
    iget v0, p0, Lat/stefl/commons/math/vector/Vector3i;->x:I

    int-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v0

    .line 60
    iget v2, p0, Lat/stefl/commons/math/vector/Vector3i;->y:I

    int-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v2

    const-wide/16 v4, 0x25

    mul-long/2addr v2, v4

    add-long/2addr v0, v2

    .line 61
    iget v2, p0, Lat/stefl/commons/math/vector/Vector3i;->z:I

    int-to-double v2, v2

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
    .locals 2

    .line 210
    iget v0, p0, Lat/stefl/commons/math/vector/Vector3i;->x:I

    mul-int/2addr v0, v0

    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->y:I

    mul-int/2addr v1, v1

    add-int/2addr v0, v1

    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->z:I

    mul-int/2addr v1, v1

    add-int/2addr v0, v1

    int-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    return-wide v0
.end method

.method public lessThan(Lat/stefl/commons/math/vector/Vector3i;)Lat/stefl/commons/math/vector/Vector3b;
    .locals 6

    .line 186
    new-instance v0, Lat/stefl/commons/math/vector/Vector3b;

    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->x:I

    iget v2, p1, Lat/stefl/commons/math/vector/Vector3i;->x:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-ge v1, v2, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v4

    :goto_0
    iget v2, p0, Lat/stefl/commons/math/vector/Vector3i;->y:I

    iget v5, p1, Lat/stefl/commons/math/vector/Vector3i;->y:I

    if-ge v2, v5, :cond_1

    move v2, v3

    goto :goto_1

    :cond_1
    move v2, v4

    :goto_1
    iget v5, p0, Lat/stefl/commons/math/vector/Vector3i;->z:I

    iget p1, p1, Lat/stefl/commons/math/vector/Vector3i;->z:I

    if-ge v5, p1, :cond_2

    goto :goto_2

    :cond_2
    move v3, v4

    :goto_2
    invoke-direct {v0, v1, v2, v3}, Lat/stefl/commons/math/vector/Vector3b;-><init>(ZZZ)V

    return-object v0
.end method

.method public lessThanOrEqual(Lat/stefl/commons/math/vector/Vector3i;)Lat/stefl/commons/math/vector/Vector3b;
    .locals 6

    .line 190
    new-instance v0, Lat/stefl/commons/math/vector/Vector3b;

    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->x:I

    iget v2, p1, Lat/stefl/commons/math/vector/Vector3i;->x:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-gt v1, v2, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v4

    :goto_0
    iget v2, p0, Lat/stefl/commons/math/vector/Vector3i;->y:I

    iget v5, p1, Lat/stefl/commons/math/vector/Vector3i;->y:I

    if-gt v2, v5, :cond_1

    move v2, v3

    goto :goto_1

    :cond_1
    move v2, v4

    :goto_1
    iget v5, p0, Lat/stefl/commons/math/vector/Vector3i;->z:I

    iget p1, p1, Lat/stefl/commons/math/vector/Vector3i;->z:I

    if-gt v5, p1, :cond_2

    goto :goto_2

    :cond_2
    move v3, v4

    :goto_2
    invoke-direct {v0, v1, v2, v3}, Lat/stefl/commons/math/vector/Vector3b;-><init>(ZZZ)V

    return-object v0
.end method

.method public max(Lat/stefl/commons/math/vector/Vector3i;)Lat/stefl/commons/math/vector/Vector3i;
    .locals 4

    .line 227
    new-instance v0, Lat/stefl/commons/math/vector/Vector3i;

    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->x:I

    iget v2, p1, Lat/stefl/commons/math/vector/Vector3i;->x:I

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    iget v2, p0, Lat/stefl/commons/math/vector/Vector3i;->y:I

    iget v3, p1, Lat/stefl/commons/math/vector/Vector3i;->y:I

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    iget v3, p0, Lat/stefl/commons/math/vector/Vector3i;->z:I

    iget p1, p1, Lat/stefl/commons/math/vector/Vector3i;->z:I

    .line 228
    invoke-static {v3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-direct {v0, v1, v2, p1}, Lat/stefl/commons/math/vector/Vector3i;-><init>(III)V

    return-object v0
.end method

.method public min(Lat/stefl/commons/math/vector/Vector3i;)Lat/stefl/commons/math/vector/Vector3i;
    .locals 4

    .line 222
    new-instance v0, Lat/stefl/commons/math/vector/Vector3i;

    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->x:I

    iget v2, p1, Lat/stefl/commons/math/vector/Vector3i;->x:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    iget v2, p0, Lat/stefl/commons/math/vector/Vector3i;->y:I

    iget v3, p1, Lat/stefl/commons/math/vector/Vector3i;->y:I

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    iget v3, p0, Lat/stefl/commons/math/vector/Vector3i;->z:I

    iget p1, p1, Lat/stefl/commons/math/vector/Vector3i;->z:I

    .line 223
    invoke-static {v3, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-direct {v0, v1, v2, p1}, Lat/stefl/commons/math/vector/Vector3i;-><init>(III)V

    return-object v0
.end method

.method public mul(I)Lat/stefl/commons/math/vector/Vector3i;
    .locals 2

    .line 272
    new-instance v0, Lat/stefl/commons/math/vector/Vector3i;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector3i;-><init>()V

    .line 274
    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->x:I

    mul-int/2addr v1, p1

    iput v1, v0, Lat/stefl/commons/math/vector/Vector3i;->x:I

    .line 275
    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->y:I

    mul-int/2addr v1, p1

    iput v1, v0, Lat/stefl/commons/math/vector/Vector3i;->y:I

    .line 276
    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->z:I

    mul-int/2addr v1, p1

    iput v1, v0, Lat/stefl/commons/math/vector/Vector3i;->z:I

    return-object v0
.end method

.method public mul(Lat/stefl/commons/math/vector/Vector3i;)Lat/stefl/commons/math/vector/Vector3i;
    .locals 3

    .line 282
    new-instance v0, Lat/stefl/commons/math/vector/Vector3i;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector3i;-><init>()V

    .line 284
    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->x:I

    iget v2, p1, Lat/stefl/commons/math/vector/Vector3i;->x:I

    mul-int/2addr v1, v2

    iput v1, v0, Lat/stefl/commons/math/vector/Vector3i;->x:I

    .line 285
    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->y:I

    iget v2, p1, Lat/stefl/commons/math/vector/Vector3i;->y:I

    mul-int/2addr v1, v2

    iput v1, v0, Lat/stefl/commons/math/vector/Vector3i;->y:I

    .line 286
    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->z:I

    iget p1, p1, Lat/stefl/commons/math/vector/Vector3i;->z:I

    mul-int/2addr v1, p1

    iput v1, v0, Lat/stefl/commons/math/vector/Vector3i;->z:I

    return-object v0
.end method

.method public negate()Lat/stefl/commons/math/vector/Vector3i;
    .locals 4

    .line 214
    new-instance v0, Lat/stefl/commons/math/vector/Vector3i;

    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->x:I

    neg-int v1, v1

    iget v2, p0, Lat/stefl/commons/math/vector/Vector3i;->y:I

    neg-int v2, v2

    iget v3, p0, Lat/stefl/commons/math/vector/Vector3i;->z:I

    neg-int v3, v3

    invoke-direct {v0, v1, v2, v3}, Lat/stefl/commons/math/vector/Vector3i;-><init>(III)V

    return-object v0
.end method

.method public notEqual(Lat/stefl/commons/math/vector/Vector3i;)Lat/stefl/commons/math/vector/Vector3b;
    .locals 6

    .line 206
    new-instance v0, Lat/stefl/commons/math/vector/Vector3b;

    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->x:I

    iget v2, p1, Lat/stefl/commons/math/vector/Vector3i;->x:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eq v1, v2, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v4

    :goto_0
    iget v2, p0, Lat/stefl/commons/math/vector/Vector3i;->y:I

    iget v5, p1, Lat/stefl/commons/math/vector/Vector3i;->y:I

    if-eq v2, v5, :cond_1

    move v2, v3

    goto :goto_1

    :cond_1
    move v2, v4

    :goto_1
    iget v5, p0, Lat/stefl/commons/math/vector/Vector3i;->z:I

    iget p1, p1, Lat/stefl/commons/math/vector/Vector3i;->z:I

    if-eq v5, p1, :cond_2

    goto :goto_2

    :cond_2
    move v3, v4

    :goto_2
    invoke-direct {v0, v1, v2, v3}, Lat/stefl/commons/math/vector/Vector3b;-><init>(ZZZ)V

    return-object v0
.end method

.method public setX(I)Lat/stefl/commons/math/vector/Vector3i;
    .locals 3

    .line 126
    new-instance v0, Lat/stefl/commons/math/vector/Vector3i;

    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->y:I

    iget v2, p0, Lat/stefl/commons/math/vector/Vector3i;->z:I

    invoke-direct {v0, p1, v1, v2}, Lat/stefl/commons/math/vector/Vector3i;-><init>(III)V

    return-object v0
.end method

.method public setXY(Lat/stefl/commons/math/vector/Vector2i;)Lat/stefl/commons/math/vector/Vector3i;
    .locals 2

    .line 138
    new-instance v0, Lat/stefl/commons/math/vector/Vector3i;

    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->z:I

    invoke-direct {v0, p1, v1}, Lat/stefl/commons/math/vector/Vector3i;-><init>(Lat/stefl/commons/math/vector/Vector2i;I)V

    return-object v0
.end method

.method public setXYZ(Lat/stefl/commons/math/vector/Vector3i;)Lat/stefl/commons/math/vector/Vector3i;
    .locals 0

    return-object p1
.end method

.method public setXZ(Lat/stefl/commons/math/vector/Vector2i;)Lat/stefl/commons/math/vector/Vector3i;
    .locals 3

    .line 142
    new-instance v0, Lat/stefl/commons/math/vector/Vector3i;

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector2i;->getX()I

    move-result v1

    iget v2, p0, Lat/stefl/commons/math/vector/Vector3i;->y:I

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector2i;->getY()I

    move-result p1

    invoke-direct {v0, v1, v2, p1}, Lat/stefl/commons/math/vector/Vector3i;-><init>(III)V

    return-object v0
.end method

.method public setXZY(Lat/stefl/commons/math/vector/Vector3i;)Lat/stefl/commons/math/vector/Vector3i;
    .locals 3

    .line 166
    new-instance v0, Lat/stefl/commons/math/vector/Vector3i;

    iget v1, p1, Lat/stefl/commons/math/vector/Vector3i;->x:I

    iget v2, p1, Lat/stefl/commons/math/vector/Vector3i;->z:I

    iget p1, p1, Lat/stefl/commons/math/vector/Vector3i;->y:I

    invoke-direct {v0, v1, v2, p1}, Lat/stefl/commons/math/vector/Vector3i;-><init>(III)V

    return-object v0
.end method

.method public setY(I)Lat/stefl/commons/math/vector/Vector3i;
    .locals 3

    .line 130
    new-instance v0, Lat/stefl/commons/math/vector/Vector3i;

    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->x:I

    iget v2, p0, Lat/stefl/commons/math/vector/Vector3i;->z:I

    invoke-direct {v0, v1, p1, v2}, Lat/stefl/commons/math/vector/Vector3i;-><init>(III)V

    return-object v0
.end method

.method public setYX(Lat/stefl/commons/math/vector/Vector2i;)Lat/stefl/commons/math/vector/Vector3i;
    .locals 3

    .line 146
    new-instance v0, Lat/stefl/commons/math/vector/Vector3i;

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector2i;->getY()I

    move-result v1

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector2i;->getX()I

    move-result p1

    iget v2, p0, Lat/stefl/commons/math/vector/Vector3i;->z:I

    invoke-direct {v0, v1, p1, v2}, Lat/stefl/commons/math/vector/Vector3i;-><init>(III)V

    return-object v0
.end method

.method public setYXZ(Lat/stefl/commons/math/vector/Vector3i;)Lat/stefl/commons/math/vector/Vector3i;
    .locals 3

    .line 170
    new-instance v0, Lat/stefl/commons/math/vector/Vector3i;

    iget v1, p1, Lat/stefl/commons/math/vector/Vector3i;->y:I

    iget v2, p1, Lat/stefl/commons/math/vector/Vector3i;->x:I

    iget p1, p1, Lat/stefl/commons/math/vector/Vector3i;->z:I

    invoke-direct {v0, v1, v2, p1}, Lat/stefl/commons/math/vector/Vector3i;-><init>(III)V

    return-object v0
.end method

.method public setYZ(Lat/stefl/commons/math/vector/Vector2i;)Lat/stefl/commons/math/vector/Vector3i;
    .locals 2

    .line 150
    new-instance v0, Lat/stefl/commons/math/vector/Vector3i;

    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->x:I

    invoke-direct {v0, v1, p1}, Lat/stefl/commons/math/vector/Vector3i;-><init>(ILat/stefl/commons/math/vector/Vector2i;)V

    return-object v0
.end method

.method public setYZX(Lat/stefl/commons/math/vector/Vector3i;)Lat/stefl/commons/math/vector/Vector3i;
    .locals 3

    .line 174
    new-instance v0, Lat/stefl/commons/math/vector/Vector3i;

    iget v1, p1, Lat/stefl/commons/math/vector/Vector3i;->y:I

    iget v2, p1, Lat/stefl/commons/math/vector/Vector3i;->z:I

    iget p1, p1, Lat/stefl/commons/math/vector/Vector3i;->x:I

    invoke-direct {v0, v1, v2, p1}, Lat/stefl/commons/math/vector/Vector3i;-><init>(III)V

    return-object v0
.end method

.method public setZ(I)Lat/stefl/commons/math/vector/Vector3i;
    .locals 3

    .line 134
    new-instance v0, Lat/stefl/commons/math/vector/Vector3i;

    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->x:I

    iget v2, p0, Lat/stefl/commons/math/vector/Vector3i;->y:I

    invoke-direct {v0, v1, v2, p1}, Lat/stefl/commons/math/vector/Vector3i;-><init>(III)V

    return-object v0
.end method

.method public setZX(Lat/stefl/commons/math/vector/Vector2i;)Lat/stefl/commons/math/vector/Vector3i;
    .locals 3

    .line 154
    new-instance v0, Lat/stefl/commons/math/vector/Vector3i;

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector2i;->getY()I

    move-result v1

    iget v2, p0, Lat/stefl/commons/math/vector/Vector3i;->y:I

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector2i;->getX()I

    move-result p1

    invoke-direct {v0, v1, v2, p1}, Lat/stefl/commons/math/vector/Vector3i;-><init>(III)V

    return-object v0
.end method

.method public setZXY(Lat/stefl/commons/math/vector/Vector3i;)Lat/stefl/commons/math/vector/Vector3i;
    .locals 3

    .line 178
    new-instance v0, Lat/stefl/commons/math/vector/Vector3i;

    iget v1, p1, Lat/stefl/commons/math/vector/Vector3i;->z:I

    iget v2, p1, Lat/stefl/commons/math/vector/Vector3i;->x:I

    iget p1, p1, Lat/stefl/commons/math/vector/Vector3i;->y:I

    invoke-direct {v0, v1, v2, p1}, Lat/stefl/commons/math/vector/Vector3i;-><init>(III)V

    return-object v0
.end method

.method public setZY(Lat/stefl/commons/math/vector/Vector2i;)Lat/stefl/commons/math/vector/Vector3i;
    .locals 3

    .line 158
    new-instance v0, Lat/stefl/commons/math/vector/Vector3i;

    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->x:I

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector2i;->getY()I

    move-result v2

    invoke-virtual {p1}, Lat/stefl/commons/math/vector/Vector2i;->getX()I

    move-result p1

    invoke-direct {v0, v1, v2, p1}, Lat/stefl/commons/math/vector/Vector3i;-><init>(III)V

    return-object v0
.end method

.method public setZYX(Lat/stefl/commons/math/vector/Vector3i;)Lat/stefl/commons/math/vector/Vector3i;
    .locals 3

    .line 182
    new-instance v0, Lat/stefl/commons/math/vector/Vector3i;

    iget v1, p1, Lat/stefl/commons/math/vector/Vector3i;->z:I

    iget v2, p1, Lat/stefl/commons/math/vector/Vector3i;->y:I

    iget p1, p1, Lat/stefl/commons/math/vector/Vector3i;->x:I

    invoke-direct {v0, v1, v2, p1}, Lat/stefl/commons/math/vector/Vector3i;-><init>(III)V

    return-object v0
.end method

.method public sub(I)Lat/stefl/commons/math/vector/Vector3i;
    .locals 2

    .line 252
    new-instance v0, Lat/stefl/commons/math/vector/Vector3i;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector3i;-><init>()V

    .line 254
    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->x:I

    sub-int/2addr v1, p1

    iput v1, v0, Lat/stefl/commons/math/vector/Vector3i;->x:I

    .line 255
    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->y:I

    sub-int/2addr v1, p1

    iput v1, v0, Lat/stefl/commons/math/vector/Vector3i;->y:I

    .line 256
    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->z:I

    sub-int/2addr v1, p1

    iput v1, v0, Lat/stefl/commons/math/vector/Vector3i;->z:I

    return-object v0
.end method

.method public sub(Lat/stefl/commons/math/vector/Vector3i;)Lat/stefl/commons/math/vector/Vector3i;
    .locals 3

    .line 262
    new-instance v0, Lat/stefl/commons/math/vector/Vector3i;

    invoke-direct {v0}, Lat/stefl/commons/math/vector/Vector3i;-><init>()V

    .line 264
    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->x:I

    iget v2, p1, Lat/stefl/commons/math/vector/Vector3i;->x:I

    sub-int/2addr v1, v2

    iput v1, v0, Lat/stefl/commons/math/vector/Vector3i;->x:I

    .line 265
    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->y:I

    iget v2, p1, Lat/stefl/commons/math/vector/Vector3i;->y:I

    sub-int/2addr v1, v2

    iput v1, v0, Lat/stefl/commons/math/vector/Vector3i;->y:I

    .line 266
    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->z:I

    iget p1, p1, Lat/stefl/commons/math/vector/Vector3i;->z:I

    sub-int/2addr v1, p1

    iput v1, v0, Lat/stefl/commons/math/vector/Vector3i;->z:I

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 44
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->x:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lat/stefl/commons/math/vector/Vector3i;->y:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lat/stefl/commons/math/vector/Vector3i;->z:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
