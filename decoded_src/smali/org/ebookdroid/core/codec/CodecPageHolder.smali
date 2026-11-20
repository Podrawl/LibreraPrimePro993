.class public Lorg/ebookdroid/core/codec/CodecPageHolder;
.super Ljava/lang/Object;
.source "CodecPageHolder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/ebookdroid/core/codec/CodecPageHolder$GetPageOp;,
        Lorg/ebookdroid/core/codec/CodecPageHolder$IsInvalidOp;,
        Lorg/ebookdroid/core/codec/CodecPageHolder$RecycleOp;
    }
.end annotation


# instance fields
.field private final OP_GET_PAGE_OP:Lorg/ebookdroid/core/codec/CodecPageHolder$GetPageOp;

.field private final OP_IS_INVALID:Lorg/ebookdroid/core/codec/CodecPageHolder$IsInvalidOp;

.field private final OP_RECYCLE:Lorg/ebookdroid/core/codec/CodecPageHolder$RecycleOp;

.field private final access:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final document:Lorg/ebookdroid/core/codec/CodecDocument;

.field private final lock:Ljava/util/concurrent/atomic/AtomicLong;

.field private final pageIndex:I

.field private ref:Ljava/lang/ref/SoftReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/SoftReference<",
            "Lorg/ebookdroid/core/codec/CodecPage;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$fgetdocument(Lorg/ebookdroid/core/codec/CodecPageHolder;)Lorg/ebookdroid/core/codec/CodecDocument;
    .locals 0

    iget-object p0, p0, Lorg/ebookdroid/core/codec/CodecPageHolder;->document:Lorg/ebookdroid/core/codec/CodecDocument;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetpageIndex(Lorg/ebookdroid/core/codec/CodecPageHolder;)I
    .locals 0

    iget p0, p0, Lorg/ebookdroid/core/codec/CodecPageHolder;->pageIndex:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetref(Lorg/ebookdroid/core/codec/CodecPageHolder;)Ljava/lang/ref/SoftReference;
    .locals 0

    iget-object p0, p0, Lorg/ebookdroid/core/codec/CodecPageHolder;->ref:Ljava/lang/ref/SoftReference;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputref(Lorg/ebookdroid/core/codec/CodecPageHolder;Ljava/lang/ref/SoftReference;)V
    .locals 0

    iput-object p1, p0, Lorg/ebookdroid/core/codec/CodecPageHolder;->ref:Ljava/lang/ref/SoftReference;

    return-void
.end method

.method public constructor <init>(Lorg/ebookdroid/core/codec/CodecDocument;I)V
    .locals 2

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    new-instance v0, Lorg/ebookdroid/core/codec/CodecPageHolder$GetPageOp;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lorg/ebookdroid/core/codec/CodecPageHolder$GetPageOp;-><init>(Lorg/ebookdroid/core/codec/CodecPageHolder;Lorg/ebookdroid/core/codec/CodecPageHolder-IA;)V

    iput-object v0, p0, Lorg/ebookdroid/core/codec/CodecPageHolder;->OP_GET_PAGE_OP:Lorg/ebookdroid/core/codec/CodecPageHolder$GetPageOp;

    .line 13
    new-instance v0, Lorg/ebookdroid/core/codec/CodecPageHolder$IsInvalidOp;

    invoke-direct {v0, p0, v1}, Lorg/ebookdroid/core/codec/CodecPageHolder$IsInvalidOp;-><init>(Lorg/ebookdroid/core/codec/CodecPageHolder;Lorg/ebookdroid/core/codec/CodecPageHolder-IA;)V

    iput-object v0, p0, Lorg/ebookdroid/core/codec/CodecPageHolder;->OP_IS_INVALID:Lorg/ebookdroid/core/codec/CodecPageHolder$IsInvalidOp;

    .line 15
    new-instance v0, Lorg/ebookdroid/core/codec/CodecPageHolder$RecycleOp;

    invoke-direct {v0, p0, v1}, Lorg/ebookdroid/core/codec/CodecPageHolder$RecycleOp;-><init>(Lorg/ebookdroid/core/codec/CodecPageHolder;Lorg/ebookdroid/core/codec/CodecPageHolder-IA;)V

    iput-object v0, p0, Lorg/ebookdroid/core/codec/CodecPageHolder;->OP_RECYCLE:Lorg/ebookdroid/core/codec/CodecPageHolder$RecycleOp;

    .line 17
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    iput-object v0, p0, Lorg/ebookdroid/core/codec/CodecPageHolder;->lock:Ljava/util/concurrent/atomic/AtomicLong;

    .line 19
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lorg/ebookdroid/core/codec/CodecPageHolder;->access:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 24
    new-instance v0, Ljava/lang/ref/SoftReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/SoftReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lorg/ebookdroid/core/codec/CodecPageHolder;->ref:Ljava/lang/ref/SoftReference;

    .line 27
    iput-object p1, p0, Lorg/ebookdroid/core/codec/CodecPageHolder;->document:Lorg/ebookdroid/core/codec/CodecDocument;

    .line 28
    iput p2, p0, Lorg/ebookdroid/core/codec/CodecPageHolder;->pageIndex:I

    return-void
.end method


# virtual methods
.method protected access(JLjava/util/concurrent/Callable;ZLjava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(J",
            "Ljava/util/concurrent/Callable<",
            "TT;>;ZTT;)TT;"
        }
    .end annotation

    .line 47
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 49
    :goto_0
    iget-object p1, p0, Lorg/ebookdroid/core/codec/CodecPageHolder;->access:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 p2, 0x1

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 52
    :try_start_0
    invoke-interface {p3}, Ljava/util/concurrent/Callable;->call()Ljava/lang/Object;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 56
    iget-object p2, p0, Lorg/ebookdroid/core/codec/CodecPageHolder;->access:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p2, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 57
    iget-object p2, p0, Lorg/ebookdroid/core/codec/CodecPageHolder;->access:Ljava/util/concurrent/atomic/AtomicBoolean;

    monitor-enter p2

    .line 58
    :try_start_1
    iget-object p3, p0, Lorg/ebookdroid/core/codec/CodecPageHolder;->access:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p3}, Ljava/lang/Object;->notifyAll()V

    .line 59
    monitor-exit p2

    goto :goto_1

    :catchall_0
    move-exception p1

    monitor-exit p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    :catchall_1
    move-exception p1

    goto :goto_2

    :catch_0
    move-exception p1

    .line 54
    :try_start_2
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 56
    iget-object p1, p0, Lorg/ebookdroid/core/codec/CodecPageHolder;->access:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 57
    iget-object p1, p0, Lorg/ebookdroid/core/codec/CodecPageHolder;->access:Ljava/util/concurrent/atomic/AtomicBoolean;

    monitor-enter p1

    .line 58
    :try_start_3
    iget-object p2, p0, Lorg/ebookdroid/core/codec/CodecPageHolder;->access:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p2}, Ljava/lang/Object;->notifyAll()V

    .line 59
    monitor-exit p1

    const/4 p1, 0x0

    :goto_1
    return-object p1

    :catchall_2
    move-exception p2

    monitor-exit p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    throw p2

    .line 56
    :goto_2
    iget-object p2, p0, Lorg/ebookdroid/core/codec/CodecPageHolder;->access:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p2, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 57
    iget-object p2, p0, Lorg/ebookdroid/core/codec/CodecPageHolder;->access:Ljava/util/concurrent/atomic/AtomicBoolean;

    monitor-enter p2

    .line 58
    :try_start_4
    iget-object p3, p0, Lorg/ebookdroid/core/codec/CodecPageHolder;->access:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p3}, Ljava/lang/Object;->notifyAll()V

    .line 59
    monitor-exit p2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 60
    throw p1

    :catchall_3
    move-exception p1

    .line 59
    :try_start_5
    monitor-exit p2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    throw p1

    :cond_0
    if-nez p4, :cond_1

    return-object p5

    .line 66
    :cond_1
    iget-object p1, p0, Lorg/ebookdroid/core/codec/CodecPageHolder;->access:Ljava/util/concurrent/atomic/AtomicBoolean;

    monitor-enter p1

    .line 68
    :try_start_6
    iget-object p2, p0, Lorg/ebookdroid/core/codec/CodecPageHolder;->access:Ljava/util/concurrent/atomic/AtomicBoolean;

    const-wide/16 v0, 0x64

    invoke-virtual {p2, v0, v1}, Ljava/lang/Object;->wait(J)V
    :try_end_6
    .catch Ljava/lang/InterruptedException; {:try_start_6 .. :try_end_6} :catch_1
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    goto :goto_3

    :catchall_4
    move-exception p2

    goto :goto_4

    .line 70
    :catch_1
    :try_start_7
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    .line 72
    :goto_3
    monitor-exit p1

    goto :goto_0

    :goto_4
    monitor-exit p1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    throw p2
.end method

.method public getPage(J)Lorg/ebookdroid/core/codec/CodecPage;
    .locals 6

    .line 32
    iget-object v3, p0, Lorg/ebookdroid/core/codec/CodecPageHolder;->OP_GET_PAGE_OP:Lorg/ebookdroid/core/codec/CodecPageHolder$GetPageOp;

    const/4 v4, 0x1

    const/4 v5, 0x0

    move-object v0, p0

    move-wide v1, p1

    invoke-virtual/range {v0 .. v5}, Lorg/ebookdroid/core/codec/CodecPageHolder;->access(JLjava/util/concurrent/Callable;ZLjava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/ebookdroid/core/codec/CodecPage;

    return-object p1
.end method

.method public isInvalid(J)Z
    .locals 6

    .line 36
    iget-object v3, p0, Lorg/ebookdroid/core/codec/CodecPageHolder;->OP_IS_INVALID:Lorg/ebookdroid/core/codec/CodecPageHolder$IsInvalidOp;

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    const/4 v4, 0x0

    move-object v0, p0

    move-wide v1, p1

    invoke-virtual/range {v0 .. v5}, Lorg/ebookdroid/core/codec/CodecPageHolder;->access(JLjava/util/concurrent/Callable;ZLjava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1
.end method

.method public final lock()Z
    .locals 4

    .line 78
    iget-object v0, p0, Lorg/ebookdroid/core/codec/CodecPageHolder;->lock:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final locked()Z
    .locals 4

    .line 83
    iget-object v0, p0, Lorg/ebookdroid/core/codec/CodecPageHolder;->lock:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public recycle(JZ)Z
    .locals 7

    const/4 v0, 0x0

    if-nez p3, :cond_0

    .line 40
    invoke-virtual {p0}, Lorg/ebookdroid/core/codec/CodecPageHolder;->locked()Z

    move-result p3

    if-eqz p3, :cond_0

    return v0

    .line 43
    :cond_0
    iget-object v4, p0, Lorg/ebookdroid/core/codec/CodecPageHolder;->OP_RECYCLE:Lorg/ebookdroid/core/codec/CodecPageHolder$RecycleOp;

    const/4 v5, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    move-object v1, p0

    move-wide v2, p1

    invoke-virtual/range {v1 .. v6}, Lorg/ebookdroid/core/codec/CodecPageHolder;->access(JLjava/util/concurrent/Callable;ZLjava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1
.end method

.method public final unlock()Z
    .locals 4

    .line 87
    iget-object v0, p0, Lorg/ebookdroid/core/codec/CodecPageHolder;->lock:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->decrementAndGet()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
