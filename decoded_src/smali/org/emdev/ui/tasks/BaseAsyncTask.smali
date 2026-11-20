.class public abstract Lorg/emdev/ui/tasks/BaseAsyncTask;
.super Lcom/foobnix/pdf/CopyAsyncTask;
.source "BaseAsyncTask.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<Params:",
        "Ljava/lang/Object;",
        "Result:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/foobnix/pdf/CopyAsyncTask<",
        "TParams;",
        "Ljava/lang/String;",
        "TResult;>;"
    }
.end annotation


# instance fields
.field protected final context:Landroid/content/Context;

.field protected progressDialog:Landroid/app/AlertDialog;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 15
    invoke-direct {p0}, Lcom/foobnix/pdf/CopyAsyncTask;-><init>()V

    .line 16
    iput-object p1, p0, Lorg/emdev/ui/tasks/BaseAsyncTask;->context:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public onBookCancel()V
    .locals 2

    .line 21
    :try_start_0
    iget-object v0, p0, Lorg/emdev/ui/tasks/BaseAsyncTask;->progressDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 23
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TResult;)V"
        }
    .end annotation

    .line 41
    invoke-super {p0, p1}, Lcom/foobnix/pdf/CopyAsyncTask;->onPostExecute(Ljava/lang/Object;)V

    .line 43
    :try_start_0
    iget-object p1, p0, Lorg/emdev/ui/tasks/BaseAsyncTask;->progressDialog:Landroid/app/AlertDialog;

    if-eqz p1, :cond_0

    .line 44
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method protected onPreExecute()V
    .locals 2

    .line 30
    iget-object v0, p0, Lorg/emdev/ui/tasks/BaseAsyncTask;->context:Landroid/content/Context;

    new-instance v1, Lorg/emdev/ui/tasks/BaseAsyncTask$1;

    invoke-direct {v1, p0}, Lorg/emdev/ui/tasks/BaseAsyncTask$1;-><init>(Lorg/emdev/ui/tasks/BaseAsyncTask;)V

    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/view/Dialogs;->loadingBook(Landroid/content/Context;Ljava/lang/Runnable;)Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lorg/emdev/ui/tasks/BaseAsyncTask;->progressDialog:Landroid/app/AlertDialog;

    return-void
.end method
