.class public Lat/stefl/commons/math/matrix/MatrixUtil;
.super Ljava/lang/Object;
.source "MatrixUtil.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static rotate2d(D)Lat/stefl/commons/math/matrix/Matrix2d;
    .locals 9

    .line 6
    new-instance v0, Lat/stefl/commons/math/matrix/Matrix2d;

    invoke-static {p0, p1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v1

    invoke-static {p0, p1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    invoke-static {p0, p1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    neg-double v5, v5

    .line 7
    invoke-static {p0, p1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v7

    invoke-direct/range {v0 .. v8}, Lat/stefl/commons/math/matrix/Matrix2d;-><init>(DDDD)V

    return-object v0
.end method
