.class public Lat/stefl/commons/math/vector/VectorUtil;
.super Ljava/lang/Object;
.source "VectorUtil.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static normalComponent(Lat/stefl/commons/math/vector/Vector2d;Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector2d;
    .locals 0

    .line 11
    invoke-static {p0, p1}, Lat/stefl/commons/math/vector/VectorUtil;->radialComponent(Lat/stefl/commons/math/vector/Vector2d;Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector2d;

    move-result-object p0

    invoke-virtual {p1, p0}, Lat/stefl/commons/math/vector/Vector2d;->sub(Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector2d;

    move-result-object p0

    return-object p0
.end method

.method public static project(Lat/stefl/commons/math/vector/Vector2d;Lat/stefl/commons/math/vector/Vector2d;[Lat/stefl/commons/math/vector/Vector2d;)V
    .locals 1

    .line 16
    invoke-static {p0, p1}, Lat/stefl/commons/math/vector/VectorUtil;->radialComponent(Lat/stefl/commons/math/vector/Vector2d;Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector2d;

    move-result-object p0

    const/4 v0, 0x0

    aput-object p0, p2, v0

    const/4 v0, 0x1

    .line 17
    invoke-virtual {p1, p0}, Lat/stefl/commons/math/vector/Vector2d;->sub(Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector2d;

    move-result-object p0

    aput-object p0, p2, v0

    return-void
.end method

.method public static project(Lat/stefl/commons/math/vector/Vector2d;Lat/stefl/commons/math/vector/Vector2d;)[Lat/stefl/commons/math/vector/Vector2d;
    .locals 1

    const/4 v0, 0x2

    .line 21
    new-array v0, v0, [Lat/stefl/commons/math/vector/Vector2d;

    .line 22
    invoke-static {p0, p1, v0}, Lat/stefl/commons/math/vector/VectorUtil;->project(Lat/stefl/commons/math/vector/Vector2d;Lat/stefl/commons/math/vector/Vector2d;[Lat/stefl/commons/math/vector/Vector2d;)V

    return-object v0
.end method

.method public static radialComponent(Lat/stefl/commons/math/vector/Vector2d;Lat/stefl/commons/math/vector/Vector2d;)Lat/stefl/commons/math/vector/Vector2d;
    .locals 2

    .line 6
    invoke-virtual {p0}, Lat/stefl/commons/math/vector/Vector2d;->normalize()Lat/stefl/commons/math/vector/Vector2d;

    move-result-object p0

    .line 7
    invoke-virtual {p0, p1}, Lat/stefl/commons/math/vector/Vector2d;->dot(Lat/stefl/commons/math/vector/Vector2d;)D

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lat/stefl/commons/math/vector/Vector2d;->mul(D)Lat/stefl/commons/math/vector/Vector2d;

    move-result-object p0

    return-object p0
.end method
