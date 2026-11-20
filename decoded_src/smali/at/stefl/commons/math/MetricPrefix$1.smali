.class Lat/stefl/commons/math/MetricPrefix$1;
.super Ljava/lang/Object;
.source "MetricPrefix.java"

# interfaces
.implements Lat/stefl/commons/util/object/ObjectTransformer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lat/stefl/commons/math/MetricPrefix;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lat/stefl/commons/util/object/ObjectTransformer<",
        "Lat/stefl/commons/math/MetricPrefix;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic transform(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 20
    check-cast p1, Lat/stefl/commons/math/MetricPrefix;

    invoke-virtual {p0, p1}, Lat/stefl/commons/math/MetricPrefix$1;->transform(Lat/stefl/commons/math/MetricPrefix;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public transform(Lat/stefl/commons/math/MetricPrefix;)Ljava/lang/String;
    .locals 0

    .line 24
    invoke-static {p1}, Lat/stefl/commons/math/MetricPrefix;->-$$Nest$fgetsymbol(Lat/stefl/commons/math/MetricPrefix;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
