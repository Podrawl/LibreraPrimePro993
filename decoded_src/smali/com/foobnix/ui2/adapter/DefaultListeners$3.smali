.class Lcom/foobnix/ui2/adapter/DefaultListeners$3;
.super Lcom/foobnix/pdf/search/view/AsyncProgressTask;
.source "DefaultListeners.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/adapter/DefaultListeners;->removeSyncFile(Landroid/app/Activity;Lcom/foobnix/ui2/adapter/FileMetaAdapter;Lcom/foobnix/dao2/FileMeta;)V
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

    .line 293
    iput-object p1, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$3;->val$a:Landroid/app/Activity;

    iput-object p2, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$3;->val$result:Lcom/foobnix/dao2/FileMeta;

    iput-object p3, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$3;->val$searchAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-direct {p0}, Lcom/foobnix/pdf/search/view/AsyncProgressTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Object;)Ljava/lang/Boolean;
    .locals 2

    const-string p1, "/Librera.Cloud/"

    .line 301
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$3;->val$result:Lcom/foobnix/dao2/FileMeta;

    invoke-virtual {p1}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/foobnix/pdf/info/ExtUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 302
    const-string v0, "delete dropbox"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 303
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/pdf/info/Clouds;->dropbox:Lcom/cloudrail/si/interfaces/CloudStorage;

    invoke-virtual {v0, p1}, Lcom/cloudrail/si/interfaces/CloudStorage;->exists(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 304
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    .line 306
    :cond_0
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/pdf/info/Clouds;->dropbox:Lcom/cloudrail/si/interfaces/CloudStorage;

    invoke-virtual {v0, p1}, Lcom/cloudrail/si/interfaces/CloudStorage;->delete(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 311
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :catch_0
    move-exception p1

    const/4 v0, 0x0

    .line 308
    new-array v1, v0, [Ljava/lang/Object;

    invoke-static {p1, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 309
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

    .line 293
    invoke-virtual {p0, p1}, Lcom/foobnix/ui2/adapter/DefaultListeners$3;->doInBackground([Ljava/lang/Object;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    .line 296
    iget-object v0, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$3;->val$a:Landroid/app/Activity;

    return-object v0
.end method

.method protected onPostExecute(Ljava/lang/Boolean;)V
    .locals 2

    .line 315
    invoke-super {p0, p1}, Lcom/foobnix/pdf/search/view/AsyncProgressTask;->onPostExecute(Ljava/lang/Object;)V

    .line 316
    const-string v0, "Delete status"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    const/4 v0, 0x1

    if-eqz p1, :cond_1

    .line 317
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-ne p1, v0, :cond_1

    .line 319
    sget p1, Lcom/foobnix/sys/TempHolder;->listHash:I

    add-int/2addr p1, v0

    sput p1, Lcom/foobnix/sys/TempHolder;->listHash:I

    .line 320
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$3;->val$result:Lcom/foobnix/dao2/FileMeta;

    .line 321
    invoke-virtual {p1, v0}, Lcom/foobnix/ui2/AppDB;->delete(Lcom/foobnix/dao2/FileMeta;)V

    .line 322
    iget-object p1, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$3;->val$searchAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-virtual {p1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->getItemsList()Ljava/util/List;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$3;->val$result:Lcom/foobnix/dao2/FileMeta;

    .line 323
    invoke-interface {p1, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 324
    iget-object p1, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$3;->val$searchAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-virtual {p1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->notifyDataSetChanged()V

    .line 326
    new-instance p1, Ljava/io/File;

    iget-object v0, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$3;->val$result:Lcom/foobnix/dao2/FileMeta;

    invoke-virtual {v0}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 328
    iget-object p1, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$3;->val$result:Lcom/foobnix/dao2/FileMeta;

    invoke-virtual {p1}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/foobnix/pdf/info/Clouds;->getCacheFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 329
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 331
    new-instance v0, Lcom/foobnix/dao2/FileMeta;

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/foobnix/dao2/FileMeta;-><init>(Ljava/lang/String;)V

    .line 332
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object p1

    .line 333
    invoke-virtual {p1, v0}, Lcom/foobnix/ui2/AppDB;->delete(Lcom/foobnix/dao2/FileMeta;)V

    .line 334
    iget-object p1, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$3;->val$searchAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-virtual {p1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->getItemsList()Ljava/util/List;

    move-result-object p1

    .line 335
    invoke-interface {p1, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    :cond_0
    return-void

    .line 339
    :cond_1
    iget-object p1, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$3;->val$a:Landroid/app/Activity;

    sget v1, Lcom/foobnix/pdf/info/R$string;->can_t_delete_file:I

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    .line 340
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

    .line 293
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/foobnix/ui2/adapter/DefaultListeners$3;->onPostExecute(Ljava/lang/Boolean;)V

    return-void
.end method
