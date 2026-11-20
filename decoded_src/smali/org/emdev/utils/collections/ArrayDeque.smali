.class public Lorg/emdev/utils/collections/ArrayDeque;
.super Ljava/util/AbstractCollection;
.source "ArrayDeque.java"

# interfaces
.implements Ljava/lang/Cloneable;
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/emdev/utils/collections/ArrayDeque$DeqIterator;,
        Lorg/emdev/utils/collections/ArrayDeque$DescendingIterator;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/util/AbstractCollection<",
        "TE;>;",
        "Ljava/lang/Cloneable;",
        "Ljava/io/Serializable;"
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z = false

.field private static final MIN_INITIAL_CAPACITY:I = 0x8

.field private static final serialVersionUID:J = 0x207cda2e240da08bL


# instance fields
.field private transient elements:[Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[TE;"
        }
    .end annotation
.end field

.field private transient head:I

.field private transient tail:I


# direct methods
.method static bridge synthetic -$$Nest$fgetelements(Lorg/emdev/utils/collections/ArrayDeque;)[Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lorg/emdev/utils/collections/ArrayDeque;->elements:[Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethead(Lorg/emdev/utils/collections/ArrayDeque;)I
    .locals 0

    iget p0, p0, Lorg/emdev/utils/collections/ArrayDeque;->head:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgettail(Lorg/emdev/utils/collections/ArrayDeque;)I
    .locals 0

    iget p0, p0, Lorg/emdev/utils/collections/ArrayDeque;->tail:I

    return p0
.end method

.method static bridge synthetic -$$Nest$mdelete(Lorg/emdev/utils/collections/ArrayDeque;I)Z
    .locals 0

    invoke-direct {p0, p1}, Lorg/emdev/utils/collections/ArrayDeque;->delete(I)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 170
    invoke-direct {p0}, Ljava/util/AbstractCollection;-><init>()V

    const/16 v0, 0x10

    .line 171
    new-array v0, v0, [Ljava/lang/Object;

    iput-object v0, p0, Lorg/emdev/utils/collections/ArrayDeque;->elements:[Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(I)V
    .locals 0

    .line 181
    invoke-direct {p0}, Ljava/util/AbstractCollection;-><init>()V

    .line 182
    invoke-direct {p0, p1}, Lorg/emdev/utils/collections/ArrayDeque;->allocateElements(I)V

    return-void
.end method

.method public constructor <init>(Ljava/util/Collection;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+TE;>;)V"
        }
    .end annotation

    .line 197
    invoke-direct {p0}, Ljava/util/AbstractCollection;-><init>()V

    .line 198
    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v0

    invoke-direct {p0, v0}, Lorg/emdev/utils/collections/ArrayDeque;->allocateElements(I)V

    .line 199
    invoke-virtual {p0, p1}, Lorg/emdev/utils/collections/ArrayDeque;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method private allocateElements(I)V
    .locals 1

    const/16 v0, 0x8

    if-lt p1, v0, :cond_0

    ushr-int/lit8 v0, p1, 0x1

    or-int/2addr p1, v0

    ushr-int/lit8 v0, p1, 0x2

    or-int/2addr p1, v0

    ushr-int/lit8 v0, p1, 0x4

    or-int/2addr p1, v0

    ushr-int/lit8 v0, p1, 0x8

    or-int/2addr p1, v0

    ushr-int/lit8 v0, p1, 0x10

    or-int/2addr p1, v0

    add-int/lit8 v0, p1, 0x1

    if-gez v0, :cond_0

    ushr-int/lit8 v0, v0, 0x1

    .line 122
    :cond_0
    new-array p1, v0, [Ljava/lang/Object;

    iput-object p1, p0, Lorg/emdev/utils/collections/ArrayDeque;->elements:[Ljava/lang/Object;

    return-void
.end method

.method private checkInvariants()V
    .locals 0

    return-void
.end method

.method private copyElements([Ljava/lang/Object;)[Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">([TT;)[TT;"
        }
    .end annotation

    .line 155
    iget v0, p0, Lorg/emdev/utils/collections/ArrayDeque;->head:I

    iget v1, p0, Lorg/emdev/utils/collections/ArrayDeque;->tail:I

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    .line 156
    iget-object v1, p0, Lorg/emdev/utils/collections/ArrayDeque;->elements:[Ljava/lang/Object;

    invoke-virtual {p0}, Lorg/emdev/utils/collections/ArrayDeque;->size()I

    move-result v3

    invoke-static {v1, v0, p1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object p1

    :cond_0
    if-le v0, v1, :cond_1

    .line 158
    iget-object v1, p0, Lorg/emdev/utils/collections/ArrayDeque;->elements:[Ljava/lang/Object;

    array-length v3, v1

    sub-int/2addr v3, v0

    .line 159
    invoke-static {v1, v0, p1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 160
    iget-object v0, p0, Lorg/emdev/utils/collections/ArrayDeque;->elements:[Ljava/lang/Object;

    iget v1, p0, Lorg/emdev/utils/collections/ArrayDeque;->tail:I

    invoke-static {v0, v2, p1, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_1
    return-object p1
.end method

.method private delete(I)Z
    .locals 8

    .line 557
    invoke-direct {p0}, Lorg/emdev/utils/collections/ArrayDeque;->checkInvariants()V

    .line 558
    iget-object v0, p0, Lorg/emdev/utils/collections/ArrayDeque;->elements:[Ljava/lang/Object;

    .line 559
    array-length v1, v0

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    .line 560
    iget v3, p0, Lorg/emdev/utils/collections/ArrayDeque;->head:I

    .line 561
    iget v4, p0, Lorg/emdev/utils/collections/ArrayDeque;->tail:I

    sub-int v5, p1, v3

    and-int/2addr v5, v1

    sub-int v6, v4, p1

    and-int/2addr v6, v1

    sub-int v7, v4, v3

    and-int/2addr v7, v1

    if-ge v5, v7, :cond_3

    const/4 v7, 0x0

    if-ge v5, v6, :cond_1

    if-gt v3, p1, :cond_0

    add-int/lit8 p1, v3, 0x1

    .line 573
    invoke-static {v0, v3, v0, p1, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    goto :goto_0

    .line 575
    :cond_0
    invoke-static {v0, v7, v0, v2, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 576
    aget-object p1, v0, v1

    aput-object p1, v0, v7

    add-int/lit8 p1, v3, 0x1

    sub-int v4, v1, v3

    .line 577
    invoke-static {v0, v3, v0, p1, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :goto_0
    const/4 p1, 0x0

    .line 579
    aput-object p1, v0, v3

    add-int/2addr v3, v2

    and-int p1, v3, v1

    .line 580
    iput p1, p0, Lorg/emdev/utils/collections/ArrayDeque;->head:I

    return v7

    :cond_1
    if-ge p1, v4, :cond_2

    add-int/lit8 v1, p1, 0x1

    .line 584
    invoke-static {v0, v1, v0, p1, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    sub-int/2addr v4, v2

    .line 585
    iput v4, p0, Lorg/emdev/utils/collections/ArrayDeque;->tail:I

    goto :goto_1

    :cond_2
    add-int/lit8 v3, p1, 0x1

    sub-int v5, v1, p1

    .line 587
    invoke-static {v0, v3, v0, p1, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 588
    aget-object p1, v0, v7

    aput-object p1, v0, v1

    .line 589
    invoke-static {v0, v2, v0, v7, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    sub-int/2addr v4, v2

    and-int p1, v4, v1

    .line 590
    iput p1, p0, Lorg/emdev/utils/collections/ArrayDeque;->tail:I

    :goto_1
    return v2

    .line 567
    :cond_3
    new-instance p1, Ljava/util/ConcurrentModificationException;

    invoke-direct {p1}, Ljava/util/ConcurrentModificationException;-><init>()V

    throw p1
.end method

.method private doubleCapacity()V
    .locals 6

    .line 132
    iget v0, p0, Lorg/emdev/utils/collections/ArrayDeque;->head:I

    .line 133
    iget-object v1, p0, Lorg/emdev/utils/collections/ArrayDeque;->elements:[Ljava/lang/Object;

    array-length v2, v1

    sub-int v3, v2, v0

    shl-int/lit8 v4, v2, 0x1

    if-ltz v4, :cond_0

    .line 139
    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    .line 140
    invoke-static {v1, v0, v4, v5, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 141
    iget-object v1, p0, Lorg/emdev/utils/collections/ArrayDeque;->elements:[Ljava/lang/Object;

    invoke-static {v1, v5, v4, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 142
    iput-object v4, p0, Lorg/emdev/utils/collections/ArrayDeque;->elements:[Ljava/lang/Object;

    .line 143
    iput v5, p0, Lorg/emdev/utils/collections/ArrayDeque;->head:I

    .line 144
    iput v2, p0, Lorg/emdev/utils/collections/ArrayDeque;->tail:I

    return-void

    .line 137
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Sorry, deque too big"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private readObject(Ljava/io/ObjectInputStream;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 921
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->defaultReadObject()V

    .line 924
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readInt()I

    move-result v0

    .line 925
    invoke-direct {p0, v0}, Lorg/emdev/utils/collections/ArrayDeque;->allocateElements(I)V

    const/4 v1, 0x0

    .line 926
    iput v1, p0, Lorg/emdev/utils/collections/ArrayDeque;->head:I

    .line 927
    iput v0, p0, Lorg/emdev/utils/collections/ArrayDeque;->tail:I

    :goto_0
    if-ge v1, v0, :cond_0

    .line 931
    iget-object v2, p0, Lorg/emdev/utils/collections/ArrayDeque;->elements:[Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v3

    aput-object v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private writeObject(Ljava/io/ObjectOutputStream;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 904
    invoke-virtual {p1}, Ljava/io/ObjectOutputStream;->defaultWriteObject()V

    .line 907
    invoke-virtual {p0}, Lorg/emdev/utils/collections/ArrayDeque;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/io/ObjectOutputStream;->writeInt(I)V

    .line 910
    iget-object v0, p0, Lorg/emdev/utils/collections/ArrayDeque;->elements:[Ljava/lang/Object;

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    .line 911
    iget v1, p0, Lorg/emdev/utils/collections/ArrayDeque;->head:I

    :goto_0
    iget v2, p0, Lorg/emdev/utils/collections/ArrayDeque;->tail:I

    if-eq v1, v2, :cond_0

    .line 912
    iget-object v2, p0, Lorg/emdev/utils/collections/ArrayDeque;->elements:[Ljava/lang/Object;

    aget-object v2, v2, v1

    invoke-virtual {p1, v2}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    add-int/lit8 v1, v1, 0x1

    and-int/2addr v1, v0

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public add(Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)Z"
        }
    .end annotation

    .line 425
    invoke-virtual {p0, p1}, Lorg/emdev/utils/collections/ArrayDeque;->addLast(Ljava/lang/Object;)V

    const/4 p1, 0x1

    return p1
.end method

.method public addFirst(Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)V"
        }
    .end annotation

    .line 216
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 218
    iget-object v0, p0, Lorg/emdev/utils/collections/ArrayDeque;->elements:[Ljava/lang/Object;

    iget v1, p0, Lorg/emdev/utils/collections/ArrayDeque;->head:I

    add-int/lit8 v1, v1, -0x1

    array-length v2, v0

    add-int/lit8 v2, v2, -0x1

    and-int/2addr v1, v2

    iput v1, p0, Lorg/emdev/utils/collections/ArrayDeque;->head:I

    aput-object p1, v0, v1

    .line 219
    iget p1, p0, Lorg/emdev/utils/collections/ArrayDeque;->tail:I

    if-ne v1, p1, :cond_0

    .line 220
    invoke-direct {p0}, Lorg/emdev/utils/collections/ArrayDeque;->doubleCapacity()V

    :cond_0
    return-void
.end method

.method public addLast(Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)V"
        }
    .end annotation

    .line 237
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 239
    iget-object v0, p0, Lorg/emdev/utils/collections/ArrayDeque;->elements:[Ljava/lang/Object;

    iget v1, p0, Lorg/emdev/utils/collections/ArrayDeque;->tail:I

    aput-object p1, v0, v1

    add-int/lit8 v1, v1, 0x1

    .line 240
    array-length p1, v0

    add-int/lit8 p1, p1, -0x1

    and-int/2addr p1, v1

    iput p1, p0, Lorg/emdev/utils/collections/ArrayDeque;->tail:I

    iget v0, p0, Lorg/emdev/utils/collections/ArrayDeque;->head:I

    if-ne p1, v0, :cond_0

    .line 241
    invoke-direct {p0}, Lorg/emdev/utils/collections/ArrayDeque;->doubleCapacity()V

    :cond_0
    return-void
.end method

.method public clear()V
    .locals 5

    .line 782
    iget v0, p0, Lorg/emdev/utils/collections/ArrayDeque;->head:I

    .line 783
    iget v1, p0, Lorg/emdev/utils/collections/ArrayDeque;->tail:I

    if-eq v0, v1, :cond_1

    const/4 v2, 0x0

    .line 785
    iput v2, p0, Lorg/emdev/utils/collections/ArrayDeque;->tail:I

    iput v2, p0, Lorg/emdev/utils/collections/ArrayDeque;->head:I

    .line 787
    iget-object v2, p0, Lorg/emdev/utils/collections/ArrayDeque;->elements:[Ljava/lang/Object;

    array-length v2, v2

    add-int/lit8 v2, v2, -0x1

    .line 789
    :cond_0
    iget-object v3, p0, Lorg/emdev/utils/collections/ArrayDeque;->elements:[Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v4, v3, v0

    add-int/lit8 v0, v0, 0x1

    and-int/2addr v0, v2

    if-ne v0, v1, :cond_0

    :cond_1
    return-void
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 63
    invoke-virtual {p0}, Lorg/emdev/utils/collections/ArrayDeque;->clone()Lorg/emdev/utils/collections/ArrayDeque;

    move-result-object v0

    return-object v0
.end method

.method public clone()Lorg/emdev/utils/collections/ArrayDeque;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/emdev/utils/collections/ArrayDeque<",
            "TE;>;"
        }
    .end annotation

    .line 879
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/emdev/utils/collections/ArrayDeque;

    .line 881
    iget-object v1, p0, Lorg/emdev/utils/collections/ArrayDeque;->elements:[Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    move-result-object v1

    iget-object v2, p0, Lorg/emdev/utils/collections/ArrayDeque;->elements:[Ljava/lang/Object;

    array-length v2, v2

    invoke-static {v1, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/Object;

    iput-object v1, v0, Lorg/emdev/utils/collections/ArrayDeque;->elements:[Ljava/lang/Object;

    .line 882
    iget-object v1, p0, Lorg/emdev/utils/collections/ArrayDeque;->elements:[Ljava/lang/Object;

    array-length v2, v1

    const/4 v3, 0x0

    invoke-static {v1, v3, v0, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 887
    :catch_0
    new-instance v0, Ljava/lang/AssertionError;

    invoke-direct {v0}, Ljava/lang/AssertionError;-><init>()V

    throw v0
.end method

.method public contains(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 745
    :cond_0
    iget-object v1, p0, Lorg/emdev/utils/collections/ArrayDeque;->elements:[Ljava/lang/Object;

    array-length v1, v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    .line 746
    iget v3, p0, Lorg/emdev/utils/collections/ArrayDeque;->head:I

    .line 748
    :goto_0
    iget-object v4, p0, Lorg/emdev/utils/collections/ArrayDeque;->elements:[Ljava/lang/Object;

    aget-object v4, v4, v3

    if-eqz v4, :cond_2

    .line 749
    invoke-virtual {p1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    return v2

    :cond_1
    add-int/lit8 v3, v3, 0x1

    and-int/2addr v3, v1

    goto :goto_0

    :cond_2
    return v0
.end method

.method public descendingIterator()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TE;>;"
        }
    .end annotation

    .line 632
    new-instance v0, Lorg/emdev/utils/collections/ArrayDeque$DescendingIterator;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/emdev/utils/collections/ArrayDeque$DescendingIterator;-><init>(Lorg/emdev/utils/collections/ArrayDeque;Lorg/emdev/utils/collections/ArrayDeque-IA;)V

    return-object v0
.end method

.method public element()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 488
    invoke-virtual {p0}, Lorg/emdev/utils/collections/ArrayDeque;->getFirst()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public getFirst()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 324
    iget-object v0, p0, Lorg/emdev/utils/collections/ArrayDeque;->elements:[Ljava/lang/Object;

    iget v1, p0, Lorg/emdev/utils/collections/ArrayDeque;->head:I

    aget-object v0, v0, v1

    if-eqz v0, :cond_0

    return-object v0

    .line 326
    :cond_0
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public getLast()Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 336
    iget-object v0, p0, Lorg/emdev/utils/collections/ArrayDeque;->elements:[Ljava/lang/Object;

    iget v1, p0, Lorg/emdev/utils/collections/ArrayDeque;->tail:I

    add-int/lit8 v1, v1, -0x1

    array-length v2, v0

    add-int/lit8 v2, v2, -0x1

    and-int/2addr v1, v2

    aget-object v0, v0, v1

    if-eqz v0, :cond_0

    return-object v0

    .line 338
    :cond_0
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public isEmpty()Z
    .locals 2

    .line 615
    iget v0, p0, Lorg/emdev/utils/collections/ArrayDeque;->head:I

    iget v1, p0, Lorg/emdev/utils/collections/ArrayDeque;->tail:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TE;>;"
        }
    .end annotation

    .line 628
    new-instance v0, Lorg/emdev/utils/collections/ArrayDeque$DeqIterator;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/emdev/utils/collections/ArrayDeque$DeqIterator;-><init>(Lorg/emdev/utils/collections/ArrayDeque;Lorg/emdev/utils/collections/ArrayDeque-IA;)V

    return-object v0
.end method

.method public offer(Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)Z"
        }
    .end annotation

    .line 442
    invoke-virtual {p0, p1}, Lorg/emdev/utils/collections/ArrayDeque;->offerLast(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public offerFirst(Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)Z"
        }
    .end annotation

    .line 255
    invoke-virtual {p0, p1}, Lorg/emdev/utils/collections/ArrayDeque;->addFirst(Ljava/lang/Object;)V

    const/4 p1, 0x1

    return p1
.end method

.method public offerLast(Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)Z"
        }
    .end annotation

    .line 269
    invoke-virtual {p0, p1}, Lorg/emdev/utils/collections/ArrayDeque;->addLast(Ljava/lang/Object;)V

    const/4 p1, 0x1

    return p1
.end method

.method public peek()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 501
    invoke-virtual {p0}, Lorg/emdev/utils/collections/ArrayDeque;->peekFirst()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public peekFirst()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 344
    iget-object v0, p0, Lorg/emdev/utils/collections/ArrayDeque;->elements:[Ljava/lang/Object;

    iget v1, p0, Lorg/emdev/utils/collections/ArrayDeque;->head:I

    aget-object v0, v0, v1

    return-object v0
.end method

.method public peekLast()Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 348
    iget-object v0, p0, Lorg/emdev/utils/collections/ArrayDeque;->elements:[Ljava/lang/Object;

    iget v1, p0, Lorg/emdev/utils/collections/ArrayDeque;->tail:I

    add-int/lit8 v1, v1, -0x1

    array-length v2, v0

    add-int/lit8 v2, v2, -0x1

    and-int/2addr v1, v2

    aget-object v0, v0, v1

    return-object v0
.end method

.method public poll()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 472
    invoke-virtual {p0}, Lorg/emdev/utils/collections/ArrayDeque;->pollFirst()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public pollFirst()Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 298
    iget v0, p0, Lorg/emdev/utils/collections/ArrayDeque;->head:I

    .line 299
    iget-object v1, p0, Lorg/emdev/utils/collections/ArrayDeque;->elements:[Ljava/lang/Object;

    aget-object v2, v1, v0

    const/4 v3, 0x0

    if-nez v2, :cond_0

    return-object v3

    .line 303
    :cond_0
    aput-object v3, v1, v0

    add-int/lit8 v0, v0, 0x1

    .line 304
    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    and-int/2addr v0, v1

    iput v0, p0, Lorg/emdev/utils/collections/ArrayDeque;->head:I

    return-object v2
.end method

.method public pollLast()Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 309
    iget v0, p0, Lorg/emdev/utils/collections/ArrayDeque;->tail:I

    add-int/lit8 v0, v0, -0x1

    iget-object v1, p0, Lorg/emdev/utils/collections/ArrayDeque;->elements:[Ljava/lang/Object;

    array-length v2, v1

    add-int/lit8 v2, v2, -0x1

    and-int/2addr v0, v2

    .line 310
    aget-object v2, v1, v0

    const/4 v3, 0x0

    if-nez v2, :cond_0

    return-object v3

    .line 314
    :cond_0
    aput-object v3, v1, v0

    .line 315
    iput v0, p0, Lorg/emdev/utils/collections/ArrayDeque;->tail:I

    return-object v2
.end method

.method public pop()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 535
    invoke-virtual {p0}, Lorg/emdev/utils/collections/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public push(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)V"
        }
    .end annotation

    .line 519
    invoke-virtual {p0, p1}, Lorg/emdev/utils/collections/ArrayDeque;->addFirst(Ljava/lang/Object;)V

    return-void
.end method

.method public remove()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 459
    invoke-virtual {p0}, Lorg/emdev/utils/collections/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public remove(Ljava/lang/Object;)Z
    .locals 0

    .line 773
    invoke-virtual {p0, p1}, Lorg/emdev/utils/collections/ArrayDeque;->removeFirstOccurrence(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public removeFirst()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 278
    invoke-virtual {p0}, Lorg/emdev/utils/collections/ArrayDeque;->pollFirst()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 280
    :cond_0
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public removeFirstOccurrence(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 367
    :cond_0
    iget-object v1, p0, Lorg/emdev/utils/collections/ArrayDeque;->elements:[Ljava/lang/Object;

    array-length v1, v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    .line 368
    iget v3, p0, Lorg/emdev/utils/collections/ArrayDeque;->head:I

    .line 370
    :goto_0
    iget-object v4, p0, Lorg/emdev/utils/collections/ArrayDeque;->elements:[Ljava/lang/Object;

    aget-object v4, v4, v3

    if-eqz v4, :cond_2

    .line 371
    invoke-virtual {p1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 372
    invoke-direct {p0, v3}, Lorg/emdev/utils/collections/ArrayDeque;->delete(I)Z

    return v2

    :cond_1
    add-int/lit8 v3, v3, 0x1

    and-int/2addr v3, v1

    goto :goto_0

    :cond_2
    return v0
.end method

.method public removeLast()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    .line 290
    invoke-virtual {p0}, Lorg/emdev/utils/collections/ArrayDeque;->pollLast()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 292
    :cond_0
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public removeLastOccurrence(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 396
    :cond_0
    iget-object v1, p0, Lorg/emdev/utils/collections/ArrayDeque;->elements:[Ljava/lang/Object;

    array-length v1, v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    .line 397
    iget v3, p0, Lorg/emdev/utils/collections/ArrayDeque;->tail:I

    sub-int/2addr v3, v2

    :goto_0
    and-int/2addr v3, v1

    .line 399
    iget-object v4, p0, Lorg/emdev/utils/collections/ArrayDeque;->elements:[Ljava/lang/Object;

    aget-object v4, v4, v3

    if-eqz v4, :cond_2

    .line 400
    invoke-virtual {p1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 401
    invoke-direct {p0, v3}, Lorg/emdev/utils/collections/ArrayDeque;->delete(I)Z

    return v2

    :cond_1
    add-int/lit8 v3, v3, -0x1

    goto :goto_0

    :cond_2
    return v0
.end method

.method public size()I
    .locals 2

    .line 605
    iget v0, p0, Lorg/emdev/utils/collections/ArrayDeque;->tail:I

    iget v1, p0, Lorg/emdev/utils/collections/ArrayDeque;->head:I

    sub-int/2addr v0, v1

    iget-object v1, p0, Lorg/emdev/utils/collections/ArrayDeque;->elements:[Ljava/lang/Object;

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    and-int/2addr v0, v1

    return v0
.end method

.method public toArray()[Ljava/lang/Object;
    .locals 1

    .line 810
    invoke-virtual {p0}, Lorg/emdev/utils/collections/ArrayDeque;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/Object;

    invoke-direct {p0, v0}, Lorg/emdev/utils/collections/ArrayDeque;->copyElements([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">([TT;)[TT;"
        }
    .end annotation

    .line 857
    invoke-virtual {p0}, Lorg/emdev/utils/collections/ArrayDeque;->size()I

    move-result v0

    .line 858
    array-length v1, p1

    if-ge v1, v0, :cond_0

    .line 859
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    move-result-object p1

    invoke-static {p1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/Object;

    .line 861
    :cond_0
    invoke-direct {p0, p1}, Lorg/emdev/utils/collections/ArrayDeque;->copyElements([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 862
    array-length v1, p1

    if-le v1, v0, :cond_1

    const/4 v1, 0x0

    .line 863
    aput-object v1, p1, v0

    :cond_1
    return-object p1
.end method
