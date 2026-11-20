.class public Lat/stefl/svm/object/basic/Polygon;
.super Ljava/lang/Object;
.source "Polygon.java"


# instance fields
.field private flags:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lat/stefl/svm/enumeration/PolygonFlag;",
            ">;"
        }
    .end annotation
.end field

.field private points:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lat/stefl/commons/math/vector/Vector2i;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getFlags()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lat/stefl/svm/enumeration/PolygonFlag;",
            ">;"
        }
    .end annotation

    .line 24
    iget-object v0, p0, Lat/stefl/svm/object/basic/Polygon;->flags:Ljava/util/List;

    return-object v0
.end method

.method public getPoints()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lat/stefl/commons/math/vector/Vector2i;",
            ">;"
        }
    .end annotation

    .line 16
    iget-object v0, p0, Lat/stefl/svm/object/basic/Polygon;->points:Ljava/util/List;

    return-object v0
.end method

.method public hasFlags()Z
    .locals 1

    .line 20
    iget-object v0, p0, Lat/stefl/svm/object/basic/Polygon;->flags:Ljava/util/List;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public setFlags(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lat/stefl/svm/enumeration/PolygonFlag;",
            ">;)V"
        }
    .end annotation

    .line 32
    iput-object p1, p0, Lat/stefl/svm/object/basic/Polygon;->flags:Ljava/util/List;

    return-void
.end method

.method public setPoints(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lat/stefl/commons/math/vector/Vector2i;",
            ">;)V"
        }
    .end annotation

    .line 28
    iput-object p1, p0, Lat/stefl/svm/object/basic/Polygon;->points:Ljava/util/List;

    return-void
.end method
