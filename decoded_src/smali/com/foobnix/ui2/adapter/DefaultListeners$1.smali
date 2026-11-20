.class Lcom/foobnix/ui2/adapter/DefaultListeners$1;
.super Ljava/lang/Object;
.source "DefaultListeners.java"

# interfaces
.implements Lcom/foobnix/android/utils/ResultResponse;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/adapter/DefaultListeners;->getOnItemClickListener(Landroid/app/Activity;)Lcom/foobnix/android/utils/ResultResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/foobnix/android/utils/ResultResponse<",
        "Lcom/foobnix/dao2/FileMeta;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 105
    iput-object p1, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$1;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResultRecive(Lcom/foobnix/dao2/FileMeta;)Z
    .locals 5

    .line 114
    invoke-virtual {p1}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v0

    const-string v1, ".playlist"

    .line 115
    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 116
    iget-object v0, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$1;->val$a:Landroid/app/Activity;

    invoke-virtual {p1}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x0

    invoke-static {v0, p1, v2}, Lcom/foobnix/pdf/info/view/DialogsPlaylist;->showPlayList(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)V

    return v1

    .line 120
    :cond_0
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v0

    .line 121
    invoke-virtual {v0, p1}, Lcom/foobnix/ui2/AppDB;->isFolder(Lcom/foobnix/dao2/FileMeta;)Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_1

    .line 123
    invoke-virtual {p1}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v3

    const-string v4, "cloud-"

    .line 124
    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 126
    iget-object v0, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$1;->val$a:Landroid/app/Activity;

    new-instance v1, Lcom/foobnix/ui2/adapter/DefaultListeners$1$1;

    invoke-direct {v1, p0, p1}, Lcom/foobnix/ui2/adapter/DefaultListeners$1$1;-><init>(Lcom/foobnix/ui2/adapter/DefaultListeners$1;Lcom/foobnix/dao2/FileMeta;)V

    invoke-static {v0, p1, v1}, Lcom/foobnix/pdf/info/view/Downloader;->openOrDownload(Landroid/app/Activity;Lcom/foobnix/dao2/FileMeta;Ljava/lang/Runnable;)V

    return v2

    .line 146
    :cond_1
    iget-object v3, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$1;->val$a:Landroid/app/Activity;

    invoke-static {v3, p1}, Lcom/foobnix/ui2/adapter/DefaultListeners;->-$$Nest$smisTagCicked(Landroid/app/Activity;Lcom/foobnix/dao2/FileMeta;)Z

    move-result v3

    if-eqz v3, :cond_2

    return v1

    :cond_2
    if-eqz v0, :cond_3

    .line 152
    sget-object v0, Lcom/foobnix/pdf/info/wrapper/UITab;->BrowseFragment:Lcom/foobnix/pdf/info/wrapper/UITab;

    invoke-static {v0}, Lcom/foobnix/pdf/info/wrapper/UITab;->getCurrentTabIndex(Lcom/foobnix/pdf/info/wrapper/UITab;)I

    move-result v0

    .line 153
    new-instance v1, Landroid/content/Intent;

    sget-object v3, Lcom/foobnix/ui2/fragment/UIFragment;->INTENT_TINT_CHANGE:Ljava/lang/String;

    invoke-direct {v1, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    sget-object v3, Lcom/foobnix/ui2/MainTabs2;->EXTRA_PAGE_NUMBER:Ljava/lang/String;

    .line 155
    invoke-virtual {v1, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v1

    .line 158
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-object v3, v3, Lcom/foobnix/model/AppState;->tabsOrder9:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v3, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v3, "EXTRA_PAGE_NUMBER"

    invoke-static {v3, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 160
    iget-object v0, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$1;->val$a:Landroid/app/Activity;

    invoke-static {v0}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroidx/localbroadcastmanager/content/LocalBroadcastManager;

    move-result-object v0

    .line 161
    invoke-virtual {v0, v1}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    .line 163
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/search/activity/msg/OpenDirMessage;

    .line 164
    invoke-virtual {p1}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Lcom/foobnix/pdf/search/activity/msg/OpenDirMessage;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    goto :goto_0

    .line 167
    :cond_3
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppSP;->readingMode:I

    const/4 v3, 0x5

    if-ne v0, v3, :cond_4

    .line 168
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object v0

    new-instance v1, Lcom/foobnix/model/SimpleMeta;

    .line 169
    invoke-virtual {p1}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Lcom/foobnix/model/SimpleMeta;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/foobnix/model/AppData;->addRecent(Lcom/foobnix/model/SimpleMeta;)V

    .line 170
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/search/activity/msg/NotifyAllFragments;

    invoke-direct {v1}, Lcom/foobnix/pdf/search/activity/msg/NotifyAllFragments;-><init>()V

    .line 171
    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 172
    iget-object v0, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$1;->val$a:Landroid/app/Activity;

    new-instance v1, Ljava/io/File;

    invoke-virtual {p1}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/ExtUtils;->openWith(Landroid/content/Context;Ljava/io/File;)V

    return v2

    .line 176
    :cond_4
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppSP;->readingMode:I

    const/4 v3, 0x4

    if-ne v0, v3, :cond_5

    .line 177
    invoke-virtual {p1}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 176
    invoke-static {v0}, Lcom/foobnix/pdf/info/ExtUtils;->isExteralSD(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 178
    iget-object v0, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$1;->val$a:Landroid/app/Activity;

    new-instance v3, Ljava/io/File;

    invoke-virtual {p1}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v3, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance p1, Lcom/foobnix/ui2/adapter/DefaultListeners$1$2;

    invoke-direct {p1, p0}, Lcom/foobnix/ui2/adapter/DefaultListeners$1$2;-><init>(Lcom/foobnix/ui2/adapter/DefaultListeners$1;)V

    invoke-static {v0, v3, v1, p1}, Lcom/foobnix/pdf/info/view/Dialogs;->showTagsDialog(Landroid/app/Activity;Ljava/io/File;ZLjava/lang/Runnable;)V

    goto :goto_0

    .line 186
    :cond_5
    iget-object v0, p0, Lcom/foobnix/ui2/adapter/DefaultListeners$1;->val$a:Landroid/app/Activity;

    invoke-static {v0, p1}, Lcom/foobnix/pdf/info/ExtUtils;->openFile(Landroid/app/Activity;Lcom/foobnix/dao2/FileMeta;)V

    :goto_0
    return v2
.end method

.method public bridge synthetic onResultRecive(Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 105
    check-cast p1, Lcom/foobnix/dao2/FileMeta;

    invoke-virtual {p0, p1}, Lcom/foobnix/ui2/adapter/DefaultListeners$1;->onResultRecive(Lcom/foobnix/dao2/FileMeta;)Z

    move-result p1

    return p1
.end method
