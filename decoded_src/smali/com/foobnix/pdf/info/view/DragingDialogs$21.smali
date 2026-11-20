.class Lcom/foobnix/pdf/info/view/DragingDialogs$21;
.super Lcom/foobnix/pdf/info/view/DragingPopup;
.source "DragingDialogs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs;->dialogGoToPage(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field grid:Landroid/widget/GridView;

.field searchLayout:Landroid/view/View;

.field final synthetic val$anchor:Landroid/widget/FrameLayout;

.field final synthetic val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;


# direct methods
.method public static synthetic $r8$lambda$8iozV_s0Idf7nHA71fWzpnKWXrU(Lcom/foobnix/pdf/info/view/DragingDialogs$21;Landroid/widget/CompoundButton;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->lambda$beforeCreate$1(Landroid/widget/CompoundButton;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$rTnQArahyg6dIciEqaNKml4sTXg(Lcom/foobnix/pdf/info/view/DragingDialogs$21;Landroid/widget/CompoundButton;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->lambda$beforeCreate$0(Landroid/widget/CompoundButton;Z)V

    return-void
.end method

.method constructor <init>(ILandroid/widget/FrameLayout;IILandroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
    .locals 0

    .line 2255
    iput-object p5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->val$anchor:Landroid/widget/FrameLayout;

    iput-object p6, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/foobnix/pdf/info/view/DragingPopup;-><init>(ILandroid/widget/FrameLayout;II)V

    return-void
.end method

.method private synthetic lambda$beforeCreate$0(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 2266
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput-boolean p2, p1, Lcom/foobnix/model/AppState;->isShowSearchBar:Z

    .line 2267
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->searchLayout:Landroid/view/View;

    if-eqz p2, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    :cond_0
    const/16 p2, 0x8

    :goto_0
    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    .line 2270
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->beforeCreate()V

    return-void
.end method

.method private synthetic lambda$beforeCreate$1(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 2276
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput-boolean p2, p1, Lcom/foobnix/model/AppState;->isShowFastScroll:Z

    .line 2277
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->grid:Landroid/widget/GridView;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p2

    iget-boolean p2, p2, Lcom/foobnix/model/AppState;->isShowFastScroll:Z

    invoke-virtual {p1, p2}, Landroid/widget/GridView;->setFastScrollEnabled(Z)V

    .line 2278
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->beforeCreate()V

    return-void
.end method


# virtual methods
.method public beforeCreate()V
    .locals 4

    .line 2260
    sget v0, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_498_more_vertical:I

    invoke-virtual {p0, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->setTitlePopupIcon(I)V

    .line 2261
    new-instance v0, Lcom/foobnix/pdf/info/view/MyPopupMenu;

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->val$anchor:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->val$anchor:Landroid/widget/FrameLayout;

    invoke-direct {v0, v1, v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    iput-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->titlePopupMenu:Lcom/foobnix/pdf/info/view/MyPopupMenu;

    .line 2263
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->titlePopupMenu:Lcom/foobnix/pdf/info/view/MyPopupMenu;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    sget v2, Lcom/foobnix/pdf/info/R$string;->show_search_bar:I

    invoke-virtual {v1, v2}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 2264
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/model/AppState;->isShowSearchBar:Z

    new-instance v3, Lcom/foobnix/pdf/info/view/DragingDialogs$21$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$21$$ExternalSyntheticLambda0;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$21;)V

    .line 2263
    invoke-virtual {v0, v1, v2, v3}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->addCheckbox(Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    .line 2273
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->titlePopupMenu:Lcom/foobnix/pdf/info/view/MyPopupMenu;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    sget v2, Lcom/foobnix/pdf/info/R$string;->show_fast_scroll:I

    invoke-virtual {v1, v2}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 2274
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/model/AppState;->isShowFastScroll:Z

    new-instance v3, Lcom/foobnix/pdf/info/view/DragingDialogs$21$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$21$$ExternalSyntheticLambda1;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$21;)V

    .line 2273
    invoke-virtual {v0, v1, v2, v3}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->addCheckbox(Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    return-void
.end method

.method public getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
    .locals 10

    .line 2283
    sget v0, Lcom/foobnix/pdf/info/R$layout;->dialog_go_to_page:I

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 2284
    sget v0, Lcom/foobnix/pdf/info/R$id;->searchLayout:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->searchLayout:Landroid/view/View;

    .line 2285
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isShowSearchBar:Z

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/Views;->visible(Landroid/view/View;Z)V

    .line 2287
    sget v0, Lcom/foobnix/pdf/info/R$id;->edit1:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    .line 2288
    invoke-virtual {v0}, Landroid/widget/EditText;->clearFocus()V

    .line 2289
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, ""

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v3}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurentPageFirst1()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2290
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/sys/TempHolder;->pageDelta:I

    if-eqz v1, :cond_0

    .line 2291
    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurentPageFirst1()I

    move-result v1

    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v3

    iget v3, v3, Lcom/foobnix/sys/TempHolder;->pageDelta:I

    add-int/2addr v1, v3

    .line 2292
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "["

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "]"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2294
    :cond_0
    sget v1, Lcom/foobnix/pdf/info/R$id;->grid1:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/GridView;

    iput-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->grid:Landroid/widget/GridView;

    .line 2295
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->coverSmallSize:I

    invoke-static {v1}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v1

    .line 2297
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppSP;->isDouble:Z

    if-eqz v3, :cond_1

    iget-object v3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v3}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->isTextFormat()Z

    move-result v3

    if-nez v3, :cond_1

    mul-int/lit8 v1, v1, 0x2

    .line 2300
    :cond_1
    iget-object v3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->grid:Landroid/widget/GridView;

    invoke-virtual {v3, v1}, Landroid/widget/GridView;->setColumnWidth(I)V

    .line 2301
    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->grid:Landroid/widget/GridView;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->isShowFastScroll:Z

    invoke-virtual {v1, v3}, Landroid/widget/GridView;->setFastScrollEnabled(Z)V

    .line 2303
    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentBook()Ljava/io/File;

    move-result-object v8

    .line 2304
    invoke-static {v8}, Lcom/foobnix/pdf/info/ExtUtils;->isValidFile(Ljava/io/File;)Z

    move-result v1

    const/4 v9, 0x1

    if-eqz v1, :cond_2

    .line 2305
    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->grid:Landroid/widget/GridView;

    new-instance v3, Lcom/foobnix/pdf/info/view/DragingDialogs$21$1;

    iget-object v4, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->val$anchor:Landroid/widget/FrameLayout;

    invoke-virtual {v4}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v5

    iget-object v4, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    .line 2306
    invoke-virtual {v4}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getPageCount()I

    move-result v6

    iget-object v4, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    .line 2307
    invoke-virtual {v4}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurentPageFirst1()I

    move-result v4

    add-int/lit8 v7, v4, -0x1

    move-object v4, p0

    invoke-direct/range {v3 .. v8}, Lcom/foobnix/pdf/info/view/DragingDialogs$21$1;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$21;Landroid/content/Context;IILjava/io/File;)V

    .line 2305
    invoke-virtual {v1, v3}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    goto :goto_0

    :cond_2
    move-object v4, p0

    .line 2314
    :goto_0
    iget-object v1, v4, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->grid:Landroid/widget/GridView;

    new-instance v3, Lcom/foobnix/pdf/info/view/DragingDialogs$21$2;

    invoke-direct {v3, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$21$2;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$21;)V

    invoke-virtual {v1, v3}, Landroid/widget/GridView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 2321
    iget-object v1, v4, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->grid:Landroid/widget/GridView;

    new-instance v3, Lcom/foobnix/pdf/info/view/DragingDialogs$21$3;

    invoke-direct {v3, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$21$3;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$21;)V

    invoke-virtual {v1, v3}, Landroid/widget/GridView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    .line 2363
    iget-object v1, v4, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->grid:Landroid/widget/GridView;

    iget-object v3, v4, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v3}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurentPage()I

    move-result v3

    sub-int/2addr v3, v9

    invoke-virtual {v1, v3}, Landroid/widget/GridView;->setSelection(I)V

    .line 2365
    iget-object v1, v4, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->grid:Landroid/widget/GridView;

    new-instance v3, Lcom/foobnix/pdf/info/view/DragingDialogs$21$4;

    invoke-direct {v3, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$21$4;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$21;)V

    invoke-virtual {v1, v3}, Landroid/widget/GridView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    .line 2388
    sget v1, Lcom/foobnix/pdf/info/R$id;->onLink:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 2389
    invoke-static {v1}, Lcom/foobnix/pdf/info/TintUtil;->setTintBg(Landroid/view/View;)V

    .line 2391
    iget-object v3, v4, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iget-object v3, v3, Lcom/foobnix/pdf/info/wrapper/DocumentController;->isEpub3:Ljava/lang/Boolean;

    const/16 v5, 0x8

    if-nez v3, :cond_4

    .line 2392
    invoke-virtual {v1, v5}, Landroid/view/View;->setVisibility(I)V

    .line 2393
    iget-object v3, v4, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    iput-object v6, v3, Lcom/foobnix/pdf/info/wrapper/DocumentController;->isEpub3:Ljava/lang/Boolean;

    .line 2394
    iget-object v3, v4, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v3}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentOutline()Ljava/util/List;

    move-result-object v3

    if-eqz v3, :cond_4

    .line 2395
    iget-object v3, v4, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v3}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentOutline()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;

    .line 2396
    invoke-virtual {v6}, Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;->getTitleAsString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "Epub3 pages"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 2397
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 2398
    iget-object v3, v4, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    iput-object v6, v3, Lcom/foobnix/pdf/info/wrapper/DocumentController;->isEpub3:Ljava/lang/Boolean;

    .line 2404
    :cond_4
    iget-object v3, v4, Lcom/foobnix/pdf/info/view/DragingDialogs$21;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iget-object v3, v3, Lcom/foobnix/pdf/info/wrapper/DocumentController;->isEpub3:Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_5

    goto :goto_1

    :cond_5
    move v2, v5

    :goto_1
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 2406
    new-instance v2, Lcom/foobnix/pdf/info/view/DragingDialogs$21$5;

    invoke-direct {v2, p0, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$21$5;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$21;Landroid/widget/EditText;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2425
    sget v1, Lcom/foobnix/pdf/info/R$id;->onSearch:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 2426
    invoke-static {v1}, Lcom/foobnix/pdf/info/TintUtil;->setTintBg(Landroid/view/View;)V

    .line 2428
    new-instance v2, Lcom/foobnix/pdf/info/view/DragingDialogs$21$6;

    invoke-direct {v2, p0, v1}, Lcom/foobnix/pdf/info/view/DragingDialogs$21$6;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$21;Landroid/view/View;)V

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 2438
    new-instance v2, Lcom/foobnix/pdf/info/view/DragingDialogs$21$7;

    invoke-direct {v2, p0, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$21$7;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$21;Landroid/widget/EditText;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2474
    new-instance v2, Lcom/foobnix/pdf/info/view/DragingDialogs$21$8;

    invoke-direct {v2, p0, v1}, Lcom/foobnix/pdf/info/view/DragingDialogs$21$8;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$21;Landroid/view/View;)V

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    return-object p1
.end method
