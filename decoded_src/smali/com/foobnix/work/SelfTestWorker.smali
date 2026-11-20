.class public Lcom/foobnix/work/SelfTestWorker;
.super Lcom/foobnix/work/MessageWorker;
.source "SelfTestWorker.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroidx/work/WorkerParameters;)V
    .locals 0

    .line 55
    invoke-direct {p0, p1, p2}, Lcom/foobnix/work/MessageWorker;-><init>(Landroid/content/Context;Landroidx/work/WorkerParameters;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic doWork()Landroidx/work/ListenableWorker$Result;
    .locals 1

    .line 48
    invoke-super {p0}, Lcom/foobnix/work/MessageWorker;->doWork()Landroidx/work/ListenableWorker$Result;

    move-result-object v0

    return-object v0
.end method

.method public doWorkInner()Z
    .locals 26
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    .line 60
    const-string v2, "Error"

    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/sys/TempHolder;->loadingCancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 61
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 62
    invoke-virtual {v1}, Lcom/foobnix/work/SelfTestWorker;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/model/AppProfile;->init(Landroid/content/Context;)V

    .line 63
    sget-object v0, Lcom/foobnix/model/AppProfile;->syncTestFolder:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 64
    invoke-static {}, Lcom/foobnix/model/AppData;->getTestFileName()Ljava/io/File;

    move-result-object v0

    .line 65
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 67
    new-instance v6, Ljava/io/BufferedWriter;

    new-instance v7, Ljava/io/FileWriter;

    invoke-direct {v7, v0}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V

    invoke-direct {v6, v7}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    .line 71
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v0

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v7

    iget v7, v7, Lcom/foobnix/model/AppState;->sortBy:I

    invoke-static {v7}, Lcom/foobnix/ui2/AppDB$SORT_BY;->getByID(I)Lcom/foobnix/ui2/AppDB$SORT_BY;

    move-result-object v7

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v8

    iget-boolean v8, v8, Lcom/foobnix/model/AppState;->isSortAsc:Z

    const-string v9, ""

    invoke-virtual {v0, v9, v7, v8}, Lcom/foobnix/ui2/AppDB;->searchBy(Ljava/lang/String;Lcom/foobnix/ui2/AppDB$SORT_BY;Z)Ljava/util/List;

    move-result-object v0

    .line 73
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenWidth()I

    move-result v7

    .line 74
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenHeight()I

    move-result v8

    .line 75
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v10

    iget v10, v10, Lcom/foobnix/pdf/info/model/BookCSS;->fontSizeSp:I

    .line 76
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v11

    .line 80
    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "ApplicationName: "

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/foobnix/work/SelfTestWorker;->getApplicationContext()Landroid/content/Context;

    move-result-object v13

    invoke-static {v13}, Lcom/foobnix/android/utils/Apps;->getApplicationName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v6, v12}, Lcom/foobnix/work/SelfTestWorker;->writeLine(Ljava/io/BufferedWriter;Ljava/lang/String;)V

    .line 81
    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "VersionName: "

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/foobnix/work/SelfTestWorker;->getApplicationContext()Landroid/content/Context;

    move-result-object v13

    invoke-static {v13}, Lcom/foobnix/android/utils/Apps;->getVersionName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v6, v12}, Lcom/foobnix/work/SelfTestWorker;->writeLine(Ljava/io/BufferedWriter;Ljava/lang/String;)V

    .line 82
    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "PackageName: "

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/foobnix/work/SelfTestWorker;->getApplicationContext()Landroid/content/Context;

    move-result-object v13

    invoke-static {v13}, Lcom/foobnix/android/utils/Apps;->getPackageName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v6, v12}, Lcom/foobnix/work/SelfTestWorker;->writeLine(Ljava/io/BufferedWriter;Ljava/lang/String;)V

    .line 83
    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "os.arch: "

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v13, "os.arch"

    invoke-static {v13}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v6, v12}, Lcom/foobnix/work/SelfTestWorker;->writeLine(Ljava/io/BufferedWriter;Ljava/lang/String;)V

    .line 84
    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "MUPDF_VERSION: "

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v13, Lcom/foobnix/pdf/info/AppsConfig;->MUPDF_FZ_VERSION:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v6, v12}, Lcom/foobnix/work/SelfTestWorker;->writeLine(Ljava/io/BufferedWriter;Ljava/lang/String;)V

    .line 85
    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "Build.VERSION.SDK_INT: "

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v13, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v6, v12}, Lcom/foobnix/work/SelfTestWorker;->writeLine(Ljava/io/BufferedWriter;Ljava/lang/String;)V

    .line 86
    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "Height x Width: "

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenHeight()I

    move-result v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string/jumbo v13, "x"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenWidth()I

    move-result v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v6, v12}, Lcom/foobnix/work/SelfTestWorker;->writeLine(Ljava/io/BufferedWriter;Ljava/lang/String;)V

    .line 87
    invoke-virtual {v6}, Ljava/io/BufferedWriter;->newLine()V

    .line 88
    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "Build.MANUFACTURER: "

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v13, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v6, v12}, Lcom/foobnix/work/SelfTestWorker;->writeLine(Ljava/io/BufferedWriter;Ljava/lang/String;)V

    .line 89
    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "Build.PRODUCT: "

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v13, Landroid/os/Build;->PRODUCT:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v6, v12}, Lcom/foobnix/work/SelfTestWorker;->writeLine(Ljava/io/BufferedWriter;Ljava/lang/String;)V

    .line 90
    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "Build.DEVICE: "

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v13, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v6, v12}, Lcom/foobnix/work/SelfTestWorker;->writeLine(Ljava/io/BufferedWriter;Ljava/lang/String;)V

    .line 91
    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "Build.BRAND: "

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v13, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v6, v12}, Lcom/foobnix/work/SelfTestWorker;->writeLine(Ljava/io/BufferedWriter;Ljava/lang/String;)V

    .line 92
    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "Build.MODEL: "

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v13, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v6, v12}, Lcom/foobnix/work/SelfTestWorker;->writeLine(Ljava/io/BufferedWriter;Ljava/lang/String;)V

    .line 93
    invoke-virtual {v6}, Ljava/io/BufferedWriter;->newLine()V

    .line 94
    const-string v12, "[CSS]"

    invoke-virtual {v1, v6, v12}, Lcom/foobnix/work/SelfTestWorker;->writeLine(Ljava/io/BufferedWriter;Ljava/lang/String;)V

    .line 95
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v12

    invoke-virtual {v12}, Lcom/foobnix/pdf/info/model/BookCSS;->toCssString()Ljava/lang/String;

    move-result-object v12

    const-string/jumbo v13, "}"

    const-string/jumbo v14, "}\n"

    invoke-virtual {v12, v13, v14}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v6, v12}, Lcom/foobnix/work/SelfTestWorker;->writeLine(Ljava/io/BufferedWriter;Ljava/lang/String;)V

    .line 96
    const-string v12, "[BookCSS]"

    invoke-virtual {v1, v6, v12}, Lcom/foobnix/work/SelfTestWorker;->writeLine(Ljava/io/BufferedWriter;Ljava/lang/String;)V

    .line 97
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v12

    invoke-static {v12}, Lcom/foobnix/android/utils/Objects;->toJSONString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    const-string v13, ","

    const-string v14, ",\n"

    invoke-virtual {v12, v13, v14}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v6, v12}, Lcom/foobnix/work/SelfTestWorker;->writeLine(Ljava/io/BufferedWriter;Ljava/lang/String;)V

    .line 98
    const-string v12, "[AppState]"

    invoke-virtual {v1, v6, v12}, Lcom/foobnix/work/SelfTestWorker;->writeLine(Ljava/io/BufferedWriter;Ljava/lang/String;)V

    .line 99
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v12

    invoke-static {v12}, Lcom/foobnix/android/utils/Objects;->toJSONString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12, v13, v14}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v6, v12}, Lcom/foobnix/work/SelfTestWorker;->writeLine(Ljava/io/BufferedWriter;Ljava/lang/String;)V

    .line 101
    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "Books: "

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v1, v6, v12}, Lcom/foobnix/work/SelfTestWorker;->writeLine(Ljava/io/BufferedWriter;Ljava/lang/String;)V

    .line 103
    invoke-virtual {v1}, Lcom/foobnix/work/SelfTestWorker;->sendNotifyAll()V

    .line 105
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    move v0, v3

    move v13, v0

    :goto_0
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_10

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/foobnix/dao2/FileMeta;

    .line 106
    invoke-virtual {v1}, Lcom/foobnix/work/SelfTestWorker;->isStopped()Z

    move-result v16

    if-eqz v16, :cond_0

    return v3

    :cond_0
    const/16 v16, 0x1

    add-int/lit8 v15, v0, 0x1

    .line 112
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v17, v3

    const-string v3, ":"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v14}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v6, v0}, Lcom/foobnix/work/SelfTestWorker;->writeLine(Ljava/io/BufferedWriter;Ljava/lang/String;)V

    .line 114
    invoke-virtual {v14}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    const-string v3, "Skip"

    if-eqz v0, :cond_1

    .line 115
    invoke-virtual {v1, v6, v3}, Lcom/foobnix/work/SelfTestWorker;->writeLine(Ljava/io/BufferedWriter;Ljava/lang/String;)V

    goto :goto_1

    .line 119
    :cond_1
    invoke-virtual {v14}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/pdf/info/ExtUtils;->isZip(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {v14}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/ext/CacheZipUtils;->isSingleAndSupportEntry(Ljava/lang/String;)Landroidx/core/util/Pair;

    move-result-object v0

    iget-object v0, v0, Landroidx/core/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_2

    .line 120
    invoke-virtual {v1, v6, v3}, Lcom/foobnix/work/SelfTestWorker;->writeLine(Ljava/io/BufferedWriter;Ljava/lang/String;)V

    :goto_1
    move v0, v15

    move/from16 v3, v17

    goto :goto_0

    .line 123
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "/"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/foobnix/work/SelfTestWorker;->sendTextMessage(Ljava/lang/String;)V

    .line 125
    :try_start_0
    invoke-virtual {v14}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/ebookdroid/BookType;->getCodecContextByPath(Ljava/lang/String;)Lorg/ebookdroid/core/codec/CodecContext;

    move-result-object v0

    .line 126
    invoke-virtual {v14}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3, v9}, Lorg/ebookdroid/core/codec/CodecContext;->openDocument(Ljava/lang/String;Ljava/lang/String;)Lorg/ebookdroid/core/codec/CodecDocument;

    move-result-object v0

    .line 127
    invoke-interface {v0, v7, v8, v10}, Lorg/ebookdroid/core/codec/CodecDocument;->getPageCount(III)I

    move-result v3

    if-nez v3, :cond_3

    .line 129
    invoke-interface {v0}, Lorg/ebookdroid/core/codec/CodecDocument;->recycle()V

    .line 130
    invoke-virtual {v1, v6, v2}, Lcom/foobnix/work/SelfTestWorker;->writeLine(Ljava/io/BufferedWriter;Ljava/lang/String;)V

    add-int/lit8 v13, v13, 0x1

    .line 132
    invoke-virtual {v1}, Lcom/foobnix/work/SelfTestWorker;->sendNotifyAll()V

    goto :goto_1

    .line 135
    :cond_3
    invoke-interface {v0}, Lorg/ebookdroid/core/codec/CodecDocument;->getOutline()Ljava/util/List;

    move-result-object v18

    invoke-interface/range {v18 .. v18}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v18

    :goto_2
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v19

    if-eqz v19, :cond_a

    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v19
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_6

    move-wide/from16 v20, v4

    :try_start_1
    move-object/from16 v4, v19

    check-cast v4, Lorg/ebookdroid/core/codec/OutlineLink;

    .line 136
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v5

    iget-object v5, v5, Lcom/foobnix/sys/TempHolder;->loadingCancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v5

    if-nez v5, :cond_9

    invoke-virtual {v1}, Lcom/foobnix/work/SelfTestWorker;->isStopped()Z

    move-result v5

    if-eqz v5, :cond_4

    goto/16 :goto_5

    .line 139
    :cond_4
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 140
    invoke-interface {v0}, Lorg/ebookdroid/core/codec/CodecDocument;->isRecycled()Z

    move-result v19

    if-nez v19, :cond_8

    invoke-virtual {v4}, Lorg/ebookdroid/core/codec/OutlineLink;->getTitle()Ljava/lang/String;

    move-result-object v19

    invoke-static/range {v19 .. v19}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v19

    if-eqz v19, :cond_8

    .line 141
    invoke-virtual {v4}, Lorg/ebookdroid/core/codec/OutlineLink;->getLink()Ljava/lang/String;

    move-result-object v19
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3

    move-object/from16 v22, v9

    const-string v9, "#"

    if-eqz v19, :cond_5

    move/from16 v19, v10

    :try_start_2
    invoke-virtual {v4}, Lorg/ebookdroid/core/codec/OutlineLink;->getLink()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_6

    invoke-virtual {v4}, Lorg/ebookdroid/core/codec/OutlineLink;->getLink()Ljava/lang/String;

    move-result-object v10
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    move/from16 v23, v11

    :try_start_3
    const-string v11, "#0"

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_7

    .line 142
    new-instance v9, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;

    invoke-virtual {v4}, Lorg/ebookdroid/core/codec/OutlineLink;->getTitle()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v4}, Lorg/ebookdroid/core/codec/OutlineLink;->getLink()Ljava/lang/String;

    move-result-object v11
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    move-object/from16 v24, v12

    :try_start_4
    invoke-virtual {v4}, Lorg/ebookdroid/core/codec/OutlineLink;->getLevel()I

    move-result v12

    iget-object v4, v4, Lorg/ebookdroid/core/codec/OutlineLink;->linkUri:Ljava/lang/String;

    invoke-direct {v9, v10, v11, v12, v4}, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    invoke-interface {v5, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :catch_0
    move-exception v0

    goto/16 :goto_a

    :catch_1
    move-exception v0

    goto/16 :goto_9

    :cond_5
    move/from16 v19, v10

    :cond_6
    move/from16 v23, v11

    :cond_7
    move-object/from16 v24, v12

    .line 144
    iget-wide v10, v4, Lorg/ebookdroid/core/codec/OutlineLink;->docHandle:J

    iget-object v12, v4, Lorg/ebookdroid/core/codec/OutlineLink;->linkUri:Ljava/lang/String;

    invoke-static {v10, v11, v12}, Lorg/ebookdroid/droids/mupdf/codec/MuPdfLinks;->getLinkPageWrapper(JLjava/lang/String;)I

    move-result v10

    add-int/lit8 v10, v10, 0x1

    .line 145
    new-instance v11, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;

    invoke-virtual {v4}, Lorg/ebookdroid/core/codec/OutlineLink;->getTitle()Ljava/lang/String;

    move-result-object v12
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    move-object/from16 v25, v14

    :try_start_5
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v4}, Lorg/ebookdroid/core/codec/OutlineLink;->getLevel()I

    move-result v10

    iget-object v4, v4, Lorg/ebookdroid/core/codec/OutlineLink;->linkUri:Ljava/lang/String;

    invoke-direct {v11, v12, v9, v10, v4}, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    invoke-interface {v5, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :catch_2
    move-exception v0

    goto/16 :goto_b

    :cond_8
    move-object/from16 v22, v9

    move/from16 v19, v10

    move/from16 v23, v11

    move-object/from16 v24, v12

    :goto_3
    move-object/from16 v25, v14

    :goto_4
    move/from16 v10, v19

    move-wide/from16 v4, v20

    move-object/from16 v9, v22

    move/from16 v11, v23

    move-object/from16 v12, v24

    move-object/from16 v14, v25

    goto/16 :goto_2

    :cond_9
    :goto_5
    return v17

    :catch_3
    move-exception v0

    goto/16 :goto_8

    :cond_a
    move-wide/from16 v20, v4

    move-object/from16 v22, v9

    move/from16 v19, v10

    move/from16 v23, v11

    move-object/from16 v24, v12

    move-object/from16 v25, v14

    move/from16 v4, v17

    :goto_6
    const/4 v5, 0x2

    if-ge v4, v5, :cond_d

    if-ge v4, v3, :cond_d

    .line 151
    invoke-interface {v0, v4}, Lorg/ebookdroid/core/codec/CodecDocument;->getPage(I)Lorg/ebookdroid/core/codec/CodecPage;

    move-result-object v5

    .line 152
    new-instance v9, Landroid/graphics/RectF;

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v11, 0x0

    invoke-direct {v9, v11, v11, v10, v10}, Landroid/graphics/RectF;-><init>(FFFF)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_4

    move/from16 v10, v17

    .line 153
    :try_start_6
    invoke-interface {v5, v7, v8, v9, v10}, Lorg/ebookdroid/core/codec/CodecPage;->renderBitmap(IILandroid/graphics/RectF;Z)Lorg/ebookdroid/common/bitmaps/BitmapRef;

    move-result-object v9

    .line 154
    invoke-virtual {v9}, Lorg/ebookdroid/common/bitmaps/BitmapRef;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v9

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->recycle()V

    .line 155
    invoke-interface {v5}, Lorg/ebookdroid/core/codec/CodecPage;->getText()[[Lorg/ebookdroid/droids/mupdf/codec/TextWord;

    .line 156
    invoke-interface {v5}, Lorg/ebookdroid/core/codec/CodecPage;->getPageLinks()Ljava/util/List;

    .line 157
    invoke-interface {v5}, Lorg/ebookdroid/core/codec/CodecPage;->getPageHTML()Ljava/lang/String;

    .line 159
    sget-object v9, Lorg/ebookdroid/BookType;->PDF:Lorg/ebookdroid/BookType;

    invoke-virtual/range {v25 .. v25}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_b

    .line 160
    invoke-interface {v5}, Lorg/ebookdroid/core/codec/CodecPage;->getAnnotations()Ljava/util/List;

    .line 163
    :cond_b
    invoke-interface {v5}, Lorg/ebookdroid/core/codec/CodecPage;->isRecycled()Z

    move-result v9

    if-nez v9, :cond_c

    .line 164
    invoke-interface {v5}, Lorg/ebookdroid/core/codec/CodecPage;->recycle()V

    :cond_c
    add-int/lit8 v4, v4, 0x1

    move/from16 v17, v10

    goto :goto_6

    :catch_4
    move-exception v0

    goto/16 :goto_c

    :cond_d
    move/from16 v10, v17

    .line 167
    invoke-virtual/range {v25 .. v25}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lorg/ebookdroid/common/settings/SettingsManager;->getBookSettings(Ljava/lang/String;)Lcom/foobnix/model/AppBook;

    move-result-object v4

    add-int/lit8 v5, v3, -0x1

    add-int/lit8 v3, v3, 0x1

    .line 168
    invoke-virtual {v4, v5, v3}, Lcom/foobnix/model/AppBook;->currentPageChanged(II)V

    .line 169
    invoke-static {v4}, Lorg/ebookdroid/common/settings/books/SharedBooks;->save(Lcom/foobnix/model/AppBook;)V

    .line 171
    sget-object v3, Lorg/ebookdroid/BookType;->DJVU:Lorg/ebookdroid/BookType;

    invoke-virtual/range {v25 .. v25}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_e

    .line 172
    invoke-interface {v0}, Lorg/ebookdroid/core/codec/CodecDocument;->recycle()V

    .line 175
    :cond_e
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object v0

    new-instance v3, Lcom/foobnix/model/SimpleMeta;

    invoke-virtual/range {v25 .. v25}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/foobnix/model/SimpleMeta;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Lcom/foobnix/model/AppData;->addRecent(Lcom/foobnix/model/SimpleMeta;)V

    .line 176
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object v0

    new-instance v3, Lcom/foobnix/model/SimpleMeta;

    invoke-virtual/range {v25 .. v25}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/foobnix/model/SimpleMeta;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Lcom/foobnix/model/AppData;->addFavorite(Lcom/foobnix/model/SimpleMeta;)V

    move v0, v10

    :goto_7
    const/4 v3, 0x5

    if-ge v0, v3, :cond_f

    .line 178
    invoke-static {}, Lcom/foobnix/pdf/info/BookmarksData;->get()Lcom/foobnix/pdf/info/BookmarksData;

    move-result-object v3

    new-instance v4, Lcom/foobnix/model/AppBookmark;

    invoke-virtual/range {v25 .. v25}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v5

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v11, " : "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual/range {v25 .. v25}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    int-to-float v11, v0

    const/high16 v12, 0x41200000    # 10.0f

    div-float/2addr v11, v12

    invoke-direct {v4, v5, v9, v11}, Lcom/foobnix/model/AppBookmark;-><init>(Ljava/lang/String;Ljava/lang/String;F)V

    invoke-virtual {v3, v4}, Lcom/foobnix/pdf/info/BookmarksData;->add(Lcom/foobnix/model/AppBookmark;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_5

    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    :catch_5
    move-exception v0

    goto :goto_d

    :catch_6
    move-exception v0

    move-wide/from16 v20, v4

    :goto_8
    move-object/from16 v22, v9

    move/from16 v19, v10

    :goto_9
    move/from16 v23, v11

    :goto_a
    move-object/from16 v24, v12

    :goto_b
    move-object/from16 v25, v14

    :goto_c
    move/from16 v10, v17

    .line 183
    :goto_d
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Error:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {v25 .. v25}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 184
    invoke-virtual {v1, v6, v2}, Lcom/foobnix/work/SelfTestWorker;->writeLine(Ljava/io/BufferedWriter;Ljava/lang/String;)V

    add-int/lit8 v13, v13, 0x1

    .line 186
    invoke-virtual {v1}, Lcom/foobnix/work/SelfTestWorker;->sendNotifyAll()V

    :cond_f
    move v3, v10

    move v0, v15

    move/from16 v10, v19

    move-wide/from16 v4, v20

    move-object/from16 v9, v22

    move/from16 v11, v23

    move-object/from16 v12, v24

    goto/16 :goto_0

    :cond_10
    move-wide/from16 v20, v4

    const/16 v16, 0x1

    .line 190
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Errors: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v6, v0}, Lcom/foobnix/work/SelfTestWorker;->writeLine(Ljava/io/BufferedWriter;Ljava/lang/String;)V

    .line 191
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long v2, v2, v20

    const-wide/16 v4, 0x3e8

    .line 192
    div-long/2addr v2, v4

    .line 194
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "Finish in second: "

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v6, v0}, Lcom/foobnix/work/SelfTestWorker;->writeLine(Ljava/io/BufferedWriter;Ljava/lang/String;)V

    .line 195
    invoke-virtual {v6}, Ljava/io/BufferedWriter;->close()V

    .line 197
    invoke-virtual {v1}, Lcom/foobnix/work/SelfTestWorker;->sendNotifyAll()V

    return v16
.end method

.method public writeLine(Ljava/io/BufferedWriter;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 203
    const-string v0, "Self-test"

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 204
    invoke-virtual {p1, p2}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 205
    invoke-virtual {p1}, Ljava/io/BufferedWriter;->newLine()V

    .line 206
    invoke-virtual {p1}, Ljava/io/BufferedWriter;->flush()V

    return-void
.end method
