.class public abstract Lcom/foobnix/pdf/search/view/AsyncProgressTask;
.super Lcom/foobnix/pdf/search/view/ProgressTask;
.source "AsyncProgressTask.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/foobnix/pdf/search/view/ProgressTask<",
        "TT;>;"
    }
.end annotation


# instance fields
.field dialog:Landroid/app/ProgressDialog;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Lcom/foobnix/pdf/search/view/ProgressTask;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract getContext()Landroid/content/Context;
.end method

.method protected onPostExecute(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 17
    :try_start_0
    iget-object p1, p0, Lcom/foobnix/pdf/search/view/AsyncProgressTask;->dialog:Landroid/app/ProgressDialog;

    invoke-virtual {p1}, Landroid/app/ProgressDialog;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const/4 v0, 0x0

    .line 19
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method
