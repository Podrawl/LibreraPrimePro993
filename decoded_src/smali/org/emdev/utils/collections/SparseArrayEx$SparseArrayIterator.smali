.class Lorg/emdev/utils/collections/SparseArrayEx$SparseArrayIterator;
.super Ljava/lang/Object;
.source "SparseArrayEx.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/emdev/utils/collections/SparseArrayEx;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "SparseArrayIterator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private remaining:I

.field private removalIndex:I

.field final synthetic this$0:Lorg/emdev/utils/collections/SparseArrayEx;


# direct methods
.method constructor <init>(Lorg/emdev/utils/collections/SparseArrayEx;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 19
    iput-object p1, p0, Lorg/emdev/utils/collections/SparseArrayEx$SparseArrayIterator;->this$0:Lorg/emdev/utils/collections/SparseArrayEx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    invoke-virtual {p1}, Lorg/emdev/utils/collections/SparseArrayEx;->size()I

    move-result p1

    iput p1, p0, Lorg/emdev/utils/collections/SparseArrayEx$SparseArrayIterator;->remaining:I

    const/4 p1, -0x1

    .line 25
    iput p1, p0, Lorg/emdev/utils/collections/SparseArrayEx$SparseArrayIterator;->removalIndex:I

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .line 28
    iget v0, p0, Lorg/emdev/utils/collections/SparseArrayEx$SparseArrayIterator;->remaining:I

    if-lez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public next()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .line 32
    iget v0, p0, Lorg/emdev/utils/collections/SparseArrayEx$SparseArrayIterator;->remaining:I

    if-lez v0, :cond_0

    .line 35
    iget-object v0, p0, Lorg/emdev/utils/collections/SparseArrayEx$SparseArrayIterator;->this$0:Lorg/emdev/utils/collections/SparseArrayEx;

    invoke-virtual {v0}, Lorg/emdev/utils/collections/SparseArrayEx;->size()I

    move-result v0

    iget v1, p0, Lorg/emdev/utils/collections/SparseArrayEx$SparseArrayIterator;->remaining:I

    sub-int/2addr v0, v1

    iput v0, p0, Lorg/emdev/utils/collections/SparseArrayEx$SparseArrayIterator;->removalIndex:I

    add-int/lit8 v1, v1, -0x1

    .line 36
    iput v1, p0, Lorg/emdev/utils/collections/SparseArrayEx$SparseArrayIterator;->remaining:I

    .line 37
    iget-object v1, p0, Lorg/emdev/utils/collections/SparseArrayEx$SparseArrayIterator;->this$0:Lorg/emdev/utils/collections/SparseArrayEx;

    invoke-virtual {v1, v0}, Lorg/emdev/utils/collections/SparseArrayEx;->valueAt(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 33
    :cond_0
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public remove()V
    .locals 2

    .line 41
    iget v0, p0, Lorg/emdev/utils/collections/SparseArrayEx$SparseArrayIterator;->removalIndex:I

    if-ltz v0, :cond_0

    .line 44
    iget-object v1, p0, Lorg/emdev/utils/collections/SparseArrayEx$SparseArrayIterator;->this$0:Lorg/emdev/utils/collections/SparseArrayEx;

    invoke-virtual {v1, v0}, Lorg/emdev/utils/collections/SparseArrayEx;->keyAt(I)I

    move-result v0

    invoke-virtual {v1, v0}, Lorg/emdev/utils/collections/SparseArrayEx;->remove(I)V

    const/4 v0, -0x1

    .line 45
    iput v0, p0, Lorg/emdev/utils/collections/SparseArrayEx$SparseArrayIterator;->removalIndex:I

    return-void

    .line 42
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method
