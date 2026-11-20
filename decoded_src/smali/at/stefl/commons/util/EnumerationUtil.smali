.class public Lat/stefl/commons/util/EnumerationUtil;
.super Ljava/lang/Object;
.source "EnumerationUtil.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static iterable(Ljava/util/Enumeration;)Ljava/lang/Iterable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Enumeration<",
            "+TE;>;)",
            "Ljava/lang/Iterable<",
            "TE;>;"
        }
    .end annotation

    .line 16
    new-instance v0, Lat/stefl/commons/util/iterator/EnumerationIterable;

    invoke-direct {v0, p0}, Lat/stefl/commons/util/iterator/EnumerationIterable;-><init>(Ljava/util/Enumeration;)V

    return-object v0
.end method

.method public static iterator(Ljava/util/Enumeration;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Enumeration<",
            "+TE;>;)",
            "Ljava/util/Iterator<",
            "TE;>;"
        }
    .end annotation

    .line 12
    new-instance v0, Lat/stefl/commons/util/iterator/EnumerationIterator;

    invoke-direct {v0, p0}, Lat/stefl/commons/util/iterator/EnumerationIterator;-><init>(Ljava/util/Enumeration;)V

    return-object v0
.end method
