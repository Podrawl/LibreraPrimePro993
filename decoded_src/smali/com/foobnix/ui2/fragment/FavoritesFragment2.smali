.class public Lcom/foobnix/ui2/fragment/FavoritesFragment2;
.super Lcom/foobnix/ui2/fragment/UIFragment;
.source "FavoritesFragment2.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/foobnix/ui2/fragment/UIFragment<",
        "Lcom/foobnix/dao2/FileMeta;",
        ">;"
    }
.end annotation


# static fields
.field public static final PAIR:Landroidx/core/util/Pair;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/core/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field onListGrid:Landroid/widget/ImageView;

.field onSort:Landroid/widget/ImageView;

.field panelRecent:Landroid/view/View;

.field recentAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

.field sortOrder:Landroid/widget/ImageView;

.field syncronizedBooksTitle:Ljava/lang/String;


# direct methods
.method public static synthetic $r8$lambda$gwxGCuxaCEpXQhABL5EETHWUdhI(Lcom/foobnix/ui2/fragment/FavoritesFragment2;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->lambda$onCreateView$0(Landroid/view/View;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpopupMenu(Lcom/foobnix/ui2/fragment/FavoritesFragment2;Landroid/widget/ImageView;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->popupMenu(Landroid/widget/ImageView;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 48
    new-instance v0, Landroidx/core/util/Pair;

    sget v1, Lcom/foobnix/pdf/info/R$string;->starred:I

    .line 49
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget v2, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_49_star:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroidx/core/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    sput-object v0, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->PAIR:Landroidx/core/util/Pair;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 47
    invoke-direct {p0}, Lcom/foobnix/ui2/fragment/UIFragment;-><init>()V

    return-void
.end method

.method public static getFavoritesSorted(Z)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Ljava/util/List<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;"
        }
    .end annotation

    .line 453
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object v0

    .line 454
    invoke-virtual {v0, p0}, Lcom/foobnix/model/AppData;->getAllFavoriteFiles(Z)Ljava/util/List;

    move-result-object p0

    .line 456
    invoke-static {p0}, Lcom/foobnix/android/utils/TxtUtils;->isListNotEmpty(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 459
    :try_start_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->sortByFavorite:I

    if-nez v0, :cond_0

    .line 460
    sget-object v0, Lcom/foobnix/pdf/info/FileMetaComparators;->BY_PATH_NUMBER:Ljava/util/Comparator;

    invoke-static {p0, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    goto/16 :goto_0

    .line 461
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->sortByFavorite:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 462
    sget-object v0, Lcom/foobnix/pdf/info/FileMetaComparators;->BY_DATE:Ljava/util/Comparator;

    invoke-static {p0, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    goto/16 :goto_0

    .line 463
    :cond_1
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->sortByFavorite:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    .line 464
    sget-object v0, Lcom/foobnix/pdf/info/FileMetaComparators;->BY_SIZE:Ljava/util/Comparator;

    invoke-static {p0, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    goto :goto_0

    .line 465
    :cond_2
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->sortByFavorite:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_3

    .line 466
    sget-object v0, Lcom/foobnix/pdf/info/FileMetaComparators;->BR_BY_NUMBER1:Ljava/util/Comparator;

    invoke-static {p0, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    goto :goto_0

    .line 467
    :cond_3
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->sortByFavorite:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_4

    .line 468
    sget-object v0, Lcom/foobnix/pdf/info/FileMetaComparators;->BR_BY_PAGES:Ljava/util/Comparator;

    invoke-static {p0, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    goto :goto_0

    .line 469
    :cond_4
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->sortByFavorite:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_5

    .line 470
    sget-object v0, Lcom/foobnix/pdf/info/FileMetaComparators;->BR_BY_TITLE:Ljava/util/Comparator;

    invoke-static {p0, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 471
    invoke-static {}, Ljava/util/Comparator;->naturalOrder()Ljava/util/Comparator;

    goto :goto_0

    .line 472
    :cond_5
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->sortByFavorite:I

    const/4 v1, 0x6

    if-ne v0, v1, :cond_6

    .line 473
    sget-object v0, Lcom/foobnix/pdf/info/FileMetaComparators;->BR_BY_EXT:Ljava/util/Comparator;

    invoke-static {p0, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    goto :goto_0

    .line 474
    :cond_6
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->sortByFavorite:I

    const/4 v1, 0x7

    if-ne v0, v1, :cond_7

    .line 475
    sget-object v0, Lcom/foobnix/pdf/info/FileMetaComparators;->BR_BY_AUTHOR:Ljava/util/Comparator;

    invoke-static {p0, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    goto :goto_0

    .line 476
    :cond_7
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->sortByFavorite:I

    const/16 v1, 0x8

    if-ne v0, v1, :cond_8

    .line 477
    sget-object v0, Lcom/foobnix/pdf/info/FileMetaComparators;->BR_SORT_BY_STAR_TIME:Ljava/util/Comparator;

    invoke-static {p0, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 479
    :cond_8
    :goto_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->sortByFavoriteReverse:Z

    if-eqz v0, :cond_9

    .line 480
    invoke-static {p0}, Ljava/util/Collections;->reverse(Ljava/util/List;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 484
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :cond_9
    return-object p0
.end method

.method private synthetic lambda$onCreateView$0(Landroid/view/View;)V
    .locals 4

    .line 79
    new-instance v0, Lcom/foobnix/pdf/info/view/MyPopupMenu;

    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lcom/foobnix/pdf/info/view/MyPopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 80
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p1

    sget v1, Lcom/foobnix/pdf/info/R$string;->tags:I

    .line 81
    invoke-virtual {p0, v1}, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/model/AppState;->isShowFavTags:Z

    new-instance v3, Lcom/foobnix/ui2/fragment/FavoritesFragment2$1;

    invoke-direct {v3, p0}, Lcom/foobnix/ui2/fragment/FavoritesFragment2$1;-><init>(Lcom/foobnix/ui2/fragment/FavoritesFragment2;)V

    invoke-virtual {p1, v1, v2, v3}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->addCheckbox(Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    .line 88
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p1

    sget v1, Lcom/foobnix/pdf/info/R$string;->playlists:I

    .line 89
    invoke-virtual {p0, v1}, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/model/AppState;->isShowFavPlaylist:Z

    new-instance v3, Lcom/foobnix/ui2/fragment/FavoritesFragment2$2;

    invoke-direct {v3, p0}, Lcom/foobnix/ui2/fragment/FavoritesFragment2$2;-><init>(Lcom/foobnix/ui2/fragment/FavoritesFragment2;)V

    invoke-virtual {p1, v1, v2, v3}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->addCheckbox(Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    .line 96
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p1

    sget v1, Lcom/foobnix/pdf/info/R$string;->folders:I

    .line 97
    invoke-virtual {p0, v1}, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/model/AppState;->isShowFavFolders:Z

    new-instance v3, Lcom/foobnix/ui2/fragment/FavoritesFragment2$3;

    invoke-direct {v3, p0}, Lcom/foobnix/ui2/fragment/FavoritesFragment2$3;-><init>(Lcom/foobnix/ui2/fragment/FavoritesFragment2;)V

    invoke-virtual {p1, v1, v2, v3}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->addCheckbox(Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    .line 104
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p1

    sget v1, Lcom/foobnix/pdf/info/R$string;->books:I

    .line 105
    invoke-virtual {p0, v1}, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/model/AppState;->isShowFavBooks:Z

    new-instance v3, Lcom/foobnix/ui2/fragment/FavoritesFragment2$4;

    invoke-direct {v3, p0}, Lcom/foobnix/ui2/fragment/FavoritesFragment2$4;-><init>(Lcom/foobnix/ui2/fragment/FavoritesFragment2;)V

    invoke-virtual {p1, v1, v2, v3}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->addCheckbox(Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    .line 112
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p1

    sget v1, Lcom/foobnix/pdf/info/R$string;->synced_books:I

    .line 113
    invoke-virtual {p0, v1}, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/model/AppState;->isShowSyncBooks:Z

    new-instance v3, Lcom/foobnix/ui2/fragment/FavoritesFragment2$5;

    invoke-direct {v3, p0}, Lcom/foobnix/ui2/fragment/FavoritesFragment2$5;-><init>(Lcom/foobnix/ui2/fragment/FavoritesFragment2;)V

    invoke-virtual {p1, v1, v2, v3}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->addCheckbox(Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    .line 121
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p1

    sget v1, Lcom/foobnix/pdf/info/R$string;->discarded_books:I

    .line 122
    invoke-virtual {p0, v1}, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/model/AppState;->isShowDiscardedBooks:Z

    new-instance v3, Lcom/foobnix/ui2/fragment/FavoritesFragment2$6;

    invoke-direct {v3, p0}, Lcom/foobnix/ui2/fragment/FavoritesFragment2$6;-><init>(Lcom/foobnix/ui2/fragment/FavoritesFragment2;)V

    invoke-virtual {p1, v1, v2, v3}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->addCheckbox(Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    .line 130
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p1

    .line 131
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isShowTestBooks:Z

    new-instance v2, Lcom/foobnix/ui2/fragment/FavoritesFragment2$7;

    invoke-direct {v2, p0}, Lcom/foobnix/ui2/fragment/FavoritesFragment2$7;-><init>(Lcom/foobnix/ui2/fragment/FavoritesFragment2;)V

    const-string v3, "Testing books"

    invoke-virtual {p1, v3, v1, v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->addCheckbox(Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    .line 138
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->show()V

    return-void
.end method

.method private popupMenu(Landroid/widget/ImageView;)V
    .locals 10

    .line 298
    new-instance v0, Lcom/foobnix/pdf/info/view/MyPopupMenu;

    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lcom/foobnix/pdf/info/view/MyPopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 299
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/wrapper/PopupHelper;->addPROIcon(Lcom/foobnix/pdf/info/view/MyPopupMenu;Landroid/content/Context;)V

    const/4 v1, 0x4

    .line 301
    new-array v2, v1, [Ljava/lang/Integer;

    sget v3, Lcom/foobnix/pdf/info/R$string;->list:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    sget v3, Lcom/foobnix/pdf/info/R$string;->compact:I

    .line 302
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v5, 0x1

    aput-object v3, v2, v5

    sget v3, Lcom/foobnix/pdf/info/R$string;->grid:I

    .line 303
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v7, 0x2

    aput-object v3, v2, v7

    sget v3, Lcom/foobnix/pdf/info/R$string;->cover:I

    .line 304
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v8, 0x3

    aput-object v3, v2, v8

    .line 301
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v9

    .line 307
    new-array v2, v1, [Ljava/lang/Integer;

    sget v3, Lcom/foobnix/pdf/info/R$drawable;->my_glyphicons_114_paragraph_justify:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v4

    sget v3, Lcom/foobnix/pdf/info/R$drawable;->my_glyphicons_114_justify_compact:I

    .line 308
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v5

    sget v3, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_157_thumbnails:I

    .line 309
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v7

    sget v3, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_158_thumbnails_small:I

    .line 310
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v8

    .line 307
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    .line 312
    new-array v1, v1, [Ljava/lang/Integer;

    .line 313
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v4

    const/4 v3, 0x7

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v7

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v8

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    move v5, v4

    .line 315
    :goto_0
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v3

    if-ge v5, v3, :cond_0

    .line 317
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v3

    .line 318
    invoke-interface {v9, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v3

    .line 319
    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setIcon(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v8

    move-object v7, v2

    new-instance v2, Lcom/foobnix/ui2/fragment/FavoritesFragment2$15;

    move-object v3, p0

    move-object v6, p1

    move-object v4, v1

    invoke-direct/range {v2 .. v7}, Lcom/foobnix/ui2/fragment/FavoritesFragment2$15;-><init>(Lcom/foobnix/ui2/fragment/FavoritesFragment2;Ljava/util/List;ILandroid/widget/ImageView;Ljava/util/List;)V

    .line 320
    invoke-virtual {v8, v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    add-int/lit8 v5, v5, 0x1

    move-object v2, v7

    goto :goto_0

    .line 333
    :cond_0
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->show()V

    return-void
.end method


# virtual methods
.method public getNameAndIconRes()Landroidx/core/util/Pair;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroidx/core/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 57
    sget-object v0, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->PAIR:Landroidx/core/util/Pair;

    return-object v0
.end method

.method public notifyFragment()V
    .locals 0

    .line 505
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->populate()V

    return-void
.end method

.method public onBackAction()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    .line 61
    sget p3, Lcom/foobnix/pdf/info/R$layout;->fragment_starred:I

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 63
    sget p2, Lcom/foobnix/pdf/info/R$id;->recyclerView:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroidx/recyclerview/widget/RecyclerView;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 64
    sget p2, Lcom/foobnix/pdf/info/R$id;->panelRecent:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->panelRecent:Landroid/view/View;

    .line 66
    new-instance p2, Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-direct {p2}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;-><init>()V

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->recentAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    const/4 p3, 0x1

    .line 67
    iput p3, p2, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->tempValue:I

    .line 68
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->recentAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-virtual {p0, p2}, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->bindAdapter(Lcom/foobnix/ui2/adapter/FileMetaAdapter;)V

    .line 69
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->recentAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-virtual {p0, p2}, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->bindAuthorsSeriesAdapter(Lcom/foobnix/ui2/adapter/FileMetaAdapter;)V

    .line 71
    sget p2, Lcom/foobnix/pdf/info/R$string;->synchronized_books:I

    invoke-virtual {p0, p2}, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->syncronizedBooksTitle:Ljava/lang/String;

    .line 73
    sget p2, Lcom/foobnix/pdf/info/R$id;->onSort:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->onSort:Landroid/widget/ImageView;

    .line 74
    sget p2, Lcom/foobnix/pdf/info/R$id;->sortOrder:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->sortOrder:Landroid/widget/ImageView;

    .line 76
    sget p2, Lcom/foobnix/pdf/info/R$id;->onShowMenu:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance p3, Lcom/foobnix/ui2/fragment/FavoritesFragment2$$ExternalSyntheticLambda0;

    invoke-direct {p3, p0}, Lcom/foobnix/ui2/fragment/FavoritesFragment2$$ExternalSyntheticLambda0;-><init>(Lcom/foobnix/ui2/fragment/FavoritesFragment2;)V

    .line 77
    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 141
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->sortOrder:Landroid/widget/ImageView;

    new-instance p3, Lcom/foobnix/ui2/fragment/FavoritesFragment2$8;

    invoke-direct {p3, p0}, Lcom/foobnix/ui2/fragment/FavoritesFragment2$8;-><init>(Lcom/foobnix/ui2/fragment/FavoritesFragment2;)V

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 156
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->onSort:Landroid/widget/ImageView;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p3

    iget-boolean p3, p3, Lcom/foobnix/model/AppState;->sortByReverse:Z

    if-eqz p3, :cond_0

    sget p3, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_477_sort_attributes_alt:I

    goto :goto_0

    .line 157
    :cond_0
    sget p3, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_476_sort_attributes:I

    .line 156
    :goto_0
    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 158
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->sortOrder:Landroid/widget/ImageView;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p3

    iget-boolean p3, p3, Lcom/foobnix/model/AppState;->sortByReverse:Z

    if-eqz p3, :cond_1

    sget p3, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_222_chevron_up:I

    goto :goto_1

    .line 159
    :cond_1
    sget p3, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_221_chevron_down:I

    .line 158
    :goto_1
    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 161
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->sortOrder:Landroid/widget/ImageView;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    sget v0, Lcom/foobnix/pdf/info/R$string;->ascending:I

    invoke-virtual {p0, v0}, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, " "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    sget v0, Lcom/foobnix/pdf/info/R$string;->descending:I

    invoke-virtual {p0, v0}, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 162
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->onSort:Landroid/widget/ImageView;

    sget p3, Lcom/foobnix/pdf/info/R$string;->cd_sort_results:I

    invoke-virtual {p0, p3}, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 164
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->onSort:Landroid/widget/ImageView;

    new-instance p3, Lcom/foobnix/ui2/fragment/FavoritesFragment2$9;

    invoke-direct {p3, p0}, Lcom/foobnix/ui2/fragment/FavoritesFragment2$9;-><init>(Lcom/foobnix/ui2/fragment/FavoritesFragment2;)V

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 211
    sget p2, Lcom/foobnix/pdf/info/R$id;->clearAllRecent:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object p2

    new-instance p3, Lcom/foobnix/ui2/fragment/FavoritesFragment2$10;

    invoke-direct {p3, p0}, Lcom/foobnix/ui2/fragment/FavoritesFragment2$10;-><init>(Lcom/foobnix/ui2/fragment/FavoritesFragment2;)V

    .line 212
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 241
    sget p2, Lcom/foobnix/pdf/info/R$id;->onListGrid:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->onListGrid:Landroid/widget/ImageView;

    .line 242
    new-instance p3, Lcom/foobnix/ui2/fragment/FavoritesFragment2$11;

    invoke-direct {p3, p0}, Lcom/foobnix/ui2/fragment/FavoritesFragment2$11;-><init>(Lcom/foobnix/ui2/fragment/FavoritesFragment2;)V

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 249
    sget p2, Lcom/foobnix/pdf/info/R$id;->onPlaylists:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object p2

    new-instance p3, Lcom/foobnix/ui2/fragment/FavoritesFragment2$12;

    invoke-direct {p3, p0}, Lcom/foobnix/ui2/fragment/FavoritesFragment2$12;-><init>(Lcom/foobnix/ui2/fragment/FavoritesFragment2;)V

    .line 250
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 264
    sget p2, Lcom/foobnix/pdf/info/R$id;->onTags:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    invoke-static {p2}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object p2

    new-instance p3, Lcom/foobnix/ui2/fragment/FavoritesFragment2$13;

    invoke-direct {p3, p0}, Lcom/foobnix/ui2/fragment/FavoritesFragment2$13;-><init>(Lcom/foobnix/ui2/fragment/FavoritesFragment2;)V

    .line 265
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 280
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->recentAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    new-instance p3, Lcom/foobnix/ui2/fragment/FavoritesFragment2$14;

    invoke-direct {p3, p0}, Lcom/foobnix/ui2/fragment/FavoritesFragment2$14;-><init>(Lcom/foobnix/ui2/fragment/FavoritesFragment2;)V

    invoke-virtual {p2, p3}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->setOnGridOrList(Lcom/foobnix/android/utils/ResultResponse;)V

    .line 288
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->onGridList()V

    .line 290
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->populate()V

    .line 292
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->panelRecent:Landroid/view/View;

    sget p3, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-static {p2, p3}, Lcom/foobnix/pdf/info/TintUtil;->setBackgroundFillColor(Landroid/view/View;I)V

    return-object p1
.end method

.method public onGridList()V
    .locals 4

    .line 500
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->starsMode:I

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->onListGrid:Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->recentAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->onGridList(ILandroid/widget/ImageView;Lcom/foobnix/ui2/adapter/FileMetaAdapter;Lcom/foobnix/ui2/adapter/AuthorsAdapter2;)V

    return-void
.end method

.method public onTintChanged()V
    .locals 2

    .line 338
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->panelRecent:Landroid/view/View;

    sget v1, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/TintUtil;->setBackgroundFillColor(Landroid/view/View;I)V

    return-void
.end method

.method public populateDataInUI(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;)V"
        }
    .end annotation

    .line 492
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->recentAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-virtual {v0}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->getItemsList()Ljava/util/List;

    move-result-object v0

    .line 493
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 494
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->recentAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-virtual {v0}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->getItemsList()Ljava/util/List;

    move-result-object v0

    .line 495
    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 496
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->recentAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-virtual {p1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public prepareDataInBackground()Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;"
        }
    .end annotation

    .line 348
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 350
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isShowFavTags:Z

    const/16 v2, 0x8

    .line 382
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    if-eqz v1, :cond_2

    .line 351
    invoke-static {}, Lcom/foobnix/model/Tags2;->getAllTagsWithCount()Ljava/util/List;

    move-result-object v1

    .line 353
    invoke-static {v1}, Lcom/foobnix/android/utils/TxtUtils;->isListNotEmpty(Ljava/util/Collection;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 354
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/core/util/Pair;

    .line 355
    iget-object v4, v3, Landroidx/core/util/Pair;->second:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-nez v4, :cond_0

    goto :goto_0

    .line 358
    :cond_0
    new-instance v4, Lcom/foobnix/dao2/FileMeta;

    const-string v5, ""

    invoke-direct {v4, v5}, Lcom/foobnix/dao2/FileMeta;-><init>(Ljava/lang/String;)V

    const/16 v5, 0x9

    .line 359
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/foobnix/dao2/FileMeta;->setCusType(Ljava/lang/Integer;)V

    .line 363
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, v3, Landroidx/core/util/Pair;->first:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " ("

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v3, v3, Landroidx/core/util/Pair;->second:Ljava/lang/Object;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, ")"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Lcom/foobnix/dao2/FileMeta;->setPathTxt(Ljava/lang/String;)V

    .line 364
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 368
    :cond_1
    new-instance v1, Lcom/foobnix/dao2/FileMeta;

    invoke-direct {v1}, Lcom/foobnix/dao2/FileMeta;-><init>()V

    .line 369
    invoke-virtual {v1, v2}, Lcom/foobnix/dao2/FileMeta;->setCusType(Ljava/lang/Integer;)V

    .line 370
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 375
    :cond_2
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isShowFavPlaylist:Z

    if-eqz v1, :cond_3

    .line 376
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-static {v1}, Lcom/foobnix/pdf/info/Playlists;->getAllPlaylistsMeta(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 379
    :cond_3
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isShowFavFolders:Z

    if-eqz v1, :cond_4

    .line 381
    new-instance v1, Lcom/foobnix/dao2/FileMeta;

    invoke-direct {v1}, Lcom/foobnix/dao2/FileMeta;-><init>()V

    .line 382
    invoke-virtual {v1, v2}, Lcom/foobnix/dao2/FileMeta;->setCusType(Ljava/lang/Integer;)V

    .line 383
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 386
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object v1

    .line 387
    invoke-virtual {v1}, Lcom/foobnix/model/AppData;->getAllFavoriteFolders()Ljava/util/List;

    move-result-object v1

    .line 386
    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 390
    :cond_4
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isShowFavBooks:Z

    if-eqz v1, :cond_5

    const/4 v1, 0x1

    .line 391
    invoke-static {v1}, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->getFavoritesSorted(Z)Ljava/util/List;

    move-result-object v1

    .line 393
    invoke-static {v1}, Lcom/foobnix/android/utils/TxtUtils;->isListNotEmpty(Ljava/util/Collection;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 395
    new-instance v3, Lcom/foobnix/dao2/FileMeta;

    invoke-direct {v3}, Lcom/foobnix/dao2/FileMeta;-><init>()V

    .line 396
    invoke-virtual {v3, v2}, Lcom/foobnix/dao2/FileMeta;->setCusType(Ljava/lang/Integer;)V

    .line 397
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 399
    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 403
    :cond_5
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isShowSyncBooks:Z

    const/16 v2, 0xa

    if-eqz v1, :cond_6

    .line 404
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object v1

    .line 405
    invoke-virtual {v1}, Lcom/foobnix/model/AppData;->getAllSyncBooks()Ljava/util/List;

    move-result-object v1

    .line 406
    invoke-static {v1}, Lcom/foobnix/android/utils/TxtUtils;->isListNotEmpty(Ljava/util/Collection;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 408
    new-instance v3, Lcom/foobnix/dao2/FileMeta;

    invoke-direct {v3}, Lcom/foobnix/dao2/FileMeta;-><init>()V

    .line 409
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/foobnix/dao2/FileMeta;->setCusType(Ljava/lang/Integer;)V

    .line 410
    iget-object v4, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->syncronizedBooksTitle:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/foobnix/dao2/FileMeta;->setTitle(Ljava/lang/String;)V

    .line 411
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 413
    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 416
    :cond_6
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isShowDiscardedBooks:Z

    if-eqz v1, :cond_8

    .line 417
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object v1

    .line 418
    invoke-virtual {v1}, Lcom/foobnix/model/AppData;->getAllExcluded()Ljava/util/List;

    move-result-object v1

    .line 419
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 420
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/foobnix/model/SimpleMeta;

    .line 421
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v6

    .line 422
    invoke-virtual {v5}, Lcom/foobnix/model/SimpleMeta;->getPath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Lcom/foobnix/ui2/AppDB;->getOrCreate(Ljava/lang/String;)Lcom/foobnix/dao2/FileMeta;

    move-result-object v5

    .line 421
    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 425
    :cond_7
    invoke-static {v1}, Lcom/foobnix/android/utils/TxtUtils;->isListNotEmpty(Ljava/util/Collection;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 427
    new-instance v1, Lcom/foobnix/dao2/FileMeta;

    invoke-direct {v1}, Lcom/foobnix/dao2/FileMeta;-><init>()V

    .line 428
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/foobnix/dao2/FileMeta;->setCusType(Ljava/lang/Integer;)V

    .line 429
    sget v4, Lcom/foobnix/pdf/info/R$string;->discarded_books:I

    invoke-virtual {p0, v4}, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/foobnix/dao2/FileMeta;->setTitle(Ljava/lang/String;)V

    .line 430
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 432
    invoke-interface {v0, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 435
    :cond_8
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isShowTestBooks:Z

    if-eqz v1, :cond_9

    .line 436
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object v1

    .line 437
    invoke-virtual {v1}, Lcom/foobnix/model/AppData;->getAllTestedBooks()Ljava/util/List;

    move-result-object v1

    .line 438
    invoke-static {v1}, Lcom/foobnix/android/utils/TxtUtils;->isListNotEmpty(Ljava/util/Collection;)Z

    move-result v3

    if-eqz v3, :cond_9

    .line 440
    new-instance v3, Lcom/foobnix/dao2/FileMeta;

    invoke-direct {v3}, Lcom/foobnix/dao2/FileMeta;-><init>()V

    .line 441
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcom/foobnix/dao2/FileMeta;->setCusType(Ljava/lang/Integer;)V

    .line 442
    const-string v2, "Testing books"

    invoke-virtual {v3, v2}, Lcom/foobnix/dao2/FileMeta;->setTitle(Ljava/lang/String;)V

    .line 443
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 445
    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_9
    return-object v0
.end method

.method public resetFragment()V
    .locals 0

    .line 509
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->onGridList()V

    .line 510
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->populate()V

    return-void
.end method
