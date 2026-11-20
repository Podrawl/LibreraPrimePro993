.class public abstract Lcom/foobnix/pdf/search/view/ProgressTask;
.super Ljava/lang/Object;
.source "ProgressTask.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private volatile cancelled:Z

.field private dialog:Landroid/app/ProgressDialog;

.field private final mainHandler:Landroid/os/Handler;

.field private withDialog:Z


# direct methods
.method public static synthetic $r8$lambda$7JIjDuJ296AevUrMFL7NtEwWF4o(Lcom/foobnix/pdf/search/view/ProgressTask;[Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/foobnix/pdf/search/view/ProgressTask;->lambda$execute$2([Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic $r8$lambda$d2pcWsKnQHe0wBr7-Ith4WEqOdA(Lcom/foobnix/pdf/search/view/ProgressTask;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/foobnix/pdf/search/view/ProgressTask;->lambda$execute$0(Ljava/lang/Object;)V

    return-void
.end method

.method public static synthetic $r8$lambda$hMgL6LVrPWj0XoozTkIHAg-jfkA(Lcom/foobnix/pdf/search/view/ProgressTask;)V
    .locals 0

    invoke-direct {p0}, Lcom/foobnix/pdf/search/view/ProgressTask;->lambda$execute$1()V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/foobnix/pdf/search/view/ProgressTask;->mainHandler:Landroid/os/Handler;

    const/4 v0, 0x0

    .line 19
    iput-boolean v0, p0, Lcom/foobnix/pdf/search/view/ProgressTask;->cancelled:Z

    const/4 v0, 0x1

    .line 28
    iput-boolean v0, p0, Lcom/foobnix/pdf/search/view/ProgressTask;->withDialog:Z

    return-void
.end method

.method public constructor <init>(Ljava/lang/Boolean;)V
    .locals 2

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/foobnix/pdf/search/view/ProgressTask;->mainHandler:Landroid/os/Handler;

    const/4 v0, 0x0

    .line 19
    iput-boolean v0, p0, Lcom/foobnix/pdf/search/view/ProgressTask;->cancelled:Z

    const/4 v0, 0x1

    .line 28
    iput-boolean v0, p0, Lcom/foobnix/pdf/search/view/ProgressTask;->withDialog:Z

    .line 35
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    iput-boolean p1, p0, Lcom/foobnix/pdf/search/view/ProgressTask;->withDialog:Z

    return-void
.end method

.method private synthetic lambda$execute$0(Ljava/lang/Object;)V
    .locals 1

    .line 59
    iget-object v0, p0, Lcom/foobnix/pdf/search/view/ProgressTask;->dialog:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_0

    .line 60
    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 62
    :cond_0
    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/search/view/ProgressTask;->onPostExecute(Ljava/lang/Object;)V

    return-void
.end method

.method private synthetic lambda$execute$1()V
    .locals 1

    .line 68
    iget-object v0, p0, Lcom/foobnix/pdf/search/view/ProgressTask;->dialog:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_0

    .line 69
    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    :cond_0
    return-void
.end method

.method private synthetic lambda$execute$2([Ljava/lang/Object;)V
    .locals 2

    .line 55
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/search/view/ProgressTask;->doInBackground([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 57
    iget-boolean v0, p0, Lcom/foobnix/pdf/search/view/ProgressTask;->cancelled:Z

    if-nez v0, :cond_0

    .line 58
    iget-object v0, p0, Lcom/foobnix/pdf/search/view/ProgressTask;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lcom/foobnix/pdf/search/view/ProgressTask$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/foobnix/pdf/search/view/ProgressTask$$ExternalSyntheticLambda1;-><init>(Lcom/foobnix/pdf/search/view/ProgressTask;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    move-exception p1

    .line 66
    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "ProgressTask"

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 67
    iget-object p1, p0, Lcom/foobnix/pdf/search/view/ProgressTask;->mainHandler:Landroid/os/Handler;

    new-instance v0, Lcom/foobnix/pdf/search/view/ProgressTask$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/search/view/ProgressTask$$ExternalSyntheticLambda2;-><init>(Lcom/foobnix/pdf/search/view/ProgressTask;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method


# virtual methods
.method public final cancel()V
    .locals 1

    const/4 v0, 0x1

    .line 77
    iput-boolean v0, p0, Lcom/foobnix/pdf/search/view/ProgressTask;->cancelled:Z

    .line 78
    iget-object v0, p0, Lcom/foobnix/pdf/search/view/ProgressTask;->dialog:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_0

    .line 79
    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    .line 81
    :cond_0
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/view/ProgressTask;->onCancelled()V

    return-void
.end method

.method protected varargs abstract doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/Object;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method

.method public final varargs execute([Ljava/lang/Object;)V
    .locals 2

    .line 46
    const-string v0, "ProgressTask run"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "ProgressTask"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 48
    invoke-virtual {p0}, Lcom/foobnix/pdf/search/view/ProgressTask;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 49
    iget-boolean v1, p0, Lcom/foobnix/pdf/search/view/ProgressTask;->withDialog:Z

    if-eqz v1, :cond_0

    .line 50
    sget v1, Lcom/foobnix/pdf/info/R$string;->please_wait:I

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/view/MyProgressDialog;->show(Landroid/content/Context;Ljava/lang/String;)Landroid/app/ProgressDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/pdf/search/view/ProgressTask;->dialog:Landroid/app/ProgressDialog;

    .line 53
    :cond_0
    sget-object v0, Lcom/foobnix/pdf/info/AppsConfig;->executorService:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/foobnix/pdf/search/view/ProgressTask$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/foobnix/pdf/search/view/ProgressTask$$ExternalSyntheticLambda0;-><init>(Lcom/foobnix/pdf/search/view/ProgressTask;[Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public abstract getContext()Landroid/content/Context;
.end method

.method protected onCancelled()V
    .locals 0

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    return-void
.end method

.method protected onPreExecute()V
    .locals 0

    return-void
.end method
