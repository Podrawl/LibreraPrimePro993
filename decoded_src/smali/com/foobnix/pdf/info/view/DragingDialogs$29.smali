.class Lcom/foobnix/pdf/info/view/DragingDialogs$29;
.super Lcom/foobnix/pdf/info/view/DragingPopup;
.source "DragingDialogs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs;->dialogShowBookmarks(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$allData:Ljava/util/List;

.field final synthetic val$bookmarksAdapter:Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;

.field final synthetic val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

.field final synthetic val$objects:Ljava/util/List;

.field final synthetic val$onAddBookmark:Landroid/view/View$OnClickListener;

.field final synthetic val$onBooksLong:Landroid/widget/AdapterView$OnItemLongClickListener;

.field final synthetic val$onItem:Landroid/widget/AdapterView$OnItemClickListener;

.field final synthetic val$onRefeshUI:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(ILandroid/widget/FrameLayout;IILjava/util/List;Ljava/util/List;Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;Lcom/foobnix/pdf/info/wrapper/DocumentController;Landroid/widget/AdapterView$OnItemClickListener;Landroid/widget/AdapterView$OnItemLongClickListener;Landroid/view/View$OnClickListener;Ljava/lang/Runnable;)V
    .locals 0

    .line 2804
    iput-object p5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->val$objects:Ljava/util/List;

    iput-object p6, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->val$allData:Ljava/util/List;

    iput-object p7, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->val$bookmarksAdapter:Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;

    iput-object p8, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iput-object p9, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->val$onItem:Landroid/widget/AdapterView$OnItemClickListener;

    iput-object p10, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->val$onBooksLong:Landroid/widget/AdapterView$OnItemLongClickListener;

    iput-object p11, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->val$onAddBookmark:Landroid/view/View$OnClickListener;

    iput-object p12, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->val$onRefeshUI:Ljava/lang/Runnable;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/foobnix/pdf/info/view/DragingPopup;-><init>(ILandroid/widget/FrameLayout;II)V

    return-void
.end method

.method static synthetic lambda$getContentView$0(Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
    .locals 1

    .line 2897
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v0

    .line 2898
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentBook()Ljava/io/File;

    move-result-object p0

    .line 2897
    invoke-static {v0, p0}, Lcom/foobnix/pdf/info/ExtUtils;->sendBookmarksTo(Landroid/app/Activity;Ljava/io/File;)V

    return-void
.end method

.method static synthetic lambda$getContentView$1(Ljava/util/List;Ljava/util/Comparator;Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;)V
    .locals 2

    .line 2901
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    const/4 v1, 0x0

    iput v1, v0, Lcom/foobnix/model/AppState;->sortBookmarksOrder:I

    .line 2902
    invoke-static {p0, p1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 2903
    invoke-virtual {p2}, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method static synthetic lambda$getContentView$2(Ljava/util/List;Ljava/util/Comparator;Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;)V
    .locals 2

    .line 2907
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    const/4 v1, 0x1

    iput v1, v0, Lcom/foobnix/model/AppState;->sortBookmarksOrder:I

    .line 2908
    invoke-static {p0, p1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 2909
    invoke-virtual {p2}, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method static synthetic lambda$getContentView$3(Ljava/util/List;Ljava/util/Comparator;Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;)V
    .locals 2

    .line 2913
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    const/4 v1, 0x2

    iput v1, v0, Lcom/foobnix/model/AppState;->sortBookmarksOrder:I

    .line 2914
    invoke-static {p0, p1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 2915
    invoke-virtual {p2}, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method static synthetic lambda$getContentView$4(Ljava/util/List;Ljava/util/Comparator;Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;)V
    .locals 2

    .line 2919
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    const/4 v1, 0x3

    iput v1, v0, Lcom/foobnix/model/AppState;->sortBookmarksOrder:I

    .line 2920
    invoke-static {p0, p1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 2921
    invoke-virtual {p2}, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;->notifyDataSetChanged()V

    return-void
.end method


# virtual methods
.method public getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
    .locals 7

    .line 2806
    sget v0, Lcom/foobnix/pdf/info/R$layout;->dialog_bookmarks:I

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 2808
    sget v0, Lcom/foobnix/pdf/info/R$id;->searchBookmark:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    .line 2809
    sget v3, Lcom/foobnix/pdf/info/R$id;->cleanBookmarkSearch:I

    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    .line 2810
    new-instance v4, Lcom/foobnix/pdf/info/view/DragingDialogs$29$1;

    invoke-direct {v4, p0, v3, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$29$1;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$29;Landroid/widget/ImageView;Landroid/widget/EditText;)V

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/16 v4, 0x8

    .line 2819
    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 2820
    new-instance v4, Lcom/foobnix/pdf/info/view/DragingDialogs$29$2;

    invoke-direct {v4, p0, v3}, Lcom/foobnix/pdf/info/view/DragingDialogs$29$2;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$29;Landroid/widget/ImageView;)V

    invoke-virtual {v0, v4}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 2847
    sget v0, Lcom/foobnix/pdf/info/R$id;->contentList:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    .line 2848
    new-instance v3, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v3, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v3}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 2849
    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setVerticalScrollBarEnabled(Z)V

    .line 2850
    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->val$bookmarksAdapter:Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 2851
    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->val$onItem:Landroid/widget/AdapterView$OnItemClickListener;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 2852
    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->val$onBooksLong:Landroid/widget/AdapterView$OnItemLongClickListener;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    .line 2853
    sget v0, Lcom/foobnix/pdf/info/R$id;->addBookmarkNormal:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->val$onAddBookmark:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2855
    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$29$3;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$29$3;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$29;)V

    .line 2863
    sget v2, Lcom/foobnix/pdf/info/R$id;->addPageBookmarkQuick:I

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2865
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->val$objects:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 2866
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->val$allData:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 2868
    invoke-static {}, Lcom/foobnix/pdf/info/BookmarksData;->get()Lcom/foobnix/pdf/info/BookmarksData;

    move-result-object v0

    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v2}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentBook()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/foobnix/pdf/info/BookmarksData;->getBookmarksByBook(Ljava/io/File;)Ljava/util/List;

    move-result-object v0

    .line 2870
    new-instance v2, Lcom/foobnix/pdf/info/view/DragingDialogs$29$4;

    invoke-direct {v2, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$29$4;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$29;)V

    .line 2885
    iget-object v3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->val$objects:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 2886
    iget-object v3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->val$allData:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 2888
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->val$objects:Ljava/util/List;

    invoke-static {v0, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 2890
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->val$bookmarksAdapter:Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;->notifyDataSetChanged()V

    .line 2892
    sget v0, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_498_more_vertical:I

    invoke-virtual {p0, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->setTitlePopupIcon(I)V

    .line 2893
    new-instance v0, Lcom/foobnix/pdf/info/view/MyPopupMenu;

    iget-object v3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v3}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v3

    invoke-direct {v0, v3, v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    iput-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->titlePopupMenu:Lcom/foobnix/pdf/info/view/MyPopupMenu;

    .line 2895
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->titlePopupMenu:Lcom/foobnix/pdf/info/view/MyPopupMenu;

    sget v1, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_578_share:I

    sget v3, Lcom/foobnix/pdf/info/R$string;->share:I

    iget-object v4, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$29$$ExternalSyntheticLambda0;

    invoke-direct {v5, v4}, Lcom/foobnix/pdf/info/view/DragingDialogs$29$$ExternalSyntheticLambda0;-><init>(Lcom/foobnix/pdf/info/wrapper/DocumentController;)V

    invoke-virtual {v0, v1, v3, v5}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu(IILjava/lang/Runnable;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    .line 2900
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->titlePopupMenu:Lcom/foobnix/pdf/info/view/MyPopupMenu;

    sget v1, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_222_chevron_up:I

    sget v3, Lcom/foobnix/pdf/info/R$string;->by_pages:I

    iget-object v4, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->val$objects:Ljava/util/List;

    iget-object v5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->val$bookmarksAdapter:Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;

    new-instance v6, Lcom/foobnix/pdf/info/view/DragingDialogs$29$$ExternalSyntheticLambda1;

    invoke-direct {v6, v4, v2, v5}, Lcom/foobnix/pdf/info/view/DragingDialogs$29$$ExternalSyntheticLambda1;-><init>(Ljava/util/List;Ljava/util/Comparator;Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;)V

    invoke-virtual {v0, v1, v3, v6}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu(IILjava/lang/Runnable;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    .line 2906
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->titlePopupMenu:Lcom/foobnix/pdf/info/view/MyPopupMenu;

    sget v1, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_221_chevron_down:I

    sget v3, Lcom/foobnix/pdf/info/R$string;->by_pages:I

    iget-object v4, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->val$objects:Ljava/util/List;

    iget-object v5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->val$bookmarksAdapter:Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;

    new-instance v6, Lcom/foobnix/pdf/info/view/DragingDialogs$29$$ExternalSyntheticLambda2;

    invoke-direct {v6, v4, v2, v5}, Lcom/foobnix/pdf/info/view/DragingDialogs$29$$ExternalSyntheticLambda2;-><init>(Ljava/util/List;Ljava/util/Comparator;Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;)V

    invoke-virtual {v0, v1, v3, v6}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu(IILjava/lang/Runnable;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    .line 2912
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->titlePopupMenu:Lcom/foobnix/pdf/info/view/MyPopupMenu;

    sget v1, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_222_chevron_up:I

    sget v3, Lcom/foobnix/pdf/info/R$string;->by_date:I

    iget-object v4, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->val$objects:Ljava/util/List;

    iget-object v5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->val$bookmarksAdapter:Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;

    new-instance v6, Lcom/foobnix/pdf/info/view/DragingDialogs$29$$ExternalSyntheticLambda3;

    invoke-direct {v6, v4, v2, v5}, Lcom/foobnix/pdf/info/view/DragingDialogs$29$$ExternalSyntheticLambda3;-><init>(Ljava/util/List;Ljava/util/Comparator;Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;)V

    invoke-virtual {v0, v1, v3, v6}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu(IILjava/lang/Runnable;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    .line 2918
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->titlePopupMenu:Lcom/foobnix/pdf/info/view/MyPopupMenu;

    sget v1, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_221_chevron_down:I

    sget v3, Lcom/foobnix/pdf/info/R$string;->by_date:I

    iget-object v4, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->val$objects:Ljava/util/List;

    iget-object v5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->val$bookmarksAdapter:Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;

    new-instance v6, Lcom/foobnix/pdf/info/view/DragingDialogs$29$$ExternalSyntheticLambda4;

    invoke-direct {v6, v4, v2, v5}, Lcom/foobnix/pdf/info/view/DragingDialogs$29$$ExternalSyntheticLambda4;-><init>(Ljava/util/List;Ljava/util/Comparator;Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;)V

    invoke-virtual {v0, v1, v3, v6}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu(IILjava/lang/Runnable;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    return-object p1
.end method
