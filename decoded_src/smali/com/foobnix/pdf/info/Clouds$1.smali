.class Lcom/foobnix/pdf/info/Clouds$1;
.super Lcom/foobnix/pdf/search/view/AsyncProgressTask;
.source "Clouds.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/Clouds;->syncronizeAdd(Landroid/app/Activity;Ljava/io/File;Lcom/cloudrail/si/interfaces/CloudStorage;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/foobnix/pdf/search/view/AsyncProgressTask<",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/Clouds;

.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$cloud:Lcom/cloudrail/si/interfaces/CloudStorage;

.field final synthetic val$file:Ljava/io/File;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/Clouds;Landroid/app/Activity;Lcom/cloudrail/si/interfaces/CloudStorage;Ljava/io/File;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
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

    .line 412
    iput-object p1, p0, Lcom/foobnix/pdf/info/Clouds$1;->this$0:Lcom/foobnix/pdf/info/Clouds;

    iput-object p2, p0, Lcom/foobnix/pdf/info/Clouds$1;->val$a:Landroid/app/Activity;

    iput-object p3, p0, Lcom/foobnix/pdf/info/Clouds$1;->val$cloud:Lcom/cloudrail/si/interfaces/CloudStorage;

    iput-object p4, p0, Lcom/foobnix/pdf/info/Clouds$1;->val$file:Ljava/io/File;

    invoke-direct {p0}, Lcom/foobnix/pdf/search/view/AsyncProgressTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Object;)Ljava/lang/Boolean;
    .locals 8

    const-string p1, "upload File"

    const-string v0, "/Librera.Cloud/"

    const/4 v1, 0x0

    .line 422
    :try_start_0
    const-string v2, ""

    .line 423
    iget-object v3, p0, Lcom/foobnix/pdf/info/Clouds$1;->val$cloud:Lcom/cloudrail/si/interfaces/CloudStorage;

    instance-of v4, v3, Lcom/cloudrail/si/services/Dropbox;

    if-eqz v4, :cond_0

    .line 424
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v2

    iget-object v2, v2, Lcom/foobnix/pdf/info/model/BookCSS;->syncDropboxPath:Ljava/lang/String;

    goto :goto_0

    .line 425
    :cond_0
    instance-of v4, v3, Lcom/cloudrail/si/services/GoogleDrive;

    if-eqz v4, :cond_1

    .line 426
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v2

    iget-object v2, v2, Lcom/foobnix/pdf/info/model/BookCSS;->syncGdrivePath:Ljava/lang/String;

    goto :goto_0

    .line 427
    :cond_1
    instance-of v3, v3, Lcom/cloudrail/si/services/OneDrive;

    if-eqz v3, :cond_2

    .line 428
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v2

    iget-object v2, v2, Lcom/foobnix/pdf/info/model/BookCSS;->syncOneDrivePath:Ljava/lang/String;

    goto :goto_0

    .line 430
    :cond_2
    new-instance v3, Ljava/lang/IllegalArgumentException;

    const-string v4, "Invalid provider"

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 434
    :goto_0
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 435
    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .line 436
    new-instance v2, Ljava/io/File;

    iget-object v4, p0, Lcom/foobnix/pdf/info/Clouds$1;->val$file:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 437
    iget-object v3, p0, Lcom/foobnix/pdf/info/Clouds$1;->val$file:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 438
    iget-object v3, p0, Lcom/foobnix/pdf/info/Clouds$1;->val$file:Ljava/io/File;

    invoke-static {v3, v2}, Lcom/foobnix/ext/CacheZipUtils;->copyFile(Ljava/io/File;Ljava/io/File;)V

    .line 441
    :cond_3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/foobnix/pdf/info/Clouds$1;->val$file:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 443
    iget-object v0, p0, Lcom/foobnix/pdf/info/Clouds$1;->this$0:Lcom/foobnix/pdf/info/Clouds;

    iget-object v2, p0, Lcom/foobnix/pdf/info/Clouds$1;->val$cloud:Lcom/cloudrail/si/interfaces/CloudStorage;

    invoke-static {v0, v2}, Lcom/foobnix/pdf/info/Clouds;->-$$Nest$mcreateLibreraCloudFolder(Lcom/foobnix/pdf/info/Clouds;Lcom/cloudrail/si/interfaces/CloudStorage;)V

    .line 445
    new-instance v4, Ljava/io/FileInputStream;

    iget-object v0, p0, Lcom/foobnix/pdf/info/Clouds$1;->val$file:Ljava/io/File;

    invoke-direct {v4, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 446
    iget-object v2, p0, Lcom/foobnix/pdf/info/Clouds$1;->val$cloud:Lcom/cloudrail/si/interfaces/CloudStorage;

    iget-object v0, p0, Lcom/foobnix/pdf/info/Clouds$1;->val$file:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v5

    const/4 v7, 0x1

    invoke-virtual/range {v2 .. v7}, Lcom/cloudrail/si/interfaces/CloudStorage;->upload(Ljava/lang/String;Ljava/io/FileInputStream;JZ)V

    .line 447
    invoke-virtual {v4}, Ljava/io/FileInputStream;->close()V

    .line 448
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-array v0, v1, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    const/4 p1, 0x1

    .line 450
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception v0

    move-object p1, v0

    .line 452
    new-array v0, v1, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 455
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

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

    .line 412
    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/Clouds$1;->doInBackground([Ljava/lang/Object;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    .line 416
    iget-object v0, p0, Lcom/foobnix/pdf/info/Clouds$1;->val$a:Landroid/app/Activity;

    return-object v0
.end method

.method protected onPostExecute(Ljava/lang/Boolean;)V
    .locals 2

    .line 460
    invoke-super {p0, p1}, Lcom/foobnix/pdf/search/view/AsyncProgressTask;->onPostExecute(Ljava/lang/Object;)V

    .line 461
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 462
    iget-object p1, p0, Lcom/foobnix/pdf/info/Clouds$1;->val$a:Landroid/app/Activity;

    sget v1, Lcom/foobnix/pdf/info/R$string;->msg_unexpected_error:I

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 465
    :cond_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/Clouds$1;->val$a:Landroid/app/Activity;

    sget v1, Lcom/foobnix/pdf/info/R$string;->success:I

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 466
    iget-object p1, p0, Lcom/foobnix/pdf/info/Clouds$1;->val$a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/foobnix/pdf/info/Clouds;->runSync(Landroid/app/Activity;)V

    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 412
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/Clouds$1;->onPostExecute(Ljava/lang/Boolean;)V

    return-void
.end method
