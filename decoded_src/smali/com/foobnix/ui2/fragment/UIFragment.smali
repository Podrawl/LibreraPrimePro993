.class public abstract Lcom/foobnix/ui2/fragment/UIFragment;
.super Landroidx/fragment/app/Fragment;
.source "UIFragment.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Landroidx/fragment/app/Fragment;"
    }
.end annotation


# static fields
.field public static INTENT_TINT_CHANGE:Ljava/lang/String; = "INTENT_TINT_CHANGE"


# instance fields
.field protected volatile MyProgressBar:Lcom/foobnix/pdf/info/view/MyProgressBar;

.field adFrame:Landroid/view/View;

.field broadcastReceiver:Landroid/content/BroadcastReceiver;

.field handler:Landroid/os/Handler;

.field volatile inProgress:Z

.field isSecondTime:Z

.field listHash:I

.field protected recyclerView:Landroidx/recyclerview/widget/RecyclerView;

.field swipeRefreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;


# direct methods
.method public static synthetic $r8$lambda$WKGoTY6RvULRTU6mhYSWrFWYNYE(Lcom/foobnix/ui2/fragment/UIFragment;)V
    .locals 0

    invoke-direct {p0}, Lcom/foobnix/ui2/fragment/UIFragment;->lambda$populate$0()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 54
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    const/4 v0, 0x0

    .line 61
    iput v0, p0, Lcom/foobnix/ui2/fragment/UIFragment;->listHash:I

    .line 62
    new-instance v1, Lcom/foobnix/ui2/fragment/UIFragment$1;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/UIFragment$1;-><init>(Lcom/foobnix/ui2/fragment/UIFragment;)V

    iput-object v1, p0, Lcom/foobnix/ui2/fragment/UIFragment;->broadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 75
    iput-boolean v0, p0, Lcom/foobnix/ui2/fragment/UIFragment;->inProgress:Z

    .line 202
    iput-boolean v0, p0, Lcom/foobnix/ui2/fragment/UIFragment;->isSecondTime:Z

    return-void
.end method

.method private synthetic lambda$populate$0()V
    .locals 3

    .line 274
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/UIFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 278
    :cond_0
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/UIFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    new-instance v1, Lcom/foobnix/ui2/fragment/UIFragment$3;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/UIFragment$3;-><init>(Lcom/foobnix/ui2/fragment/UIFragment;)V

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 295
    :try_start_0
    iput-boolean v0, p0, Lcom/foobnix/ui2/fragment/UIFragment;->inProgress:Z

    .line 296
    invoke-direct {p0}, Lcom/foobnix/ui2/fragment/UIFragment;->prepareDataInBackgroundSync()Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 298
    iput-boolean v1, p0, Lcom/foobnix/ui2/fragment/UIFragment;->inProgress:Z

    .line 301
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/UIFragment;->isDetached()Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/UIFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-static {v1}, Lcom/foobnix/android/utils/Apps;->isDestroyedActivity(Landroid/app/Activity;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 305
    :cond_1
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/UIFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    new-instance v2, Lcom/foobnix/ui2/fragment/UIFragment$4;

    invoke-direct {v2, p0, v0}, Lcom/foobnix/ui2/fragment/UIFragment$4;-><init>(Lcom/foobnix/ui2/fragment/UIFragment;Ljava/util/List;)V

    invoke-virtual {v1, v2}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_2
    :goto_0
    return-void

    :catchall_0
    move-exception v0

    .line 298
    iput-boolean v1, p0, Lcom/foobnix/ui2/fragment/UIFragment;->inProgress:Z

    .line 300
    throw v0
.end method

.method private prepareDataInBackgroundSync()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    .line 171
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/UIFragment;->getNameAndIconRes()Landroidx/core/util/Pair;

    move-result-object v0

    iget-object v0, v0, Landroidx/core/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/foobnix/ui2/fragment/UIFragment;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "prepareDataInBackground"

    filled-new-array {v1, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "UI-Fragment"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 172
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/UIFragment;->prepareDataInBackground()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public bindAdapter(Lcom/foobnix/ui2/adapter/FileMetaAdapter;)V
    .locals 1

    .line 163
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/UIFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/foobnix/ui2/adapter/DefaultListeners;->bindAdapter(Landroid/app/Activity;Lcom/foobnix/ui2/adapter/FileMetaAdapter;)V

    return-void
.end method

.method public bindAuthorsSeriesAdapter(Lcom/foobnix/ui2/adapter/FileMetaAdapter;)V
    .locals 1

    .line 167
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/UIFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/foobnix/ui2/adapter/DefaultListeners;->bindAdapterAuthorSerias(Landroid/app/Activity;Lcom/foobnix/ui2/adapter/FileMetaAdapter;)V

    return-void
.end method

.method public abstract getNameAndIconRes()Landroidx/core/util/Pair;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroidx/core/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end method

.method public isBackPressed()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isInProgress()Z
    .locals 1

    .line 263
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/UIFragment;->MyProgressBar:Lcom/foobnix/pdf/info/view/MyProgressBar;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/foobnix/ui2/fragment/UIFragment;->MyProgressBar:Lcom/foobnix/pdf/info/view/MyProgressBar;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyProgressBar;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public abstract notifyFragment()V
.end method

.method public notifyUpdateFragment(Lcom/foobnix/pdf/search/activity/msg/NotifyAllFragments;)V
    .locals 0
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    .line 159
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/UIFragment;->notifyFragment()V

    return-void
.end method

.method public notifyUpdateFragment(Lcom/foobnix/pdf/search/activity/msg/UpdateAllFragments;)V
    .locals 0
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    .line 153
    sget p1, Lcom/foobnix/sys/TempHolder;->listHash:I

    add-int/lit8 p1, p1, 0x1

    sput p1, Lcom/foobnix/sys/TempHolder;->listHash:I

    .line 154
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/UIFragment;->onSelectFragment()V

    return-void
.end method

.method public onAttach(Landroid/content/Context;)V
    .locals 1

    .line 81
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onAttach(Landroid/content/Context;)V

    .line 82
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/foobnix/ui2/fragment/UIFragment;->handler:Landroid/os/Handler;

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    .line 197
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 198
    sget p1, Lcom/foobnix/sys/TempHolder;->listHash:I

    add-int/lit8 p1, p1, 0x1

    sput p1, Lcom/foobnix/sys/TempHolder;->listHash:I

    .line 199
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/UIFragment;->onSelectFragment()V

    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 248
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroy()V

    .line 249
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/UIFragment;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 251
    :try_start_0
    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 253
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public onDetach()V
    .locals 2

    .line 124
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDetach()V

    .line 125
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/UIFragment;->handler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    return-void
.end method

.method public onDoubleClick()V
    .locals 0

    return-void
.end method

.method public onGridList(ILandroid/widget/ImageView;Lcom/foobnix/ui2/adapter/FileMetaAdapter;Lcom/foobnix/ui2/adapter/AuthorsAdapter2;)V
    .locals 6

    if-nez p3, :cond_0

    goto/16 :goto_2

    :cond_0
    if-eqz p2, :cond_1

    .line 334
    invoke-static {p2, p1}, Lcom/foobnix/pdf/info/wrapper/PopupHelper;->updateGridOrListIcon(Landroid/widget/ImageView;I)V

    :cond_1
    const/4 p2, 0x0

    const/4 v0, 0x2

    if-ne p1, v0, :cond_2

    .line 338
    new-instance p1, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/UIFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p4

    invoke-direct {p1, p4}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    .line 339
    iget-object p4, p0, Lcom/foobnix/ui2/fragment/UIFragment;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p4, p1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 340
    invoke-virtual {p3, p2}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->setAdapterType(I)V

    .line 341
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/UIFragment;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1, p3}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    goto/16 :goto_1

    :cond_2
    const/4 v1, 0x1

    const/4 v2, 0x3

    if-eq p1, v2, :cond_5

    if-ne p1, v1, :cond_3

    goto/16 :goto_0

    :cond_3
    const/16 v3, 0x8

    .line 392
    new-array v4, v3, [Ljava/lang/Integer;

    const/16 v5, 0xb

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, p2

    const/16 p2, 0xc

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    aput-object p2, v4, v1

    const/4 p2, 0x4

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v4, v0

    const/4 v1, 0x6

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v2

    const/4 v2, 0x5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, p2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v4, v2

    const/16 v2, 0x9

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v4, v1

    const/16 v1, 0xa

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x7

    aput-object v1, v4, v2

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 393
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 394
    new-instance p1, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/UIFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    invoke-direct {p1, p2}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    .line 395
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/UIFragment;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p2, p1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 396
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/UIFragment;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1, p4}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    goto :goto_1

    :cond_4
    if-ne p1, v2, :cond_7

    .line 398
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenWidthDP()I

    move-result p1

    const/16 p4, 0x12c

    invoke-static {p4}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result p4

    div-int/2addr p1, p4

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 399
    new-instance p4, Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/UIFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-direct {p4, v0, p1}, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(Landroid/content/Context;I)V

    .line 401
    new-instance v0, Lcom/foobnix/ui2/fragment/UIFragment$6;

    invoke-direct {v0, p0, p3, p1}, Lcom/foobnix/ui2/fragment/UIFragment$6;-><init>(Lcom/foobnix/ui2/fragment/UIFragment;Lcom/foobnix/ui2/adapter/FileMetaAdapter;I)V

    invoke-virtual {p4, v0}, Landroidx/recyclerview/widget/GridLayoutManager;->setSpanSizeLookup(Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;)V

    .line 429
    invoke-virtual {p3, p2}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->setAdapterType(I)V

    .line 430
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/UIFragment;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1, p4}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 431
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/UIFragment;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1, p3}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    goto :goto_1

    .line 344
    :cond_5
    :goto_0
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenWidthDP()I

    move-result p2

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p4

    iget p4, p4, Lcom/foobnix/model/AppState;->coverBigSize:I

    div-int/2addr p2, p4

    invoke-static {v1, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 346
    new-instance p4, Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/UIFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-direct {p4, v0, p2}, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(Landroid/content/Context;I)V

    .line 348
    new-instance v0, Lcom/foobnix/ui2/fragment/UIFragment$5;

    invoke-direct {v0, p0, p3, p2}, Lcom/foobnix/ui2/fragment/UIFragment$5;-><init>(Lcom/foobnix/ui2/fragment/UIFragment;Lcom/foobnix/ui2/adapter/FileMetaAdapter;I)V

    invoke-virtual {p4, v0}, Landroidx/recyclerview/widget/GridLayoutManager;->setSpanSizeLookup(Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;)V

    if-ne p1, v2, :cond_6

    move v1, v2

    .line 388
    :cond_6
    invoke-virtual {p3, v1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->setAdapterType(I)V

    .line 389
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/UIFragment;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1, p4}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 390
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/UIFragment;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1, p3}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 435
    :cond_7
    :goto_1
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/UIFragment;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    instance-of p2, p1, Lcom/foobnix/ui2/fast/FastScrollRecyclerView;

    if-eqz p2, :cond_8

    .line 436
    check-cast p1, Lcom/foobnix/ui2/fast/FastScrollRecyclerView;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fast/FastScrollRecyclerView;->myConfiguration()V

    :cond_8
    :goto_2
    return-void
.end method

.method public onKeyDown(I)Z
    .locals 4

    .line 441
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/UIFragment;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 444
    :cond_0
    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_1

    return v1

    .line 448
    :cond_1
    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v2

    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result v0

    add-int/2addr v2, v0

    const/4 v0, 0x2

    invoke-static {v0}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v0

    add-int/2addr v2, v0

    .line 450
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/model/AppState;->getNextKeys()Ljava/util/List;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v3, 0x1

    if-eqz v0, :cond_2

    .line 451
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/UIFragment;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1, v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->scrollBy(II)V

    return v3

    .line 455
    :cond_2
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/model/AppState;->getPrevKeys()Ljava/util/List;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 456
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/UIFragment;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    mul-int/lit8 v2, v2, -0x1

    invoke-virtual {p1, v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->scrollBy(II)V

    return v3

    :cond_3
    return v1
.end method

.method public onPause()V
    .locals 2

    .line 230
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onPause()V

    .line 231
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/UIFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 232
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/UIFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroidx/localbroadcastmanager/content/LocalBroadcastManager;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/UIFragment;->broadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 233
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public onResume()V
    .locals 4

    .line 206
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    .line 207
    iget-boolean v0, p0, Lcom/foobnix/ui2/fragment/UIFragment;->isSecondTime:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "isSecondTime"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 208
    iget-boolean v0, p0, Lcom/foobnix/ui2/fragment/UIFragment;->isSecondTime:Z

    if-eqz v0, :cond_0

    .line 210
    :try_start_0
    sget-object v0, Lcom/foobnix/LibreraApp;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/bumptech/glide/RequestManager;->resumeRequests()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 212
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 215
    :goto_0
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/UIFragment;->notifyFragment()V

    .line 218
    :cond_0
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/UIFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 219
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/UIFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroidx/localbroadcastmanager/content/LocalBroadcastManager;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/UIFragment;->broadcastReceiver:Landroid/content/BroadcastReceiver;

    new-instance v2, Landroid/content/IntentFilter;

    sget-object v3, Lcom/foobnix/ui2/fragment/UIFragment;->INTENT_TINT_CHANGE:Ljava/lang/String;

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 220
    invoke-virtual {v0, v1, v2}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    .line 221
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V

    :cond_1
    const/4 v0, 0x1

    .line 224
    iput-boolean v0, p0, Lcom/foobnix/ui2/fragment/UIFragment;->isSecondTime:Z

    return-void
.end method

.method public onReviceOpenDir(Lcom/foobnix/pdf/search/activity/msg/OpenDirMessage;)V
    .locals 0
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
    .end annotation

    .line 239
    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/msg/OpenDirMessage;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/foobnix/ui2/fragment/UIFragment;->onReviceOpenDir(Ljava/lang/String;)V

    return-void
.end method

.method public onReviceOpenDir(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public final onSelectFragment()V
    .locals 2

    .line 141
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/UIFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 144
    :cond_0
    iget v0, p0, Lcom/foobnix/ui2/fragment/UIFragment;->listHash:I

    sget v1, Lcom/foobnix/sys/TempHolder;->listHash:I

    if-eq v0, v1, :cond_1

    .line 145
    iget v0, p0, Lcom/foobnix/ui2/fragment/UIFragment;->listHash:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sget v1, Lcom/foobnix/sys/TempHolder;->listHash:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "TempHolder.listHash"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 146
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/UIFragment;->resetFragment()V

    .line 147
    sget v0, Lcom/foobnix/sys/TempHolder;->listHash:I

    iput v0, p0, Lcom/foobnix/ui2/fragment/UIFragment;->listHash:I

    :cond_1
    :goto_0
    return-void
.end method

.method public onTextRecive(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onTintChanged()V
    .locals 0

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 1

    .line 87
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/Fragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 90
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p2

    iget p2, p2, Lcom/foobnix/model/AppState;->appTheme:I

    const/4 v0, 0x3

    if-ne p2, v0, :cond_0

    const/4 p2, 0x1

    .line 91
    new-array p2, p2, [Landroid/view/View;

    const/4 v0, 0x0

    aput-object p1, p2, v0

    invoke-static {p2}, Lcom/foobnix/android/utils/TxtUtils;->setInkTextView([Landroid/view/View;)V

    .line 94
    :cond_0
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/UIFragment;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    instance-of p1, p1, Lcom/foobnix/ui2/fast/FastScrollRecyclerView;

    if-eqz p1, :cond_1

    .line 95
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/UIFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    sget p2, Lcom/foobnix/pdf/info/R$id;->swipeRefreshLayout:I

    invoke-virtual {p1, p2}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    iput-object p1, p0, Lcom/foobnix/ui2/fragment/UIFragment;->swipeRefreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    .line 97
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/UIFragment;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    check-cast p1, Lcom/foobnix/ui2/fast/FastScrollRecyclerView;

    new-instance p2, Lcom/foobnix/ui2/fragment/UIFragment$2;

    invoke-direct {p2, p0}, Lcom/foobnix/ui2/fragment/UIFragment$2;-><init>(Lcom/foobnix/ui2/fragment/UIFragment;)V

    invoke-virtual {p1, p2}, Lcom/foobnix/ui2/fast/FastScrollRecyclerView;->setFastScrollStateChangeListener(Lcom/foobnix/ui2/fast/FastScrollStateChangeListener;)V

    :cond_1
    return-void
.end method

.method public populate()V
    .locals 2

    .line 267
    iget-boolean v0, p0, Lcom/foobnix/ui2/fragment/UIFragment;->inProgress:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 268
    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "IN_PROGRESS"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 272
    :cond_0
    new-instance v0, Lcom/foobnix/ui2/fragment/UIFragment$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/foobnix/ui2/fragment/UIFragment$$ExternalSyntheticLambda0;-><init>(Lcom/foobnix/ui2/fragment/UIFragment;)V

    .line 323
    sget-object v1, Lcom/foobnix/pdf/info/AppsConfig;->executorService:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v1, v0}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public populateDataInUI(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "TT;>;)V"
        }
    .end annotation

    return-void
.end method

.method public prepareDataInBackground()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    const/4 v0, 0x0

    return-object v0
.end method

.method public abstract resetFragment()V
.end method

.method public sendNotifyTintChanged()V
    .locals 2

    .line 188
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/UIFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 189
    new-instance v0, Landroid/content/Intent;

    sget-object v1, Lcom/foobnix/ui2/fragment/UIFragment;->INTENT_TINT_CHANGE:Ljava/lang/String;

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 190
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/UIFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-static {v1}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroidx/localbroadcastmanager/content/LocalBroadcastManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    .line 191
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/UIFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->setNavBarTintColor(Landroid/app/Activity;)V

    :cond_0
    return-void
.end method
