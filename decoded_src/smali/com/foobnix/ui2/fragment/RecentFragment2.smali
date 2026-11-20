.class public Lcom/foobnix/ui2/fragment/RecentFragment2;
.super Lcom/foobnix/ui2/fragment/UIFragment;
.source "RecentFragment2.java"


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
.field clearAllRecent:Ljava/lang/Runnable;

.field count:I

.field onDeleteRecentClick:Lcom/foobnix/android/utils/ResultResponse;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;"
        }
    .end annotation
.end field

.field onListGrid:Landroid/widget/ImageView;

.field panelRecent:Landroid/view/View;

.field recentAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

.field recentName:Landroid/widget/TextView;


# direct methods
.method static bridge synthetic -$$Nest$mpopupMenu(Lcom/foobnix/ui2/fragment/RecentFragment2;Landroid/widget/ImageView;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/foobnix/ui2/fragment/RecentFragment2;->popupMenu(Landroid/widget/ImageView;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 39
    new-instance v0, Landroidx/core/util/Pair;

    sget v1, Lcom/foobnix/pdf/info/R$string;->recent:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget v2, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_422_book_library:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroidx/core/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    sput-object v0, Lcom/foobnix/ui2/fragment/RecentFragment2;->PAIR:Landroidx/core/util/Pair;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 38
    invoke-direct {p0}, Lcom/foobnix/ui2/fragment/UIFragment;-><init>()V

    .line 44
    new-instance v0, Lcom/foobnix/ui2/fragment/RecentFragment2$1;

    invoke-direct {v0, p0}, Lcom/foobnix/ui2/fragment/RecentFragment2$1;-><init>(Lcom/foobnix/ui2/fragment/RecentFragment2;)V

    iput-object v0, p0, Lcom/foobnix/ui2/fragment/RecentFragment2;->onDeleteRecentClick:Lcom/foobnix/android/utils/ResultResponse;

    .line 65
    new-instance v0, Lcom/foobnix/ui2/fragment/RecentFragment2$2;

    invoke-direct {v0, p0}, Lcom/foobnix/ui2/fragment/RecentFragment2$2;-><init>(Lcom/foobnix/ui2/fragment/RecentFragment2;)V

    iput-object v0, p0, Lcom/foobnix/ui2/fragment/RecentFragment2;->clearAllRecent:Ljava/lang/Runnable;

    const/4 v0, 0x0

    .line 79
    iput v0, p0, Lcom/foobnix/ui2/fragment/RecentFragment2;->count:I

    return-void
.end method

.method private popupMenu(Landroid/widget/ImageView;)V
    .locals 11

    .line 173
    new-instance v6, Lcom/foobnix/pdf/info/view/MyPopupMenu;

    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/RecentFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-direct {v6, v0, p1}, Lcom/foobnix/pdf/info/view/MyPopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 174
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/RecentFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v6, v0}, Lcom/foobnix/pdf/info/wrapper/PopupHelper;->addPROIcon(Lcom/foobnix/pdf/info/view/MyPopupMenu;Landroid/content/Context;)V

    const/4 v0, 0x4

    .line 176
    new-array v2, v0, [Ljava/lang/Integer;

    sget v3, Lcom/foobnix/pdf/info/R$string;->list:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v5, 0x0

    aput-object v3, v2, v5

    sget v3, Lcom/foobnix/pdf/info/R$string;->compact:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v7, 0x1

    aput-object v3, v2, v7

    sget v3, Lcom/foobnix/pdf/info/R$string;->grid:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v8, 0x2

    aput-object v3, v2, v8

    sget v3, Lcom/foobnix/pdf/info/R$string;->cover:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v9, 0x3

    aput-object v3, v2, v9

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v10

    .line 177
    new-array v2, v0, [Ljava/lang/Integer;

    sget v3, Lcom/foobnix/pdf/info/R$drawable;->my_glyphicons_114_paragraph_justify:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v5

    sget v3, Lcom/foobnix/pdf/info/R$drawable;->my_glyphicons_114_justify_compact:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v7

    sget v3, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_157_thumbnails:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v8

    sget v3, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_158_thumbnails_small:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v9

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    .line 178
    new-array v0, v0, [Ljava/lang/Integer;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v0, v5

    const/4 v3, 0x7

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v0, v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v0, v8

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v0, v9

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 181
    invoke-virtual {v6}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v3

    sget v7, Lcom/foobnix/pdf/info/R$string;->hide_read_books:I

    invoke-virtual {p0, v7}, Lcom/foobnix/ui2/fragment/RecentFragment2;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v8

    iget-boolean v8, v8, Lcom/foobnix/model/AppState;->isHideReadBook:Z

    new-instance v9, Lcom/foobnix/ui2/fragment/RecentFragment2$5;

    invoke-direct {v9, p0}, Lcom/foobnix/ui2/fragment/RecentFragment2$5;-><init>(Lcom/foobnix/ui2/fragment/RecentFragment2;)V

    invoke-virtual {v3, v7, v8, v9}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->addCheckbox(Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move v3, v5

    .line 191
    :goto_0
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v5

    if-ge v3, v5, :cond_0

    .line 193
    invoke-virtual {v6}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v5

    invoke-interface {v10, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-virtual {v5, v7}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v5

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-virtual {v5, v7}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setIcon(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v7

    move-object v5, v2

    move-object v2, v0

    new-instance v0, Lcom/foobnix/ui2/fragment/RecentFragment2$6;

    move-object v1, p0

    move-object v4, p1

    invoke-direct/range {v0 .. v5}, Lcom/foobnix/ui2/fragment/RecentFragment2$6;-><init>(Lcom/foobnix/ui2/fragment/RecentFragment2;Ljava/util/List;ILandroid/widget/ImageView;Ljava/util/List;)V

    invoke-virtual {v7, v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    add-int/lit8 v3, v3, 0x1

    move-object v0, v2

    move-object v2, v5

    goto :goto_0

    .line 206
    :cond_0
    invoke-virtual {v6}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->show()V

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

    .line 83
    sget-object v0, Lcom/foobnix/ui2/fragment/RecentFragment2;->PAIR:Landroidx/core/util/Pair;

    return-object v0
.end method

.method public notifyFragment()V
    .locals 2

    .line 213
    const-string v0, "notifyFragment"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "RecentFragment2"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 214
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/RecentFragment2;->populate()V

    return-void
.end method

.method public onBackAction()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    .line 88
    sget p3, Lcom/foobnix/pdf/info/R$layout;->fragment_recent:I

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 90
    sget p2, Lcom/foobnix/pdf/info/R$id;->recyclerView:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroidx/recyclerview/widget/RecyclerView;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/RecentFragment2;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 91
    sget p2, Lcom/foobnix/pdf/info/R$id;->panelRecent:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/RecentFragment2;->panelRecent:Landroid/view/View;

    .line 92
    sget p2, Lcom/foobnix/pdf/info/R$id;->recentName:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/RecentFragment2;->recentName:Landroid/widget/TextView;

    .line 94
    sget p2, Lcom/foobnix/pdf/info/R$id;->onListGrid:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/RecentFragment2;->onListGrid:Landroid/widget/ImageView;

    .line 95
    new-instance p3, Lcom/foobnix/ui2/fragment/RecentFragment2$3;

    invoke-direct {p3, p0}, Lcom/foobnix/ui2/fragment/RecentFragment2$3;-><init>(Lcom/foobnix/ui2/fragment/RecentFragment2;)V

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 103
    sget p2, Lcom/foobnix/pdf/info/R$id;->clearAllRecent:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    invoke-static {p2}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object p2

    new-instance p3, Lcom/foobnix/ui2/fragment/RecentFragment2$4;

    invoke-direct {p3, p0}, Lcom/foobnix/ui2/fragment/RecentFragment2$4;-><init>(Lcom/foobnix/ui2/fragment/RecentFragment2;)V

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 119
    new-instance p2, Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-direct {p2}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;-><init>()V

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/RecentFragment2;->recentAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    const/4 p3, 0x1

    .line 120
    iput p3, p2, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->tempValue:I

    .line 121
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/RecentFragment2;->recentAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-virtual {p0, p2}, Lcom/foobnix/ui2/fragment/RecentFragment2;->bindAdapter(Lcom/foobnix/ui2/adapter/FileMetaAdapter;)V

    .line 122
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/RecentFragment2;->recentAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-virtual {p0, p2}, Lcom/foobnix/ui2/fragment/RecentFragment2;->bindAuthorsSeriesAdapter(Lcom/foobnix/ui2/adapter/FileMetaAdapter;)V

    .line 124
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/RecentFragment2;->recentAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    iget-object p3, p0, Lcom/foobnix/ui2/fragment/RecentFragment2;->onDeleteRecentClick:Lcom/foobnix/android/utils/ResultResponse;

    invoke-virtual {p2, p3}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->setOnDeleteClickListener(Lcom/foobnix/android/utils/ResultResponse;)V

    .line 126
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/RecentFragment2;->onGridList()V

    .line 127
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/RecentFragment2;->populate()V

    .line 129
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/RecentFragment2;->panelRecent:Landroid/view/View;

    sget p3, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-static {p2, p3}, Lcom/foobnix/pdf/info/TintUtil;->setBackgroundFillColor(Landroid/view/View;I)V

    return-object p1
.end method

.method public onGridList()V
    .locals 4

    const/4 v0, 0x0

    .line 168
    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "onGridList"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 169
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->recentMode:I

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/RecentFragment2;->onListGrid:Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/foobnix/ui2/fragment/RecentFragment2;->recentAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/foobnix/ui2/fragment/RecentFragment2;->onGridList(ILandroid/widget/ImageView;Lcom/foobnix/ui2/adapter/FileMetaAdapter;Lcom/foobnix/ui2/adapter/AuthorsAdapter2;)V

    return-void
.end method

.method public onTintChanged()V
    .locals 2

    .line 136
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/RecentFragment2;->panelRecent:Landroid/view/View;

    sget v1, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/TintUtil;->setBackgroundFillColor(Landroid/view/View;I)V

    return-void
.end method

.method public populateDataInUI(Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;)V"
        }
    .end annotation

    .line 155
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/RecentFragment2;->recentAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    if-eqz v0, :cond_0

    .line 156
    invoke-virtual {v0}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->getItemsList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 157
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/RecentFragment2;->recentAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-virtual {v0}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->getItemsList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 158
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/RecentFragment2;->recentAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-virtual {v0}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->notifyDataSetChanged()V

    .line 160
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isHideReadBook:Z

    const-string v1, ")"

    const-string v2, " ("

    if-eqz v0, :cond_1

    .line 161
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/RecentFragment2;->recentName:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget v4, Lcom/foobnix/pdf/info/R$string;->recent:I

    invoke-virtual {p0, v4}, Lcom/foobnix/ui2/fragment/RecentFragment2;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    iget v3, p0, Lcom/foobnix/ui2/fragment/RecentFragment2;->count:I

    add-int/2addr p1, v3

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, "/"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v2, p0, Lcom/foobnix/ui2/fragment/RecentFragment2;->count:I

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 163
    :cond_1
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/RecentFragment2;->recentName:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget v4, Lcom/foobnix/pdf/info/R$string;->recent:I

    invoke-virtual {p0, v4}, Lcom/foobnix/ui2/fragment/RecentFragment2;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public prepareDataInBackground()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;"
        }
    .end annotation

    .line 145
    const-string v0, "prepareDataInBackground"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "RecentFragment2"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 146
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/foobnix/model/AppData;->getAllRecent(Z)Ljava/util/List;

    move-result-object v0

    .line 147
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    .line 148
    invoke-static {v0}, Lcom/foobnix/pdf/info/ExtUtils;->removeReadBooks(Ljava/util/List;)V

    .line 149
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v1, v2

    iput v1, p0, Lcom/foobnix/ui2/fragment/RecentFragment2;->count:I

    return-object v0
.end method

.method public resetFragment()V
    .locals 2

    .line 219
    const-string v0, "resetFragment"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "RecentFragment2"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 220
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/RecentFragment2;->onGridList()V

    .line 221
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/RecentFragment2;->populate()V

    return-void
.end method
