.class public Lorg/emdev/utils/collections/SparseArrayEx;
.super Landroid/util/SparseArray;
.source "SparseArrayEx.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/emdev/utils/collections/SparseArrayEx$SparseArrayIterator;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Landroid/util/SparseArray<",
        "TT;>;",
        "Ljava/lang/Iterable<",
        "TT;>;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Landroid/util/SparseArray;-><init>()V

    return-void
.end method


# virtual methods
.method public isEmpty()Z
    .locals 1

    .line 11
    invoke-virtual {p0}, Lorg/emdev/utils/collections/SparseArrayEx;->size()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TT;>;"
        }
    .end annotation

    .line 16
    new-instance v0, Lorg/emdev/utils/collections/SparseArrayEx$SparseArrayIterator;

    invoke-direct {v0, p0}, Lorg/emdev/utils/collections/SparseArrayEx$SparseArrayIterator;-><init>(Lorg/emdev/utils/collections/SparseArrayEx;)V

    return-object v0
.end method
