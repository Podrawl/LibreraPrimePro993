.class public Lcom/foobnix/work/CheckDeletedBooksWorker;
.super Lcom/foobnix/work/MessageWorker;
.source "CheckDeletedBooksWorker.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroidx/work/WorkerParameters;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1, p2}, Lcom/foobnix/work/MessageWorker;-><init>(Landroid/content/Context;Landroidx/work/WorkerParameters;)V

    return-void
.end method

.method private doWork1()Z
    .locals 9

    .line 42
    const-string v0, "CheckDeletedBooksWorker start"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string/jumbo v1, "worker-starts"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 43
    invoke-static {}, Lcom/foobnix/model/Tags2;->migration()V

    .line 45
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v0

    .line 46
    invoke-virtual {v0}, Lcom/foobnix/ui2/AppDB;->getAll()Ljava/util/List;

    move-result-object v0

    .line 48
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/foobnix/dao2/FileMeta;

    if-nez v2, :cond_1

    goto :goto_0

    .line 53
    :cond_1
    invoke-virtual {v2}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/foobnix/pdf/info/Clouds;->isCloud(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_0

    .line 57
    :cond_2
    new-instance v3, Ljava/io/File;

    invoke-virtual {v2}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 58
    invoke-static {v3}, Lcom/foobnix/pdf/info/ExtUtils;->isMounted(Ljava/io/File;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 59
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_0

    .line 60
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v3

    .line 61
    invoke-virtual {v3, v2}, Lcom/foobnix/ui2/AppDB;->delete(Lcom/foobnix/dao2/FileMeta;)V

    .line 62
    const-string v3, "Delete-setIsSearchBook"

    invoke-virtual {v2}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v3, v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "BooksService"

    invoke-static {v3, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    goto :goto_0

    .line 68
    :cond_3
    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    .line 69
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v2

    iget-object v2, v2, Lcom/foobnix/pdf/info/model/BookCSS;->searchPathsJson:Ljava/lang/String;

    invoke-static {v2}, Lcom/foobnix/android/utils/JsonDB;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_4

    .line 70
    invoke-virtual {p0}, Lcom/foobnix/work/CheckDeletedBooksWorker;->sendFinishMessage()V

    return v3

    .line 73
    :cond_4
    invoke-virtual {p0}, Lcom/foobnix/work/CheckDeletedBooksWorker;->isStopped()Z

    move-result v2

    const/4 v4, 0x0

    if-eqz v2, :cond_5

    return v4

    .line 76
    :cond_5
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v2

    iget-object v2, v2, Lcom/foobnix/pdf/info/model/BookCSS;->searchPathsJson:Ljava/lang/String;

    invoke-static {v2}, Lcom/foobnix/android/utils/JsonDB;->get(Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_6
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-eqz v5, :cond_6

    .line 77
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 78
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_6

    .line 79
    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 80
    invoke-virtual {v6}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_6

    .line 81
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v7, "Search in "

    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    const-string v7, "Worker"

    invoke-static {v7, v5}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 82
    sget-object v5, Lcom/foobnix/pdf/info/ExtUtils;->seachExts:Ljava/util/List;

    invoke-static {v1, v6, v5}, Lcom/foobnix/pdf/info/io/SearchCore;->search(Ljava/util/List;Ljava/io/File;Ljava/util/List;)V

    goto :goto_1

    .line 86
    :cond_7
    invoke-virtual {p0}, Lcom/foobnix/work/CheckDeletedBooksWorker;->isStopped()Z

    move-result v2

    if-eqz v2, :cond_8

    return v4

    .line 92
    :cond_8
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move v2, v4

    :cond_9
    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const-string v6, "CheckDeletedBooksWorker"

    if-eqz v5, :cond_b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/foobnix/dao2/FileMeta;

    .line 93
    invoke-virtual {p0}, Lcom/foobnix/work/CheckDeletedBooksWorker;->isStopped()Z

    move-result v7

    if-eqz v7, :cond_a

    return v4

    .line 96
    :cond_a
    invoke-interface {v0, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_9

    .line 97
    invoke-virtual {v5}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v3}, Lcom/foobnix/ui2/FileMetaCore;->createMetaIfNeedSafe(Ljava/lang/String;Z)V

    .line 98
    const-string v2, "Add book"

    invoke-virtual {v5}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v5

    filled-new-array {v2, v5}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v6, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    move v2, v3

    goto :goto_2

    .line 103
    :cond_b
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v0

    sget v1, Lcom/foobnix/ui2/FileMetaCore;->STATE_NONE:I

    .line 104
    invoke-virtual {v0, v1}, Lcom/foobnix/ui2/AppDB;->getAllByState(I)Ljava/util/List;

    move-result-object v0

    .line 105
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/foobnix/dao2/FileMeta;

    .line 106
    invoke-virtual {p0}, Lcom/foobnix/work/CheckDeletedBooksWorker;->isStopped()Z

    move-result v2

    if-eqz v2, :cond_c

    return v4

    .line 109
    :cond_c
    invoke-virtual {v1}, Lcom/foobnix/dao2/FileMeta;->getTitle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1}, Lcom/foobnix/dao2/FileMeta;->getTitle()Ljava/lang/String;

    move-result-object v7

    const-string v8, "STATE_NONE"

    filled-new-array {v8, v2, v5, v7}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v6, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 110
    invoke-virtual {v1}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v4}, Lcom/foobnix/ui2/FileMetaCore;->createMetaIfNeedSafe(Ljava/lang/String;Z)V

    move v2, v3

    goto :goto_3

    .line 114
    :cond_d
    invoke-virtual {p0}, Lcom/foobnix/work/CheckDeletedBooksWorker;->isStopped()Z

    move-result v0

    if-eqz v0, :cond_e

    return v4

    .line 117
    :cond_e
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v0

    .line 118
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/Clouds;->syncronizeGet()V

    .line 119
    invoke-virtual {p0}, Lcom/foobnix/work/CheckDeletedBooksWorker;->isStopped()Z

    move-result v0

    if-eqz v0, :cond_f

    return v4

    .line 122
    :cond_f
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v6, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 125
    invoke-static {}, Lcom/foobnix/model/Tags2;->updateTagsDB()V

    return v3
.end method


# virtual methods
.method public bridge synthetic doWork()Landroidx/work/ListenableWorker$Result;
    .locals 1

    .line 26
    invoke-super {p0}, Lcom/foobnix/work/MessageWorker;->doWork()Landroidx/work/ListenableWorker$Result;

    move-result-object v0

    return-object v0
.end method

.method public doWorkInner()Z
    .locals 4

    .line 33
    invoke-static {}, Lcom/foobnix/model/AppProfile;->getCurrent()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 35
    :try_start_0
    invoke-static {}, Lcom/foobnix/pdf/info/Prefs;->get()Lcom/foobnix/pdf/info/Prefs;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Lcom/foobnix/pdf/info/Prefs;->put(Ljava/lang/String;I)V

    .line 36
    invoke-direct {p0}, Lcom/foobnix/work/CheckDeletedBooksWorker;->doWork1()Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 38
    invoke-static {}, Lcom/foobnix/pdf/info/Prefs;->get()Lcom/foobnix/pdf/info/Prefs;

    move-result-object v3

    invoke-virtual {v3, v0, v1}, Lcom/foobnix/pdf/info/Prefs;->remove(Ljava/lang/String;I)V

    return v2

    :catchall_0
    move-exception v2

    invoke-static {}, Lcom/foobnix/pdf/info/Prefs;->get()Lcom/foobnix/pdf/info/Prefs;

    move-result-object v3

    invoke-virtual {v3, v0, v1}, Lcom/foobnix/pdf/info/Prefs;->remove(Ljava/lang/String;I)V

    .line 39
    throw v2
.end method
