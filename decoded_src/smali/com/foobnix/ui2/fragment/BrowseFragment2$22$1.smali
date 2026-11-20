.class Lcom/foobnix/ui2/fragment/BrowseFragment2$22$1;
.super Lcom/foobnix/pdf/search/view/AsyncProgressResultToastTask;
.source "BrowseFragment2.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/BrowseFragment2$22;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/BrowseFragment2$22;


# direct methods
.method public static synthetic $r8$lambda$2pT7KpGlC4epK7wiYAfZtPf3sJ4(Lcom/foobnix/ui2/fragment/BrowseFragment2$22$1;Ljava/lang/String;Landroid/app/Activity;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/foobnix/ui2/fragment/BrowseFragment2$22$1;->lambda$doInBackground$0(Ljava/lang/String;Landroid/app/Activity;)V

    return-void
.end method

.method constructor <init>(Lcom/foobnix/ui2/fragment/BrowseFragment2$22;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 1378
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$22$1;->this$1:Lcom/foobnix/ui2/fragment/BrowseFragment2$22;

    invoke-direct {p0, p2}, Lcom/foobnix/pdf/search/view/AsyncProgressResultToastTask;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method private synthetic lambda$doInBackground$0(Ljava/lang/String;Landroid/app/Activity;)V
    .locals 1

    .line 1384
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/foobnix/pdf/info/ExtUtils;->deleteRecursive(Ljava/io/File;)Z

    move-result p1

    .line 1385
    invoke-static {p2, p1}, Lcom/foobnix/pdf/info/view/AlertDialogs;->showResultToasts(Landroid/content/Context;Z)V

    .line 1386
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$22$1;->this$1:Lcom/foobnix/ui2/fragment/BrowseFragment2$22;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/BrowseFragment2$22;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->resetFragment()V

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Object;)Ljava/lang/Boolean;
    .locals 3

    .line 1382
    :try_start_0
    new-instance p1, Ljava/io/File;

    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$22$1;->this$1:Lcom/foobnix/ui2/fragment/BrowseFragment2$22;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/BrowseFragment2$22;->val$path:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/foobnix/drive/GFile;->deleteRemoteFile(Ljava/io/File;)Z

    .line 1383
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$22$1;->this$1:Lcom/foobnix/ui2/fragment/BrowseFragment2$22;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/BrowseFragment2$22;->val$a:Landroid/app/Activity;

    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$22$1;->this$1:Lcom/foobnix/ui2/fragment/BrowseFragment2$22;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/BrowseFragment2$22;->val$path:Ljava/lang/String;

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$22$1;->this$1:Lcom/foobnix/ui2/fragment/BrowseFragment2$22;

    iget-object v1, v1, Lcom/foobnix/ui2/fragment/BrowseFragment2$22;->val$a:Landroid/app/Activity;

    new-instance v2, Lcom/foobnix/ui2/fragment/BrowseFragment2$22$1$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0, v1}, Lcom/foobnix/ui2/fragment/BrowseFragment2$22$1$$ExternalSyntheticLambda0;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2$22$1;Ljava/lang/String;Landroid/app/Activity;)V

    invoke-virtual {p1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    .line 1393
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :catch_0
    move-exception p1

    const/4 v0, 0x0

    .line 1390
    new-array v1, v0, [Ljava/lang/Object;

    invoke-static {p1, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 1391
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1378
    invoke-virtual {p0, p1}, Lcom/foobnix/ui2/fragment/BrowseFragment2$22$1;->doInBackground([Ljava/lang/Object;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
