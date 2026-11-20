.class Lcom/foobnix/zipmanager/ZipDialog$5;
.super Lcom/foobnix/pdf/search/view/AsyncProgressTask;
.source "ZipDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/zipmanager/ZipDialog;->extractAsyncProccess(Landroid/app/Activity;Ljava/lang/String;Ljava/io/File;Ljava/lang/Runnable;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/foobnix/pdf/search/view/AsyncProgressTask<",
        "Ljava/io/File;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$file:Ljava/io/File;

.field final synthetic val$name:Ljava/lang/String;

.field final synthetic val$onDismiss:Ljava/lang/Runnable;

.field final synthetic val$single:Z


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;Ljava/io/File;ZLjava/lang/Runnable;)V
    .locals 0

    .line 141
    iput-object p1, p0, Lcom/foobnix/zipmanager/ZipDialog$5;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/foobnix/zipmanager/ZipDialog$5;->val$name:Ljava/lang/String;

    iput-object p3, p0, Lcom/foobnix/zipmanager/ZipDialog$5;->val$file:Ljava/io/File;

    iput-boolean p4, p0, Lcom/foobnix/zipmanager/ZipDialog$5;->val$single:Z

    iput-object p5, p0, Lcom/foobnix/zipmanager/ZipDialog$5;->val$onDismiss:Ljava/lang/Runnable;

    invoke-direct {p0}, Lcom/foobnix/pdf/search/view/AsyncProgressTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Object;)Ljava/io/File;
    .locals 3

    .line 149
    iget-object p1, p0, Lcom/foobnix/zipmanager/ZipDialog$5;->val$a:Landroid/app/Activity;

    iget-object v0, p0, Lcom/foobnix/zipmanager/ZipDialog$5;->val$name:Ljava/lang/String;

    iget-object v1, p0, Lcom/foobnix/zipmanager/ZipDialog$5;->val$file:Ljava/io/File;

    iget-boolean v2, p0, Lcom/foobnix/zipmanager/ZipDialog$5;->val$single:Z

    invoke-static {p1, v0, v1, v2}, Lcom/foobnix/zipmanager/ZipDialog;->extractFile(Landroid/app/Activity;Ljava/lang/String;Ljava/io/File;Z)Ljava/io/File;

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

    .line 141
    invoke-virtual {p0, p1}, Lcom/foobnix/zipmanager/ZipDialog$5;->doInBackground([Ljava/lang/Object;)Ljava/io/File;

    move-result-object p1

    return-object p1
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    .line 144
    iget-object v0, p0, Lcom/foobnix/zipmanager/ZipDialog$5;->val$a:Landroid/app/Activity;

    return-object v0
.end method

.method protected onPostExecute(Ljava/io/File;)V
    .locals 2

    .line 155
    invoke-super {p0, p1}, Lcom/foobnix/pdf/search/view/AsyncProgressTask;->onPostExecute(Ljava/lang/Object;)V

    if-nez p1, :cond_0

    .line 157
    iget-object p1, p0, Lcom/foobnix/zipmanager/ZipDialog$5;->val$a:Landroid/app/Activity;

    sget v0, Lcom/foobnix/pdf/info/R$string;->msg_unexpected_error:I

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 160
    :cond_0
    iget-object v0, p0, Lcom/foobnix/zipmanager/ZipDialog$5;->val$onDismiss:Ljava/lang/Runnable;

    if-eqz v0, :cond_1

    .line 161
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 163
    :cond_1
    invoke-static {p1}, Lcom/foobnix/pdf/info/ExtUtils;->isNotSupportedFile(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 164
    iget-object v0, p0, Lcom/foobnix/zipmanager/ZipDialog$5;->val$a:Landroid/app/Activity;

    invoke-static {v0, p1}, Lcom/foobnix/pdf/info/ExtUtils;->openWith(Landroid/content/Context;Ljava/io/File;)V

    return-void

    .line 166
    :cond_2
    iget-object v0, p0, Lcom/foobnix/zipmanager/ZipDialog$5;->val$a:Landroid/app/Activity;

    invoke-static {v0, p1}, Lcom/foobnix/pdf/info/ExtUtils;->showDocumentWithoutDialog2(Landroid/content/Context;Ljava/io/File;)Z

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

    .line 141
    check-cast p1, Ljava/io/File;

    invoke-virtual {p0, p1}, Lcom/foobnix/zipmanager/ZipDialog$5;->onPostExecute(Ljava/io/File;)V

    return-void
.end method
