.class Lcom/foobnix/ui2/adapter/DefaultListeners$4;
.super Lcom/foobnix/pdf/search/view/AsyncProgressTask;
.source "DefaultListeners.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/adapter/DefaultListeners;->removeCloudFile(Landroid/app/Activity;Lcom/foobnix/ui2/adapter/FileMetaAdapter;Lcom/foobnix/dao2/FileMeta;)V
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
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$result:Lcom/foobnix/dao2/FileMeta;

.field final synthetic val$searchAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;


# direct methods
.method constructor <init>(Landroid/app/Activity;Lcom/foobnix/dao2/FileMeta;Lcom/foobnix/ui2/adapter/FileMetaAdapter;)V
    .locals 0

    .line 350
    iput-object p1, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$4;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$4;->val$result:Lcom/foobnix/dao2/FileMeta;

    iput-object p3, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$4;->val$searchAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-direct {p0}, Lcom/foobnix/pdf/search/view/AsyncProgressTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Object;)Ljava/lang/Boolean;
    .locals 2

    .line 358
    :try_start_0
    iget-object p1, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$4;->val$result:Lcom/foobnix/dao2/FileMeta;

    invoke-virtual {p1}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/foobnix/pdf/info/Clouds;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 359
    const-string v0, "Delete file"

    iget-object v1, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$4;->val$result:Lcom/foobnix/dao2/FileMeta;

    invoke-virtual {v1}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1, p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 360
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$4;->val$result:Lcom/foobnix/dao2/FileMeta;

    .line 361
    invoke-virtual {v1}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/Clouds;->cloud(Ljava/lang/String;)Lcom/cloudrail/si/interfaces/CloudStorage;

    move-result-object v0

    .line 362
    invoke-virtual {v0, p1}, Lcom/cloudrail/si/interfaces/CloudStorage;->delete(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    .line 367
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :catch_0
    move-exception p1

    const/4 v0, 0x0

    .line 364
    new-array v1, v0, [Ljava/lang/Object;

    invoke-static {p1, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 365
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

    .line 350
    invoke-virtual {p0, p1}, Lcom/foobnix/ui2/adapter/DefaultListeners$4;->doInBackground([Ljava/lang/Object;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    .line 353
    iget-object v0, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$4;->val$a:Landroid/app/Activity;

    return-object v0
.end method

.method protected onPostExecute(Ljava/lang/Boolean;)V
    .locals 2

    .line 371
    invoke-super {p0, p1}, Lcom/foobnix/pdf/search/view/AsyncProgressTask;->onPostExecute(Ljava/lang/Object;)V

    .line 372
    const-string v0, "Delete status"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    const/4 v0, 0x1

    if-eqz p1, :cond_1

    .line 373
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-ne p1, v0, :cond_1

    .line 375
    sget p1, Lcom/foobnix/sys/TempHolder;->listHash:I

    add-int/2addr p1, v0

    sput p1, Lcom/foobnix/sys/TempHolder;->listHash:I

    .line 376
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$4;->val$result:Lcom/foobnix/dao2/FileMeta;

    .line 377
    invoke-virtual {p1, v0}, Lcom/foobnix/ui2/AppDB;->delete(Lcom/foobnix/dao2/FileMeta;)V

    .line 378
    iget-object p1, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$4;->val$searchAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-virtual {p1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->getItemsList()Ljava/util/List;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$4;->val$result:Lcom/foobnix/dao2/FileMeta;

    .line 379
    invoke-interface {p1, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 380
    iget-object p1, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$4;->val$searchAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-virtual {p1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->notifyDataSetChanged()V

    .line 382
    iget-object p1, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$4;->val$result:Lcom/foobnix/dao2/FileMeta;

    invoke-virtual {p1}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/foobnix/pdf/info/Clouds;->getCacheFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 384
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 386
    new-instance v0, Lcom/foobnix/dao2/FileMeta;

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/foobnix/dao2/FileMeta;-><init>(Ljava/lang/String;)V

    .line 387
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object p1

    .line 388
    invoke-virtual {p1, v0}, Lcom/foobnix/ui2/AppDB;->delete(Lcom/foobnix/dao2/FileMeta;)V

    .line 389
    iget-object p1, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$4;->val$searchAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-virtual {p1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->getItemsList()Ljava/util/List;

    move-result-object p1

    .line 390
    invoke-interface {p1, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 393
    :cond_0
    iget-object p1, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$4;->val$a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/foobnix/pdf/info/Clouds;->runSync(Landroid/app/Activity;)V

    return-void

    .line 395
    :cond_1
    iget-object p1, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$4;->val$a:Landroid/app/Activity;

    sget v1, Lcom/foobnix/pdf/info/R$string;->can_t_delete_file:I

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    .line 396
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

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

    .line 350
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/foobnix/ui2/adapter/DefaultListeners$4;->onPostExecute(Ljava/lang/Boolean;)V

    return-void
.end method
