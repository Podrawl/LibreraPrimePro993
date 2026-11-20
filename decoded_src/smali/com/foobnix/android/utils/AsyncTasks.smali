.class public Lcom/foobnix/android/utils/AsyncTasks;
.super Ljava/lang/Object;
.source "AsyncTasks.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isFinished(Landroid/os/AsyncTask;)Z
    .locals 1

    if-eqz p0, :cond_1

    .line 16
    invoke-virtual {p0}, Landroid/os/AsyncTask;->getStatus()Landroid/os/AsyncTask$Status;

    move-result-object p0

    sget-object v0, Landroid/os/AsyncTask$Status;->FINISHED:Landroid/os/AsyncTask$Status;

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public static isRunning(Landroid/os/AsyncTask;)Z
    .locals 0

    .line 12
    invoke-static {p0}, Lcom/foobnix/android/utils/AsyncTasks;->isFinished(Landroid/os/AsyncTask;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public static toastPleaseWait(Landroid/content/Context;)V
    .locals 2

    if-eqz p0, :cond_0

    .line 21
    sget v0, Lcom/foobnix/pdf/info/R$string;->please_wait:I

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_0
    return-void
.end method
