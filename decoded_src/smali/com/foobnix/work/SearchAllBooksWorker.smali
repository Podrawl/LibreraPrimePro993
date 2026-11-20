.class public Lcom/foobnix/work/SearchAllBooksWorker;
.super Lcom/foobnix/work/MessageWorker;
.source "SearchAllBooksWorker.java"


# instance fields
.field handler:Landroid/os/Handler;

.field itemsMeta:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;"
        }
    .end annotation
.end field

.field refreshTimer:Ljava/lang/Runnable;

.field timer:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroidx/work/WorkerParameters;)V
    .locals 0

    .line 52
    invoke-direct {p0, p1, p2}, Lcom/foobnix/work/MessageWorker;-><init>(Landroid/content/Context;Landroidx/work/WorkerParameters;)V

    .line 270
    new-instance p1, Lcom/foobnix/work/SearchAllBooksWorker$2;

    invoke-direct {p1, p0}, Lcom/foobnix/work/SearchAllBooksWorker$2;-><init>(Lcom/foobnix/work/SearchAllBooksWorker;)V

    iput-object p1, p0, Lcom/foobnix/work/SearchAllBooksWorker;->timer:Ljava/lang/Runnable;

    .line 281
    new-instance p1, Lcom/foobnix/work/SearchAllBooksWorker$3;

    invoke-direct {p1, p0}, Lcom/foobnix/work/SearchAllBooksWorker$3;-><init>(Lcom/foobnix/work/SearchAllBooksWorker;)V

    iput-object p1, p0, Lcom/foobnix/work/SearchAllBooksWorker;->refreshTimer:Ljava/lang/Runnable;

    .line 53
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/foobnix/work/SearchAllBooksWorker;->handler:Landroid/os/Handler;

    return-void
.end method

.method public static run(Landroid/content/Context;)V
    .locals 3

    .line 60
    new-instance v0, Landroidx/work/OneTimeWorkRequest$Builder;

    const-class v1, Lcom/foobnix/work/SearchAllBooksWorker;

    invoke-direct {v0, v1}, Landroidx/work/OneTimeWorkRequest$Builder;-><init>(Ljava/lang/Class;)V

    .line 61
    invoke-virtual {v0}, Landroidx/work/OneTimeWorkRequest$Builder;->build()Landroidx/work/WorkRequest;

    move-result-object v0

    check-cast v0, Landroidx/work/OneTimeWorkRequest;

    .line 63
    invoke-static {p0}, Landroidx/work/WorkManager;->getInstance(Landroid/content/Context;)Landroidx/work/WorkManager;

    move-result-object p0

    const-string v1, "search"

    sget-object v2, Lcom/foobnix/pdf/info/AppsConfig;->WORKER_POLICY:Landroidx/work/ExistingWorkPolicy;

    .line 64
    invoke-virtual {p0, v1, v2, v0}, Landroidx/work/WorkManager;->enqueueUniqueWork(Ljava/lang/String;Landroidx/work/ExistingWorkPolicy;Landroidx/work/OneTimeWorkRequest;)Landroidx/work/Operation;

    return-void
.end method


# virtual methods
.method public bridge synthetic doWork()Landroidx/work/ListenableWorker$Result;
    .locals 1

    .line 46
    invoke-super {p0}, Lcom/foobnix/work/MessageWorker;->doWork()Landroidx/work/ListenableWorker$Result;

    move-result-object v0

    return-object v0
.end method

.method public doWorkInner()Z
    .locals 15

    .line 69
    const-string v0, "SearchAllBooksWorker"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v1

    const-string/jumbo v2, "worker-starts"

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 70
    invoke-static {}, Lcom/foobnix/model/AppProfile;->getCurrent()Ljava/lang/String;

    move-result-object v1

    .line 71
    invoke-static {}, Lcom/foobnix/pdf/info/Prefs;->get()Lcom/foobnix/pdf/info/Prefs;

    move-result-object v2

    const/4 v3, 0x0

    .line 149
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    .line 71
    invoke-virtual {v2, v1, v3}, Lcom/foobnix/pdf/info/Prefs;->put(Ljava/lang/String;I)V

    const/4 v2, 0x0

    .line 73
    :try_start_0
    invoke-static {}, Lcom/foobnix/model/Tags2;->migration()V

    .line 74
    new-instance v5, Ljava/util/LinkedList;

    invoke-direct {v5}, Ljava/util/LinkedList;-><init>()V

    iput-object v5, p0, Lcom/foobnix/work/SearchAllBooksWorker;->itemsMeta:Ljava/util/List;

    .line 76
    invoke-virtual {p0}, Lcom/foobnix/work/SearchAllBooksWorker;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Lcom/foobnix/model/AppProfile;->init(Landroid/content/Context;)V

    .line 78
    invoke-static {}, Lcom/foobnix/sys/ImageExtractor;->clearErrors()V

    .line 79
    invoke-static {}, Lcom/foobnix/pdf/info/IMG;->clearDiscCache()V

    .line 81
    iget-object v5, p0, Lcom/foobnix/work/SearchAllBooksWorker;->handler:Landroid/os/Handler;

    new-instance v6, Lcom/foobnix/work/SearchAllBooksWorker$1;

    invoke-direct {v6, p0}, Lcom/foobnix/work/SearchAllBooksWorker$1;-><init>(Lcom/foobnix/work/SearchAllBooksWorker;)V

    invoke-virtual {v5, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 89
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v5

    invoke-virtual {v5}, Lcom/foobnix/ui2/AppDB;->deleteAllData()V

    .line 92
    iget-object v5, p0, Lcom/foobnix/work/SearchAllBooksWorker;->itemsMeta:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->clear()V

    .line 94
    iget-object v5, p0, Lcom/foobnix/work/SearchAllBooksWorker;->handler:Landroid/os/Handler;

    iget-object v6, p0, Lcom/foobnix/work/SearchAllBooksWorker;->timer:Ljava/lang/Runnable;

    invoke-virtual {v5, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 95
    const-string v5, "searchPaths-all"

    const/4 v6, 0x3

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v7

    iget-object v7, v7, Lcom/foobnix/pdf/info/model/BookCSS;->searchPathsJson:Ljava/lang/String;

    filled-new-array {v5, v6, v7}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 96
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v5

    iget-object v5, v5, Lcom/foobnix/pdf/info/model/BookCSS;->searchPathsJson:Ljava/lang/String;

    invoke-static {v5}, Lcom/foobnix/android/utils/JsonDB;->get(Ljava/lang/String;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    if-eqz v6, :cond_0

    .line 98
    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 99
    invoke-virtual {v7}, Ljava/io/File;->isDirectory()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 100
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Search in: "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v7}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-array v8, v3, [Ljava/lang/Object;

    invoke-static {v6, v8}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 101
    iget-object v6, p0, Lcom/foobnix/work/SearchAllBooksWorker;->itemsMeta:Ljava/util/List;

    sget-object v8, Lcom/foobnix/pdf/info/ExtUtils;->seachExts:Ljava/util/List;

    invoke-static {v6, v7, v8}, Lcom/foobnix/pdf/info/io/SearchCore;->search(Ljava/util/List;Ljava/io/File;Ljava/util/List;)V

    .line 102
    invoke-virtual {p0}, Lcom/foobnix/work/SearchAllBooksWorker;->isStopped()Z

    move-result v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v6, :cond_0

    .line 243
    :goto_0
    invoke-static {}, Lcom/foobnix/pdf/info/Prefs;->get()Lcom/foobnix/pdf/info/Prefs;

    move-result-object v0

    invoke-virtual {v0, v1, v3}, Lcom/foobnix/pdf/info/Prefs;->remove(Ljava/lang/String;I)V

    .line 244
    iget-object v0, p0, Lcom/foobnix/work/SearchAllBooksWorker;->handler:Landroid/os/Handler;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    return v3

    .line 108
    :cond_1
    :try_start_1
    iget-object v5, p0, Lcom/foobnix/work/SearchAllBooksWorker;->itemsMeta:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 109
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v5

    invoke-virtual {p0}, Lcom/foobnix/work/SearchAllBooksWorker;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/foobnix/model/AppSP;->getTempDownloadBooks(Landroid/content/Context;)Ljava/io/File;

    move-result-object v5

    .line 110
    invoke-virtual {v5}, Ljava/io/File;->mkdirs()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 113
    :try_start_2
    invoke-virtual {p0}, Lcom/foobnix/work/SearchAllBooksWorker;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v6

    const-string v7, "books"

    invoke-virtual {v6, v7}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    .line 114
    array-length v7, v6

    move v8, v3

    :goto_1
    if-ge v8, v7, :cond_2

    aget-object v9, v6, v8

    .line 115
    new-instance v10, Ljava/io/File;

    invoke-direct {v10, v5, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 116
    new-instance v11, Ljava/io/FileOutputStream;

    invoke-direct {v11, v10}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 117
    invoke-virtual {p0}, Lcom/foobnix/work/SearchAllBooksWorker;->getApplicationContext()Landroid/content/Context;

    move-result-object v12

    invoke-virtual {v12}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v12

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "books/"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v12

    invoke-static {v12, v11}, Lcom/foobnix/mobi/parser/IOUtils;->copyClose(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 118
    const-string v11, "copyBook"

    filled-new-array {v9, v10}, [Ljava/lang/Object;

    move-result-object v9

    invoke-static {v11, v9}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :catch_0
    move-exception v6

    .line 121
    :try_start_3
    new-array v7, v3, [Ljava/lang/Object;

    invoke-static {v6, v7}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 124
    :cond_2
    iget-object v6, p0, Lcom/foobnix/work/SearchAllBooksWorker;->itemsMeta:Ljava/util/List;

    sget-object v7, Lcom/foobnix/pdf/info/ExtUtils;->seachExts:Ljava/util/List;

    invoke-static {v6, v5, v7}, Lcom/foobnix/pdf/info/io/SearchCore;->search(Ljava/util/List;Ljava/io/File;Ljava/util/List;)V

    .line 127
    :cond_3
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v5

    iget-boolean v5, v5, Lcom/foobnix/model/AppState;->isExperimental:Z

    if-eqz v5, :cond_4

    .line 128
    iget-object v5, p0, Lcom/foobnix/work/SearchAllBooksWorker;->itemsMeta:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_4

    .line 129
    sget-object v5, Lcom/foobnix/model/AppProfile;->DOWNLOADS_DIR:Ljava/io/File;

    .line 130
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v6

    invoke-virtual {v5}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/foobnix/pdf/info/model/BookCSS$$ExternalSyntheticBackport0;->m(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    invoke-static {v5}, Lcom/foobnix/android/utils/JsonDB;->set(Ljava/util/List;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v6, Lcom/foobnix/pdf/info/model/BookCSS;->searchPathsJson:Ljava/lang/String;

    .line 131
    iget-object v5, p0, Lcom/foobnix/work/SearchAllBooksWorker;->itemsMeta:Ljava/util/List;

    sget-object v6, Lcom/foobnix/model/AppProfile;->DOWNLOADS_DIR:Ljava/io/File;

    sget-object v7, Lcom/foobnix/pdf/info/ExtUtils;->seachExts:Ljava/util/List;

    invoke-static {v5, v6, v7}, Lcom/foobnix/pdf/info/io/SearchCore;->search(Ljava/util/List;Ljava/io/File;Ljava/util/List;)V

    .line 132
    const-string v5, "Files-emtpy"

    const-string v6, "DOWNLOADS_DIR"

    filled-new-array {v5, v6}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 137
    :cond_4
    iget-object v0, p0, Lcom/foobnix/work/SearchAllBooksWorker;->itemsMeta:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/foobnix/dao2/FileMeta;

    .line 138
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/foobnix/dao2/FileMeta;->setIsSearchBook(Ljava/lang/Boolean;)V

    goto :goto_2

    .line 141
    :cond_5
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/model/AppData;->getAllExcluded()Ljava/util/List;

    move-result-object v0

    .line 143
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isListNotEmpty(Ljava/util/Collection;)Z

    move-result v5

    if-eqz v5, :cond_8

    .line 144
    iget-object v5, p0, Lcom/foobnix/work/SearchAllBooksWorker;->itemsMeta:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_6
    :goto_3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_8

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/foobnix/dao2/FileMeta;

    .line 145
    invoke-virtual {p0}, Lcom/foobnix/work/SearchAllBooksWorker;->isStopped()Z

    move-result v8

    if-eqz v8, :cond_7

    goto/16 :goto_0

    .line 148
    :cond_7
    invoke-virtual {v7}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/foobnix/model/SimpleMeta;->SyncSimpleMeta(Ljava/lang/String;)Lcom/foobnix/model/SimpleMeta;

    move-result-object v8

    invoke-interface {v0, v8}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_6

    .line 149
    invoke-virtual {v7, v4}, Lcom/foobnix/dao2/FileMeta;->setIsSearchBook(Ljava/lang/Boolean;)V

    goto :goto_3

    .line 154
    :cond_8
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/model/AppData;->getAllSyncBooks()Ljava/util/List;

    move-result-object v0

    .line 155
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isListNotEmpty(Ljava/util/Collection;)Z

    move-result v5

    if-eqz v5, :cond_c

    .line 156
    iget-object v5, p0, Lcom/foobnix/work/SearchAllBooksWorker;->itemsMeta:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_9
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_c

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/foobnix/dao2/FileMeta;

    .line 157
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_a
    :goto_4
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_9

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/foobnix/dao2/FileMeta;

    .line 158
    invoke-virtual {p0}, Lcom/foobnix/work/SearchAllBooksWorker;->isStopped()Z

    move-result v10

    if-eqz v10, :cond_b

    goto/16 :goto_0

    .line 161
    :cond_b
    invoke-virtual {v7}, Lcom/foobnix/dao2/FileMeta;->getTitle()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9}, Lcom/foobnix/dao2/FileMeta;->getTitle()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_a

    invoke-virtual {v7}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_a

    .line 162
    invoke-virtual {v7, v4}, Lcom/foobnix/dao2/FileMeta;->setIsSearchBook(Ljava/lang/Boolean;)V

    .line 163
    const-string v9, "Worker"

    const-string v10, "remove-dublicate"

    invoke-virtual {v7}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v11

    filled-new-array {v10, v11}, [Ljava/lang/Object;

    move-result-object v10

    invoke-static {v9, v10}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    goto :goto_4

    .line 171
    :cond_c
    iget-object v0, p0, Lcom/foobnix/work/SearchAllBooksWorker;->itemsMeta:Ljava/util/List;

    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object v4

    invoke-virtual {v4, v3}, Lcom/foobnix/model/AppData;->getAllFavoriteFiles(Z)Ljava/util/List;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 172
    iget-object v0, p0, Lcom/foobnix/work/SearchAllBooksWorker;->itemsMeta:Ljava/util/List;

    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object v4

    invoke-virtual {v4}, Lcom/foobnix/model/AppData;->getAllFavoriteFolders()Ljava/util/List;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 175
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v0

    iget-object v4, p0, Lcom/foobnix/work/SearchAllBooksWorker;->itemsMeta:Ljava/util/List;

    invoke-virtual {v0, v4}, Lcom/foobnix/ui2/AppDB;->saveAll(Ljava/util/List;)V

    .line 177
    iget-object v0, p0, Lcom/foobnix/work/SearchAllBooksWorker;->handler:Landroid/os/Handler;

    iget-object v4, p0, Lcom/foobnix/work/SearchAllBooksWorker;->timer:Ljava/lang/Runnable;

    invoke-virtual {v0, v4}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 179
    invoke-virtual {p0}, Lcom/foobnix/work/SearchAllBooksWorker;->sendFinishMessage()V

    .line 181
    iget-object v0, p0, Lcom/foobnix/work/SearchAllBooksWorker;->handler:Landroid/os/Handler;

    iget-object v4, p0, Lcom/foobnix/work/SearchAllBooksWorker;->refreshTimer:Ljava/lang/Runnable;

    invoke-virtual {v0, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 183
    iget-object v0, p0, Lcom/foobnix/work/SearchAllBooksWorker;->itemsMeta:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/foobnix/dao2/FileMeta;

    .line 184
    invoke-virtual {p0}, Lcom/foobnix/work/SearchAllBooksWorker;->isStopped()Z

    move-result v5

    if-eqz v5, :cond_d

    goto/16 :goto_0

    .line 187
    :cond_d
    new-instance v5, Ljava/io/File;

    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v5, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 188
    invoke-static {}, Lcom/foobnix/ui2/FileMetaCore;->get()Lcom/foobnix/ui2/FileMetaCore;

    move-result-object v7

    invoke-virtual {v7, v4, v5}, Lcom/foobnix/ui2/FileMetaCore;->upadteBasicMeta(Lcom/foobnix/dao2/FileMeta;Ljava/io/File;)V

    goto :goto_5

    .line 191
    :cond_e
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v0

    iget-object v4, p0, Lcom/foobnix/work/SearchAllBooksWorker;->itemsMeta:Ljava/util/List;

    invoke-virtual {v0, v4}, Lcom/foobnix/ui2/AppDB;->updateAll(Ljava/util/List;)V

    .line 192
    invoke-virtual {p0}, Lcom/foobnix/work/SearchAllBooksWorker;->sendFinishMessage()V

    .line 195
    iget-object v0, p0, Lcom/foobnix/work/SearchAllBooksWorker;->itemsMeta:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_10

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/foobnix/dao2/FileMeta;

    .line 196
    invoke-virtual {p0}, Lcom/foobnix/work/SearchAllBooksWorker;->isStopped()Z

    move-result v5

    if-eqz v5, :cond_f

    goto/16 :goto_0

    .line 200
    :cond_f
    invoke-static {}, Lcom/foobnix/ui2/FileMetaCore;->get()Lcom/foobnix/ui2/FileMetaCore;

    move-result-object v5

    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v7

    sget-object v8, Lcom/foobnix/ext/CacheZipUtils$CacheDir;->ZipService:Lcom/foobnix/ext/CacheZipUtils$CacheDir;

    invoke-virtual {v5, v7, v8, v6}, Lcom/foobnix/ui2/FileMetaCore;->getEbookMeta(Ljava/lang/String;Lcom/foobnix/ext/CacheZipUtils$CacheDir;Z)Lcom/foobnix/ext/EbookMeta;

    move-result-object v5

    .line 201
    invoke-static {}, Lcom/foobnix/ui2/FileMetaCore;->get()Lcom/foobnix/ui2/FileMetaCore;

    move-result-object v7

    invoke-virtual {v7, v4, v5}, Lcom/foobnix/ui2/FileMetaCore;->udpateFullMeta(Lcom/foobnix/dao2/FileMeta;Lcom/foobnix/ext/EbookMeta;)V

    goto :goto_6

    .line 205
    :cond_10
    iget-object v0, p0, Lcom/foobnix/work/SearchAllBooksWorker;->itemsMeta:Ljava/util/List;

    const/4 v4, -0x1

    invoke-static {v0, v6, v4}, Lorg/ebookdroid/common/settings/books/SharedBooks;->updateProgress(Ljava/util/List;ZI)V

    .line 206
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v0

    iget-object v4, p0, Lcom/foobnix/work/SearchAllBooksWorker;->itemsMeta:Ljava/util/List;

    invoke-virtual {v0, v4}, Lcom/foobnix/ui2/AppDB;->updateAll(Ljava/util/List;)V

    .line 209
    iget-object v0, p0, Lcom/foobnix/work/SearchAllBooksWorker;->itemsMeta:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 211
    iget-object v0, p0, Lcom/foobnix/work/SearchAllBooksWorker;->handler:Landroid/os/Handler;

    iget-object v4, p0, Lcom/foobnix/work/SearchAllBooksWorker;->refreshTimer:Ljava/lang/Runnable;

    invoke-virtual {v0, v4}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 212
    invoke-virtual {p0}, Lcom/foobnix/work/SearchAllBooksWorker;->sendFinishMessage()V

    .line 213
    sget-object v0, Lcom/foobnix/ext/CacheZipUtils$CacheDir;->ZipService:Lcom/foobnix/ext/CacheZipUtils$CacheDir;

    invoke-virtual {v0}, Lcom/foobnix/ext/CacheZipUtils$CacheDir;->removeCacheContent()V

    .line 215
    invoke-virtual {p0}, Lcom/foobnix/work/SearchAllBooksWorker;->isStopped()Z

    move-result v0

    if-eqz v0, :cond_11

    goto/16 :goto_0

    .line 219
    :cond_11
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/Clouds;->syncronizeGet()V

    .line 221
    invoke-virtual {p0}, Lcom/foobnix/work/SearchAllBooksWorker;->isStopped()Z

    move-result v0

    if-eqz v0, :cond_12

    goto/16 :goto_0

    .line 226
    :cond_12
    invoke-static {}, Lcom/foobnix/model/Tags2;->updateTagsDB()V

    .line 229
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v0

    sget v4, Lcom/foobnix/ui2/FileMetaCore;->STATE_NONE:I

    invoke-virtual {v0, v4}, Lcom/foobnix/ui2/AppDB;->getAllByState(I)Ljava/util/List;

    move-result-object v0

    .line 230
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_14

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/foobnix/dao2/FileMeta;

    .line 231
    invoke-virtual {p0}, Lcom/foobnix/work/SearchAllBooksWorker;->isStopped()Z

    move-result v5

    if-eqz v5, :cond_13

    goto/16 :goto_0

    .line 234
    :cond_13
    const-string v5, "BooksService-createMetaIfNeedSafe-service"

    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getTitle()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getTitle()Ljava/lang/String;

    move-result-object v9

    filled-new-array {v7, v8, v9}, [Ljava/lang/Object;

    move-result-object v7

    invoke-static {v5, v7}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 235
    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v3}, Lcom/foobnix/ui2/FileMetaCore;->createMetaIfNeedSafe(Ljava/lang/String;Z)V

    goto :goto_7

    .line 238
    :cond_14
    invoke-virtual {p0}, Lcom/foobnix/work/SearchAllBooksWorker;->isStopped()Z

    move-result v0

    if-eqz v0, :cond_15

    goto/16 :goto_0

    .line 241
    :cond_15
    invoke-virtual {p0}, Lcom/foobnix/work/SearchAllBooksWorker;->updateBookAnnotations()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 243
    invoke-static {}, Lcom/foobnix/pdf/info/Prefs;->get()Lcom/foobnix/pdf/info/Prefs;

    move-result-object v0

    invoke-virtual {v0, v1, v3}, Lcom/foobnix/pdf/info/Prefs;->remove(Ljava/lang/String;I)V

    .line 244
    iget-object v0, p0, Lcom/foobnix/work/SearchAllBooksWorker;->handler:Landroid/os/Handler;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    return v6

    :catchall_0
    move-exception v0

    .line 243
    invoke-static {}, Lcom/foobnix/pdf/info/Prefs;->get()Lcom/foobnix/pdf/info/Prefs;

    move-result-object v4

    invoke-virtual {v4, v1, v3}, Lcom/foobnix/pdf/info/Prefs;->remove(Ljava/lang/String;I)V

    .line 244
    iget-object v1, p0, Lcom/foobnix/work/SearchAllBooksWorker;->handler:Landroid/os/Handler;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 245
    throw v0
.end method

.method public updateBookAnnotations()V
    .locals 5

    .line 253
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isDisplayAnnotation:Z

    if-eqz v0, :cond_2

    .line 254
    invoke-virtual {p0}, Lcom/foobnix/work/SearchAllBooksWorker;->sendBuildingLibrary()V

    .line 255
    const-string v0, "updateBookAnnotations begin"

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    invoke-static {v0, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 256
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/ui2/AppDB;->getAll()Ljava/util/List;

    move-result-object v0

    .line 257
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/foobnix/dao2/FileMeta;

    .line 258
    invoke-virtual {v3}, Lcom/foobnix/dao2/FileMeta;->getAnnotation()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 259
    invoke-virtual {v3}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/foobnix/ui2/FileMetaCore;->getBookOverview(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 260
    invoke-virtual {v3, v4}, Lcom/foobnix/dao2/FileMeta;->setAnnotation(Ljava/lang/String;)V

    goto :goto_0

    .line 263
    :cond_1
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/foobnix/ui2/AppDB;->updateAll(Ljava/util/List;)V

    .line 264
    invoke-virtual {p0}, Lcom/foobnix/work/SearchAllBooksWorker;->sendFinishMessage()V

    .line 265
    const-string v0, "updateBookAnnotations end"

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    :cond_2
    return-void
.end method
