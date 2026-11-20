.class Lcom/foobnix/pdf/CopyAsyncTask$AsyncTaskResult;
.super Ljava/lang/Object;
.source "CopyAsyncTask.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/pdf/CopyAsyncTask;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "AsyncTaskResult"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<Data:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field final mData:[Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[TData;"
        }
    .end annotation
.end field

.field final mTask:Lcom/foobnix/pdf/CopyAsyncTask;


# direct methods
.method varargs constructor <init>(Lcom/foobnix/pdf/CopyAsyncTask;[Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/foobnix/pdf/CopyAsyncTask;",
            "[TData;)V"
        }
    .end annotation

    .line 674
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 675
    iput-object p1, p0, Lcom/foobnix/pdf/CopyAsyncTask$AsyncTaskResult;->mTask:Lcom/foobnix/pdf/CopyAsyncTask;

    .line 676
    iput-object p2, p0, Lcom/foobnix/pdf/CopyAsyncTask$AsyncTaskResult;->mData:[Ljava/lang/Object;

    return-void
.end method
