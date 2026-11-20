.class public abstract Lat/stefl/commons/util/comparator/HybridDelegationComparator;
.super Lat/stefl/commons/util/comparator/DelegationComparator;
.source "HybridDelegationComparator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T1:",
        "Ljava/lang/Object;",
        "T2:",
        "Ljava/lang/Object;",
        ">",
        "Lat/stefl/commons/util/comparator/DelegationComparator<",
        "TT1;TT2;>;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Lat/stefl/commons/util/comparator/DelegationComparator;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/util/Comparator;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Comparator<",
            "-TT1;>;)V"
        }
    .end annotation

    .line 11
    invoke-direct {p0, p1}, Lat/stefl/commons/util/comparator/DelegationComparator;-><init>(Ljava/util/Comparator;)V

    return-void
.end method


# virtual methods
.method public abstract compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT2;TT2;)I"
        }
    .end annotation
.end method
