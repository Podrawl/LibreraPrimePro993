.class public Lat/stefl/commons/util/iterator/CycleIterator;
.super Lat/stefl/commons/util/iterator/AbstractIterator;
.source "CycleIterator.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Lat/stefl/commons/util/iterator/AbstractIterator<",
        "TE;>;"
    }
.end annotation


# instance fields
.field private hasNext:Z

.field private final iterable:Ljava/lang/Iterable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Iterable<",
            "+TE;>;"
        }
    .end annotation
.end field

.field private iterator:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "+TE;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/Iterable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "+TE;>;)V"
        }
    .end annotation

    .line 13
    invoke-direct {p0}, Lat/stefl/commons/util/iterator/AbstractIterator;-><init>()V

    .line 14
    iput-object p1, p0, Lat/stefl/commons/util/iterator/CycleIterator;->iterable:Ljava/lang/Iterable;

    .line 16
    invoke-direct {p0}, Lat/stefl/commons/util/iterator/CycleIterator;->reinit()V

    return-void
.end method

.method private reinit()V
    .locals 1

    .line 20
    iget-object v0, p0, Lat/stefl/commons/util/iterator/CycleIterator;->iterable:Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    iput-object v0, p0, Lat/stefl/commons/util/iterator/CycleIterator;->iterator:Ljava/util/Iterator;

    .line 21
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    iput-boolean v0, p0, Lat/stefl/commons/util/iterator/CycleIterator;->hasNext:Z

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .line 26
    iget-boolean v0, p0, Lat/stefl/commons/util/iterator/CycleIterator;->hasNext:Z

    return v0
.end method

.method public next()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 31
    iget-boolean v0, p0, Lat/stefl/commons/util/iterator/CycleIterator;->hasNext:Z

    if-eqz v0, :cond_1

    .line 32
    iget-object v0, p0, Lat/stefl/commons/util/iterator/CycleIterator;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 33
    iget-object v1, p0, Lat/stefl/commons/util/iterator/CycleIterator;->iterator:Ljava/util/Iterator;

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-direct {p0}, Lat/stefl/commons/util/iterator/CycleIterator;->reinit()V

    :cond_0
    return-object v0

    .line 31
    :cond_1
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public remove()V
    .locals 1

    .line 39
    iget-boolean v0, p0, Lat/stefl/commons/util/iterator/CycleIterator;->hasNext:Z

    if-eqz v0, :cond_0

    .line 40
    iget-object v0, p0, Lat/stefl/commons/util/iterator/CycleIterator;->iterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    return-void

    .line 39
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method
