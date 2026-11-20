.class Lcom/foobnix/ui2/fragment/SearchFragment2$10$1;
.super Ljava/lang/Object;
.source "SearchFragment2.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/SearchFragment2$10;->onLongClick(Landroid/view/View;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/SearchFragment2$10;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/SearchFragment2$10;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 402
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$10$1;->this$1:Lcom/foobnix/ui2/fragment/SearchFragment2$10;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 406
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$10$1;->this$1:Lcom/foobnix/ui2/fragment/SearchFragment2$10;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/SearchFragment2$10;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x80

    .line 407
    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 408
    new-instance v0, Landroidx/work/OneTimeWorkRequest$Builder;

    const-class v1, Lcom/foobnix/work/SelfTestWorker;

    invoke-direct {v0, v1}, Landroidx/work/OneTimeWorkRequest$Builder;-><init>(Ljava/lang/Class;)V

    .line 409
    invoke-virtual {v0}, Landroidx/work/OneTimeWorkRequest$Builder;->build()Landroidx/work/WorkRequest;

    move-result-object v0

    check-cast v0, Landroidx/work/OneTimeWorkRequest;

    .line 412
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$10$1;->this$1:Lcom/foobnix/ui2/fragment/SearchFragment2$10;

    iget-object v1, v1, Lcom/foobnix/ui2/fragment/SearchFragment2$10;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    invoke-virtual {v1}, Lcom/foobnix/ui2/fragment/SearchFragment2;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroidx/work/WorkManager;->getInstance(Landroid/content/Context;)Landroidx/work/WorkManager;

    move-result-object v1

    const-string v2, "search"

    sget-object v3, Lcom/foobnix/pdf/info/AppsConfig;->WORKER_POLICY:Landroidx/work/ExistingWorkPolicy;

    .line 414
    invoke-virtual {v1, v2, v3, v0}, Landroidx/work/WorkManager;->enqueueUniqueWork(Ljava/lang/String;Landroidx/work/ExistingWorkPolicy;Landroidx/work/OneTimeWorkRequest;)Landroidx/work/Operation;

    return-void
.end method
