.class Lorg/emdev/utils/collections/ArrayDeque$DescendingIterator;
.super Ljava/lang/Object;
.source "ArrayDeque.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/emdev/utils/collections/ArrayDeque;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DescendingIterator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "TE;>;"
    }
.end annotation


# instance fields
.field private cursor:I

.field private fence:I

.field private lastRet:I

.field final synthetic this$0:Lorg/emdev/utils/collections/ArrayDeque;


# direct methods
.method private constructor <init>(Lorg/emdev/utils/collections/ArrayDeque;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 688
    iput-object p1, p0, Lorg/emdev/utils/collections/ArrayDeque$DescendingIterator;->this$0:Lorg/emdev/utils/collections/ArrayDeque;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 695
    invoke-static {p1}, Lorg/emdev/utils/collections/ArrayDeque;->-$$Nest$fgettail(Lorg/emdev/utils/collections/ArrayDeque;)I

    move-result v0

    iput v0, p0, Lorg/emdev/utils/collections/ArrayDeque$DescendingIterator;->cursor:I

    .line 696
    invoke-static {p1}, Lorg/emdev/utils/collections/ArrayDeque;->-$$Nest$fgethead(Lorg/emdev/utils/collections/ArrayDeque;)I

    move-result p1

    iput p1, p0, Lorg/emdev/utils/collections/ArrayDeque$DescendingIterator;->fence:I

    const/4 p1, -0x1

    .line 697
    iput p1, p0, Lorg/emdev/utils/collections/ArrayDeque$DescendingIterator;->lastRet:I

    return-void
.end method

.method synthetic constructor <init>(Lorg/emdev/utils/collections/ArrayDeque;Lorg/emdev/utils/collections/ArrayDeque-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/emdev/utils/collections/ArrayDeque$DescendingIterator;-><init>(Lorg/emdev/utils/collections/ArrayDeque;)V

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 2

    .line 701
    iget v0, p0, Lorg/emdev/utils/collections/ArrayDeque$DescendingIterator;->cursor:I

    iget v1, p0, Lorg/emdev/utils/collections/ArrayDeque$DescendingIterator;->fence:I

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public next()Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 706
    iget v0, p0, Lorg/emdev/utils/collections/ArrayDeque$DescendingIterator;->cursor:I

    iget v1, p0, Lorg/emdev/utils/collections/ArrayDeque$DescendingIterator;->fence:I

    if-eq v0, v1, :cond_1

    add-int/lit8 v0, v0, -0x1

    .line 709
    iget-object v1, p0, Lorg/emdev/utils/collections/ArrayDeque$DescendingIterator;->this$0:Lorg/emdev/utils/collections/ArrayDeque;

    invoke-static {v1}, Lorg/emdev/utils/collections/ArrayDeque;->-$$Nest$fgetelements(Lorg/emdev/utils/collections/ArrayDeque;)[Ljava/lang/Object;

    move-result-object v1

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    and-int/2addr v0, v1

    iput v0, p0, Lorg/emdev/utils/collections/ArrayDeque$DescendingIterator;->cursor:I

    .line 710
    iget-object v0, p0, Lorg/emdev/utils/collections/ArrayDeque$DescendingIterator;->this$0:Lorg/emdev/utils/collections/ArrayDeque;

    invoke-static {v0}, Lorg/emdev/utils/collections/ArrayDeque;->-$$Nest$fgetelements(Lorg/emdev/utils/collections/ArrayDeque;)[Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lorg/emdev/utils/collections/ArrayDeque$DescendingIterator;->cursor:I

    aget-object v0, v0, v1

    .line 711
    iget-object v1, p0, Lorg/emdev/utils/collections/ArrayDeque$DescendingIterator;->this$0:Lorg/emdev/utils/collections/ArrayDeque;

    invoke-static {v1}, Lorg/emdev/utils/collections/ArrayDeque;->-$$Nest$fgethead(Lorg/emdev/utils/collections/ArrayDeque;)I

    move-result v1

    iget v2, p0, Lorg/emdev/utils/collections/ArrayDeque$DescendingIterator;->fence:I

    if-ne v1, v2, :cond_0

    if-eqz v0, :cond_0

    .line 714
    iget v1, p0, Lorg/emdev/utils/collections/ArrayDeque$DescendingIterator;->cursor:I

    iput v1, p0, Lorg/emdev/utils/collections/ArrayDeque$DescendingIterator;->lastRet:I

    return-object v0

    .line 712
    :cond_0
    new-instance v0, Ljava/util/ConcurrentModificationException;

    invoke-direct {v0}, Ljava/util/ConcurrentModificationException;-><init>()V

    throw v0

    .line 707
    :cond_1
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public remove()V
    .locals 2

    .line 720
    iget v0, p0, Lorg/emdev/utils/collections/ArrayDeque$DescendingIterator;->lastRet:I

    if-ltz v0, :cond_1

    .line 723
    iget-object v1, p0, Lorg/emdev/utils/collections/ArrayDeque$DescendingIterator;->this$0:Lorg/emdev/utils/collections/ArrayDeque;

    invoke-static {v1, v0}, Lorg/emdev/utils/collections/ArrayDeque;->-$$Nest$mdelete(Lorg/emdev/utils/collections/ArrayDeque;I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 724
    iget v0, p0, Lorg/emdev/utils/collections/ArrayDeque$DescendingIterator;->cursor:I

    add-int/lit8 v0, v0, 0x1

    iget-object v1, p0, Lorg/emdev/utils/collections/ArrayDeque$DescendingIterator;->this$0:Lorg/emdev/utils/collections/ArrayDeque;

    invoke-static {v1}, Lorg/emdev/utils/collections/ArrayDeque;->-$$Nest$fgetelements(Lorg/emdev/utils/collections/ArrayDeque;)[Ljava/lang/Object;

    move-result-object v1

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    and-int/2addr v0, v1

    iput v0, p0, Lorg/emdev/utils/collections/ArrayDeque$DescendingIterator;->cursor:I

    .line 725
    iget-object v0, p0, Lorg/emdev/utils/collections/ArrayDeque$DescendingIterator;->this$0:Lorg/emdev/utils/collections/ArrayDeque;

    invoke-static {v0}, Lorg/emdev/utils/collections/ArrayDeque;->-$$Nest$fgethead(Lorg/emdev/utils/collections/ArrayDeque;)I

    move-result v0

    iput v0, p0, Lorg/emdev/utils/collections/ArrayDeque$DescendingIterator;->fence:I

    :cond_0
    const/4 v0, -0x1

    .line 727
    iput v0, p0, Lorg/emdev/utils/collections/ArrayDeque$DescendingIterator;->lastRet:I

    return-void

    .line 721
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method
