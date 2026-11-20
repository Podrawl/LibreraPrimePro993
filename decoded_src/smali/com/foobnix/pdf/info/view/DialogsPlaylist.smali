.class public Lcom/foobnix/pdf/info/view/DialogsPlaylist;
.super Ljava/lang/Object;
.source "DialogsPlaylist.java"


# static fields
.field public static final LIMIT_MAX_BOOKS:I = 0x32

.field static create:Landroid/app/AlertDialog;

.field static mItemTouchHelper:Landroidx/recyclerview/widget/ItemTouchHelper;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addPlaylistDialog(Landroid/content/Context;Ljava/lang/Runnable;)V
    .locals 4

    .line 193
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 194
    sget v1, Lcom/foobnix/pdf/info/R$string;->create_playlist:I

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 196
    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 198
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 200
    sget v2, Lcom/foobnix/pdf/info/R$string;->cancel:I

    new-instance v3, Lcom/foobnix/pdf/info/view/DialogsPlaylist$5;

    invoke-direct {v3, v1}, Lcom/foobnix/pdf/info/view/DialogsPlaylist$5;-><init>(Landroid/widget/EditText;)V

    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 207
    sget v2, Lcom/foobnix/pdf/info/R$string;->add:I

    new-instance v3, Lcom/foobnix/pdf/info/view/DialogsPlaylist$6;

    invoke-direct {v3, v1}, Lcom/foobnix/pdf/info/view/DialogsPlaylist$6;-><init>(Landroid/widget/EditText;)V

    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 214
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 215
    new-instance v2, Lcom/foobnix/pdf/info/view/DialogsPlaylist$7;

    invoke-direct {v2}, Lcom/foobnix/pdf/info/view/DialogsPlaylist$7;-><init>()V

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 220
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    const/4 v2, -0x1

    .line 222
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v2

    new-instance v3, Lcom/foobnix/pdf/info/view/DialogsPlaylist$8;

    invoke-direct {v3, v1, p0, p1, v0}, Lcom/foobnix/pdf/info/view/DialogsPlaylist$8;-><init>(Landroid/widget/EditText;Landroid/content/Context;Ljava/lang/Runnable;Landroid/app/AlertDialog;)V

    .line 223
    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public static convert(Ljava/util/List;I)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;I)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 341
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 343
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/foobnix/dao2/FileMeta;

    .line 344
    invoke-virtual {v1}, Lcom/foobnix/dao2/FileMeta;->getCusType()Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v1}, Lcom/foobnix/dao2/FileMeta;->getCusType()Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x3

    .line 345
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    .line 348
    :cond_1
    invoke-virtual {v1}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-gez p1, :cond_0

    :cond_2
    return-object v0
.end method

.method public static dispalyPlaylist(Landroid/app/Activity;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
    .locals 11

    .line 359
    invoke-static {p0}, Lcom/foobnix/android/utils/Apps;->isDestroyedActivity(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_2

    if-nez p1, :cond_0

    goto/16 :goto_0

    .line 362
    :cond_0
    new-instance v5, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {v5, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 364
    sget v0, Lcom/foobnix/pdf/info/R$id;->playlistRecycleView:I

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Landroidx/recyclerview/widget/RecyclerView;

    .line 367
    new-instance v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-direct {v0, p0}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 368
    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;->setOrientation(I)V

    .line 369
    invoke-virtual {v8, v0}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 371
    sget v0, Lcom/foobnix/pdf/info/R$id;->playListName:I

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 372
    sget v2, Lcom/foobnix/pdf/info/R$id;->playListNameEdit:I

    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Landroid/widget/TextView;

    .line 373
    sget v2, Lcom/foobnix/pdf/info/R$id;->playListParent:I

    invoke-virtual {p0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 374
    sget v3, Lcom/foobnix/pdf/info/R$id;->closePlaylist:I

    invoke-virtual {p0, v3}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    .line 376
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    const/16 v4, 0x8

    .line 378
    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 379
    invoke-virtual {v8, v1}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    .line 380
    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    .line 382
    new-instance v9, Lcom/foobnix/pdf/info/view/DialogsPlaylist$13;

    invoke-direct {v9, v8, v3}, Lcom/foobnix/pdf/info/view/DialogsPlaylist$13;-><init>(Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/ImageView;)V

    .line 393
    new-instance v1, Lcom/foobnix/pdf/info/view/DialogsPlaylist$14;

    invoke-direct {v1, v9}, Lcom/foobnix/pdf/info/view/DialogsPlaylist$14;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v3, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 399
    invoke-interface {v9}, Ljava/lang/Runnable;->run()V

    .line 400
    new-instance v1, Lcom/foobnix/pdf/info/view/DialogsPlaylist$15;

    invoke-direct {v1, v9}, Lcom/foobnix/pdf/info/view/DialogsPlaylist$15;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v2, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 409
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "playlist"

    .line 410
    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 411
    invoke-static {v1}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 412
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/model/AppState;->playlistDefault:Ljava/lang/String;

    :cond_1
    move-object v3, v1

    .line 416
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 418
    sget-object v10, Lcom/foobnix/pdf/info/AppsConfig;->executorServiceSingle:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/foobnix/pdf/info/view/DialogsPlaylist$$ExternalSyntheticLambda0;

    move-object v2, p0

    move-object v7, p1

    invoke-direct/range {v1 .. v8}, Lcom/foobnix/pdf/info/view/DialogsPlaylist$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;Ljava/lang/String;Ljava/util/List;Landroid/os/Handler;Landroid/widget/TextView;Lcom/foobnix/pdf/info/wrapper/DocumentController;Landroidx/recyclerview/widget/RecyclerView;)V

    invoke-interface {v10, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 539
    new-instance p0, Ljava/lang/StringBuilder;

    const-string/jumbo p1, "\u2630 "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v2, v3}, Lcom/foobnix/pdf/info/Playlists;->formatPlaylistName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 540
    invoke-virtual {v6}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    check-cast p0, Landroid/view/ViewGroup;

    invoke-static {p0}, Lcom/foobnix/android/utils/TxtUtils;->updateAllLinks(Landroid/view/View;)V

    .line 542
    new-instance p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$$ExternalSyntheticLambda1;

    invoke-direct {p0, v9, v2, v7}, Lcom/foobnix/pdf/info/view/DialogsPlaylist$$ExternalSyntheticLambda1;-><init>(Ljava/lang/Runnable;Landroid/app/Activity;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_2
    :goto_0
    return-void
.end method

.method static synthetic lambda$dispalyPlaylist$0(Landroid/widget/TextView;)V
    .locals 1

    const/4 v0, 0x0

    .line 455
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method static synthetic lambda$dispalyPlaylist$1(Landroid/app/Activity;Ljava/util/List;Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/String;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;)V
    .locals 3

    .line 466
    invoke-static {p0}, Lcom/foobnix/android/utils/Apps;->isDestroyedActivity(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 470
    :cond_0
    new-instance v0, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;

    new-instance v1, Lcom/foobnix/pdf/info/view/DialogsPlaylist$16;

    invoke-direct {v1, p2, p0, p3}, Lcom/foobnix/pdf/info/view/DialogsPlaylist$16;-><init>(Lcom/foobnix/pdf/info/wrapper/DocumentController;Landroid/app/Activity;Ljava/lang/String;)V

    const/4 v2, 0x1

    invoke-direct {v0, p0, p1, v1, v2}, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;-><init>(Landroid/content/Context;Ljava/util/List;Lcom/foobnix/pdf/info/view/drag/OnStartDragListener;Z)V

    if-eqz p2, :cond_1

    .line 507
    invoke-virtual {p2}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentBook()Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 508
    invoke-virtual {p2}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentBook()Ljava/io/File;

    move-result-object p2

    .line 509
    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p2

    .line 510
    invoke-virtual {v0, p2}, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;->setCurrentPath(Ljava/lang/String;)V

    .line 511
    invoke-interface {p1, p2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    const/4 p2, 0x3

    if-le p1, p2, :cond_1

    sub-int/2addr p1, p2

    .line 513
    invoke-virtual {p4, p1}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    .line 517
    :cond_1
    invoke-virtual {p4, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 519
    new-instance p1, Lcom/foobnix/pdf/info/view/DialogsPlaylist$17;

    invoke-direct {p1, p0, p3, v0}, Lcom/foobnix/pdf/info/view/DialogsPlaylist$17;-><init>(Landroid/app/Activity;Ljava/lang/String;Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;)V

    invoke-virtual {p5, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method static synthetic lambda$dispalyPlaylist$2(Landroid/app/Activity;Ljava/lang/String;Ljava/util/List;Landroid/os/Handler;Landroid/widget/TextView;Lcom/foobnix/pdf/info/wrapper/DocumentController;Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 8

    .line 420
    invoke-static {p0}, Lcom/foobnix/android/utils/Apps;->isDestroyedActivity(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_3

    .line 423
    :cond_0
    const-string v0, "init"

    filled-new-array {v0, p1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "getFilesAndDirs"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 424
    const-string v0, ".recent"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    const/16 v2, 0x32

    if-eqz v0, :cond_1

    .line 425
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object v0

    .line 426
    invoke-virtual {v0, v1}, Lcom/foobnix/model/AppData;->getAllRecent(Z)Ljava/util/List;

    move-result-object v0

    .line 425
    invoke-static {v0, v2}, Lcom/foobnix/pdf/info/view/DialogsPlaylist;->convert(Ljava/util/List;I)Ljava/util/List;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto/16 :goto_2

    .line 427
    :cond_1
    const-string v0, ".favorites"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 428
    invoke-static {v1}, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->getFavoritesSorted(Z)Ljava/util/List;

    move-result-object v0

    invoke-static {v0, v2}, Lcom/foobnix/pdf/info/view/DialogsPlaylist;->convert(Ljava/util/List;I)Ljava/util/List;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_2

    .line 429
    :cond_2
    const-string v0, ".folder"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const-string v3, ""

    const-string v4, ".currentFolder"

    if-nez v1, :cond_5

    invoke-virtual {p1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_0

    .line 444
    :cond_3
    const-string v0, ".tags"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 449
    invoke-virtual {p1, v0, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 451
    invoke-static {v0}, Lcom/foobnix/model/Tags2;->getAllFilesByTag(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 452
    invoke-static {p2}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    goto :goto_2

    .line 454
    :cond_4
    new-instance v0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$$ExternalSyntheticLambda2;

    invoke-direct {v0, p4}, Lcom/foobnix/pdf/info/view/DialogsPlaylist$$ExternalSyntheticLambda2;-><init>(Landroid/widget/TextView;)V

    invoke-virtual {p3, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 457
    invoke-static {p1}, Lcom/foobnix/pdf/info/Playlists;->getPlaylistItems(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_2

    .line 432
    :cond_5
    :goto_0
    invoke-virtual {p1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    .line 433
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->displayPath:Ljava/lang/String;

    goto :goto_1

    .line 435
    :cond_6
    invoke-virtual {p1, v0, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 439
    :goto_1
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isDisplayAllFilesInFolder:Z

    const/4 v3, 0x1

    invoke-static {v0, v3, v1}, Lcom/foobnix/pdf/info/io/SearchCore;->getFilesAndDirs(Ljava/lang/String;ZZ)Ljava/util/List;

    move-result-object v0

    .line 440
    invoke-static {v0}, Lcom/foobnix/pdf/info/ExtUtils;->removeReadBooks(Ljava/util/List;)V

    .line 441
    invoke-static {v0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->sortItems(Ljava/util/List;)V

    .line 442
    invoke-static {v0, v2}, Lcom/foobnix/pdf/info/view/DialogsPlaylist;->convert(Ljava/util/List;I)Ljava/util/List;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 460
    :goto_2
    invoke-static {p0}, Lcom/foobnix/android/utils/Apps;->isDestroyedActivity(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_7

    :goto_3
    return-void

    .line 464
    :cond_7
    new-instance v1, Lcom/foobnix/pdf/info/view/DialogsPlaylist$$ExternalSyntheticLambda3;

    move-object v2, p0

    move-object v5, p1

    move-object v3, p2

    move-object v7, p4

    move-object v4, p5

    move-object v6, p6

    invoke-direct/range {v1 .. v7}, Lcom/foobnix/pdf/info/view/DialogsPlaylist$$ExternalSyntheticLambda3;-><init>(Landroid/app/Activity;Ljava/util/List;Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/String;Landroidx/recyclerview/widget/RecyclerView;Landroid/widget/TextView;)V

    invoke-virtual {p3, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static synthetic lambda$dispalyPlaylist$3(Ljava/lang/Runnable;Landroid/app/Activity;Lcom/foobnix/pdf/info/wrapper/DocumentController;Landroid/view/View;)V
    .locals 4

    .line 543
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isPlayListVisible:Z

    if-nez v0, :cond_0

    .line 544
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    const/4 p2, 0x1

    iput-boolean p2, p1, Lcom/foobnix/model/AppState;->isPlayListVisible:Z

    .line 545
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void

    .line 549
    :cond_0
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 550
    const-string v0, ".recent"

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 551
    const-string v0, ".favorites"

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 552
    const-string v0, ".currentFolder"

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 556
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object v0

    .line 557
    invoke-virtual {v0}, Lcom/foobnix/model/AppData;->getAllFavoriteFolders()Ljava/util/List;

    move-result-object v0

    .line 558
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 559
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/foobnix/dao2/FileMeta;

    .line 560
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, ".folder"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 564
    :cond_1
    invoke-static {}, Lcom/foobnix/pdf/info/Playlists;->getAllPlaylists()Ljava/util/List;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 566
    invoke-static {}, Lcom/foobnix/model/Tags2;->getAllTags()Ljava/util/List;

    move-result-object v0

    .line 567
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    .line 568
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 569
    invoke-static {v1}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_1

    .line 572
    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, ".tags"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 576
    :cond_3
    new-instance v0, Lcom/foobnix/pdf/info/view/MyPopupMenu;

    invoke-direct {v0, p3}, Lcom/foobnix/pdf/info/view/MyPopupMenu;-><init>(Landroid/view/View;)V

    .line 577
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    .line 578
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v1

    .line 579
    invoke-static {p1, p3}, Lcom/foobnix/pdf/info/Playlists;->formatPlaylistName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(Ljava/lang/String;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v1

    new-instance v2, Lcom/foobnix/pdf/info/view/DialogsPlaylist$18;

    invoke-direct {v2, p3, p1, p2}, Lcom/foobnix/pdf/info/view/DialogsPlaylist$18;-><init>(Ljava/lang/String;Landroid/app/Activity;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V

    .line 580
    invoke-virtual {v1, v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    goto :goto_2

    .line 609
    :cond_4
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->show()V

    return-void
.end method

.method public static showPlayList(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 7

    .line 252
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 253
    invoke-static {p0, p1}, Lcom/foobnix/pdf/info/Playlists;->formatPlaylistName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 255
    new-instance v1, Landroidx/recyclerview/widget/RecyclerView;

    invoke-direct {v1, p0}, Landroidx/recyclerview/widget/RecyclerView;-><init>(Landroid/content/Context;)V

    .line 257
    new-instance v2, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-direct {v2, p0}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 258
    invoke-virtual {v2, v3}, Landroidx/recyclerview/widget/LinearLayoutManager;->setOrientation(I)V

    .line 259
    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 261
    invoke-static {p1}, Lcom/foobnix/pdf/info/Playlists;->getPlaylistItems(Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    .line 263
    new-instance v4, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;

    new-instance v5, Lcom/foobnix/pdf/info/view/DialogsPlaylist$9;

    invoke-direct {v5, p1, v2, p0}, Lcom/foobnix/pdf/info/view/DialogsPlaylist$9;-><init>(Ljava/lang/String;Ljava/util/List;Landroid/content/Context;)V

    const/4 v6, 0x0

    invoke-direct {v4, p0, v2, v5, v6}, Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;-><init>(Landroid/content/Context;Ljava/util/List;Lcom/foobnix/pdf/info/view/drag/OnStartDragListener;Z)V

    .line 286
    invoke-virtual {v1, v4}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 288
    new-instance v5, Lcom/foobnix/pdf/info/view/DialogsPlaylist$10;

    invoke-direct {v5, v4, p1, p2}, Lcom/foobnix/pdf/info/view/DialogsPlaylist$10;-><init>(Lcom/foobnix/pdf/info/view/drag/PlaylistAdapter;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 301
    new-instance v6, Lcom/foobnix/pdf/info/view/drag/SimpleItemTouchHelperCallback;

    invoke-direct {v6, v4}, Lcom/foobnix/pdf/info/view/drag/SimpleItemTouchHelperCallback;-><init>(Lcom/foobnix/pdf/info/view/drag/ItemTouchHelperAdapter;)V

    .line 302
    new-instance v4, Landroidx/recyclerview/widget/ItemTouchHelper;

    invoke-direct {v4, v6}, Landroidx/recyclerview/widget/ItemTouchHelper;-><init>(Landroidx/recyclerview/widget/ItemTouchHelper$Callback;)V

    sput-object v4, Lcom/foobnix/pdf/info/view/DialogsPlaylist;->mItemTouchHelper:Landroidx/recyclerview/widget/ItemTouchHelper;

    .line 304
    invoke-virtual {v4, v1}, Landroidx/recyclerview/widget/ItemTouchHelper;->attachToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V

    .line 306
    new-instance v4, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    invoke-direct {v4, p0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;-><init>(Landroid/content/Context;)V

    .line 307
    invoke-virtual {v4, v3}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->setOrientation(I)V

    .line 309
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 311
    sget v1, Lcom/foobnix/pdf/info/R$string;->close:I

    new-instance v3, Lcom/foobnix/pdf/info/view/DialogsPlaylist$11;

    invoke-direct {v3, v5, p2}, Lcom/foobnix/pdf/info/view/DialogsPlaylist$11;-><init>(Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 320
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_0

    if-nez p2, :cond_0

    .line 321
    sget p2, Lcom/foobnix/pdf/info/R$string;->play:I

    new-instance v1, Lcom/foobnix/pdf/info/view/DialogsPlaylist$12;

    invoke-direct {v1, p1, v5, p0}, Lcom/foobnix/pdf/info/view/DialogsPlaylist$12;-><init>(Ljava/lang/String;Ljava/lang/Runnable;Landroid/content/Context;)V

    invoke-virtual {v0, p2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 336
    :cond_0
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public static showPlaylistsDialog(Landroid/content/Context;Ljava/lang/Runnable;Ljava/io/File;)V
    .locals 13

    .line 83
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    if-eqz p2, :cond_0

    .line 86
    sget v1, Lcom/foobnix/pdf/info/R$string;->add_to_playlist:I

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 89
    :cond_0
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    sget v2, Lcom/foobnix/pdf/info/R$layout;->dialog_tags:I

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 90
    invoke-virtual {v1, v2, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    .line 92
    sget v2, Lcom/foobnix/pdf/info/R$id;->listView1:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ListView;

    .line 93
    sget v3, Lcom/foobnix/pdf/info/R$id;->addTag:I

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 94
    sget v4, Lcom/foobnix/pdf/info/R$string;->create_playlist:I

    invoke-virtual {p0, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/foobnix/android/utils/TxtUtils;->underline(Landroid/widget/TextView;Ljava/lang/String;)Landroid/widget/TextView;

    .line 96
    invoke-static {}, Lcom/foobnix/pdf/info/Playlists;->getAllPlaylists()Ljava/util/List;

    move-result-object v8

    .line 98
    new-instance v5, Lcom/foobnix/pdf/info/view/DialogsPlaylist$1;

    sget v7, Lcom/foobnix/pdf/info/R$layout;->tag_item_text:I

    move-object v9, p0

    move-object v11, v8

    move-object v6, p0

    move-object v12, p1

    move-object v10, p2

    invoke-direct/range {v5 .. v12}, Lcom/foobnix/pdf/info/view/DialogsPlaylist$1;-><init>(Landroid/content/Context;ILjava/util/List;Landroid/content/Context;Ljava/io/File;Ljava/util/List;Ljava/lang/Runnable;)V

    .line 149
    new-instance p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist$2;

    invoke-direct {p0, v6, v8, v5}, Lcom/foobnix/pdf/info/view/DialogsPlaylist$2;-><init>(Landroid/content/Context;Ljava/util/List;Lcom/foobnix/android/utils/BaseItemLayoutAdapter;)V

    invoke-virtual {v3, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 163
    invoke-virtual {v2, v5}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 165
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 167
    sget p0, Lcom/foobnix/pdf/info/R$string;->close:I

    new-instance p1, Lcom/foobnix/pdf/info/view/DialogsPlaylist$3;

    invoke-direct {p1}, Lcom/foobnix/pdf/info/view/DialogsPlaylist$3;-><init>()V

    invoke-virtual {v0, p0, p1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 174
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p0

    sput-object p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist;->create:Landroid/app/AlertDialog;

    .line 175
    new-instance p1, Lcom/foobnix/pdf/info/view/DialogsPlaylist$4;

    invoke-direct {p1, v12, v6}, Lcom/foobnix/pdf/info/view/DialogsPlaylist$4;-><init>(Ljava/lang/Runnable;Landroid/content/Context;)V

    invoke-virtual {p0, p1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 188
    sget-object p0, Lcom/foobnix/pdf/info/view/DialogsPlaylist;->create:Landroid/app/AlertDialog;

    invoke-virtual {p0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method
