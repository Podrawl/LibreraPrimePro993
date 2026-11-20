.class Lcom/foobnix/pdf/info/Clouds$4;
.super Ljava/lang/Thread;
.source "Clouds.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/Clouds;->loginToGoogleDrive(Landroid/app/Activity;Ljava/lang/Runnable;)V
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

    .line 598
    iput-object p1, p0, Lcom/foobnix/pdf/info/Clouds$4;->this$0:Lcom/foobnix/pdf/info/Clouds;

    iput-object p3, p0, Lcom/foobnix/pdf/info/Clouds$4;->val$a:Landroid/app/Activity;

    iput-object p4, p0, Lcom/foobnix/pdf/info/Clouds$4;->val$success:Ljava/lang/Runnable;

    invoke-direct {p0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 602
    :try_start_0
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/Clouds;->isGoogleDrive()Z

    move-result v0

    if-nez v0, :cond_0

    .line 603
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/pdf/info/Clouds;->googleDrive:Lcom/cloudrail/si/interfaces/CloudStorage;

    const-string v1, "[{}]"

    invoke-virtual {v0, v1}, Lcom/cloudrail/si/interfaces/CloudStorage;->loadAsString(Ljava/lang/String;)V

    .line 604
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/pdf/info/Clouds;->googleDrive:Lcom/cloudrail/si/interfaces/CloudStorage;

    invoke-virtual {v0}, Lcom/cloudrail/si/interfaces/CloudStorage;->login()V

    .line 606
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v0

    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/pdf/info/Clouds;->googleDrive:Lcom/cloudrail/si/interfaces/CloudStorage;

    invoke-virtual {v1}, Lcom/cloudrail/si/interfaces/CloudStorage;->saveAsString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/foobnix/pdf/info/Clouds;->googleDriveToken:Ljava/lang/String;

    .line 607
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v0

    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/pdf/info/Clouds;->googleDrive:Lcom/cloudrail/si/interfaces/CloudStorage;

    invoke-virtual {v1}, Lcom/cloudrail/si/interfaces/CloudStorage;->getUserLogin()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/foobnix/pdf/info/Clouds;->googleDriveInfo:Ljava/lang/String;

    .line 608
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/Clouds;->save()V

    .line 609
    iget-object v0, p0, Lcom/foobnix/pdf/info/Clouds$4;->this$0:Lcom/foobnix/pdf/info/Clouds;

    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/pdf/info/Clouds;->googleDrive:Lcom/cloudrail/si/interfaces/CloudStorage;

    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/Clouds;->-$$Nest$mcreateLibreraCloudFolder(Lcom/foobnix/pdf/info/Clouds;Lcom/cloudrail/si/interfaces/CloudStorage;)V

    .line 610
    iget-object v0, p0, Lcom/foobnix/pdf/info/Clouds$4;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Lcom/foobnix/pdf/info/Clouds;->runSync(Landroid/app/Activity;)V

    .line 613
    :cond_0
    iget-object v0, p0, Lcom/foobnix/pdf/info/Clouds$4;->val$a:Landroid/app/Activity;

    new-instance v1, Lcom/foobnix/pdf/info/Clouds$4$1;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/Clouds$4$1;-><init>(Lcom/foobnix/pdf/info/Clouds$4;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 623
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 624
    iget-object v0, p0, Lcom/foobnix/pdf/info/Clouds$4;->val$a:Landroid/app/Activity;

    new-instance v1, Lcom/foobnix/pdf/info/Clouds$4$2;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/Clouds$4$2;-><init>(Lcom/foobnix/pdf/info/Clouds$4;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
