.class public Lcom/foobnix/ui2/fragment/CloudsFragment2;
.super Lcom/foobnix/ui2/fragment/UIFragment;
.source "CloudsFragment2.java"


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
.field private cloudsLayout:Landroid/view/View;

.field private imageDropbox:Landroid/widget/ImageView;

.field private imageGDrive:Landroid/widget/ImageView;

.field private imageOneDrive:Landroid/widget/ImageView;

.field private isShowCloudsLine:Landroid/widget/ImageView;

.field metaAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

.field onListGrid:Landroid/widget/ImageView;

.field private onRefresh:Landroid/widget/ImageView;

.field panelRecent:Landroid/view/View;


# direct methods
.method static bridge synthetic -$$Nest$fgetcloudsLayout(Lcom/foobnix/ui2/fragment/CloudsFragment2;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/ui2/fragment/CloudsFragment2;->cloudsLayout:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetisShowCloudsLine(Lcom/foobnix/ui2/fragment/CloudsFragment2;)Landroid/widget/ImageView;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/ui2/fragment/CloudsFragment2;->isShowCloudsLine:Landroid/widget/ImageView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mpopupMenu(Lcom/foobnix/ui2/fragment/CloudsFragment2;Landroid/widget/ImageView;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/foobnix/ui2/fragment/CloudsFragment2;->popupMenu(Landroid/widget/ImageView;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 50
    new-instance v0, Landroidx/core/util/Pair;

    sget v1, Lcom/foobnix/pdf/info/R$string;->clouds:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget v2, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_544_cloud:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroidx/core/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    sput-object v0, Lcom/foobnix/ui2/fragment/CloudsFragment2;->PAIR:Landroidx/core/util/Pair;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 49
    invoke-direct {p0}, Lcom/foobnix/ui2/fragment/UIFragment;-><init>()V

    return-void
.end method

.method public static getCloudFiles(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;"
        }
    .end annotation

    .line 266
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 268
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 269
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_0

    .line 271
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0

    .line 274
    :cond_0
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    aget-object v2, p0, v1

    .line 275
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_1

    .line 279
    :cond_1
    new-instance v3, Lcom/foobnix/dao2/FileMeta;

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v2}, Lcom/foobnix/dao2/FileMeta;-><init>(Ljava/lang/String;)V

    .line 281
    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 283
    :cond_2
    sget-object p0, Lcom/foobnix/pdf/info/FileMetaComparators;->BY_DATE:Ljava/util/Comparator;

    invoke-static {p1, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 284
    invoke-static {p1}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    return-object p1
.end method

.method private metaTitle(Ljava/lang/String;)Lcom/foobnix/dao2/FileMeta;
    .locals 2

    .line 318
    new-instance v0, Lcom/foobnix/dao2/FileMeta;

    invoke-direct {v0}, Lcom/foobnix/dao2/FileMeta;-><init>()V

    const/16 v1, 0xa

    .line 319
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/foobnix/dao2/FileMeta;->setCusType(Ljava/lang/Integer;)V

    .line 320
    invoke-virtual {v0, p1}, Lcom/foobnix/dao2/FileMeta;->setTitle(Ljava/lang/String;)V

    return-object v0
.end method

.method private popupMenu(Landroid/widget/ImageView;)V
    .locals 10

    .line 340
    new-instance v0, Lcom/foobnix/pdf/info/view/MyPopupMenu;

    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/CloudsFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lcom/foobnix/pdf/info/view/MyPopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 341
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/CloudsFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/wrapper/PopupHelper;->addPROIcon(Lcom/foobnix/pdf/info/view/MyPopupMenu;Landroid/content/Context;)V

    const/4 v1, 0x4

    .line 343
    new-array v2, v1, [Ljava/lang/Integer;

    sget v3, Lcom/foobnix/pdf/info/R$string;->list:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    sget v3, Lcom/foobnix/pdf/info/R$string;->compact:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v5, 0x1

    aput-object v3, v2, v5

    sget v3, Lcom/foobnix/pdf/info/R$string;->grid:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v7, 0x2

    aput-object v3, v2, v7

    sget v3, Lcom/foobnix/pdf/info/R$string;->cover:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v8, 0x3

    aput-object v3, v2, v8

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v9

    .line 344
    new-array v2, v1, [Ljava/lang/Integer;

    sget v3, Lcom/foobnix/pdf/info/R$drawable;->my_glyphicons_114_paragraph_justify:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v4

    sget v3, Lcom/foobnix/pdf/info/R$drawable;->my_glyphicons_114_justify_compact:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v5

    sget v3, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_157_thumbnails:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v7

    sget v3, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_158_thumbnails_small:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v8

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    .line 345
    new-array v1, v1, [Ljava/lang/Integer;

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

    .line 347
    :goto_0
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v3

    if-ge v5, v3, :cond_0

    .line 349
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v3

    invoke-interface {v9, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v3

    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setIcon(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v8

    move-object v7, v2

    new-instance v2, Lcom/foobnix/ui2/fragment/CloudsFragment2$7;

    move-object v3, p0

    move-object v6, p1

    move-object v4, v1

    invoke-direct/range {v2 .. v7}, Lcom/foobnix/ui2/fragment/CloudsFragment2$7;-><init>(Lcom/foobnix/ui2/fragment/CloudsFragment2;Ljava/util/List;ILandroid/widget/ImageView;Ljava/util/List;)V

    invoke-virtual {v8, v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    add-int/lit8 v5, v5, 0x1

    move-object v2, v7

    goto :goto_0

    .line 361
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

    .line 63
    sget-object v0, Lcom/foobnix/ui2/fragment/CloudsFragment2;->PAIR:Landroidx/core/util/Pair;

    return-object v0
.end method

.method public notifyFragment()V
    .locals 0

    .line 366
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/CloudsFragment2;->populate()V

    return-void
.end method

.method public notifyUpdateFragment(Lcom/foobnix/pdf/search/activity/msg/MessageSyncFinish;)V
    .locals 1
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    .line 245
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/CloudsFragment2;->MyProgressBar:Lcom/foobnix/pdf/info/view/MyProgressBar;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Lcom/foobnix/pdf/info/view/MyProgressBar;->setVisibility(I)V

    .line 246
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/CloudsFragment2;->populate()V

    return-void
.end method

.method public notifyUpdateList(Lcom/foobnix/pdf/search/activity/msg/MessageSyncUpdateList;)V
    .locals 1
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    .line 251
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/CloudsFragment2;->populate()V

    const/4 p1, 0x0

    .line 252
    new-array p1, p1, [Ljava/lang/Object;

    const-string v0, "notifyUpdateList populate MessageSyncUpdateList"

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method

.method public onBackAction()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 3

    .line 68
    sget p3, Lcom/foobnix/pdf/info/R$layout;->fragment_clouds:I

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 70
    sget p2, Lcom/foobnix/pdf/info/R$id;->recyclerView:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroidx/recyclerview/widget/RecyclerView;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/CloudsFragment2;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 71
    sget p2, Lcom/foobnix/pdf/info/R$id;->panelRecent:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/CloudsFragment2;->panelRecent:Landroid/view/View;

    .line 73
    sget p2, Lcom/foobnix/pdf/info/R$id;->onListGrid:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/CloudsFragment2;->onListGrid:Landroid/widget/ImageView;

    .line 74
    new-instance p3, Lcom/foobnix/ui2/fragment/CloudsFragment2$1;

    invoke-direct {p3, p0}, Lcom/foobnix/ui2/fragment/CloudsFragment2$1;-><init>(Lcom/foobnix/ui2/fragment/CloudsFragment2;)V

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 82
    new-instance p2, Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-direct {p2}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;-><init>()V

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/CloudsFragment2;->metaAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    const/4 p3, 0x1

    .line 83
    iput p3, p2, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->tempValue:I

    .line 84
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/CloudsFragment2;->metaAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-virtual {p0, p2}, Lcom/foobnix/ui2/fragment/CloudsFragment2;->bindAdapter(Lcom/foobnix/ui2/adapter/FileMetaAdapter;)V

    .line 85
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/CloudsFragment2;->metaAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-virtual {p0, p2}, Lcom/foobnix/ui2/fragment/CloudsFragment2;->bindAuthorsSeriesAdapter(Lcom/foobnix/ui2/adapter/FileMetaAdapter;)V

    .line 87
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/CloudsFragment2;->onGridList()V

    .line 88
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/CloudsFragment2;->populate()V

    .line 90
    sget p2, Lcom/foobnix/pdf/info/R$id;->MyProgressBarClouds:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/foobnix/pdf/info/view/MyProgressBar;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/CloudsFragment2;->MyProgressBar:Lcom/foobnix/pdf/info/view/MyProgressBar;

    .line 91
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/CloudsFragment2;->MyProgressBar:Lcom/foobnix/pdf/info/view/MyProgressBar;

    const/16 p3, 0x8

    invoke-virtual {p2, p3}, Lcom/foobnix/pdf/info/view/MyProgressBar;->setVisibility(I)V

    .line 92
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/CloudsFragment2;->MyProgressBar:Lcom/foobnix/pdf/info/view/MyProgressBar;

    invoke-virtual {p2}, Lcom/foobnix/pdf/info/view/MyProgressBar;->getIndeterminateDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getCurrent()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    const/4 p3, -0x1

    invoke-static {p2, p3}, Lcom/foobnix/pdf/info/TintUtil;->setDrawableTint(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    .line 94
    sget p2, Lcom/foobnix/pdf/info/R$id;->onRefreshDropbox:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/CloudsFragment2;->onRefresh:Landroid/widget/ImageView;

    .line 95
    new-instance p3, Lcom/foobnix/ui2/fragment/CloudsFragment2$2;

    invoke-direct {p3, p0}, Lcom/foobnix/ui2/fragment/CloudsFragment2$2;-><init>(Lcom/foobnix/ui2/fragment/CloudsFragment2;)V

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 105
    sget p2, Lcom/foobnix/pdf/info/R$id;->cloudsLayout:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/CloudsFragment2;->cloudsLayout:Landroid/view/View;

    .line 106
    sget p2, Lcom/foobnix/pdf/info/R$id;->isShowCloudsLine:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/CloudsFragment2;->isShowCloudsLine:Landroid/widget/ImageView;

    .line 107
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p3

    iget-boolean p3, p3, Lcom/foobnix/model/AppState;->isShowCloudsLine:Z

    if-eqz p3, :cond_0

    sget p3, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_221_chevron_down:I

    goto :goto_0

    :cond_0
    sget p3, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_222_chevron_up:I

    :goto_0
    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 108
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/CloudsFragment2;->cloudsLayout:Landroid/view/View;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p3

    iget-boolean p3, p3, Lcom/foobnix/model/AppState;->isShowCloudsLine:Z

    invoke-static {p3}, Lcom/foobnix/android/utils/TxtUtils;->visibleIf(Z)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/view/View;->setVisibility(I)V

    .line 109
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/CloudsFragment2;->isShowCloudsLine:Landroid/widget/ImageView;

    new-instance p3, Lcom/foobnix/ui2/fragment/CloudsFragment2$3;

    invoke-direct {p3, p0}, Lcom/foobnix/ui2/fragment/CloudsFragment2$3;-><init>(Lcom/foobnix/ui2/fragment/CloudsFragment2;)V

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 119
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/CloudsFragment2;->panelRecent:Landroid/view/View;

    sget p3, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-static {p2, p3}, Lcom/foobnix/pdf/info/TintUtil;->setBackgroundFillColor(Landroid/view/View;I)V

    .line 121
    sget p2, Lcom/foobnix/pdf/info/R$id;->imageDropbox:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/CloudsFragment2;->imageDropbox:Landroid/widget/ImageView;

    .line 122
    sget p2, Lcom/foobnix/pdf/info/R$id;->imageGDrive:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/CloudsFragment2;->imageGDrive:Landroid/widget/ImageView;

    .line 123
    sget p2, Lcom/foobnix/pdf/info/R$id;->imageOneDrive:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/CloudsFragment2;->imageOneDrive:Landroid/widget/ImageView;

    .line 125
    sget p2, Lcom/foobnix/pdf/info/R$id;->dropbox:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    .line 128
    new-instance p3, Lcom/foobnix/ui2/fragment/CloudsFragment2$4;

    invoke-direct {p3, p0}, Lcom/foobnix/ui2/fragment/CloudsFragment2$4;-><init>(Lcom/foobnix/ui2/fragment/CloudsFragment2;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 156
    sget p3, Lcom/foobnix/pdf/info/R$id;->gdrive:I

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    .line 157
    new-instance v0, Lcom/foobnix/ui2/fragment/CloudsFragment2$5;

    invoke-direct {v0, p0}, Lcom/foobnix/ui2/fragment/CloudsFragment2$5;-><init>(Lcom/foobnix/ui2/fragment/CloudsFragment2;)V

    invoke-virtual {p3, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 186
    sget v0, Lcom/foobnix/pdf/info/R$id;->oneDrive:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 187
    new-instance v1, Lcom/foobnix/ui2/fragment/CloudsFragment2$6;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/CloudsFragment2$6;-><init>(Lcom/foobnix/ui2/fragment/CloudsFragment2;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 214
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->appTheme:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    .line 215
    sget v1, Lcom/foobnix/pdf/info/R$drawable;->bg_border_ltgray_oled:I

    invoke-virtual {p2, v1}, Landroid/view/View;->setBackgroundResource(I)V

    .line 216
    sget p2, Lcom/foobnix/pdf/info/R$drawable;->bg_border_ltgray_oled:I

    invoke-virtual {p3, p2}, Landroid/view/View;->setBackgroundResource(I)V

    .line 217
    sget p2, Lcom/foobnix/pdf/info/R$drawable;->bg_border_ltgray_oled:I

    invoke-virtual {v0, p2}, Landroid/view/View;->setBackgroundResource(I)V

    :cond_1
    return-object p1
.end method

.method public onGridList()V
    .locals 4

    const/4 v0, 0x0

    .line 335
    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "onGridList"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 336
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->cloudMode:I

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/CloudsFragment2;->onListGrid:Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/foobnix/ui2/fragment/CloudsFragment2;->metaAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/foobnix/ui2/fragment/CloudsFragment2;->onGridList(ILandroid/widget/ImageView;Lcom/foobnix/ui2/adapter/FileMetaAdapter;Lcom/foobnix/ui2/adapter/AuthorsAdapter2;)V

    return-void
.end method

.method public onTintChanged()V
    .locals 2

    .line 257
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/CloudsFragment2;->panelRecent:Landroid/view/View;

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

    .line 326
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/CloudsFragment2;->metaAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    if-eqz v0, :cond_0

    .line 327
    invoke-virtual {v0}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->getItemsList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 328
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/CloudsFragment2;->metaAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-virtual {v0}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->getItemsList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 329
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/CloudsFragment2;->metaAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-virtual {p1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->notifyDataSetChanged()V

    .line 331
    :cond_0
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/CloudsFragment2;->updateImages()V

    return-void
.end method

.method public prepareDataInBackground()Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;"
        }
    .end annotation

    .line 292
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 294
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v1

    invoke-virtual {v1}, Lcom/foobnix/pdf/info/Clouds;->isDropbox()Z

    move-result v1

    const-string v2, ")"

    const-string v3, " ("

    if-eqz v1, :cond_0

    .line 295
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/CloudsFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v4

    sget v5, Lcom/foobnix/pdf/info/R$string;->dropbox:I

    invoke-virtual {v4, v5}, Landroidx/fragment/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v4

    iget-object v4, v4, Lcom/foobnix/pdf/info/Clouds;->dropboxSpace:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 296
    invoke-direct {p0, v1}, Lcom/foobnix/ui2/fragment/CloudsFragment2;->metaTitle(Ljava/lang/String;)Lcom/foobnix/dao2/FileMeta;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 297
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/pdf/info/model/BookCSS;->syncDropboxPath:Ljava/lang/String;

    const-string v4, "cloud-dropbox:/Librera.Cloud"

    invoke-static {v1, v4}, Lcom/foobnix/ui2/fragment/CloudsFragment2;->getCloudFiles(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 300
    :cond_0
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v1

    invoke-virtual {v1}, Lcom/foobnix/pdf/info/Clouds;->isGoogleDrive()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 301
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/CloudsFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v4

    sget v5, Lcom/foobnix/pdf/info/R$string;->google_drive:I

    invoke-virtual {v4, v5}, Landroidx/fragment/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v4

    iget-object v4, v4, Lcom/foobnix/pdf/info/Clouds;->googleSpace:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 302
    invoke-direct {p0, v1}, Lcom/foobnix/ui2/fragment/CloudsFragment2;->metaTitle(Ljava/lang/String;)Lcom/foobnix/dao2/FileMeta;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 303
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/pdf/info/model/BookCSS;->syncGdrivePath:Ljava/lang/String;

    const-string v4, "cloud-gdrive:/Librera.Cloud"

    invoke-static {v1, v4}, Lcom/foobnix/ui2/fragment/CloudsFragment2;->getCloudFiles(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 306
    :cond_1
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v1

    invoke-virtual {v1}, Lcom/foobnix/pdf/info/Clouds;->isOneDrive()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 307
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/CloudsFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v4

    sget v5, Lcom/foobnix/pdf/info/R$string;->one_drive:I

    invoke-virtual {v4, v5}, Landroidx/fragment/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v3

    iget-object v3, v3, Lcom/foobnix/pdf/info/Clouds;->oneDriveSpace:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 308
    invoke-direct {p0, v1}, Lcom/foobnix/ui2/fragment/CloudsFragment2;->metaTitle(Ljava/lang/String;)Lcom/foobnix/dao2/FileMeta;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 309
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/pdf/info/model/BookCSS;->syncOneDrivePath:Ljava/lang/String;

    const-string v2, "cloud-onedrive:/Librera.Cloud"

    invoke-static {v1, v2}, Lcom/foobnix/ui2/fragment/CloudsFragment2;->getCloudFiles(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_2
    const/4 v1, 0x0

    .line 312
    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "prepareDataInBackground"

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-object v0
.end method

.method public resetFragment()V
    .locals 0

    .line 371
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/CloudsFragment2;->onGridList()V

    .line 372
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/CloudsFragment2;->populate()V

    return-void
.end method

.method public updateImages()V
    .locals 2

    .line 224
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/Clouds;->isDropbox()Z

    move-result v0

    const v1, -0x333334

    if-eqz v0, :cond_0

    .line 225
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/CloudsFragment2;->imageDropbox:Landroid/widget/ImageView;

    invoke-static {v0}, Lcom/foobnix/pdf/info/TintUtil;->setNoTintImage(Landroid/widget/ImageView;)Landroid/widget/ImageView;

    goto :goto_0

    .line 227
    :cond_0
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/CloudsFragment2;->imageDropbox:Landroid/widget/ImageView;

    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageNoAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 230
    :goto_0
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/Clouds;->isGoogleDrive()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 231
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/CloudsFragment2;->imageGDrive:Landroid/widget/ImageView;

    invoke-static {v0}, Lcom/foobnix/pdf/info/TintUtil;->setNoTintImage(Landroid/widget/ImageView;)Landroid/widget/ImageView;

    goto :goto_1

    .line 233
    :cond_1
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/CloudsFragment2;->imageGDrive:Landroid/widget/ImageView;

    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageNoAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 236
    :goto_1
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/Clouds;->isOneDrive()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 237
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/CloudsFragment2;->imageOneDrive:Landroid/widget/ImageView;

    invoke-static {v0}, Lcom/foobnix/pdf/info/TintUtil;->setNoTintImage(Landroid/widget/ImageView;)Landroid/widget/ImageView;

    return-void

    .line 239
    :cond_2
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/CloudsFragment2;->imageOneDrive:Landroid/widget/ImageView;

    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageNoAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    return-void
.end method
