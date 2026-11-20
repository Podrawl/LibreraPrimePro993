.class Lcom/foobnix/pdf/info/Clouds$2;
.super Ljava/lang/Thread;
.source "Clouds.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/Clouds;->loginToDropbox(Landroid/app/Activity;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/Clouds;

.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$success:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/Clouds;Ljava/lang/String;Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 511
    iput-object p1, p0, Lcom/foobnix/pdf/info/Clouds$2;->this$0:Lcom/foobnix/pdf/info/Clouds;

    iput-object p3, p0, Lcom/foobnix/pdf/info/Clouds$2;->val$a:Landroid/app/Activity;

    iput-object p4, p0, Lcom/foobnix/pdf/info/Clouds$2;->val$success:Ljava/lang/Runnable;

    invoke-direct {p0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    const/4 v0, 0x0

    .line 515
    :try_start_0
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v1

    invoke-virtual {v1}, Lcom/foobnix/pdf/info/Clouds;->isDropbox()Z

    move-result v1

    if-nez v1, :cond_0

    .line 516
    const-string v1, "Begin login to dropbox"

    new-array v2, v0, [Ljava/lang/Object;

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 517
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/pdf/info/Clouds;->dropbox:Lcom/cloudrail/si/interfaces/CloudStorage;

    const-string v2, "[{}]"

    invoke-virtual {v1, v2}, Lcom/cloudrail/si/interfaces/CloudStorage;->loadAsString(Ljava/lang/String;)V

    .line 518
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/pdf/info/Clouds;->dropbox:Lcom/cloudrail/si/interfaces/CloudStorage;

    invoke-virtual {v1}, Lcom/cloudrail/si/interfaces/CloudStorage;->login()V

    .line 519
    const-string v1, "End login to dropbox"

    new-array v2, v0, [Ljava/lang/Object;

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 520
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v1

    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v2

    iget-object v2, v2, Lcom/foobnix/pdf/info/Clouds;->dropbox:Lcom/cloudrail/si/interfaces/CloudStorage;

    invoke-virtual {v2}, Lcom/cloudrail/si/interfaces/CloudStorage;->saveAsString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/foobnix/pdf/info/Clouds;->dropboxToken:Ljava/lang/String;

    .line 521
    const-string v1, "token"

    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v2

    iget-object v2, v2, Lcom/foobnix/pdf/info/Clouds;->dropboxToken:Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 522
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v1

    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v2

    iget-object v2, v2, Lcom/foobnix/pdf/info/Clouds;->dropbox:Lcom/cloudrail/si/interfaces/CloudStorage;

    invoke-virtual {v2}, Lcom/cloudrail/si/interfaces/CloudStorage;->getUserLogin()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/foobnix/pdf/info/Clouds;->dropboxInfo:Ljava/lang/String;

    .line 524
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v1

    invoke-virtual {v1}, Lcom/foobnix/pdf/info/Clouds;->save()V

    .line 525
    iget-object v1, p0, Lcom/foobnix/pdf/info/Clouds$2;->this$0:Lcom/foobnix/pdf/info/Clouds;

    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v2

    iget-object v2, v2, Lcom/foobnix/pdf/info/Clouds;->dropbox:Lcom/cloudrail/si/interfaces/CloudStorage;

    invoke-static {v1, v2}, Lcom/foobnix/pdf/info/Clouds;->-$$Nest$mcreateLibreraCloudFolder(Lcom/foobnix/pdf/info/Clouds;Lcom/cloudrail/si/interfaces/CloudStorage;)V

    .line 526
    iget-object v1, p0, Lcom/foobnix/pdf/info/Clouds$2;->val$a:Landroid/app/Activity;

    invoke-static {v1}, Lcom/foobnix/pdf/info/Clouds;->runSync(Landroid/app/Activity;)V

    .line 529
    :cond_0
    iget-object v1, p0, Lcom/foobnix/pdf/info/Clouds$2;->val$a:Landroid/app/Activity;

    new-instance v2, Lcom/foobnix/pdf/info/Clouds$2$1;

    invoke-direct {v2, p0}, Lcom/foobnix/pdf/info/Clouds$2$1;-><init>(Lcom/foobnix/pdf/info/Clouds$2;)V

    invoke-virtual {v1, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v1

    .line 539
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 541
    iget-object v0, p0, Lcom/foobnix/pdf/info/Clouds$2;->val$a:Landroid/app/Activity;

    new-instance v1, Lcom/foobnix/pdf/info/Clouds$2$2;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/Clouds$2$2;-><init>(Lcom/foobnix/pdf/info/Clouds$2;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
