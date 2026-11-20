.class Lcom/foobnix/pdf/CopyAsyncTask$3;
.super Ljava/util/concurrent/FutureTask;
.source "CopyAsyncTask.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/CopyAsyncTask;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/concurrent/FutureTask<",
        "TResult;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/CopyAsyncTask;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/CopyAsyncTask;Ljava/util/concurrent/Callable;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 303
    iput-object p1, p0, Lcom/foobnix/pdf/CopyAsyncTask$3;->this$0:Lcom/foobnix/pdf/CopyAsyncTask;

    invoke-direct {p0, p2}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    return-void
.end method


# virtual methods
.method protected done()V
    .locals 3

    .line 307
    :try_start_0
    iget-object v0, p0, Lcom/foobnix/pdf/CopyAsyncTask$3;->this$0:Lcom/foobnix/pdf/CopyAsyncTask;

    invoke-virtual {p0}, Lcom/foobnix/pdf/CopyAsyncTask$3;->get()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/pdf/CopyAsyncTask;->-$$Nest$mpostResultIfNotInvoked(Lcom/foobnix/pdf/CopyAsyncTask;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/util/concurrent/CancellationException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 314
    :catch_0
    iget-object v0, p0, Lcom/foobnix/pdf/CopyAsyncTask$3;->this$0:Lcom/foobnix/pdf/CopyAsyncTask;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/foobnix/pdf/CopyAsyncTask;->-$$Nest$mpostResultIfNotInvoked(Lcom/foobnix/pdf/CopyAsyncTask;Ljava/lang/Object;)V

    goto :goto_0

    :catch_1
    move-exception v0

    .line 311
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "An error occured while executing doInBackground()"

    .line 312
    invoke-virtual {v0}, Ljava/util/concurrent/ExecutionException;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :catch_2
    move-exception v0

    .line 309
    const-string v1, "AsyncTask"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method
