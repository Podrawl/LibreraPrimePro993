.class public abstract Lat/stefl/commons/util/collection/AbstractCollapseList;
.super Ljava/util/AbstractList;
.source "AbstractCollapseList.java"

# interfaces
.implements Lat/stefl/commons/util/collection/CollapseList;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/util/AbstractList<",
        "TE;>;",
        "Lat/stefl/commons/util/collection/CollapseList<",
        "TE;>;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    return-void
.end method


# virtual methods
.method public add(ILjava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITE;)V"
        }
    .end annotation

    const/4 v0, 0x1

    .line 22
    invoke-virtual {p0, p1, p2, v0}, Lat/stefl/commons/util/collection/AbstractCollapseList;->add(ILjava/lang/Object;I)V

    return-void
.end method

.method public add(Ljava/lang/Object;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)Z"
        }
    .end annotation

    .line 10
    invoke-virtual {p0}, Lat/stefl/commons/util/collection/AbstractCollapseList;->size()I

    move-result v0

    invoke-virtual {p0, v0, p1}, Lat/stefl/commons/util/collection/AbstractCollapseList;->add(ILjava/lang/Object;)V

    const/4 p1, 0x1

    return p1
.end method

.method public add(Ljava/lang/Object;I)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;I)Z"
        }
    .end annotation

    .line 16
    invoke-virtual {p0}, Lat/stefl/commons/util/collection/AbstractCollapseList;->size()I

    move-result v0

    invoke-virtual {p0, v0, p1, p2}, Lat/stefl/commons/util/collection/AbstractCollapseList;->add(ILjava/lang/Object;I)V

    const/4 p1, 0x1

    return p1
.end method
