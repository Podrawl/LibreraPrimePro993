.class public Lcom/foobnix/work/SynctornizatoinWorker;
.super Lcom/foobnix/work/MessageWorker;
.source "SynctornizatoinWorker.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroidx/work/WorkerParameters;)V
    .locals 0

    .line 23
    invoke-direct {p0, p1, p2}, Lcom/foobnix/work/MessageWorker;-><init>(Landroid/content/Context;Landroidx/work/WorkerParameters;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic doWork()Landroidx/work/ListenableWorker$Result;
    .locals 1

    .line 21
    invoke-super {p0}, Lcom/foobnix/work/MessageWorker;->doWork()Landroidx/work/ListenableWorker$Result;

    move-result-object v0

    return-object v0
.end method

.method doWorkInner()Z
    .locals 5

    .line 29
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppSP;->isEnableSync:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 30
    invoke-virtual {p0}, Lcom/foobnix/work/SynctornizatoinWorker;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/model/AppProfile;->save(Landroid/content/Context;)V

    .line 32
    :try_start_0
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v2, Lcom/foobnix/pdf/search/activity/msg/MessageSync;

    sget v3, Lcom/foobnix/pdf/search/activity/msg/MessageSync;->STATE_VISIBLE:I

    invoke-direct {v2, v3}, Lcom/foobnix/pdf/search/activity/msg/MessageSync;-><init>(I)V

    invoke-virtual {v0, v2}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 33
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    sget v2, Lcom/foobnix/pdf/search/activity/msg/MessageSync;->STATE_VISIBLE:I

    iput v2, v0, Lcom/foobnix/model/AppSP;->syncTimeStatus:I

    .line 34
    invoke-virtual {p0}, Lcom/foobnix/work/SynctornizatoinWorker;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/drive/GFile;->sycnronizeAll(Landroid/content/Context;)V

    .line 36
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, v0, Lcom/foobnix/model/AppSP;->syncTime:J

    .line 37
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    sget v2, Lcom/foobnix/pdf/search/activity/msg/MessageSync;->STATE_SUCCESS:I

    iput v2, v0, Lcom/foobnix/model/AppSP;->syncTimeStatus:I

    .line 38
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v2, Lcom/foobnix/pdf/search/activity/msg/MessageSync;

    sget v3, Lcom/foobnix/pdf/search/activity/msg/MessageSync;->STATE_SUCCESS:I

    invoke-direct {v2, v3}, Lcom/foobnix/pdf/search/activity/msg/MessageSync;-><init>(I)V

    invoke-virtual {v0, v2}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    :try_end_0
    .catch Lcom/google/api/client/googleapis/extensions/android/gms/auth/UserRecoverableAuthIOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 44
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v2

    sget v3, Lcom/foobnix/pdf/search/activity/msg/MessageSync;->STATE_FAILE:I

    iput v3, v2, Lcom/foobnix/model/AppSP;->syncTimeStatus:I

    .line 45
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v2

    new-instance v3, Lcom/foobnix/pdf/search/activity/msg/MessageSync;

    sget v4, Lcom/foobnix/pdf/search/activity/msg/MessageSync;->STATE_FAILE:I

    invoke-direct {v3, v4}, Lcom/foobnix/pdf/search/activity/msg/MessageSync;-><init>(I)V

    invoke-virtual {v2, v3}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    const/4 v2, 0x0

    .line 46
    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    goto :goto_0

    .line 40
    :catch_1
    invoke-virtual {p0}, Lcom/foobnix/work/SynctornizatoinWorker;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/drive/GFile;->logout(Landroid/content/Context;)V

    .line 41
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    sget v2, Lcom/foobnix/pdf/search/activity/msg/MessageSync;->STATE_FAILE:I

    iput v2, v0, Lcom/foobnix/model/AppSP;->syncTimeStatus:I

    .line 42
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v2, Lcom/foobnix/pdf/search/activity/msg/MessageSync;

    sget v3, Lcom/foobnix/pdf/search/activity/msg/MessageSync;->STATE_FAILE:I

    invoke-direct {v2, v3}, Lcom/foobnix/pdf/search/activity/msg/MessageSync;-><init>(I)V

    invoke-virtual {v0, v2}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 48
    :goto_0
    sget-boolean v0, Lcom/foobnix/drive/GFile;->isNeedUpdate:Z

    if-eqz v0, :cond_0

    .line 49
    sget-boolean v0, Lcom/foobnix/drive/GFile;->isNeedUpdate:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v2, "GFILE-isNeedUpdate"

    invoke-static {v2, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 50
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    sget v0, Lcom/foobnix/sys/TempHolder;->listHash:I

    add-int/2addr v0, v1

    sput v0, Lcom/foobnix/sys/TempHolder;->listHash:I

    .line 51
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v2, Lcom/foobnix/pdf/search/activity/msg/UpdateAllFragments;

    invoke-direct {v2}, Lcom/foobnix/pdf/search/activity/msg/UpdateAllFragments;-><init>()V

    invoke-virtual {v0, v2}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    :cond_0
    return v1
.end method
