.class Lcom/foobnix/pdf/info/widget/FileInformationDialog$24$1;
.super Lcom/foobnix/pdf/search/view/AsyncProgressResultToastTask;
.source "FileInformationDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/FileInformationDialog$24;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/widget/FileInformationDialog$24;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/widget/FileInformationDialog$24;Landroid/content/Context;)V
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

    .line 650
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$24$1;->this$0:Lcom/foobnix/pdf/info/widget/FileInformationDialog$24;

    invoke-direct {p0, p2}, Lcom/foobnix/pdf/search/view/AsyncProgressResultToastTask;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Object;)Ljava/lang/Boolean;
    .locals 2

    .line 654
    :try_start_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$24$1;->this$0:Lcom/foobnix/pdf/info/widget/FileInformationDialog$24;

    iget-object p1, p1, Lcom/foobnix/pdf/info/widget/FileInformationDialog$24;->val$file:Ljava/io/File;

    invoke-static {p1}, Lcom/foobnix/drive/GFile;->deleteRemoteFile(Ljava/io/File;)Z

    .line 655
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$24$1;->this$0:Lcom/foobnix/pdf/info/widget/FileInformationDialog$24;

    iget-object p1, p1, Lcom/foobnix/pdf/info/widget/FileInformationDialog$24;->val$a:Landroid/app/Activity;

    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$24$1;->this$0:Lcom/foobnix/pdf/info/widget/FileInformationDialog$24;

    iget-object v0, v0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$24;->val$onDeleteAction:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    .line 661
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :catch_0
    move-exception p1

    const/4 v0, 0x0

    .line 658
    new-array v1, v0, [Ljava/lang/Object;

    invoke-static {p1, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 659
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

    .line 650
    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/widget/FileInformationDialog$24$1;->doInBackground([Ljava/lang/Object;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
