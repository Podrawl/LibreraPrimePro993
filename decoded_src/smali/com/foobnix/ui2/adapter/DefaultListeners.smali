.class public Lcom/foobnix/ui2/adapter/DefaultListeners;
.super Ljava/lang/Object;
.source "DefaultListeners.java"


# direct methods
.method static bridge synthetic -$$Nest$smdeleteFile(Landroid/app/Activity;Lcom/foobnix/ui2/adapter/FileMetaAdapter;Lcom/foobnix/dao2/FileMeta;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/foobnix/ui2/adapter/DefaultListeners;->deleteFile(Landroid/app/Activity;Lcom/foobnix/ui2/adapter/FileMetaAdapter;Lcom/foobnix/dao2/FileMeta;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smisTagCicked(Landroid/app/Activity;Lcom/foobnix/dao2/FileMeta;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/foobnix/ui2/adapter/DefaultListeners;->isTagCicked(Landroid/app/Activity;Lcom/foobnix/dao2/FileMeta;)Z

    move-result p0

    return p0
.end method

.method public constructor <init>()V
    .locals 0

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static bindAdapter(Landroid/app/Activity;Lcom/foobnix/ui2/adapter/FileMetaAdapter;)V
    .locals 1

    .line 64
    invoke-static {p0}, Lcom/foobnix/ui2/adapter/DefaultListeners;->getOnItemClickListener(Landroid/app/Activity;)Lcom/foobnix/android/utils/ResultResponse;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->setOnItemClickListener(Lcom/foobnix/android/utils/ResultResponse;)V

    .line 65
    invoke-static {p0, p1}, Lcom/foobnix/ui2/adapter/DefaultListeners;->onLongClickChooser(Landroid/app/Activity;Lcom/foobnix/ui2/adapter/FileMetaAdapter;)Lcom/foobnix/android/utils/ResultResponse;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->setOnItemLongClickListener(Lcom/foobnix/android/utils/ResultResponse;)V

    .line 66
    invoke-static {p0, p1}, Lcom/foobnix/ui2/adapter/DefaultListeners;->getOnMenuClick(Landroid/app/Activity;Lcom/foobnix/ui2/adapter/FileMetaAdapter;)Lcom/foobnix/android/utils/ResultResponse;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->setOnMenuClickListener(Lcom/foobnix/android/utils/ResultResponse;)V

    .line 67
    invoke-static {p0}, Lcom/foobnix/ui2/adapter/DefaultListeners;->getOnStarClick(Landroid/app/Activity;)Lcom/foobnix/android/utils/ResultResponse2;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->setOnStarClickListener(Lcom/foobnix/android/utils/ResultResponse2;)V

    .line 68
    new-instance v0, Lcom/foobnix/ui2/adapter/DefaultListeners$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/foobnix/ui2/adapter/DefaultListeners$$ExternalSyntheticLambda1;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p1, v0}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->setOnTagClickListner(Lcom/foobnix/android/utils/ResultResponse;)V

    return-void
.end method

.method public static bindAdapter(Landroid/app/Activity;Lcom/foobnix/ui2/adapter/FileMetaAdapter;Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;)V
    .locals 1

    .line 53
    new-instance v0, Lcom/foobnix/ui2/adapter/DefaultListeners$$ExternalSyntheticLambda0;

    invoke-direct {v0, p3, p2, p0}, Lcom/foobnix/ui2/adapter/DefaultListeners$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Runnable;Lcom/foobnix/pdf/info/wrapper/DocumentController;Landroid/app/Activity;)V

    invoke-virtual {p1, v0}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->setOnItemClickListener(Lcom/foobnix/android/utils/ResultResponse;)V

    .line 58
    invoke-static {p0, p1}, Lcom/foobnix/ui2/adapter/DefaultListeners;->onLongClickChooser(Landroid/app/Activity;Lcom/foobnix/ui2/adapter/FileMetaAdapter;)Lcom/foobnix/android/utils/ResultResponse;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->setOnItemLongClickListener(Lcom/foobnix/android/utils/ResultResponse;)V

    .line 59
    invoke-static {p0, p1}, Lcom/foobnix/ui2/adapter/DefaultListeners;->getOnMenuClick(Landroid/app/Activity;Lcom/foobnix/ui2/adapter/FileMetaAdapter;)Lcom/foobnix/android/utils/ResultResponse;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->setOnMenuClickListener(Lcom/foobnix/android/utils/ResultResponse;)V

    .line 60
    invoke-static {p0}, Lcom/foobnix/ui2/adapter/DefaultListeners;->getOnStarClick(Landroid/app/Activity;)Lcom/foobnix/android/utils/ResultResponse2;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->setOnStarClickListener(Lcom/foobnix/android/utils/ResultResponse2;)V

    return-void
.end method

.method public static bindAdapterAuthorSerias(Landroid/app/Activity;Lcom/foobnix/ui2/adapter/FileMetaAdapter;)V
    .locals 1

    .line 99
    invoke-static {p0}, Lcom/foobnix/ui2/adapter/DefaultListeners;->getOnAuthorClickListener(Landroid/app/Activity;)Lcom/foobnix/android/utils/ResultResponse;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->setOnAuthorClickListener(Lcom/foobnix/android/utils/ResultResponse;)V

    .line 100
    invoke-static {p0}, Lcom/foobnix/ui2/adapter/DefaultListeners;->getOnSeriesClickListener(Landroid/app/Activity;)Lcom/foobnix/android/utils/ResultResponse;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->setOnSeriesClickListener(Lcom/foobnix/android/utils/ResultResponse;)V

    return-void
.end method

.method private static deleteFile(Landroid/app/Activity;Lcom/foobnix/ui2/adapter/FileMetaAdapter;Lcom/foobnix/dao2/FileMeta;)V
    .locals 3

    .line 262
    invoke-virtual {p2}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/pdf/info/ExtUtils;->isExteralSD(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 263
    invoke-virtual {p2}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-static {p0, v0}, Landroidx/documentfile/provider/DocumentFile;->fromSingleUri(Landroid/content/Context;Landroid/net/Uri;)Landroidx/documentfile/provider/DocumentFile;

    move-result-object v0

    .line 264
    invoke-virtual {v0}, Landroidx/documentfile/provider/DocumentFile;->delete()Z

    move-result v0

    goto :goto_0

    .line 265
    :cond_0
    invoke-virtual {p2}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/pdf/info/Clouds;->isCloud(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 266
    invoke-static {p0, p1, p2}, Lcom/foobnix/ui2/adapter/DefaultListeners;->removeCloudFile(Landroid/app/Activity;Lcom/foobnix/ui2/adapter/FileMetaAdapter;Lcom/foobnix/dao2/FileMeta;)V

    const/4 v0, 0x0

    goto :goto_0

    .line 268
    :cond_1
    new-instance v0, Ljava/io/File;

    invoke-virtual {p2}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 269
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v0

    .line 272
    :goto_0
    invoke-virtual {p2}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Delete-file"

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    .line 275
    sget p0, Lcom/foobnix/sys/TempHolder;->listHash:I

    add-int/2addr p0, v1

    sput p0, Lcom/foobnix/sys/TempHolder;->listHash:I

    .line 276
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object p0

    .line 277
    invoke-virtual {p0, p2}, Lcom/foobnix/ui2/AppDB;->delete(Lcom/foobnix/dao2/FileMeta;)V

    .line 278
    invoke-static {}, Lcom/foobnix/model/Tags2;->updateTagsDB()V

    .line 280
    invoke-virtual {p1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->getItemsList()Ljava/util/List;

    move-result-object p0

    .line 281
    invoke-interface {p0, p2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 282
    invoke-virtual {p1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->notifyDataSetChanged()V

    return-void

    .line 285
    :cond_2
    invoke-virtual {p2}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/foobnix/pdf/info/Clouds;->isCloud(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 286
    sget p1, Lcom/foobnix/pdf/info/R$string;->can_t_delete_file:I

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    .line 287
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_3
    return-void
.end method

.method public static getOnAuthorClickListener(Landroid/app/Activity;)Lcom/foobnix/android/utils/ResultResponse;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            ")",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 451
    new-instance v0, Lcom/foobnix/ui2/adapter/DefaultListeners$6;

    invoke-direct {v0, p0}, Lcom/foobnix/ui2/adapter/DefaultListeners$6;-><init>(Landroid/app/Activity;)V

    return-object v0
.end method

.method public static getOnItemClickListener(Landroid/app/Activity;)Lcom/foobnix/android/utils/ResultResponse;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            ")",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;"
        }
    .end annotation

    .line 105
    new-instance v0, Lcom/foobnix/ui2/adapter/DefaultListeners$1;

    invoke-direct {v0, p0}, Lcom/foobnix/ui2/adapter/DefaultListeners$1;-><init>(Landroid/app/Activity;)V

    return-object v0
.end method

.method public static getOnItemLongClickListenerFileInfo(Landroid/app/Activity;Lcom/foobnix/ui2/adapter/FileMetaAdapter;)Lcom/foobnix/android/utils/ResultResponse;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Lcom/foobnix/ui2/adapter/FileMetaAdapter;",
            ")",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;"
        }
    .end annotation

    .line 207
    new-instance v0, Lcom/foobnix/ui2/adapter/DefaultListeners$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p1}, Lcom/foobnix/ui2/adapter/DefaultListeners$$ExternalSyntheticLambda4;-><init>(Landroid/app/Activity;Lcom/foobnix/ui2/adapter/FileMetaAdapter;)V

    return-object v0
.end method

.method public static getOnMenuClick(Landroid/app/Activity;Lcom/foobnix/ui2/adapter/FileMetaAdapter;)Lcom/foobnix/android/utils/ResultResponse;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Lcom/foobnix/ui2/adapter/FileMetaAdapter;",
            ")",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;"
        }
    .end annotation

    .line 406
    new-instance v0, Lcom/foobnix/ui2/adapter/DefaultListeners$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1}, Lcom/foobnix/ui2/adapter/DefaultListeners$$ExternalSyntheticLambda2;-><init>(Landroid/app/Activity;Lcom/foobnix/ui2/adapter/FileMetaAdapter;)V

    return-object v0
.end method

.method public static getOnSeriesClickListener(Landroid/app/Activity;)Lcom/foobnix/android/utils/ResultResponse;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            ")",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 471
    new-instance v0, Lcom/foobnix/ui2/adapter/DefaultListeners$7;

    invoke-direct {v0, p0}, Lcom/foobnix/ui2/adapter/DefaultListeners$7;-><init>(Landroid/app/Activity;)V

    return-object v0
.end method

.method public static getOnStarClick(Landroid/app/Activity;)Lcom/foobnix/android/utils/ResultResponse2;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            ")",
            "Lcom/foobnix/android/utils/ResultResponse2<",
            "Lcom/foobnix/dao2/FileMeta;",
            "Lcom/foobnix/ui2/adapter/FileMetaAdapter;",
            ">;"
        }
    .end annotation

    .line 491
    new-instance p0, Lcom/foobnix/ui2/adapter/DefaultListeners$8;

    invoke-direct {p0}, Lcom/foobnix/ui2/adapter/DefaultListeners$8;-><init>()V

    return-object p0
.end method

.method private static isTagCicked(Landroid/app/Activity;Lcom/foobnix/dao2/FileMeta;)Z
    .locals 2

    .line 198
    invoke-virtual {p1}, Lcom/foobnix/dao2/FileMeta;->getCusType()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/foobnix/dao2/FileMeta;->getCusType()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0x9

    if-ne v0, v1, :cond_0

    .line 199
    invoke-virtual {p1}, Lcom/foobnix/dao2/FileMeta;->getPathTxt()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/foobnix/ui2/adapter/DefaultListeners;->showBooksByTag(Landroid/app/Activity;Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$bindAdapter$0(Landroid/app/Activity;Lcom/foobnix/dao2/FileMeta;)V
    .locals 1

    .line 55
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x0

    invoke-static {p0, v0, p1}, Lcom/foobnix/pdf/info/ExtUtils;->showDocumentWithoutDialog(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$bindAdapter$1(Ljava/lang/Runnable;Lcom/foobnix/pdf/info/wrapper/DocumentController;Landroid/app/Activity;Lcom/foobnix/dao2/FileMeta;)Z
    .locals 0

    .line 54
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 55
    new-instance p0, Lcom/foobnix/ui2/adapter/DefaultListeners$$ExternalSyntheticLambda5;

    invoke-direct {p0, p2, p3}, Lcom/foobnix/ui2/adapter/DefaultListeners$$ExternalSyntheticLambda5;-><init>(Landroid/app/Activity;Lcom/foobnix/dao2/FileMeta;)V

    invoke-virtual {p1, p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->onCloseActivityFinal(Ljava/lang/Runnable;)V

    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$bindAdapter$2(Landroid/app/Activity;Ljava/lang/String;)Z
    .locals 0

    .line 69
    invoke-static {p0, p1}, Lcom/foobnix/ui2/adapter/DefaultListeners;->showBooksByTag(Landroid/app/Activity;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$getOnItemLongClickListenerFileInfo$4(Landroid/app/Activity;Lcom/foobnix/ui2/adapter/FileMetaAdapter;Lcom/foobnix/dao2/FileMeta;)Z
    .locals 3

    const/4 v0, 0x0

    .line 208
    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "getOnItemLongClickListener"

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 210
    invoke-virtual {p2}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {p2}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v1

    const-string v2, ".playlist"

    .line 211
    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 212
    invoke-static {p0, p2}, Lcom/foobnix/pdf/info/ExtUtils;->openFile(Landroid/app/Activity;Lcom/foobnix/dao2/FileMeta;)V

    return v0

    .line 216
    :cond_0
    invoke-virtual {p2}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/foobnix/pdf/info/ExtUtils;->isExteralSD(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    return v0

    .line 220
    :cond_1
    invoke-static {p0, p2}, Lcom/foobnix/ui2/adapter/DefaultListeners;->isTagCicked(Landroid/app/Activity;Lcom/foobnix/dao2/FileMeta;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    return v1

    .line 224
    :cond_2
    new-instance v0, Ljava/io/File;

    invoke-virtual {p2}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 226
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/foobnix/pdf/info/Clouds;->isCloud(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/foobnix/pdf/info/Clouds;->isCacheFileExist(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 227
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/pdf/info/Clouds;->getCacheFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 230
    :cond_3
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 231
    new-instance p1, Landroid/content/Intent;

    sget-object v0, Lcom/foobnix/ui2/fragment/UIFragment;->INTENT_TINT_CHANGE:Ljava/lang/String;

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    sget-object v0, Lcom/foobnix/ui2/MainTabs2;->EXTRA_PAGE_NUMBER:Ljava/lang/String;

    sget-object v2, Lcom/foobnix/pdf/info/wrapper/UITab;->BrowseFragment:Lcom/foobnix/pdf/info/wrapper/UITab;

    .line 233
    invoke-static {v2}, Lcom/foobnix/pdf/info/wrapper/UITab;->getCurrentTabIndex(Lcom/foobnix/pdf/info/wrapper/UITab;)I

    move-result v2

    .line 232
    invoke-virtual {p1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p1

    .line 235
    invoke-static {p0}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroidx/localbroadcastmanager/content/LocalBroadcastManager;

    move-result-object p0

    .line 236
    invoke-virtual {p0, p1}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    .line 238
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p0

    new-instance p1, Lcom/foobnix/pdf/search/activity/msg/OpenDirMessage;

    .line 239
    invoke-virtual {p2}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lcom/foobnix/pdf/search/activity/msg/OpenDirMessage;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return v1

    .line 243
    :cond_4
    new-instance v2, Lcom/foobnix/ui2/adapter/DefaultListeners$2;

    invoke-direct {v2, p0, p1, p2}, Lcom/foobnix/ui2/adapter/DefaultListeners$2;-><init>(Landroid/app/Activity;Lcom/foobnix/ui2/adapter/FileMetaAdapter;Lcom/foobnix/dao2/FileMeta;)V

    .line 250
    invoke-static {p0, v0}, Lcom/foobnix/pdf/info/ExtUtils;->doifFileExists(Landroid/content/Context;Ljava/io/File;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 251
    invoke-static {p0, v0, v2}, Lcom/foobnix/pdf/info/widget/FileInformationDialog;->showFileInfoDialog(Landroid/app/Activity;Ljava/io/File;Ljava/lang/Runnable;)V

    :cond_5
    return v1
.end method

.method static synthetic lambda$getOnMenuClick$5(Landroid/app/Activity;Lcom/foobnix/ui2/adapter/FileMetaAdapter;Lcom/foobnix/dao2/FileMeta;)Z
    .locals 8

    .line 408
    invoke-virtual {p2}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p2}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v0

    const-string v2, ".playlist"

    .line 409
    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 410
    invoke-static {p0, p2}, Lcom/foobnix/pdf/info/ExtUtils;->openFile(Landroid/app/Activity;Lcom/foobnix/dao2/FileMeta;)V

    return v1

    .line 414
    :cond_0
    invoke-static {p0}, Lcom/foobnix/pdf/info/ADS;->hideAdsTemp(Landroid/app/Activity;)V

    .line 416
    new-instance v0, Ljava/io/File;

    invoke-virtual {p2}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 418
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/foobnix/pdf/info/Clouds;->isCloud(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/foobnix/pdf/info/Clouds;->isCacheFileExist(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 419
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/pdf/info/Clouds;->getCacheFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    :cond_1
    move-object v3, v0

    .line 422
    new-instance v4, Lcom/foobnix/ui2/adapter/DefaultListeners$5;

    invoke-direct {v4, p0, p1, p2}, Lcom/foobnix/ui2/adapter/DefaultListeners$5;-><init>(Landroid/app/Activity;Lcom/foobnix/ui2/adapter/FileMetaAdapter;Lcom/foobnix/dao2/FileMeta;)V

    .line 430
    invoke-virtual {p2}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/foobnix/pdf/info/ExtUtils;->isExteralSD(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v5, -0x1

    move-object v2, p0

    .line 431
    invoke-static/range {v2 .. v7}, Lcom/foobnix/pdf/info/widget/ShareDialog;->show(Landroid/app/Activity;Ljava/io/File;Ljava/lang/Runnable;ILcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_2
    move-object v2, p0

    .line 434
    invoke-virtual {p2}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Lcom/foobnix/pdf/info/ExtUtils;->doifFileExists(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_4

    .line 436
    invoke-static {v3}, Lcom/foobnix/pdf/info/ExtUtils;->isNotSupportedFile(Ljava/io/File;)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 437
    invoke-static {v2, v3, v4}, Lcom/foobnix/pdf/info/widget/ShareDialog;->showArchive(Landroid/app/Activity;Ljava/io/File;Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_3
    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v5, -0x1

    .line 439
    invoke-static/range {v2 .. v7}, Lcom/foobnix/pdf/info/widget/ShareDialog;->show(Landroid/app/Activity;Ljava/io/File;Ljava/lang/Runnable;ILcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;)V

    :cond_4
    :goto_0
    return v1
.end method

.method static synthetic lambda$onLongClickChooser$3(Landroid/app/Activity;Lcom/foobnix/ui2/adapter/FileMetaAdapter;Lcom/foobnix/dao2/FileMeta;)Z
    .locals 2

    .line 76
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->defaultLongClick:I

    sget v1, Lcom/foobnix/model/AppState;->ACTION_BOOK_INFORMATION:I

    if-ne v0, v1, :cond_0

    .line 77
    invoke-static {p0, p1}, Lcom/foobnix/ui2/adapter/DefaultListeners;->getOnItemLongClickListenerFileInfo(Landroid/app/Activity;Lcom/foobnix/ui2/adapter/FileMetaAdapter;)Lcom/foobnix/android/utils/ResultResponse;

    move-result-object p0

    invoke-interface {p0, p2}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 78
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->defaultLongClick:I

    sget v1, Lcom/foobnix/model/AppState;->ACTION_BOOK_MENU:I

    if-ne v0, v1, :cond_1

    .line 79
    invoke-static {p0, p1}, Lcom/foobnix/ui2/adapter/DefaultListeners;->getOnMenuClick(Landroid/app/Activity;Lcom/foobnix/ui2/adapter/FileMetaAdapter;)Lcom/foobnix/android/utils/ResultResponse;

    move-result-object p0

    invoke-interface {p0, p2}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static onLongClickChooser(Landroid/app/Activity;Lcom/foobnix/ui2/adapter/FileMetaAdapter;)Lcom/foobnix/android/utils/ResultResponse;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Lcom/foobnix/ui2/adapter/FileMetaAdapter;",
            ")",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;"
        }
    .end annotation

    .line 75
    new-instance v0, Lcom/foobnix/ui2/adapter/DefaultListeners$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1}, Lcom/foobnix/ui2/adapter/DefaultListeners$$ExternalSyntheticLambda3;-><init>(Landroid/app/Activity;Lcom/foobnix/ui2/adapter/FileMetaAdapter;)V

    return-object v0
.end method

.method private static removeCloudFile(Landroid/app/Activity;Lcom/foobnix/ui2/adapter/FileMetaAdapter;Lcom/foobnix/dao2/FileMeta;)V
    .locals 1

    .line 350
    new-instance v0, Lcom/foobnix/ui2/adapter/DefaultListeners$4;

    invoke-direct {v0, p0, p2, p1}, Lcom/foobnix/ui2/adapter/DefaultListeners$4;-><init>(Landroid/app/Activity;Lcom/foobnix/dao2/FileMeta;Lcom/foobnix/ui2/adapter/FileMetaAdapter;)V

    const/4 p0, 0x0

    new-array p0, p0, [Ljava/lang/Object;

    .line 402
    invoke-virtual {v0, p0}, Lcom/foobnix/ui2/adapter/DefaultListeners$4;->execute([Ljava/lang/Object;)V

    return-void
.end method

.method private static removeSyncFile(Landroid/app/Activity;Lcom/foobnix/ui2/adapter/FileMetaAdapter;Lcom/foobnix/dao2/FileMeta;)V
    .locals 1

    .line 293
    new-instance v0, Lcom/foobnix/ui2/adapter/DefaultListeners$3;

    invoke-direct {v0, p0, p2, p1}, Lcom/foobnix/ui2/adapter/DefaultListeners$3;-><init>(Landroid/app/Activity;Lcom/foobnix/dao2/FileMeta;Lcom/foobnix/ui2/adapter/FileMetaAdapter;)V

    const/4 p0, 0x0

    new-array p0, p0, [Ljava/lang/Object;

    .line 346
    invoke-virtual {v0, p0}, Lcom/foobnix/ui2/adapter/DefaultListeners$3;->execute([Ljava/lang/Object;)V

    return-void
.end method

.method public static showBooksByTag(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 3

    .line 87
    new-instance v0, Landroid/content/Intent;

    sget-object v1, Lcom/foobnix/ui2/fragment/UIFragment;->INTENT_TINT_CHANGE:Ljava/lang/String;

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcom/foobnix/ui2/MainTabs2;->EXTRA_PAGE_NUMBER:Ljava/lang/String;

    sget-object v2, Lcom/foobnix/pdf/info/wrapper/UITab;->SearchFragment:Lcom/foobnix/pdf/info/wrapper/UITab;

    .line 89
    invoke-static {v2}, Lcom/foobnix/pdf/info/wrapper/UITab;->getCurrentTabIndex(Lcom/foobnix/pdf/info/wrapper/UITab;)I

    move-result v2

    .line 88
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v0

    .line 91
    invoke-static {p0}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroidx/localbroadcastmanager/content/LocalBroadcastManager;

    move-result-object p0

    .line 92
    invoke-virtual {p0, v0}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    .line 94
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p0

    new-instance v0, Lcom/foobnix/pdf/search/activity/msg/OpenTagMessage;

    invoke-direct {v0, p1}, Lcom/foobnix/pdf/search/activity/msg/OpenTagMessage;-><init>(Ljava/lang/String;)V

    .line 95
    invoke-virtual {p0, v0}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void
.end method
