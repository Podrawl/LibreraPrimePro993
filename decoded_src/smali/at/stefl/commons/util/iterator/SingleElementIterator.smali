.class public Lat/stefl/commons/util/iterator/SingleElementIterator;
.super Lat/stefl/commons/util/iterator/AbstractIterator;
.source "SingleElementIterator.java"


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
.field private element:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TE;"
        }
    .end annotation
.end field

.field private first:Z

.field private hasNext:Z

.field private removed:Z


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)V"
        }
    .end annotation

    .line 12
    invoke-direct {p0}, Lat/stefl/commons/util/iterator/AbstractIterator;-><init>()V

    const/4 v0, 0x1

    .line 8
    iput-boolean v0, p0, Lat/stefl/commons/util/iterator/SingleElementIterator;->hasNext:Z

    .line 9
    iput-boolean v0, p0, Lat/stefl/commons/util/iterator/SingleElementIterator;->first:Z

    .line 13
    iput-object p1, p0, Lat/stefl/commons/util/iterator/SingleElementIterator;->element:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .line 18
    iget-boolean v0, p0, Lat/stefl/commons/util/iterator/SingleElementIterator;->hasNext:Z

    return v0
.end method

.method public next()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 23
    iget-boolean v0, p0, Lat/stefl/commons/util/iterator/SingleElementIterator;->hasNext:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 24
    iput-boolean v0, p0, Lat/stefl/commons/util/iterator/SingleElementIterator;->hasNext:Z

    .line 25
    iput-boolean v0, p0, Lat/stefl/commons/util/iterator/SingleElementIterator;->first:Z

    .line 26
    iget-object v0, p0, Lat/stefl/commons/util/iterator/SingleElementIterator;->element:Ljava/lang/Object;

    return-object v0

    .line 23
    :cond_0
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public remove()V
    .locals 1

    .line 31
    iget-boolean v0, p0, Lat/stefl/commons/util/iterator/SingleElementIterator;->first:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lat/stefl/commons/util/iterator/SingleElementIterator;->hasNext:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lat/stefl/commons/util/iterator/SingleElementIterator;->removed:Z

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 32
    iput-object v0, p0, Lat/stefl/commons/util/iterator/SingleElementIterator;->element:Ljava/lang/Object;

    const/4 v0, 0x1

    .line 33
    iput-boolean v0, p0, Lat/stefl/commons/util/iterator/SingleElementIterator;->removed:Z

    return-void

    .line 31
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method
