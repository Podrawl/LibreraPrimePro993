.class Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$MyTask;
.super Lcom/foobnix/pdf/search/view/ProgressTask;
.source "MultyDocSearchDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/pdf/info/view/MultyDocSearchDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "MyTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/foobnix/pdf/search/view/ProgressTask<",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# instance fields
.field private a:Landroidx/fragment/app/FragmentActivity;

.field private isReqursiveSearch:Z

.field private isSearchInLibrary:Z

.field private updater1:Landroid/os/Handler;

.field private updater2:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Landroid/os/Handler;Landroid/os/Handler;Landroidx/fragment/app/FragmentActivity;ZZ)V
    .locals 1

    const/4 v0, 0x0

    .line 266
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/foobnix/pdf/search/view/ProgressTask;-><init>(Ljava/lang/Boolean;)V

    .line 267
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$MyTask;->updater1:Landroid/os/Handler;

    .line 268
    iput-object p2, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$MyTask;->updater2:Landroid/os/Handler;

    .line 269
    iput-object p3, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$MyTask;->a:Landroidx/fragment/app/FragmentActivity;

    .line 270
    iput-boolean p4, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$MyTask;->isReqursiveSearch:Z

    .line 271
    iput-boolean p5, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$MyTask;->isSearchInLibrary:Z

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    .line 278
    invoke-static {}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->get()Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;

    move-result-object p1

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->res:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 280
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 282
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$MyTask;->a:Landroidx/fragment/app/FragmentActivity;

    new-instance v1, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$MyTask$1;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$MyTask$1;-><init>(Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$MyTask;)V

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 290
    iget-boolean v0, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$MyTask;->isSearchInLibrary:Z

    if-eqz v0, :cond_0

    .line 291
    sget-object v0, Lcom/foobnix/ui2/fragment/SearchFragment2;->cacheItems:Ljava/util/List;

    if-eqz v0, :cond_2

    .line 292
    sget-object v0, Lcom/foobnix/ui2/fragment/SearchFragment2;->cacheItems:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_0

    .line 295
    :cond_0
    iget-boolean v0, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$MyTask;->isReqursiveSearch:Z

    if-eqz v0, :cond_1

    .line 296
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->get()Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->path:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/foobnix/pdf/info/ExtUtils;->seachExts:Ljava/util/List;

    invoke-static {p1, v0, v1}, Lcom/foobnix/pdf/info/io/SearchCore;->search(Ljava/util/List;Ljava/io/File;Ljava/util/List;)V

    goto :goto_0

    .line 298
    :cond_1
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->get()Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->path:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/foobnix/pdf/info/ExtUtils;->seachExts:Ljava/util/List;

    invoke-static {p1, v0, v1}, Lcom/foobnix/pdf/info/io/SearchCore;->searchSimple(Ljava/util/List;Ljava/io/File;Ljava/util/List;)V

    .line 302
    :cond_2
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    .line 304
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v1, 0x0

    move v2, v1

    :cond_3
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/foobnix/dao2/FileMeta;

    add-int/lit8 v2, v2, 0x1

    .line 308
    invoke-virtual {v3}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v3

    .line 309
    invoke-static {}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->get()Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;

    move-result-object v4

    iget-boolean v4, v4, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->isSearcingRun:Z

    const/4 v5, -0x1

    if-nez v4, :cond_4

    .line 310
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    .line 312
    :cond_4
    invoke-static {}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->get()Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array {v7, v8}, [Ljava/lang/Object;

    move-result-object v7

    const-string v8, "[%s/%s]"

    invoke-static {v8, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v4, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->currentDoc:Ljava/lang/String;

    .line 313
    invoke-static {}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->get()Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;

    move-result-object v4

    iget-object v4, v4, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->text:Ljava/lang/String;

    iget-object v6, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$MyTask;->updater1:Landroid/os/Handler;

    invoke-static {v3, v4, v6}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog;->searchInThePDF(Ljava/lang/String;Ljava/lang/String;Landroid/os/Handler;)I

    move-result v4

    if-eq v4, v5, :cond_3

    .line 316
    iget-object v5, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$MyTask;->a:Landroidx/fragment/app/FragmentActivity;

    new-instance v6, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$MyTask$2;

    invoke-direct {v6, p0, v3, v4}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$MyTask$2;-><init>(Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$MyTask;Ljava/lang/String;I)V

    invoke-virtual {v5, v6}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 324
    iget-object v3, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$MyTask;->updater2:Landroid/os/Handler;

    invoke-virtual {v3, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    goto :goto_1

    .line 327
    :cond_5
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$MyTask;->updater2:Landroid/os/Handler;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 328
    invoke-static {}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->get()Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;

    move-result-object p1

    iput-boolean v1, p1, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->isSearcingRun:Z

    .line 330
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$MyTask;->a:Landroidx/fragment/app/FragmentActivity;

    new-instance v0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$MyTask$3;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$MyTask$3;-><init>(Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$MyTask;)V

    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    .line 257
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$MyTask;->a:Landroidx/fragment/app/FragmentActivity;

    return-object v0
.end method
