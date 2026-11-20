.class public Lcom/foobnix/ui2/fragment/BookmarksFragment2;
.super Lcom/foobnix/ui2/fragment/UIFragment;
.source "BookmarksFragment2.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/foobnix/ui2/fragment/UIFragment<",
        "Lcom/foobnix/model/AppBookmark;",
        ">;"
    }
.end annotation


# static fields
.field private static final BOOK_PREFIX:Ljava/lang/String; = "@book"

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
.field allBookmarks:Landroid/widget/TextView;

.field bookmarksAdapter:Lcom/foobnix/ui2/adapter/BookmarksAdapter2;

.field bookmarksClearFilter:Landroid/view/View;

.field bookmarksEditSearch:Landroid/widget/EditText;

.field bookmarksSearchContainer:Landroid/view/View;

.field exportBookmarks:Landroid/widget/TextView;

.field exportBookmarksClickListener:Landroid/view/View$OnClickListener;

.field private final filterTextWatcher:Landroid/text/TextWatcher;

.field importBookmarks:Landroid/widget/TextView;

.field importBookmarksClickListener:Landroid/view/View$OnClickListener;

.field onCleanSearch:Landroid/view/View$OnClickListener;

.field onDeleteResponse:Lcom/foobnix/android/utils/ResultResponse;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Lcom/foobnix/model/AppBookmark;",
            ">;"
        }
    .end annotation
.end field

.field onItemClickListener:Lcom/foobnix/android/utils/ResultResponse;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Lcom/foobnix/model/AppBookmark;",
            ">;"
        }
    .end annotation
.end field

.field onListGrid:Landroid/widget/ImageView;

.field onTitleClickListener:Lcom/foobnix/android/utils/ResultResponse;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Lcom/foobnix/model/AppBookmark;",
            ">;"
        }
    .end annotation
.end field

.field search:Landroid/widget/ImageView;

.field searchBookmarks:Landroid/view/View$OnClickListener;

.field timer:Ljava/lang/Runnable;

.field topPanel:Landroid/view/View;


# direct methods
.method public static synthetic $r8$lambda$1OEpBpLohoh5wx28yJTusaAJg7U(Lcom/foobnix/ui2/fragment/BookmarksFragment2;Landroid/widget/CompoundButton;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->lambda$onCreateView$0(Landroid/widget/CompoundButton;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$EM4rwufrcEXbufYJgiJ2LUQVu2g(Lcom/foobnix/ui2/fragment/BookmarksFragment2;)V
    .locals 0

    invoke-direct {p0}, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->lambda$onCreateView$2()V

    return-void
.end method

.method public static synthetic $r8$lambda$U7qd_ir24QZs-IhXSMNqcqg93Es(Lcom/foobnix/ui2/fragment/BookmarksFragment2;Landroid/widget/CompoundButton;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->lambda$onCreateView$1(Landroid/widget/CompoundButton;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$wEBrlITfd4fBK0a3gxIstY79YY8(Lcom/foobnix/ui2/fragment/BookmarksFragment2;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->lambda$onCreateView$3(Landroid/view/View;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpopupMenu(Lcom/foobnix/ui2/fragment/BookmarksFragment2;Landroid/widget/ImageView;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->popupMenu(Landroid/widget/ImageView;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 44
    new-instance v0, Landroidx/core/util/Pair;

    sget v1, Lcom/foobnix/pdf/info/R$string;->bookmarks:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget v2, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_73_bookmark:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroidx/core/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    sput-object v0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->PAIR:Landroidx/core/util/Pair;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 43
    invoke-direct {p0}, Lcom/foobnix/ui2/fragment/UIFragment;-><init>()V

    .line 168
    new-instance v0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$4;

    invoke-direct {v0, p0}, Lcom/foobnix/ui2/fragment/BookmarksFragment2$4;-><init>(Lcom/foobnix/ui2/fragment/BookmarksFragment2;)V

    iput-object v0, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->filterTextWatcher:Landroid/text/TextWatcher;

    .line 184
    new-instance v0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$5;

    invoke-direct {v0, p0}, Lcom/foobnix/ui2/fragment/BookmarksFragment2$5;-><init>(Lcom/foobnix/ui2/fragment/BookmarksFragment2;)V

    iput-object v0, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->timer:Ljava/lang/Runnable;

    .line 192
    new-instance v0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$6;

    invoke-direct {v0, p0}, Lcom/foobnix/ui2/fragment/BookmarksFragment2$6;-><init>(Lcom/foobnix/ui2/fragment/BookmarksFragment2;)V

    iput-object v0, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->exportBookmarksClickListener:Landroid/view/View$OnClickListener;

    .line 233
    new-instance v0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$7;

    invoke-direct {v0, p0}, Lcom/foobnix/ui2/fragment/BookmarksFragment2$7;-><init>(Lcom/foobnix/ui2/fragment/BookmarksFragment2;)V

    iput-object v0, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->onCleanSearch:Landroid/view/View$OnClickListener;

    .line 242
    new-instance v0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$8;

    invoke-direct {v0, p0}, Lcom/foobnix/ui2/fragment/BookmarksFragment2$8;-><init>(Lcom/foobnix/ui2/fragment/BookmarksFragment2;)V

    iput-object v0, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->importBookmarksClickListener:Landroid/view/View$OnClickListener;

    .line 270
    new-instance v0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$9;

    invoke-direct {v0, p0}, Lcom/foobnix/ui2/fragment/BookmarksFragment2$9;-><init>(Lcom/foobnix/ui2/fragment/BookmarksFragment2;)V

    iput-object v0, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->searchBookmarks:Landroid/view/View$OnClickListener;

    .line 299
    new-instance v0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$10;

    invoke-direct {v0, p0}, Lcom/foobnix/ui2/fragment/BookmarksFragment2$10;-><init>(Lcom/foobnix/ui2/fragment/BookmarksFragment2;)V

    iput-object v0, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->onTitleClickListener:Lcom/foobnix/android/utils/ResultResponse;

    .line 310
    new-instance v0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$11;

    invoke-direct {v0, p0}, Lcom/foobnix/ui2/fragment/BookmarksFragment2$11;-><init>(Lcom/foobnix/ui2/fragment/BookmarksFragment2;)V

    iput-object v0, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->onItemClickListener:Lcom/foobnix/android/utils/ResultResponse;

    .line 329
    new-instance v0, Lcom/foobnix/ui2/fragment/BookmarksFragment2$12;

    invoke-direct {v0, p0}, Lcom/foobnix/ui2/fragment/BookmarksFragment2$12;-><init>(Lcom/foobnix/ui2/fragment/BookmarksFragment2;)V

    iput-object v0, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->onDeleteResponse:Lcom/foobnix/android/utils/ResultResponse;

    return-void
.end method

.method private synthetic lambda$onCreateView$0(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 111
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput-boolean p2, p1, Lcom/foobnix/model/AppState;->isShowFastBookmarks:Z

    .line 112
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->populate()V

    const/4 p1, 0x0

    .line 113
    new-array p1, p1, [Ljava/lang/Object;

    const-string p2, "show--show_quick_bookmarks"

    invoke-static {p2, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method

.method private synthetic lambda$onCreateView$1(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 117
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput-boolean p2, p1, Lcom/foobnix/model/AppState;->isShowOnlyAvailabeBooks:Z

    .line 118
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->populate()V

    const/4 p1, 0x0

    .line 119
    new-array p1, p1, [Ljava/lang/Object;

    const-string p2, "show--_only_available_books"

    invoke-static {p2, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method

.method private synthetic lambda$onCreateView$2()V
    .locals 1

    .line 123
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/pdf/info/ExtUtils;->sendAllBookmarksTo(Landroid/app/Activity;)V

    return-void
.end method

.method private synthetic lambda$onCreateView$3(Landroid/view/View;)V
    .locals 4

    .line 109
    new-instance v0, Lcom/foobnix/pdf/info/view/MyPopupMenu;

    invoke-direct {v0, p1}, Lcom/foobnix/pdf/info/view/MyPopupMenu;-><init>(Landroid/view/View;)V

    .line 110
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p1

    sget v1, Lcom/foobnix/pdf/info/R$string;->show_quick_bookmarks:I

    invoke-virtual {p0, v1}, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/model/AppState;->isShowFastBookmarks:Z

    new-instance v3, Lcom/foobnix/ui2/fragment/BookmarksFragment2$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0}, Lcom/foobnix/ui2/fragment/BookmarksFragment2$$ExternalSyntheticLambda0;-><init>(Lcom/foobnix/ui2/fragment/BookmarksFragment2;)V

    invoke-virtual {p1, v1, v2, v3}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->addCheckbox(Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    .line 116
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object p1

    sget v1, Lcom/foobnix/pdf/info/R$string;->show_only_available_books:I

    invoke-virtual {p0, v1}, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/model/AppState;->isShowOnlyAvailabeBooks:Z

    new-instance v3, Lcom/foobnix/ui2/fragment/BookmarksFragment2$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0}, Lcom/foobnix/ui2/fragment/BookmarksFragment2$$ExternalSyntheticLambda1;-><init>(Lcom/foobnix/ui2/fragment/BookmarksFragment2;)V

    invoke-virtual {p1, v1, v2, v3}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->addCheckbox(Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    .line 122
    sget p1, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_578_share:I

    sget v1, Lcom/foobnix/pdf/info/R$string;->share:I

    new-instance v2, Lcom/foobnix/ui2/fragment/BookmarksFragment2$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0}, Lcom/foobnix/ui2/fragment/BookmarksFragment2$$ExternalSyntheticLambda2;-><init>(Lcom/foobnix/ui2/fragment/BookmarksFragment2;)V

    invoke-virtual {v0, p1, v1, v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu(IILjava/lang/Runnable;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    .line 126
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->show()V

    return-void
.end method

.method private popupMenu(Landroid/widget/ImageView;)V
    .locals 13

    .line 137
    new-instance v0, Lcom/foobnix/pdf/info/view/MyPopupMenu;

    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lcom/foobnix/pdf/info/view/MyPopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 138
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/wrapper/PopupHelper;->addPROIcon(Lcom/foobnix/pdf/info/view/MyPopupMenu;Landroid/content/Context;)V

    const/4 v1, 0x2

    .line 140
    new-array v2, v1, [Ljava/lang/Integer;

    sget v3, Lcom/foobnix/pdf/info/R$string;->bookmark_by_date:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    sget v3, Lcom/foobnix/pdf/info/R$string;->bookmark_by_book:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v5, 0x1

    aput-object v3, v2, v5

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    .line 141
    new-array v3, v1, [Ljava/lang/Integer;

    sget v6, Lcom/foobnix/pdf/info/R$drawable;->my_glyphicons_114_paragraph_justify:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v3, v4

    sget v6, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_159_thumbnails_list:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v3, v5

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v12

    .line 142
    new-array v3, v1, [Ljava/lang/Integer;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v3, v4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v3, v5

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v9

    move v10, v4

    .line 144
    :goto_0
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v10, v1, :cond_0

    .line 146
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v1

    invoke-interface {v2, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v1

    invoke-interface {v12, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setIcon(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v1

    new-instance v7, Lcom/foobnix/ui2/fragment/BookmarksFragment2$3;

    move-object v8, p0

    move-object v11, p1

    invoke-direct/range {v7 .. v12}, Lcom/foobnix/ui2/fragment/BookmarksFragment2$3;-><init>(Lcom/foobnix/ui2/fragment/BookmarksFragment2;Ljava/util/List;ILandroid/widget/ImageView;Ljava/util/List;)V

    invoke-virtual {v1, v7}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    .line 159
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

    .line 55
    sget-object v0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->PAIR:Landroidx/core/util/Pair;

    return-object v0
.end method

.method public isBackPressed()Z
    .locals 2

    .line 291
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->bookmarksEditSearch:Landroid/widget/EditText;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 292
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->bookmarksEditSearch:Landroid/widget/EditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 293
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->populate()V

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isPrefixText()Z
    .locals 2

    .line 392
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->bookmarksEditSearch:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 393
    const-string v1, "@book"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public notifyFragment()V
    .locals 0

    .line 425
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->populate()V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    .line 60
    sget p3, Lcom/foobnix/pdf/info/R$layout;->fragment_bookmarks2:I

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 61
    sget p2, Lcom/foobnix/pdf/info/R$id;->recyclerView:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroidx/recyclerview/widget/RecyclerView;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 63
    sget p2, Lcom/foobnix/pdf/info/R$id;->topPanel:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->topPanel:Landroid/view/View;

    .line 64
    sget p2, Lcom/foobnix/pdf/info/R$id;->bookmarksSearchContainer:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->bookmarksSearchContainer:Landroid/view/View;

    .line 65
    sget p2, Lcom/foobnix/pdf/info/R$id;->bookmarksClearFilter:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->bookmarksClearFilter:Landroid/view/View;

    .line 66
    sget p2, Lcom/foobnix/pdf/info/R$id;->bookmarksEditSearch:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/EditText;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->bookmarksEditSearch:Landroid/widget/EditText;

    .line 67
    iget-object p3, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->filterTextWatcher:Landroid/text/TextWatcher;

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 69
    sget p2, Lcom/foobnix/pdf/info/R$id;->onListGrid:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->onListGrid:Landroid/widget/ImageView;

    .line 70
    sget p2, Lcom/foobnix/pdf/info/R$id;->exportBookmarks:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->exportBookmarks:Landroid/widget/TextView;

    .line 71
    sget p2, Lcom/foobnix/pdf/info/R$id;->importBookmarks:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->importBookmarks:Landroid/widget/TextView;

    .line 72
    sget p2, Lcom/foobnix/pdf/info/R$id;->search:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->search:Landroid/widget/ImageView;

    .line 73
    sget p2, Lcom/foobnix/pdf/info/R$id;->allBookmarks:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->allBookmarks:Landroid/widget/TextView;

    .line 74
    invoke-static {p2}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object p2

    iget-object p3, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->onCleanSearch:Landroid/view/View$OnClickListener;

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 76
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->exportBookmarks:Landroid/widget/TextView;

    invoke-static {p2}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object p2

    iget-object p3, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->exportBookmarksClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 77
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->importBookmarks:Landroid/widget/TextView;

    invoke-static {p2}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object p2

    iget-object p3, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->importBookmarksClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 78
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->search:Landroid/widget/ImageView;

    iget-object p3, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->searchBookmarks:Landroid/view/View$OnClickListener;

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 79
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->bookmarksSearchContainer:Landroid/view/View;

    const/16 p3, 0x8

    invoke-virtual {p2, p3}, Landroid/view/View;->setVisibility(I)V

    .line 81
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->bookmarksClearFilter:Landroid/view/View;

    iget-object p3, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->onCleanSearch:Landroid/view/View$OnClickListener;

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 83
    new-instance p2, Lcom/foobnix/ui2/adapter/BookmarksAdapter2;

    invoke-direct {p2}, Lcom/foobnix/ui2/adapter/BookmarksAdapter2;-><init>()V

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->bookmarksAdapter:Lcom/foobnix/ui2/adapter/BookmarksAdapter2;

    .line 85
    new-instance p2, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p3

    invoke-direct {p2, p3}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    .line 86
    iget-object p3, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p3, p2}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 87
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iget-object p3, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->bookmarksAdapter:Lcom/foobnix/ui2/adapter/BookmarksAdapter2;

    invoke-virtual {p2, p3}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 88
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->bookmarksAdapter:Lcom/foobnix/ui2/adapter/BookmarksAdapter2;

    iget-object p3, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->onDeleteResponse:Lcom/foobnix/android/utils/ResultResponse;

    invoke-virtual {p2, p3}, Lcom/foobnix/ui2/adapter/BookmarksAdapter2;->setOnDeleteClickListener(Lcom/foobnix/android/utils/ResultResponse;)V

    .line 90
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->bookmarksAdapter:Lcom/foobnix/ui2/adapter/BookmarksAdapter2;

    iget-object p3, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->onItemClickListener:Lcom/foobnix/android/utils/ResultResponse;

    invoke-virtual {p2, p3}, Lcom/foobnix/ui2/adapter/BookmarksAdapter2;->setOnItemClickListener(Lcom/foobnix/android/utils/ResultResponse;)V

    .line 91
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->bookmarksAdapter:Lcom/foobnix/ui2/adapter/BookmarksAdapter2;

    new-instance p3, Lcom/foobnix/ui2/fragment/BookmarksFragment2$1;

    invoke-direct {p3, p0}, Lcom/foobnix/ui2/fragment/BookmarksFragment2$1;-><init>(Lcom/foobnix/ui2/fragment/BookmarksFragment2;)V

    invoke-virtual {p2, p3}, Lcom/foobnix/ui2/adapter/BookmarksAdapter2;->setOnItemLongClickListener(Lcom/foobnix/android/utils/ResultResponse;)V

    .line 100
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->onListGrid:Landroid/widget/ImageView;

    new-instance p3, Lcom/foobnix/ui2/fragment/BookmarksFragment2$2;

    invoke-direct {p3, p0}, Lcom/foobnix/ui2/fragment/BookmarksFragment2$2;-><init>(Lcom/foobnix/ui2/fragment/BookmarksFragment2;)V

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 108
    sget p2, Lcom/foobnix/pdf/info/R$id;->onSettings:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance p3, Lcom/foobnix/ui2/fragment/BookmarksFragment2$$ExternalSyntheticLambda3;

    invoke-direct {p3, p0}, Lcom/foobnix/ui2/fragment/BookmarksFragment2$$ExternalSyntheticLambda3;-><init>(Lcom/foobnix/ui2/fragment/BookmarksFragment2;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 130
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->populate()V

    .line 131
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->onTintChanged()V

    return-object p1
.end method

.method public onTintChanged()V
    .locals 2

    .line 164
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->topPanel:Landroid/view/View;

    sget v1, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/TintUtil;->setBackgroundFillColor(Landroid/view/View;I)V

    .line 165
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->bookmarksEditSearch:Landroid/widget/EditText;

    sget v1, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/TintUtil;->setStrokeColor(Landroid/view/View;I)V

    return-void
.end method

.method public populateDataInUI(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/foobnix/model/AppBookmark;",
            ">;)V"
        }
    .end annotation

    .line 398
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->bookmarksMode:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    .line 399
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->onListGrid:Landroid/widget/ImageView;

    sget v3, Lcom/foobnix/pdf/info/R$drawable;->my_glyphicons_114_paragraph_justify:I

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 400
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->bookmarksAdapter:Lcom/foobnix/ui2/adapter/BookmarksAdapter2;

    iput-boolean v2, v0, Lcom/foobnix/ui2/adapter/BookmarksAdapter2;->withPageNumber:Z

    goto :goto_0

    .line 401
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->bookmarksMode:I

    const/4 v3, 0x2

    if-ne v0, v3, :cond_1

    .line 402
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->bookmarksAdapter:Lcom/foobnix/ui2/adapter/BookmarksAdapter2;

    iput-boolean v1, v0, Lcom/foobnix/ui2/adapter/BookmarksAdapter2;->withPageNumber:Z

    .line 403
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->onListGrid:Landroid/widget/ImageView;

    sget v3, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_159_thumbnails_list:I

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 405
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->bookmarksEditSearch:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 406
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->bookmarksAdapter:Lcom/foobnix/ui2/adapter/BookmarksAdapter2;

    iput-boolean v2, v0, Lcom/foobnix/ui2/adapter/BookmarksAdapter2;->withPageNumber:Z

    .line 409
    :cond_2
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->bookmarksAdapter:Lcom/foobnix/ui2/adapter/BookmarksAdapter2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/adapter/BookmarksAdapter2;->getItemsList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    if-eqz p1, :cond_3

    .line 411
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->bookmarksAdapter:Lcom/foobnix/ui2/adapter/BookmarksAdapter2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/adapter/BookmarksAdapter2;->getItemsList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 413
    :cond_3
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->bookmarksAdapter:Lcom/foobnix/ui2/adapter/BookmarksAdapter2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/adapter/BookmarksAdapter2;->notifyDataSetChanged()V

    .line 415
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->isPrefixText()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 416
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->allBookmarks:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    .line 418
    :cond_4
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->allBookmarks:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method public prepareDataInBackground()Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/foobnix/model/AppBookmark;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 345
    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "AppBookmark- prepareDataInBackground"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 346
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->timer:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 348
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->bookmarksEditSearch:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 349
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 350
    invoke-static {}, Lcom/foobnix/pdf/info/BookmarksData;->get()Lcom/foobnix/pdf/info/BookmarksData;

    move-result-object v0

    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/BookmarksData;->getAll(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 352
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->bookmarksMode:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_2

    .line 353
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 354
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 355
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/foobnix/model/AppBookmark;

    .line 356
    invoke-virtual {v3}, Lcom/foobnix/model/AppBookmark;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 357
    invoke-virtual {v3}, Lcom/foobnix/model/AppBookmark;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 358
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v1

    :cond_2
    return-object v0

    .line 366
    :cond_3
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 367
    invoke-static {}, Lcom/foobnix/pdf/info/BookmarksData;->get()Lcom/foobnix/pdf/info/BookmarksData;

    move-result-object v2

    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/foobnix/pdf/info/BookmarksData;->getAll(Landroid/content/Context;)Ljava/util/List;

    move-result-object v2

    .line 369
    const-string v3, "@book"

    invoke-virtual {v0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 370
    const-string v4, ""

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 371
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_4
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/foobnix/model/AppBookmark;

    .line 372
    invoke-virtual {v3}, Lcom/foobnix/model/AppBookmark;->getPath()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v0, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 373
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 379
    :cond_5
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_6
    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/foobnix/model/AppBookmark;

    .line 380
    invoke-virtual {v3}, Lcom/foobnix/model/AppBookmark;->getText()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 381
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_7
    return-object v1
.end method

.method public resetFragment()V
    .locals 0

    .line 430
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/BookmarksFragment2;->populate()V

    return-void
.end method
