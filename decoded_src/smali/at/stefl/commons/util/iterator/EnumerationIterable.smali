.class public Lat/stefl/commons/util/iterator/EnumerationIterable;
.super Lat/stefl/commons/util/iterator/IterableIterator;
.source "EnumerationIterable.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Lat/stefl/commons/util/iterator/IterableIterator<",
        "TE;>;"
    }
.end annotation


# direct methods
.method public constructor <init>(Ljava/util/Enumeration;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Enumeration<",
            "+TE;>;)V"
        }
    .end annotation

    .line 8
    new-instance v0, Lat/stefl/commons/util/iterator/EnumerationIterator;

    invoke-direct {v0, p1}, Lat/stefl/commons/util/iterator/EnumerationIterator;-><init>(Ljava/util/Enumeration;)V

    invoke-direct {p0, v0}, Lat/stefl/commons/util/iterator/IterableIterator;-><init>(Ljava/util/Iterator;)V

    return-void
.end method
