.class Lcom/foobnix/pdf/CopyAsyncTask$2;
.super Lcom/foobnix/pdf/CopyAsyncTask$WorkerRunnable;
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
        "Lcom/foobnix/pdf/CopyAsyncTask$WorkerRunnable<",
        "TParams;TResult;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/CopyAsyncTask;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/CopyAsyncTask;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 292
    iput-object p1, p0, Lcom/foobnix/pdf/CopyAsyncTask$2;->this$0:Lcom/foobnix/pdf/CopyAsyncTask;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/foobnix/pdf/CopyAsyncTask$WorkerRunnable;-><init>(Lcom/foobnix/pdf/CopyAsyncTask-IA;)V

    return-void
.end method


# virtual methods
.method public call()Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TResult;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 295
    iget-object v0, p0, Lcom/foobnix/pdf/CopyAsyncTask$2;->this$0:Lcom/foobnix/pdf/CopyAsyncTask;

    invoke-static {v0}, Lcom/foobnix/pdf/CopyAsyncTask;->-$$Nest$fgetmTaskInvoked(Lcom/foobnix/pdf/CopyAsyncTask;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    const/16 v0, 0xa

    .line 297
    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    .line 299
    iget-object v0, p0, Lcom/foobnix/pdf/CopyAsyncTask$2;->this$0:Lcom/foobnix/pdf/CopyAsyncTask;

    iget-object v1, p0, Lcom/foobnix/pdf/CopyAsyncTask$2;->mParams:[Ljava/lang/Object;

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/CopyAsyncTask;->doInBackground([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/pdf/CopyAsyncTask;->-$$Nest$mpostResult(Lcom/foobnix/pdf/CopyAsyncTask;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
