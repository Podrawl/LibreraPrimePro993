.class public abstract Lcom/foobnix/pdf/CopyAsyncTask;
.super Ljava/lang/Object;
.source "CopyAsyncTask.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/foobnix/pdf/CopyAsyncTask$InternalHandler;,
        Lcom/foobnix/pdf/CopyAsyncTask$Status;,
        Lcom/foobnix/pdf/CopyAsyncTask$WorkerRunnable;,
        Lcom/foobnix/pdf/CopyAsyncTask$AsyncTaskResult;,
        Lcom/foobnix/pdf/CopyAsyncTask$SerialExecutor;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<Params:",
        "Ljava/lang/Object;",
        "Progress:",
        "Ljava/lang/Object;",
        "Result:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# static fields
.field private static final CORE_POOL_SIZE:I

.field private static final CPU_COUNT:I

.field private static final KEEP_ALIVE:I = 0x1

.field private static final LOG_TAG:Ljava/lang/String; = "AsyncTask"

.field private static final MAXIMUM_POOL_SIZE:I

.field private static final MESSAGE_POST_PROGRESS:I = 0x2

.field private static final MESSAGE_POST_RESULT:I = 0x1

.field public static final SERIAL_EXECUTOR:Ljava/util/concurrent/Executor;

.field public static final THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

.field private static volatile sDefaultExecutor:Ljava/util/concurrent/Executor;

.field private static final sHandler:Lcom/foobnix/pdf/CopyAsyncTask$InternalHandler;

.field private static final sPoolWorkQueue:Ljava/util/concurrent/BlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/BlockingQueue<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private static final sThreadFactory:Ljava/util/concurrent/ThreadFactory;


# instance fields
.field private final mCancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final mFuture:Ljava/util/concurrent/FutureTask;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/FutureTask<",
            "TResult;>;"
        }
    .end annotation
.end field

.field private volatile mStatus:Lcom/foobnix/pdf/CopyAsyncTask$Status;

.field private final mTaskInvoked:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final mWorker:Lcom/foobnix/pdf/CopyAsyncTask$WorkerRunnable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/foobnix/pdf/CopyAsyncTask$WorkerRunnable<",
            "TParams;TResult;>;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$fgetmTaskInvoked(Lcom/foobnix/pdf/CopyAsyncTask;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/pdf/CopyAsyncTask;->mTaskInvoked:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mfinish(Lcom/foobnix/pdf/CopyAsyncTask;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/foobnix/pdf/CopyAsyncTask;->finish(Ljava/lang/Object;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpostResult(Lcom/foobnix/pdf/CopyAsyncTask;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    invoke-direct {p0, p1}, Lcom/foobnix/pdf/CopyAsyncTask;->postResult(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mpostResultIfNotInvoked(Lcom/foobnix/pdf/CopyAsyncTask;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/foobnix/pdf/CopyAsyncTask;->postResultIfNotInvoked(Ljava/lang/Object;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 9

    .line 185
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v0

    sput v0, Lcom/foobnix/pdf/CopyAsyncTask;->CPU_COUNT:I

    add-int/lit8 v2, v0, 0x1

    .line 186
    sput v2, Lcom/foobnix/pdf/CopyAsyncTask;->CORE_POOL_SIZE:I

    mul-int/lit8 v0, v0, 0x2

    add-int/lit8 v3, v0, 0x1

    .line 187
    sput v3, Lcom/foobnix/pdf/CopyAsyncTask;->MAXIMUM_POOL_SIZE:I

    .line 190
    new-instance v8, Lcom/foobnix/pdf/CopyAsyncTask$1;

    invoke-direct {v8}, Lcom/foobnix/pdf/CopyAsyncTask$1;-><init>()V

    sput-object v8, Lcom/foobnix/pdf/CopyAsyncTask;->sThreadFactory:Ljava/util/concurrent/ThreadFactory;

    .line 201
    new-instance v7, Ljava/util/concurrent/LinkedBlockingQueue;

    const/16 v0, 0x80

    invoke-direct {v7, v0}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>(I)V

    sput-object v7, Lcom/foobnix/pdf/CopyAsyncTask;->sPoolWorkQueue:Ljava/util/concurrent/BlockingQueue;

    .line 207
    new-instance v1, Ljava/util/concurrent/ThreadPoolExecutor;

    const-wide/16 v4, 0x1

    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-direct/range {v1 .. v8}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    sput-object v1, Lcom/foobnix/pdf/CopyAsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    .line 215
    new-instance v0, Lcom/foobnix/pdf/CopyAsyncTask$SerialExecutor;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/foobnix/pdf/CopyAsyncTask$SerialExecutor;-><init>(Lcom/foobnix/pdf/CopyAsyncTask-IA;)V

    sput-object v0, Lcom/foobnix/pdf/CopyAsyncTask;->SERIAL_EXECUTOR:Ljava/util/concurrent/Executor;

    .line 220
    new-instance v2, Lcom/foobnix/pdf/CopyAsyncTask$InternalHandler;

    invoke-direct {v2, v1}, Lcom/foobnix/pdf/CopyAsyncTask$InternalHandler;-><init>(Lcom/foobnix/pdf/CopyAsyncTask-IA;)V

    sput-object v2, Lcom/foobnix/pdf/CopyAsyncTask;->sHandler:Lcom/foobnix/pdf/CopyAsyncTask$InternalHandler;

    .line 222
    sput-object v0, Lcom/foobnix/pdf/CopyAsyncTask;->sDefaultExecutor:Ljava/util/concurrent/Executor;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 291
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 226
    sget-object v0, Lcom/foobnix/pdf/CopyAsyncTask$Status;->PENDING:Lcom/foobnix/pdf/CopyAsyncTask$Status;

    iput-object v0, p0, Lcom/foobnix/pdf/CopyAsyncTask;->mStatus:Lcom/foobnix/pdf/CopyAsyncTask$Status;

    .line 228
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lcom/foobnix/pdf/CopyAsyncTask;->mCancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 229
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lcom/foobnix/pdf/CopyAsyncTask;->mTaskInvoked:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 292
    new-instance v0, Lcom/foobnix/pdf/CopyAsyncTask$2;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/CopyAsyncTask$2;-><init>(Lcom/foobnix/pdf/CopyAsyncTask;)V

    iput-object v0, p0, Lcom/foobnix/pdf/CopyAsyncTask;->mWorker:Lcom/foobnix/pdf/CopyAsyncTask$WorkerRunnable;

    .line 303
    new-instance v1, Lcom/foobnix/pdf/CopyAsyncTask$3;

    invoke-direct {v1, p0, v0}, Lcom/foobnix/pdf/CopyAsyncTask$3;-><init>(Lcom/foobnix/pdf/CopyAsyncTask;Ljava/util/concurrent/Callable;)V

    iput-object v1, p0, Lcom/foobnix/pdf/CopyAsyncTask;->mFuture:Ljava/util/concurrent/FutureTask;

    return-void
.end method

.method public static execute(Ljava/lang/Runnable;)V
    .locals 1

    .line 615
    sget-object v0, Lcom/foobnix/pdf/CopyAsyncTask;->sDefaultExecutor:Ljava/util/concurrent/Executor;

    invoke-interface {v0, p0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private finish(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TResult;)V"
        }
    .end annotation

    .line 640
    invoke-virtual {p0}, Lcom/foobnix/pdf/CopyAsyncTask;->isCancelled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 641
    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/CopyAsyncTask;->onCancelled(Ljava/lang/Object;)V

    goto :goto_0

    .line 643
    :cond_0
    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/CopyAsyncTask;->onPostExecute(Ljava/lang/Object;)V

    .line 645
    :goto_0
    sget-object p1, Lcom/foobnix/pdf/CopyAsyncTask$Status;->FINISHED:Lcom/foobnix/pdf/CopyAsyncTask$Status;

    iput-object p1, p0, Lcom/foobnix/pdf/CopyAsyncTask;->mStatus:Lcom/foobnix/pdf/CopyAsyncTask$Status;

    return-void
.end method

.method public static init()V
    .locals 1

    .line 280
    sget-object v0, Lcom/foobnix/pdf/CopyAsyncTask;->sHandler:Lcom/foobnix/pdf/CopyAsyncTask$InternalHandler;

    invoke-virtual {v0}, Lcom/foobnix/pdf/CopyAsyncTask$InternalHandler;->getLooper()Landroid/os/Looper;

    return-void
.end method

.method private postResult(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TResult;)TResult;"
        }
    .end annotation

    .line 329
    sget-object v0, Lcom/foobnix/pdf/CopyAsyncTask;->sHandler:Lcom/foobnix/pdf/CopyAsyncTask$InternalHandler;

    new-instance v1, Lcom/foobnix/pdf/CopyAsyncTask$AsyncTaskResult;

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Lcom/foobnix/pdf/CopyAsyncTask$AsyncTaskResult;-><init>(Lcom/foobnix/pdf/CopyAsyncTask;[Ljava/lang/Object;)V

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Lcom/foobnix/pdf/CopyAsyncTask$InternalHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 331
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    return-object p1
.end method

.method private postResultIfNotInvoked(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TResult;)V"
        }
    .end annotation

    .line 321
    iget-object v0, p0, Lcom/foobnix/pdf/CopyAsyncTask;->mTaskInvoked:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    .line 323
    invoke-direct {p0, p1}, Lcom/foobnix/pdf/CopyAsyncTask;->postResult(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public static setDefaultExecutor(Ljava/util/concurrent/Executor;)V
    .locals 0

    .line 285
    sput-object p0, Lcom/foobnix/pdf/CopyAsyncTask;->sDefaultExecutor:Ljava/util/concurrent/Executor;

    return-void
.end method


# virtual methods
.method public final cancel(Z)Z
    .locals 2

    .line 478
    iget-object v0, p0, Lcom/foobnix/pdf/CopyAsyncTask;->mCancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 479
    iget-object v0, p0, Lcom/foobnix/pdf/CopyAsyncTask;->mFuture:Ljava/util/concurrent/FutureTask;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/FutureTask;->cancel(Z)Z

    move-result p1

    return p1
.end method

.method protected varargs abstract doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([TParams;)TResult;"
        }
    .end annotation
.end method

.method public final varargs execute([Ljava/lang/Object;)Lcom/foobnix/pdf/CopyAsyncTask;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([TParams;)",
            "Lcom/foobnix/pdf/CopyAsyncTask<",
            "TParams;TProgress;TResult;>;"
        }
    .end annotation

    .line 546
    sget-object v0, Lcom/foobnix/pdf/CopyAsyncTask;->sDefaultExecutor:Ljava/util/concurrent/Executor;

    invoke-virtual {p0, v0, p1}, Lcom/foobnix/pdf/CopyAsyncTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Lcom/foobnix/pdf/CopyAsyncTask;

    move-result-object p1

    return-object p1
.end method

.method public final varargs executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Lcom/foobnix/pdf/CopyAsyncTask;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "[TParams;)",
            "Lcom/foobnix/pdf/CopyAsyncTask<",
            "TParams;TProgress;TResult;>;"
        }
    .end annotation

    .line 584
    iget-object v0, p0, Lcom/foobnix/pdf/CopyAsyncTask;->mStatus:Lcom/foobnix/pdf/CopyAsyncTask$Status;

    sget-object v1, Lcom/foobnix/pdf/CopyAsyncTask$Status;->PENDING:Lcom/foobnix/pdf/CopyAsyncTask$Status;

    if-eq v0, v1, :cond_2

    .line 585
    iget-object v0, p0, Lcom/foobnix/pdf/CopyAsyncTask;->mStatus:Lcom/foobnix/pdf/CopyAsyncTask$Status;

    invoke-virtual {v0}, Lcom/foobnix/pdf/CopyAsyncTask$Status;->ordinal()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 590
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Cannot execute task: the task has already been executed (a task can be executed only once)"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 587
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Cannot execute task: the task is already running."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 596
    :cond_2
    :goto_0
    sget-object v0, Lcom/foobnix/pdf/CopyAsyncTask$Status;->RUNNING:Lcom/foobnix/pdf/CopyAsyncTask$Status;

    iput-object v0, p0, Lcom/foobnix/pdf/CopyAsyncTask;->mStatus:Lcom/foobnix/pdf/CopyAsyncTask$Status;

    .line 598
    invoke-virtual {p0}, Lcom/foobnix/pdf/CopyAsyncTask;->onPreExecute()V

    .line 600
    iget-object v0, p0, Lcom/foobnix/pdf/CopyAsyncTask;->mWorker:Lcom/foobnix/pdf/CopyAsyncTask$WorkerRunnable;

    iput-object p2, v0, Lcom/foobnix/pdf/CopyAsyncTask$WorkerRunnable;->mParams:[Ljava/lang/Object;

    .line 601
    iget-object p2, p0, Lcom/foobnix/pdf/CopyAsyncTask;->mFuture:Ljava/util/concurrent/FutureTask;

    invoke-interface {p1, p2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-object p0
.end method

.method public final get()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TResult;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;,
            Ljava/util/concurrent/ExecutionException;
        }
    .end annotation

    .line 494
    iget-object v0, p0, Lcom/foobnix/pdf/CopyAsyncTask;->mFuture:Ljava/util/concurrent/FutureTask;

    invoke-virtual {v0}, Ljava/util/concurrent/FutureTask;->get()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/concurrent/TimeUnit;",
            ")TResult;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;,
            Ljava/util/concurrent/ExecutionException;,
            Ljava/util/concurrent/TimeoutException;
        }
    .end annotation

    .line 514
    iget-object v0, p0, Lcom/foobnix/pdf/CopyAsyncTask;->mFuture:Ljava/util/concurrent/FutureTask;

    invoke-virtual {v0, p1, p2, p3}, Ljava/util/concurrent/FutureTask;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final getStatus()Lcom/foobnix/pdf/CopyAsyncTask$Status;
    .locals 1

    .line 341
    iget-object v0, p0, Lcom/foobnix/pdf/CopyAsyncTask;->mStatus:Lcom/foobnix/pdf/CopyAsyncTask$Status;

    return-object v0
.end method

.method public final isCancelled()Z
    .locals 1

    .line 445
    iget-object v0, p0, Lcom/foobnix/pdf/CopyAsyncTask;->mCancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    return v0
.end method

.method protected onCancelled()V
    .locals 0

    return-void
.end method

.method protected onCancelled(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TResult;)V"
        }
    .end annotation

    .line 416
    invoke-virtual {p0}, Lcom/foobnix/pdf/CopyAsyncTask;->onCancelled()V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TResult;)V"
        }
    .end annotation

    return-void
.end method

.method protected onPreExecute()V
    .locals 0

    return-void
.end method

.method protected varargs onProgressUpdate([Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([TProgress;)V"
        }
    .end annotation

    return-void
.end method

.method protected final varargs publishProgress([Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([TProgress;)V"
        }
    .end annotation

    .line 633
    invoke-virtual {p0}, Lcom/foobnix/pdf/CopyAsyncTask;->isCancelled()Z

    move-result v0

    if-nez v0, :cond_0

    .line 634
    sget-object v0, Lcom/foobnix/pdf/CopyAsyncTask;->sHandler:Lcom/foobnix/pdf/CopyAsyncTask$InternalHandler;

    new-instance v1, Lcom/foobnix/pdf/CopyAsyncTask$AsyncTaskResult;

    invoke-direct {v1, p0, p1}, Lcom/foobnix/pdf/CopyAsyncTask$AsyncTaskResult;-><init>(Lcom/foobnix/pdf/CopyAsyncTask;[Ljava/lang/Object;)V

    const/4 p1, 0x2

    invoke-virtual {v0, p1, v1}, Lcom/foobnix/pdf/CopyAsyncTask$InternalHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    .line 635
    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    :cond_0
    return-void
.end method
