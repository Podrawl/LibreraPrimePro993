.class public Lat/stefl/commons/util/iterator/ArrayIterable;
.super Ljava/lang/Object;
.source "ArrayIterable.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/lang/Iterable<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private final array:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    iput-object p1, p0, Lat/stefl/commons/util/iterator/ArrayIterable;->array:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public iterator()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    .line 15
    new-instance v0, Lat/stefl/commons/util/iterator/ArrayIterator;

    iget-object v1, p0, Lat/stefl/commons/util/iterator/ArrayIterable;->array:Ljava/lang/Object;

    invoke-direct {v0, v1}, Lat/stefl/commons/util/iterator/ArrayIterator;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method
