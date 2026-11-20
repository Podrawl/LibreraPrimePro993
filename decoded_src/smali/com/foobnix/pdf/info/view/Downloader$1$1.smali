.class Lcom/foobnix/pdf/info/view/Downloader$1$1;
.super Lcom/foobnix/pdf/search/view/AsyncProgressTask;
.source "Downloader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/Downloader$1;->run()V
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
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/Downloader$1;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/Downloader$1;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 36
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/Downloader$1$1;->this$0:Lcom/foobnix/pdf/info/view/Downloader$1;

    invoke-direct {p0}, Lcom/foobnix/pdf/search/view/AsyncProgressTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Object;)Ljava/lang/Boolean;
    .locals 2

    .line 46
    :try_start_0
    const-string p1, "Download file"

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/Downloader$1$1;->this$0:Lcom/foobnix/pdf/info/view/Downloader$1;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/Downloader$1;->val$meta:Lcom/foobnix/dao2/FileMeta;

    invoke-virtual {v0}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/Downloader$1$1;->this$0:Lcom/foobnix/pdf/info/view/Downloader$1;

    iget-object v1, v1, Lcom/foobnix/pdf/info/view/Downloader$1;->val$path:Ljava/lang/String;

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 47
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/Downloader$1$1;->this$0:Lcom/foobnix/pdf/info/view/Downloader$1;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/Downloader$1;->val$meta:Lcom/foobnix/dao2/FileMeta;

    invoke-virtual {v0}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/foobnix/pdf/info/Clouds;->cloud(Ljava/lang/String;)Lcom/cloudrail/si/interfaces/CloudStorage;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/Downloader$1$1;->this$0:Lcom/foobnix/pdf/info/view/Downloader$1;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/Downloader$1;->val$path:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/cloudrail/si/interfaces/CloudStorage;->download(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    .line 48
    new-instance v0, Ljava/io/FileOutputStream;

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/Downloader$1$1;->this$0:Lcom/foobnix/pdf/info/view/Downloader$1;

    iget-object v1, v1, Lcom/foobnix/pdf/info/view/Downloader$1;->val$fileCache:Ljava/io/File;

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 49
    invoke-static {p1, v0}, Lcom/foobnix/ext/Fb2Extractor;->zipCopy(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 50
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    const/4 p1, 0x1

    .line 51
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    const/4 v0, 0x0

    .line 53
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    const/4 p1, 0x0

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

    .line 36
    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/view/Downloader$1$1;->doInBackground([Ljava/lang/Object;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    .line 40
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/Downloader$1$1;->this$0:Lcom/foobnix/pdf/info/view/Downloader$1;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/Downloader$1;->val$a:Landroid/app/Activity;

    return-object v0
.end method

.method protected onPostExecute(Ljava/lang/Boolean;)V
    .locals 4

    .line 61
    invoke-super {p0, p1}, Lcom/foobnix/pdf/search/view/AsyncProgressTask;->onPostExecute(Ljava/lang/Object;)V

    if-nez p1, :cond_0

    .line 63
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/view/Downloader$1$1;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v0, Lcom/foobnix/pdf/info/R$string;->msg_unexpected_error:I

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 65
    :cond_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/Downloader$1$1;->this$0:Lcom/foobnix/pdf/info/view/Downloader$1;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/Downloader$1;->val$onFinish:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 66
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/Downloader$1$1;->this$0:Lcom/foobnix/pdf/info/view/Downloader$1;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/Downloader$1;->val$fileCache:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/foobnix/pdf/info/view/Downloader$1$1;->this$0:Lcom/foobnix/pdf/info/view/Downloader$1;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/Downloader$1;->val$fileCache:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-lez p1, :cond_1

    .line 67
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/Downloader$1$1;->this$0:Lcom/foobnix/pdf/info/view/Downloader$1;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/Downloader$1;->val$a:Landroid/app/Activity;

    new-instance v0, Lcom/foobnix/dao2/FileMeta;

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/Downloader$1$1;->this$0:Lcom/foobnix/pdf/info/view/Downloader$1;

    iget-object v1, v1, Lcom/foobnix/pdf/info/view/Downloader$1;->val$fileCache:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/foobnix/dao2/FileMeta;-><init>(Ljava/lang/String;)V

    invoke-static {p1, v0}, Lcom/foobnix/pdf/info/ExtUtils;->openFile(Landroid/app/Activity;Lcom/foobnix/dao2/FileMeta;)V

    :cond_1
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

    .line 36
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/view/Downloader$1$1;->onPostExecute(Ljava/lang/Boolean;)V

    return-void
.end method
