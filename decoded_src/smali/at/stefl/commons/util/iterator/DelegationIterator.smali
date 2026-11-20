.class public abstract Lat/stefl/commons/util/iterator/DelegationIterator;
.super Lat/stefl/commons/util/iterator/AbstractIterator;
.source "DelegationIterator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E1:",
        "Ljava/lang/Object;",
        "E2:",
        "Ljava/lang/Object;",
        ">",
        "Lat/stefl/commons/util/iterator/AbstractIterator<",
        "TE2;>;"
    }
.end annotation


# instance fields
.field protected iterator:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "+TE1;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/Iterator;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "+TE1;>;)V"
        }
    .end annotation

    .line 9
    invoke-direct {p0}, Lat/stefl/commons/util/iterator/AbstractIterator;-><init>()V

    .line 10
    iput-object p1, p0, Lat/stefl/commons/util/iterator/DelegationIterator;->iterator:Ljava/util/Iterator;

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .line 15
    iget-object v0, p0, Lat/stefl/commons/util/iterator/DelegationIterator;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    return v0
.end method

.method public abstract next()Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE2;"
        }
    .end annotation
.end method

.method public remove()V
    .locals 1

    .line 23
    iget-object v0, p0, Lat/stefl/commons/util/iterator/DelegationIterator;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    return-void
.end method
