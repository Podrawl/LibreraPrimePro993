.class Lcom/foobnix/pdf/CopyAsyncTask$InternalHandler;
.super Landroid/os/Handler;
.source "CopyAsyncTask.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/pdf/CopyAsyncTask;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "InternalHandler"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 648
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/foobnix/pdf/CopyAsyncTask-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/foobnix/pdf/CopyAsyncTask$InternalHandler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 2

    .line 652
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/foobnix/pdf/CopyAsyncTask$AsyncTaskResult;

    .line 653
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq p1, v1, :cond_1

    const/4 v1, 0x2

    if-eq p1, v1, :cond_0

    return-void

    .line 659
    :cond_0
    iget-object p1, v0, Lcom/foobnix/pdf/CopyAsyncTask$AsyncTaskResult;->mTask:Lcom/foobnix/pdf/CopyAsyncTask;

    iget-object v0, v0, Lcom/foobnix/pdf/CopyAsyncTask$AsyncTaskResult;->mData:[Ljava/lang/Object;

    invoke-virtual {p1, v0}, Lcom/foobnix/pdf/CopyAsyncTask;->onProgressUpdate([Ljava/lang/Object;)V

    return-void

    .line 656
    :cond_1
    iget-object p1, v0, Lcom/foobnix/pdf/CopyAsyncTask$AsyncTaskResult;->mTask:Lcom/foobnix/pdf/CopyAsyncTask;

    iget-object v0, v0, Lcom/foobnix/pdf/CopyAsyncTask$AsyncTaskResult;->mData:[Ljava/lang/Object;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-static {p1, v0}, Lcom/foobnix/pdf/CopyAsyncTask;->-$$Nest$mfinish(Lcom/foobnix/pdf/CopyAsyncTask;Ljava/lang/Object;)V

    return-void
.end method
