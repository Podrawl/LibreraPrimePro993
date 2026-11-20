.class public Lcom/foobnix/work/SyncDropboxWorker;
.super Lcom/foobnix/work/MessageWorker;
.source "SyncDropboxWorker.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroidx/work/WorkerParameters;)V
    .locals 0

    .line 17
    invoke-direct {p0, p1, p2}, Lcom/foobnix/work/MessageWorker;-><init>(Landroid/content/Context;Landroidx/work/WorkerParameters;)V

    return-void
.end method

.method public static run(Landroid/content/Context;)V
    .locals 3

    .line 21
    new-instance v0, Landroidx/work/OneTimeWorkRequest$Builder;

    const-class v1, Lcom/foobnix/work/SyncDropboxWorker;

    invoke-direct {v0, v1}, Landroidx/work/OneTimeWorkRequest$Builder;-><init>(Ljava/lang/Class;)V

    invoke-virtual {v0}, Landroidx/work/OneTimeWorkRequest$Builder;->build()Landroidx/work/WorkRequest;

    move-result-object v0

    check-cast v0, Landroidx/work/OneTimeWorkRequest;

    .line 23
    invoke-static {p0}, Landroidx/work/WorkManager;->getInstance(Landroid/content/Context;)Landroidx/work/WorkManager;

    move-result-object p0

    const-string v1, "search"

    sget-object v2, Landroidx/work/ExistingWorkPolicy;->KEEP:Landroidx/work/ExistingWorkPolicy;

    invoke-virtual {p0, v1, v2, v0}, Landroidx/work/WorkManager;->enqueueUniqueWork(Ljava/lang/String;Landroidx/work/ExistingWorkPolicy;Landroidx/work/OneTimeWorkRequest;)Landroidx/work/Operation;

    return-void
.end method


# virtual methods
.method public bridge synthetic doWork()Landroidx/work/ListenableWorker$Result;
    .locals 1

    .line 15
    invoke-super {p0}, Lcom/foobnix/work/MessageWorker;->doWork()Landroidx/work/ListenableWorker$Result;

    move-result-object v0

    return-object v0
.end method

.method doWorkInner()Z
    .locals 1

    .line 30
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/Clouds;->syncronizeGet()V

    const/4 v0, 0x1

    return v0
.end method
