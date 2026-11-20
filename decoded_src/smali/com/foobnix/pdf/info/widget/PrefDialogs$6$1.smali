.class Lcom/foobnix/pdf/info/widget/PrefDialogs$6$1;
.super Lcom/foobnix/pdf/search/view/AsyncProgressResultToastTask;
.source "PrefDialogs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/PrefDialogs$6;->onResultRecive(Ljava/lang/String;Landroid/app/Dialog;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/widget/PrefDialogs$6;

.field final synthetic val$result1:Ljava/lang/String;

.field final synthetic val$result2:Landroid/app/Dialog;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/widget/PrefDialogs$6;Landroid/content/Context;Ljava/lang/String;Landroid/app/Dialog;)V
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

    .line 186
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$6$1;->this$0:Lcom/foobnix/pdf/info/widget/PrefDialogs$6;

    iput-object p3, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$6$1;->val$result1:Ljava/lang/String;

    iput-object p4, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$6$1;->val$result2:Landroid/app/Dialog;

    invoke-direct {p0, p2}, Lcom/foobnix/pdf/search/view/AsyncProgressResultToastTask;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Object;)Ljava/lang/Boolean;
    .locals 3

    const/4 p1, 0x0

    .line 191
    :try_start_0
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$6$1;->val$result1:Ljava/lang/String;

    const-string v1, ".json"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$6$1;->val$result1:Ljava/lang/String;

    const-string v1, ".txt"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 193
    :cond_0
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$6$1;->val$result1:Ljava/lang/String;

    const-string v1, "-librera-backup.zip"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 194
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$6$1;->val$result1:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/foobnix/model/AppProfile;->SYNC_FOLDER_ROOT:Ljava/io/File;

    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/ExportConverter;->unZipFolder(Ljava/io/File;Ljava/io/File;)V

    goto :goto_1

    .line 196
    :cond_1
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    .line 192
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$6$1;->this$0:Lcom/foobnix/pdf/info/widget/PrefDialogs$6;

    iget-object v0, v0, Lcom/foobnix/pdf/info/widget/PrefDialogs$6;->val$activity:Landroidx/fragment/app/FragmentActivity;

    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$6$1;->val$result1:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/ExportConverter;->covertJSONtoNew(Landroid/content/Context;Ljava/io/File;)V

    :goto_1
    const/4 v0, 0x1

    .line 198
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception v0

    .line 200
    new-array v1, p1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 201
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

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

    .line 186
    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/widget/PrefDialogs$6$1;->doInBackground([Ljava/lang/Object;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method protected onPostExecute(Ljava/lang/Boolean;)V
    .locals 1

    .line 209
    invoke-super {p0, p1}, Lcom/foobnix/pdf/search/view/AsyncProgressResultToastTask;->onPostExecute(Ljava/lang/Boolean;)V

    .line 210
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$6$1;->val$result2:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    .line 211
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 212
    invoke-static {}, Lcom/foobnix/model/AppProfile;->clear()V

    .line 214
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$6$1;->this$0:Lcom/foobnix/pdf/info/widget/PrefDialogs$6;

    iget-object p1, p1, Lcom/foobnix/pdf/info/widget/PrefDialogs$6;->val$activity:Landroidx/fragment/app/FragmentActivity;

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentActivity;->finish()V

    .line 215
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$6$1;->this$0:Lcom/foobnix/pdf/info/widget/PrefDialogs$6;

    iget-object p1, p1, Lcom/foobnix/pdf/info/widget/PrefDialogs$6;->val$activity:Landroidx/fragment/app/FragmentActivity;

    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/sys/TempHolder;->currentTab:I

    invoke-static {p1, v0}, Lcom/foobnix/ui2/MainTabs2;->startActivity(Landroid/app/Activity;I)V

    :cond_0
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

    .line 186
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/widget/PrefDialogs$6$1;->onPostExecute(Ljava/lang/Boolean;)V

    return-void
.end method
