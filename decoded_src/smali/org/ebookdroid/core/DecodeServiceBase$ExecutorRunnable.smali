.class Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;
.super Ljava/lang/Object;
.source "DecodeServiceBase.java"

# interfaces
.implements Ljava/lang/Runnable;
.implements Lorg/ebookdroid/core/ExecutorRunnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/ebookdroid/core/DecodeServiceBase;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ExecutorRunnable"
.end annotation


# instance fields
.field final run:Ljava/util/concurrent/atomic/AtomicBoolean;

.field final synthetic this$0:Lorg/ebookdroid/core/DecodeServiceBase;


# direct methods
.method static bridge synthetic -$$Nest$mshutdownInner(Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;)V
    .locals 0

    invoke-direct {p0}, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->shutdownInner()V

    return-void
.end method

.method constructor <init>(Lorg/ebookdroid/core/DecodeServiceBase;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 636
    iput-object p1, p0, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 634
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->run:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 640
    sget-object p1, Lcom/foobnix/pdf/info/AppsConfig;->executorService:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p1, p0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private shutdownInner()V
    .locals 6

    const/4 v0, 0x0

    .line 827
    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "Begin shutdown 1"

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 828
    iget-object v1, p0, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->run:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 830
    iget-object v1, p0, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    invoke-virtual {v1}, Lorg/ebookdroid/core/DecodeServiceBase;->getPages()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/ebookdroid/core/codec/CodecPageHolder;

    const-wide/16 v3, -0x3

    const/4 v5, 0x1

    .line 831
    invoke-virtual {v2, v3, v4, v5}, Lorg/ebookdroid/core/codec/CodecPageHolder;->recycle(JZ)Z

    goto :goto_0

    .line 834
    :cond_0
    const-string v1, "Begin shutdown 2"

    new-array v2, v0, [Ljava/lang/Object;

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 836
    iget-object v1, p0, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    invoke-virtual {v1}, Lorg/ebookdroid/core/DecodeServiceBase;->getPages()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 838
    const-string v1, "Begin shutdown 3"

    new-array v2, v0, [Ljava/lang/Object;

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 839
    iget-object v1, p0, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    invoke-virtual {v1}, Lorg/ebookdroid/core/DecodeServiceBase;->getCodecDocument()Lorg/ebookdroid/core/codec/CodecDocument;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 840
    iget-object v1, p0, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    invoke-virtual {v1}, Lorg/ebookdroid/core/DecodeServiceBase;->getCodecDocument()Lorg/ebookdroid/core/codec/CodecDocument;

    move-result-object v1

    invoke-interface {v1}, Lorg/ebookdroid/core/codec/CodecDocument;->recycle()V

    .line 841
    iget-object v1, p0, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lorg/ebookdroid/core/DecodeServiceBase;->-$$Nest$fputcodecDocument(Lorg/ebookdroid/core/DecodeServiceBase;Lorg/ebookdroid/core/codec/CodecDocument;)V

    .line 843
    :cond_1
    const-string v1, "Begin shutdown 4"

    new-array v2, v0, [Ljava/lang/Object;

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 844
    iget-object v1, p0, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    iget-object v1, v1, Lorg/ebookdroid/core/DecodeServiceBase;->codecContext:Lorg/ebookdroid/core/codec/CodecContext;

    invoke-interface {v1}, Lorg/ebookdroid/core/codec/CodecContext;->recycle()V

    .line 845
    const-string v1, "Begin shutdown 5"

    new-array v2, v0, [Ljava/lang/Object;

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 847
    const-string v1, "Begin shutdown 6"

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 849
    invoke-static {}, Lcom/foobnix/sys/ImageExtractor;->clearCodeDocument()V

    return-void
.end method


# virtual methods
.method public add(Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;)V
    .locals 4

    const/4 v0, 0x0

    .line 736
    :try_start_0
    iget-object v1, p0, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    iget-object v1, v1, Lorg/ebookdroid/core/DecodeServiceBase;->decodingTasks:Ljava/util/Map;

    iget-object v2, p1, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->node:Lorg/ebookdroid/core/PageTreeNode;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;

    if-eqz v1, :cond_0

    .line 737
    invoke-virtual {v1, p1}, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {p0, v1}, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->isTaskDead(Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;)Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_2

    .line 741
    :cond_0
    iget-object v2, p0, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    iget-object v2, v2, Lorg/ebookdroid/core/DecodeServiceBase;->decodingTasks:Ljava/util/Map;

    iget-object v3, p1, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->node:Lorg/ebookdroid/core/PageTreeNode;

    invoke-interface {v2, v3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move v2, v0

    .line 744
    :goto_0
    iget-object v3, p0, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    iget-object v3, v3, Lorg/ebookdroid/core/DecodeServiceBase;->tasks:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 745
    iget-object v3, p0, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    iget-object v3, v3, Lorg/ebookdroid/core/DecodeServiceBase;->tasks:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_1

    .line 746
    iget-object v3, p0, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    iget-object v3, v3, Lorg/ebookdroid/core/DecodeServiceBase;->tasks:Ljava/util/List;

    invoke-interface {v3, v2, p1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 752
    :cond_2
    iget-object v2, p0, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    iget-object v2, v2, Lorg/ebookdroid/core/DecodeServiceBase;->tasks:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 755
    :goto_1
    iget-object p1, p0, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->run:Ljava/util/concurrent/atomic/AtomicBoolean;

    monitor-enter p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 756
    :try_start_1
    iget-object v2, p0, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->run:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2}, Ljava/lang/Object;->notifyAll()V

    .line 757
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v1, :cond_3

    .line 760
    :try_start_2
    const-string p1, "canceled by new one"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2, p1}, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->stopDecoding(Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;Lorg/ebookdroid/core/PageTreeNode;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-void

    :catchall_0
    move-exception v1

    .line 757
    :try_start_3
    monitor-exit p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception p1

    .line 766
    throw p1

    :catch_0
    move-exception p1

    .line 763
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :cond_3
    :goto_2
    return-void
.end method

.method public addAny(Lorg/ebookdroid/core/DecodeServiceBase$Task;)V
    .locals 3

    const/4 v0, 0x0

    move v1, v0

    .line 711
    :goto_0
    :try_start_0
    iget-object v2, p0, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    iget-object v2, v2, Lorg/ebookdroid/core/DecodeServiceBase;->tasks:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 712
    iget-object v2, p0, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    iget-object v2, v2, Lorg/ebookdroid/core/DecodeServiceBase;->tasks:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_0

    .line 713
    iget-object v2, p0, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    iget-object v2, v2, Lorg/ebookdroid/core/DecodeServiceBase;->tasks:Ljava/util/List;

    invoke-interface {v2, v1, p1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 719
    :cond_1
    iget-object v1, p0, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    iget-object v1, v1, Lorg/ebookdroid/core/DecodeServiceBase;->tasks:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 722
    :goto_1
    iget-object p1, p0, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->run:Ljava/util/concurrent/atomic/AtomicBoolean;

    monitor-enter p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 723
    :try_start_1
    iget-object v1, p0, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->run:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 724
    monitor-exit p1

    return-void

    :catchall_0
    move-exception v1

    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception p1

    .line 729
    throw p1

    :catch_0
    move-exception p1

    .line 726
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public isTaskDead(Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;)Z
    .locals 0

    .line 791
    iget-object p1, p1, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    return p1
.end method

.method nextTask()Ljava/lang/Runnable;
    .locals 9

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 665
    :try_start_0
    iget-object v2, p0, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    iget-object v2, v2, Lorg/ebookdroid/core/DecodeServiceBase;->tasks:Ljava/util/List;

    if-eqz v2, :cond_4

    iget-object v2, p0, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    iget-object v2, v2, Lorg/ebookdroid/core/DecodeServiceBase;->tasks:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4

    .line 666
    new-instance v2, Lorg/ebookdroid/core/DecodeServiceBase$TaskComparator;

    iget-object v3, p0, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    iget-object v4, v3, Lorg/ebookdroid/core/DecodeServiceBase;->viewState:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/ebookdroid/core/ViewState;

    invoke-direct {v2, v3, v4}, Lorg/ebookdroid/core/DecodeServiceBase$TaskComparator;-><init>(Lorg/ebookdroid/core/DecodeServiceBase;Lorg/ebookdroid/core/ViewState;)V

    move-object v4, v0

    move v3, v1

    move v5, v3

    .line 671
    :goto_0
    iget-object v6, p0, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    iget-object v6, v6, Lorg/ebookdroid/core/DecodeServiceBase;->tasks:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-ge v3, v6, :cond_0

    if-nez v4, :cond_0

    .line 672
    iget-object v4, p0, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    iget-object v4, v4, Lorg/ebookdroid/core/DecodeServiceBase;->tasks:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/ebookdroid/core/DecodeServiceBase$Task;

    add-int/lit8 v5, v3, 0x1

    move v8, v5

    move v5, v3

    move v3, v8

    goto :goto_0

    :cond_0
    if-nez v4, :cond_1

    .line 677
    iget-object v2, p0, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    iget-object v2, v2, Lorg/ebookdroid/core/DecodeServiceBase;->tasks:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    return-object v4

    .line 679
    :cond_1
    :goto_1
    iget-object v6, p0, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    iget-object v6, v6, Lorg/ebookdroid/core/DecodeServiceBase;->tasks:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-ge v3, v6, :cond_3

    .line 680
    iget-object v6, p0, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    iget-object v6, v6, Lorg/ebookdroid/core/DecodeServiceBase;->tasks:Ljava/util/List;

    invoke-interface {v6, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/ebookdroid/core/DecodeServiceBase$Task;

    if-eqz v6, :cond_2

    .line 681
    invoke-virtual {v2, v6, v4}, Lorg/ebookdroid/core/DecodeServiceBase$TaskComparator;->compare(Lorg/ebookdroid/core/DecodeServiceBase$Task;Lorg/ebookdroid/core/DecodeServiceBase$Task;)I

    move-result v7

    if-gez v7, :cond_2

    move v5, v3

    move-object v4, v6

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 687
    :cond_3
    iget-object v2, p0, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    iget-object v2, v2, Lorg/ebookdroid/core/DecodeServiceBase;->tasks:Ljava/util/List;

    invoke-interface {v2, v5, v0}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v4

    :catchall_0
    move-exception v0

    .line 695
    throw v0

    :catch_0
    move-exception v2

    .line 692
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 696
    :cond_4
    iget-object v1, p0, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->run:Ljava/util/concurrent/atomic/AtomicBoolean;

    monitor-enter v1

    .line 698
    :try_start_1
    iget-object v2, p0, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->run:Ljava/util/concurrent/atomic/AtomicBoolean;

    const-wide/16 v3, 0x3e8

    invoke-virtual {v2, v3, v4}, Ljava/lang/Object;->wait(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    goto :goto_3

    .line 700
    :catch_1
    :try_start_2
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    .line 702
    :goto_2
    monitor-exit v1

    return-object v0

    :goto_3
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v0
.end method

.method public recycle()V
    .locals 4

    .line 797
    :try_start_0
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    iget-object v0, v0, Lorg/ebookdroid/core/DecodeServiceBase;->decodingTasks:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;

    .line 798
    const-string v2, "recycling"

    const/4 v3, 0x0

    invoke-virtual {p0, v1, v3, v2}, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->stopDecoding(Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;Lorg/ebookdroid/core/PageTreeNode;Ljava/lang/String;)V

    goto :goto_0

    .line 802
    :cond_0
    invoke-direct {p0}, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->shutdownInner()V

    .line 804
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->run:Ljava/util/concurrent/atomic/AtomicBoolean;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 805
    :try_start_1
    iget-object v1, p0, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->run:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 806
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception v0

    .line 811
    throw v0

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 808
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public run()V
    .locals 2

    .line 646
    :cond_0
    :goto_0
    :try_start_0
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->run:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 647
    invoke-virtual {p0}, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->nextTask()Ljava/lang/Runnable;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 650
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    .line 653
    :cond_1
    const-string v0, "Executor stopped"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 655
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public shutdown()V
    .locals 1

    .line 816
    new-instance v0, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable$1;

    invoke-direct {v0, p0}, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable$1;-><init>(Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;)V

    invoke-static {v0}, Lcom/foobnix/android/utils/Safe;->run(Ljava/lang/Runnable;)V

    return-void
.end method

.method public stopDecoding(Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;Lorg/ebookdroid/core/PageTreeNode;Ljava/lang/String;)V
    .locals 1

    const/4 p3, 0x0

    if-nez p1, :cond_0

    .line 772
    :try_start_0
    iget-object p1, p0, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    iget-object p1, p1, Lorg/ebookdroid/core/DecodeServiceBase;->decodingTasks:Ljava/util/Map;

    invoke-interface {p1, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_2

    :catch_0
    move-exception p1

    goto :goto_3

    :cond_0
    :goto_0
    if-eqz p1, :cond_2

    .line 775
    iget-object p2, p1, Lorg/ebookdroid/core/DecodeServiceBase$DecodeTask;->cancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    move p2, p3

    .line 776
    :goto_1
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    iget-object v0, v0, Lorg/ebookdroid/core/DecodeServiceBase;->tasks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p2, v0, :cond_2

    .line 777
    iget-object v0, p0, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    iget-object v0, v0, Lorg/ebookdroid/core/DecodeServiceBase;->tasks:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-ne p1, v0, :cond_1

    .line 778
    iget-object p1, p0, Lorg/ebookdroid/core/DecodeServiceBase$ExecutorRunnable;->this$0:Lorg/ebookdroid/core/DecodeServiceBase;

    iget-object p1, p1, Lorg/ebookdroid/core/DecodeServiceBase;->tasks:Ljava/util/List;

    const/4 v0, 0x0

    invoke-interface {p1, p2, v0}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :cond_1
    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    .line 787
    :goto_2
    throw p1

    .line 784
    :goto_3
    new-array p2, p3, [Ljava/lang/Object;

    invoke-static {p1, p2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :cond_2
    return-void
.end method
