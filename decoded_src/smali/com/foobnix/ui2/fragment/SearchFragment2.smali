.class public Lcom/foobnix/ui2/fragment/SearchFragment2;
.super Lcom/foobnix/ui2/fragment/UIFragment;
.source "SearchFragment2.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/foobnix/ui2/fragment/UIFragment<",
        "Lcom/foobnix/dao2/FileMeta;",
        ">;"
    }
.end annotation


# static fields
.field private static final CMD_EDIT_AUTO_COMPLETE:Ljava/lang/String; = "@@edit_autocomple"

.field private static final CMD_KEYCODE:Ljava/lang/String; = "@@keycode_config"

.field private static final CMD_MARGIN:Ljava/lang/String; = "@@keycode_margin"

.field public static final EMPTY_ID:Ljava/lang/String; = "\u00a0"

.field public static NONE:I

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

.field public static cacheItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private NO_SERIES:Ljava/lang/String;

.field authorsAdapter:Lcom/foobnix/ui2/adapter/AuthorsAdapter2;

.field final autocomplitions:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field broadcastReceiver:Landroid/content/BroadcastReceiver;

.field cleanFilter:Landroid/widget/ImageView;

.field countBooks:Landroid/widget/TextView;

.field countTitles:I

.field private final filterTextWatcher:Landroid/text/TextWatcher;

.field handler:Landroid/os/Handler;

.field hideKeyboard:Ljava/lang/Runnable;

.field isOnTop:Z

.field layoutError:Landroid/view/View;

.field layoutErrorOnRestart:Landroid/widget/TextView;

.field menu2:Landroid/widget/ImageView;

.field myAutoCompleteImage:Landroid/widget/ImageView;

.field onAuthorClick:Lcom/foobnix/android/utils/ResultResponse;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field onAuthorSeriesClick:Lcom/foobnix/android/utils/ResultResponse;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private onGridlList:Landroid/widget/ImageView;

.field onRefresh:Landroid/view/View;

.field onSeriesClick:Lcom/foobnix/android/utils/ResultResponse;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public prevLibModeAuthors:I

.field private prevText:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public rememberPos:I

.field saveAutoComplete:Ljava/lang/Runnable;

.field searchAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

.field searchEditText:Landroid/widget/AutoCompleteTextView;

.field secondTopPanel:Landroid/view/View;

.field sortAndSeach:Ljava/lang/Runnable;

.field sortBy:Landroid/widget/TextView;

.field sortOrder:Landroid/widget/ImageView;


# direct methods
.method public static synthetic $r8$lambda$enjd0DRKeWvWrHo6Yneg_JeqYs8(Lcom/foobnix/ui2/fragment/SearchFragment2;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/foobnix/ui2/fragment/SearchFragment2;->lambda$onCreateView$0(Landroid/view/View;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetNO_SERIES(Lcom/foobnix/ui2/fragment/SearchFragment2;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->NO_SERIES:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetonGridlList(Lcom/foobnix/ui2/fragment/SearchFragment2;)Landroid/widget/ImageView;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->onGridlList:Landroid/widget/ImageView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$monMetaInfoClick(Lcom/foobnix/ui2/fragment/SearchFragment2;Lcom/foobnix/ui2/AppDB$SEARCH_IN;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/foobnix/ui2/fragment/SearchFragment2;->onMetaInfoClick(Lcom/foobnix/ui2/AppDB$SEARCH_IN;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpopupMenu(Lcom/foobnix/ui2/fragment/SearchFragment2;Landroid/widget/ImageView;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/foobnix/ui2/fragment/SearchFragment2;->popupMenu(Landroid/widget/ImageView;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mseachAll(Lcom/foobnix/ui2/fragment/SearchFragment2;)V
    .locals 0

    invoke-direct {p0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->seachAll()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msortByPopup(Lcom/foobnix/ui2/fragment/SearchFragment2;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/foobnix/ui2/fragment/SearchFragment2;->sortByPopup(Landroid/view/View;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 108
    new-instance v0, Landroidx/core/util/Pair;

    sget v1, Lcom/foobnix/pdf/info/R$string;->library:I

    .line 109
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget v2, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_589_book_open:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroidx/core/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    sput-object v0, Lcom/foobnix/ui2/fragment/SearchFragment2;->PAIR:Landroidx/core/util/Pair;

    const/4 v0, -0x1

    .line 114
    sput v0, Lcom/foobnix/ui2/fragment/SearchFragment2;->NONE:I

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 105
    invoke-direct {p0}, Lcom/foobnix/ui2/fragment/UIFragment;-><init>()V

    .line 116
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->autocomplitions:Ljava/util/Set;

    .line 117
    sget v0, Lcom/foobnix/ui2/fragment/SearchFragment2;->NONE:I

    iput v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->prevLibModeAuthors:I

    const/4 v0, 0x0

    .line 118
    iput v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->rememberPos:I

    .line 126
    iput v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->countTitles:I

    .line 127
    new-instance v1, Lcom/foobnix/ui2/fragment/SearchFragment2$1;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/SearchFragment2$1;-><init>(Lcom/foobnix/ui2/fragment/SearchFragment2;)V

    iput-object v1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->hideKeyboard:Ljava/lang/Runnable;

    .line 134
    new-instance v1, Lcom/foobnix/ui2/fragment/SearchFragment2$2;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/SearchFragment2$2;-><init>(Lcom/foobnix/ui2/fragment/SearchFragment2;)V

    iput-object v1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->saveAutoComplete:Ljava/lang/Runnable;

    .line 154
    new-instance v1, Lcom/foobnix/ui2/fragment/SearchFragment2$3;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/SearchFragment2$3;-><init>(Lcom/foobnix/ui2/fragment/SearchFragment2;)V

    iput-object v1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->broadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 187
    new-instance v1, Lcom/foobnix/ui2/fragment/SearchFragment2$4;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/SearchFragment2$4;-><init>(Lcom/foobnix/ui2/fragment/SearchFragment2;)V

    iput-object v1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->sortAndSeach:Ljava/lang/Runnable;

    .line 194
    new-instance v1, Lcom/foobnix/ui2/fragment/SearchFragment2$5;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/SearchFragment2$5;-><init>(Lcom/foobnix/ui2/fragment/SearchFragment2;)V

    iput-object v1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->filterTextWatcher:Landroid/text/TextWatcher;

    .line 235
    iput-boolean v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->isOnTop:Z

    .line 236
    const-string v0, ":no-series"

    iput-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->NO_SERIES:Ljava/lang/String;

    .line 237
    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->prevText:Ljava/util/Stack;

    .line 239
    new-instance v0, Lcom/foobnix/ui2/fragment/SearchFragment2$6;

    invoke-direct {v0, p0}, Lcom/foobnix/ui2/fragment/SearchFragment2$6;-><init>(Lcom/foobnix/ui2/fragment/SearchFragment2;)V

    iput-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->onAuthorSeriesClick:Lcom/foobnix/android/utils/ResultResponse;

    .line 247
    new-instance v0, Lcom/foobnix/ui2/fragment/SearchFragment2$7;

    invoke-direct {v0, p0}, Lcom/foobnix/ui2/fragment/SearchFragment2$7;-><init>(Lcom/foobnix/ui2/fragment/SearchFragment2;)V

    iput-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->onAuthorClick:Lcom/foobnix/android/utils/ResultResponse;

    .line 254
    new-instance v0, Lcom/foobnix/ui2/fragment/SearchFragment2$8;

    invoke-direct {v0, p0}, Lcom/foobnix/ui2/fragment/SearchFragment2$8;-><init>(Lcom/foobnix/ui2/fragment/SearchFragment2;)V

    iput-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->onSeriesClick:Lcom/foobnix/android/utils/ResultResponse;

    return-void
.end method

.method private synthetic lambda$onCreateView$0(Landroid/view/View;)V
    .locals 1

    .line 379
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/foobnix/pdf/info/Android6;->checkPermissions(Landroid/app/Activity;Z)V

    return-void
.end method

.method private onMetaInfoClick(Lcom/foobnix/ui2/AppDB$SEARCH_IN;Ljava/lang/String;)V
    .locals 2

    .line 668
    sget-object v0, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->SERIES:Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    if-ne p1, v0, :cond_0

    const-string/jumbo v0, "\u00a0"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 669
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/foobnix/android/utils/StringDB;->EXACTMATCHCHAR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    sget-object v0, Lcom/foobnix/android/utils/StringDB;->EXACTMATCHCHAR:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 672
    :cond_0
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchEditText:Landroid/widget/AutoCompleteTextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->getDotPrefix()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/AutoCompleteTextView;->setText(Ljava/lang/CharSequence;)V

    .line 673
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p2

    iget p2, p2, Lcom/foobnix/model/AppState;->previousLibraryMode:I

    iput p2, p1, Lcom/foobnix/model/AppState;->libraryMode:I

    .line 674
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->onGridList()V

    .line 675
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchAndOrderAsync()V

    return-void
.end method

.method private popupMenu(Landroid/widget/ImageView;)V
    .locals 19

    .line 1054
    new-instance v0, Lcom/foobnix/pdf/info/view/MyPopupMenu;

    invoke-virtual/range {p0 .. p0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    move-object/from16 v6, p1

    invoke-direct {v0, v1, v6}, Lcom/foobnix/pdf/info/view/MyPopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 1055
    invoke-virtual/range {p0 .. p0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/wrapper/PopupHelper;->addPROIcon(Lcom/foobnix/pdf/info/view/MyPopupMenu;Landroid/content/Context;)V

    const/16 v1, 0xc

    .line 1056
    new-array v2, v1, [Ljava/lang/Integer;

    sget v3, Lcom/foobnix/pdf/info/R$string;->list:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    sget v3, Lcom/foobnix/pdf/info/R$string;->compact:I

    .line 1057
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v5, 0x1

    aput-object v3, v2, v5

    sget v3, Lcom/foobnix/pdf/info/R$string;->grid:I

    .line 1058
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v7, 0x2

    aput-object v3, v2, v7

    sget v3, Lcom/foobnix/pdf/info/R$string;->cover:I

    .line 1059
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v8, 0x3

    aput-object v3, v2, v8

    sget v3, Lcom/foobnix/pdf/info/R$string;->author:I

    .line 1060
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v9, 0x4

    aput-object v3, v2, v9

    sget v3, Lcom/foobnix/pdf/info/R$string;->genre:I

    .line 1061
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v10, 0x5

    aput-object v3, v2, v10

    sget v3, Lcom/foobnix/pdf/info/R$string;->serie:I

    .line 1062
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v11, 0x6

    aput-object v3, v2, v11

    sget v3, Lcom/foobnix/pdf/info/R$string;->keywords:I

    .line 1063
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v12, 0x7

    aput-object v3, v2, v12

    sget v3, Lcom/foobnix/pdf/info/R$string;->language:I

    .line 1064
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v13, 0x8

    aput-object v3, v2, v13

    sget v3, Lcom/foobnix/pdf/info/R$string;->my_tags:I

    .line 1065
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v14, 0x9

    aput-object v3, v2, v14

    sget v3, Lcom/foobnix/pdf/info/R$string;->publisher:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v15, 0xa

    aput-object v3, v2, v15

    sget v3, Lcom/foobnix/pdf/info/R$string;->publication_date:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v16, 0xb

    aput-object v3, v2, v16

    .line 1056
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    .line 1068
    new-array v3, v1, [Ljava/lang/Integer;

    sget v17, Lcom/foobnix/pdf/info/R$drawable;->my_glyphicons_114_paragraph_justify:I

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    aput-object v17, v3, v4

    sget v17, Lcom/foobnix/pdf/info/R$drawable;->my_glyphicons_114_justify_compact:I

    .line 1069
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    aput-object v17, v3, v5

    sget v17, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_157_thumbnails:I

    .line 1070
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    aput-object v17, v3, v7

    sget v17, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_158_thumbnails_small:I

    .line 1071
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    aput-object v17, v3, v8

    sget v17, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_4_user:I

    .line 1072
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    aput-object v17, v3, v9

    sget v17, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_66_tag:I

    .line 1073
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    aput-object v17, v3, v10

    sget v17, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_115_list:I

    .line 1074
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    aput-object v17, v3, v11

    sget v17, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_67_tags:I

    .line 1075
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    aput-object v17, v3, v12

    sget v17, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_417_globe:I

    .line 1076
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    aput-object v17, v3, v13

    sget v17, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_67_tags:I

    .line 1077
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    aput-object v17, v3, v14

    sget v17, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_451_hand_like:I

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    aput-object v17, v3, v15

    sget v17, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_589_book_open:I

    .line 1078
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    aput-object v17, v3, v16

    .line 1068
    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    move/from16 v17, v4

    .line 1079
    new-array v4, v1, [Ljava/lang/Integer;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    aput-object v18, v4, v17

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    aput-object v18, v4, v5

    .line 1080
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v7

    .line 1081
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v8

    .line 1082
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v9

    .line 1083
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v10

    .line 1084
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v11

    .line 1085
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v12

    .line 1086
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v13

    .line 1087
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v4, v14

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v4, v15

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v4, v16

    .line 1079
    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    move/from16 v5, v17

    .line 1089
    :goto_0
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v5, v1, :cond_0

    .line 1091
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v1

    .line 1092
    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-virtual {v1, v7}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v1

    .line 1093
    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-virtual {v1, v7}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setIcon(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v1

    move-object v8, v2

    new-instance v2, Lcom/foobnix/ui2/fragment/SearchFragment2$27;

    move-object v7, v3

    move-object/from16 v3, p0

    invoke-direct/range {v2 .. v8}, Lcom/foobnix/ui2/fragment/SearchFragment2$27;-><init>(Lcom/foobnix/ui2/fragment/SearchFragment2;Ljava/util/List;ILandroid/widget/ImageView;Ljava/util/List;Ljava/util/List;)V

    .line 1094
    invoke-virtual {v1, v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    add-int/lit8 v5, v5, 0x1

    move-object/from16 v6, p1

    move-object v3, v7

    move-object v2, v8

    goto :goto_0

    .line 1116
    :cond_0
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->show()V

    return-void
.end method

.method private seachAll()V
    .locals 2

    .line 680
    :try_start_0
    const-string v0, "SeachFragment2"

    const-string v1, "seachAll"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 681
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-virtual {v0}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->clearItems()V

    .line 682
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-virtual {v0}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->notifyDataSetChanged()V

    .line 683
    invoke-static {}, Lcom/foobnix/pdf/info/IMG;->clearMemoryCache()V

    .line 684
    invoke-static {}, Lcom/foobnix/pdf/info/IMG;->clearDiscCache()V

    .line 687
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/work/SearchAllBooksWorker;->run(Landroid/content/Context;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 690
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method private sortByPopup(Landroid/view/View;)V
    .locals 6

    .line 1033
    new-instance v0, Lcom/foobnix/pdf/info/view/MyPopupMenu;

    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lcom/foobnix/pdf/info/view/MyPopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 1034
    invoke-static {}, Lcom/foobnix/ui2/AppDB$SORT_BY;->values()[Lcom/foobnix/ui2/AppDB$SORT_BY;

    move-result-object p1

    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, p1, v2

    .line 1035
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v4

    .line 1036
    invoke-virtual {v3}, Lcom/foobnix/ui2/AppDB$SORT_BY;->getResName()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v4

    new-instance v5, Lcom/foobnix/ui2/fragment/SearchFragment2$26;

    invoke-direct {v5, p0, v3}, Lcom/foobnix/ui2/fragment/SearchFragment2$26;-><init>(Lcom/foobnix/ui2/fragment/SearchFragment2;Lcom/foobnix/ui2/AppDB$SORT_BY;)V

    .line 1037
    invoke-virtual {v4, v5}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1046
    :cond_0
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->show()V

    return-void
.end method


# virtual methods
.method public checkForDeleteBooks()V
    .locals 4

    .line 696
    :try_start_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isScanOnLaunch:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v1, "checkForDeleteBooks"

    if-nez v0, :cond_0

    .line 697
    :try_start_1
    const-string v0, "skip"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 700
    :cond_0
    const-string v0, "run"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 702
    new-instance v0, Landroidx/work/OneTimeWorkRequest$Builder;

    const-class v1, Lcom/foobnix/work/CheckDeletedBooksWorker;

    invoke-direct {v0, v1}, Landroidx/work/OneTimeWorkRequest$Builder;-><init>(Ljava/lang/Class;)V

    invoke-virtual {v0}, Landroidx/work/OneTimeWorkRequest$Builder;->build()Landroidx/work/WorkRequest;

    move-result-object v0

    check-cast v0, Landroidx/work/OneTimeWorkRequest;

    .line 703
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Landroidx/work/WorkManager;->getInstance(Landroid/content/Context;)Landroidx/work/WorkManager;

    move-result-object v1

    const-string v2, "search"

    sget-object v3, Lcom/foobnix/pdf/info/AppsConfig;->WORKER_POLICY:Landroidx/work/ExistingWorkPolicy;

    .line 704
    invoke-virtual {v1, v2, v3, v0}, Landroidx/work/WorkManager;->enqueueUniqueWork(Ljava/lang/String;Landroidx/work/ExistingWorkPolicy;Landroidx/work/OneTimeWorkRequest;)Landroidx/work/Operation;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 707
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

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

    .line 268
    sget-object v0, Lcom/foobnix/ui2/fragment/SearchFragment2;->PAIR:Landroidx/core/util/Pair;

    return-object v0
.end method

.method public initAutocomplition()V
    .locals 6

    .line 316
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->autocomplitions:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 317
    invoke-static {}, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->values()[Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    .line 318
    sget-object v4, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->SERIES:Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    if-ne v3, v4, :cond_0

    .line 319
    iget-object v4, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->autocomplitions:Ljava/util/Set;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3}, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->getDotPrefix()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " *"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 321
    :cond_0
    iget-object v4, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->autocomplitions:Ljava/util/Set;

    invoke-virtual {v3}, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->getDotPrefix()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 325
    :cond_1
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->autocomplitions:Ljava/util/Set;

    const-string v1, "@@keycode_config"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 326
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->autocomplitions:Ljava/util/Set;

    const-string v1, "@@keycode_margin"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 327
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->autocomplitions:Ljava/util/Set;

    const-string v1, "@@edit_autocomple"

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 329
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->autocomplitions:Ljava/util/Set;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/model/AppState;->myAutoCompleteDb:Ljava/lang/String;

    invoke-static {v1}, Lcom/foobnix/android/utils/StringDB;->asList(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 331
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->updateFilterListAdapter()V

    return-void
.end method

.method public isBackPressed()Z
    .locals 5

    .line 1138
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 1141
    :cond_0
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    instance-of v0, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    const/4 v2, 0x1

    if-eqz v0, :cond_4

    .line 1142
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchEditText:Landroid/widget/AutoCompleteTextView;

    invoke-virtual {v0}, Landroid/widget/AutoCompleteTextView;->getText()Landroid/text/Editable;

    move-result-object v0

    .line 1143
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1144
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    return v1

    .line 1148
    :cond_1
    const-string v3, "@"

    invoke-virtual {v0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1150
    :try_start_0
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->prevText:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    .line 1152
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->prevText:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 1153
    const-string v3, "pop"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 1154
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 1155
    iget-object v3, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchEditText:Landroid/widget/AutoCompleteTextView;

    invoke-virtual {v3, v0}, Landroid/widget/AutoCompleteTextView;->setText(Ljava/lang/CharSequence;)V

    .line 1156
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchAndOrderAsync()V
    :try_end_0
    .catch Ljava/util/EmptyStackException; {:try_start_0 .. :try_end_0} :catch_0

    return v2

    :catch_0
    move-exception v0

    .line 1161
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 1165
    :cond_2
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchEditText:Landroid/widget/AutoCompleteTextView;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/AutoCompleteTextView;->setText(Ljava/lang/CharSequence;)V

    .line 1166
    iget v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->prevLibModeAuthors:I

    sget v1, Lcom/foobnix/ui2/fragment/SearchFragment2;->NONE:I

    if-ne v0, v1, :cond_3

    .line 1167
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->previousLibraryMode:I

    iput v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->prevLibModeAuthors:I

    .line 1169
    :cond_3
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->prevLibModeAuthors:I

    iput v1, v0, Lcom/foobnix/model/AppState;->libraryMode:I

    .line 1170
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->onGridList()V

    .line 1171
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchAndOrderAsync()V

    return v2

    .line 1175
    :cond_4
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->previousLibraryMode:I

    iput v1, v0, Lcom/foobnix/model/AppState;->libraryMode:I

    .line 1176
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->onGridList()V

    .line 1177
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchAndOrderAsync()V

    return v2
.end method

.method public notifyFragment()V
    .locals 2

    .line 1183
    const-string v0, "notifyFragment"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "SeachFragment2"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 1184
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    if-eqz v0, :cond_0

    .line 1185
    invoke-virtual {v0}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->notifyDataSetChanged()V

    .line 1186
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->sortOrder:Landroid/widget/ImageView;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isVisibleSorting:Z

    invoke-static {v1}, Lcom/foobnix/android/utils/TxtUtils;->visibleIf(Z)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1188
    :cond_0
    sget-boolean v0, Lcom/foobnix/ui2/BooksService;->isRunning:Z

    if-nez v0, :cond_1

    .line 1189
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->onRefresh:Landroid/view/View;

    sget-boolean v1, Lcom/foobnix/ui2/BooksService;->isRunning:Z

    xor-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setActivated(Z)V

    .line 1190
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchEditText:Landroid/widget/AutoCompleteTextView;

    sget v1, Lcom/foobnix/pdf/info/R$string;->search:I

    invoke-virtual {v0, v1}, Landroid/widget/AutoCompleteTextView;->setHint(I)V

    :cond_1
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 3

    .line 349
    sget p3, Lcom/foobnix/pdf/info/R$layout;->fragment_search2:I

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 354
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->getContext()Landroid/content/Context;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    const-string p3, "Context-SF-getContext"

    invoke-static {p3, p2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 355
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    invoke-virtual {p2}, Landroidx/fragment/app/FragmentActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    const-string p3, "Context-SF-getApplicationContext"

    invoke-static {p3, p2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 356
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    invoke-virtual {p2}, Landroidx/fragment/app/FragmentActivity;->getBaseContext()Landroid/content/Context;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    const-string p3, "Context-SF-getBaseContext"

    invoke-static {p3, p2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 357
    sget-object p2, Lcom/foobnix/LibreraApp;->context:Landroid/content/Context;

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    const-string p3, "Context-SF-LibreraApp.context"

    invoke-static {p3, p2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 359
    const-string p2, "SearchFragment2 onCreateView"

    new-array p3, v0, [Ljava/lang/Object;

    invoke-static {p2, p3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 361
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, " ("

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget p3, Lcom/foobnix/pdf/info/R$string;->without_series:I

    invoke-virtual {p0, p3}, Lcom/foobnix/ui2/fragment/SearchFragment2;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, ")"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->NO_SERIES:Ljava/lang/String;

    .line 363
    new-instance p2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p3

    invoke-direct {p2, p3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->handler:Landroid/os/Handler;

    .line 365
    sget p2, Lcom/foobnix/pdf/info/R$id;->secondTopPanel:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->secondTopPanel:Landroid/view/View;

    .line 366
    sget p2, Lcom/foobnix/pdf/info/R$id;->countBooks:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->countBooks:Landroid/widget/TextView;

    .line 367
    sget p2, Lcom/foobnix/pdf/info/R$id;->onRefresh:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->onRefresh:Landroid/view/View;

    const/4 p3, 0x1

    .line 368
    invoke-virtual {p2, p3}, Landroid/view/View;->setActivated(Z)V

    .line 369
    sget p2, Lcom/foobnix/pdf/info/R$id;->cleanFilter:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->cleanFilter:Landroid/widget/ImageView;

    .line 370
    sget p2, Lcom/foobnix/pdf/info/R$id;->sortBy:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->sortBy:Landroid/widget/TextView;

    .line 371
    sget p2, Lcom/foobnix/pdf/info/R$id;->sortOrder:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->sortOrder:Landroid/widget/ImageView;

    .line 372
    sget p2, Lcom/foobnix/pdf/info/R$id;->menu2:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->menu2:Landroid/widget/ImageView;

    .line 373
    sget p2, Lcom/foobnix/pdf/info/R$id;->myAutoCompleteImage:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->myAutoCompleteImage:Landroid/widget/ImageView;

    .line 374
    sget p2, Lcom/foobnix/pdf/info/R$id;->filterLine:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/AutoCompleteTextView;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchEditText:Landroid/widget/AutoCompleteTextView;

    .line 375
    sget p2, Lcom/foobnix/pdf/info/R$id;->recyclerView:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroidx/recyclerview/widget/RecyclerView;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 377
    sget p2, Lcom/foobnix/pdf/info/R$id;->layoutOnGrant:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    .line 378
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/foobnix/pdf/info/Android6;->canWrite(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->getArguments()Landroid/os/Bundle;

    move-result-object v1

    sget-object v2, Landroid/os/Bundle;->EMPTY:Landroid/os/Bundle;

    if-eq v1, v2, :cond_0

    move v1, p3

    goto :goto_0

    :cond_0
    move v1, v0

    :goto_0
    invoke-static {p2, v1}, Lcom/foobnix/android/utils/Views;->visible(Landroid/view/View;Z)V

    .line 379
    new-instance v1, Lcom/foobnix/ui2/fragment/SearchFragment2$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/SearchFragment2$$ExternalSyntheticLambda0;-><init>(Lcom/foobnix/ui2/fragment/SearchFragment2;)V

    invoke-virtual {p2, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 381
    sget p2, Lcom/foobnix/pdf/info/R$id;->layoutError:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->layoutError:Landroid/view/View;

    .line 382
    sget p2, Lcom/foobnix/pdf/info/R$id;->layoutErrorOnRestart:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->layoutErrorOnRestart:Landroid/widget/TextView;

    .line 383
    invoke-static {p2}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 384
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->layoutError:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {p2, v1}, Landroid/view/View;->setVisibility(I)V

    .line 386
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->layoutError:Landroid/view/View;

    new-instance v2, Lcom/foobnix/ui2/fragment/SearchFragment2$9;

    invoke-direct {v2, p0}, Lcom/foobnix/ui2/fragment/SearchFragment2$9;-><init>(Lcom/foobnix/ui2/fragment/SearchFragment2;)V

    invoke-virtual {p2, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 392
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->onRefresh:Landroid/view/View;

    new-instance v2, Lcom/foobnix/ui2/fragment/SearchFragment2$10;

    invoke-direct {v2, p0}, Lcom/foobnix/ui2/fragment/SearchFragment2$10;-><init>(Lcom/foobnix/ui2/fragment/SearchFragment2;)V

    invoke-virtual {p2, v2}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 424
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p2

    iget p2, p2, Lcom/foobnix/model/AppState;->appTheme:I

    const/4 v2, 0x2

    if-eq p2, v2, :cond_1

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p2

    iget p2, p2, Lcom/foobnix/model/AppState;->appTheme:I

    if-ne p2, p3, :cond_2

    sget p2, Lcom/foobnix/pdf/info/TintUtil;->color:I

    const/high16 p3, -0x1000000

    if-ne p2, p3, :cond_2

    .line 425
    :cond_1
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchEditText:Landroid/widget/AutoCompleteTextView;

    sget p3, Lcom/foobnix/pdf/info/R$drawable;->bg_search_edit_night:I

    invoke-virtual {p2, p3}, Landroid/widget/AutoCompleteTextView;->setBackgroundResource(I)V

    .line 428
    :cond_2
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->myAutoCompleteImage:Landroid/widget/ImageView;

    invoke-virtual {p2, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 430
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchEditText:Landroid/widget/AutoCompleteTextView;

    iget-object p3, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->filterTextWatcher:Landroid/text/TextWatcher;

    invoke-virtual {p2, p3}, Landroid/widget/AutoCompleteTextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 431
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchEditText:Landroid/widget/AutoCompleteTextView;

    const/4 p3, 0x3

    invoke-virtual {p2, p3}, Landroid/widget/AutoCompleteTextView;->setImeOptions(I)V

    .line 432
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchEditText:Landroid/widget/AutoCompleteTextView;

    new-instance p3, Lcom/foobnix/ui2/fragment/SearchFragment2$11;

    invoke-direct {p3, p0}, Lcom/foobnix/ui2/fragment/SearchFragment2$11;-><init>(Lcom/foobnix/ui2/fragment/SearchFragment2;)V

    invoke-static {p2, p3}, Lcom/foobnix/pdf/info/view/EditTextHelper;->enableKeyboardSearch(Landroid/widget/EditText;Ljava/lang/Runnable;)V

    .line 440
    new-instance p2, Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-direct {p2}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;-><init>()V

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    .line 442
    new-instance p2, Lcom/foobnix/ui2/adapter/AuthorsAdapter2;

    invoke-direct {p2}, Lcom/foobnix/ui2/adapter/AuthorsAdapter2;-><init>()V

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->authorsAdapter:Lcom/foobnix/ui2/adapter/AuthorsAdapter2;

    .line 444
    sget p2, Lcom/foobnix/pdf/info/R$id;->onGridList:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->onGridlList:Landroid/widget/ImageView;

    .line 445
    new-instance p3, Lcom/foobnix/ui2/fragment/SearchFragment2$12;

    invoke-direct {p3, p0}, Lcom/foobnix/ui2/fragment/SearchFragment2$12;-><init>(Lcom/foobnix/ui2/fragment/SearchFragment2;)V

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 452
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->onRefresh:Landroid/view/View;

    new-instance p3, Lcom/foobnix/ui2/fragment/SearchFragment2$13;

    invoke-direct {p3, p0}, Lcom/foobnix/ui2/fragment/SearchFragment2$13;-><init>(Lcom/foobnix/ui2/fragment/SearchFragment2;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 480
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->cleanFilter:Landroid/widget/ImageView;

    new-instance p3, Lcom/foobnix/ui2/fragment/SearchFragment2$14;

    invoke-direct {p3, p0}, Lcom/foobnix/ui2/fragment/SearchFragment2$14;-><init>(Lcom/foobnix/ui2/fragment/SearchFragment2;)V

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 489
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->sortBy:Landroid/widget/TextView;

    new-instance p3, Lcom/foobnix/ui2/fragment/SearchFragment2$15;

    invoke-direct {p3, p0}, Lcom/foobnix/ui2/fragment/SearchFragment2$15;-><init>(Lcom/foobnix/ui2/fragment/SearchFragment2;)V

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 496
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->sortOrder:Landroid/widget/ImageView;

    new-instance p3, Lcom/foobnix/ui2/fragment/SearchFragment2$16;

    invoke-direct {p3, p0}, Lcom/foobnix/ui2/fragment/SearchFragment2$16;-><init>(Lcom/foobnix/ui2/fragment/SearchFragment2;)V

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 503
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->sortOrder:Landroid/widget/ImageView;

    new-instance p3, Lcom/foobnix/ui2/fragment/SearchFragment2$17;

    invoke-direct {p3, p0}, Lcom/foobnix/ui2/fragment/SearchFragment2$17;-><init>(Lcom/foobnix/ui2/fragment/SearchFragment2;)V

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 512
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->sortBy:Landroid/widget/TextView;

    new-instance p3, Lcom/foobnix/ui2/fragment/SearchFragment2$18;

    invoke-direct {p3, p0}, Lcom/foobnix/ui2/fragment/SearchFragment2$18;-><init>(Lcom/foobnix/ui2/fragment/SearchFragment2;)V

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 520
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->sortOrder:Landroid/widget/ImageView;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p3

    iget-boolean p3, p3, Lcom/foobnix/model/AppState;->isVisibleSorting:Z

    invoke-static {p3}, Lcom/foobnix/android/utils/TxtUtils;->visibleIf(Z)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 522
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-virtual {p0, p2}, Lcom/foobnix/ui2/fragment/SearchFragment2;->bindAdapter(Lcom/foobnix/ui2/adapter/FileMetaAdapter;)V

    .line 524
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    iget-object p3, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->onAuthorClick:Lcom/foobnix/android/utils/ResultResponse;

    invoke-virtual {p2, p3}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->setOnAuthorClickListener(Lcom/foobnix/android/utils/ResultResponse;)V

    .line 525
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    iget-object p3, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->onSeriesClick:Lcom/foobnix/android/utils/ResultResponse;

    invoke-virtual {p2, p3}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->setOnSeriesClickListener(Lcom/foobnix/android/utils/ResultResponse;)V

    .line 527
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->authorsAdapter:Lcom/foobnix/ui2/adapter/AuthorsAdapter2;

    iget-object p3, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->onAuthorSeriesClick:Lcom/foobnix/android/utils/ResultResponse;

    invoke-virtual {p2, p3}, Lcom/foobnix/ui2/adapter/AuthorsAdapter2;->setOnItemClickListener(Lcom/foobnix/android/utils/ResultResponse;)V

    .line 529
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p2

    iget-boolean p2, p2, Lcom/foobnix/model/AppState;->isRestoreSearchQuery:Z

    if-eqz p2, :cond_3

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p2

    iget-object p2, p2, Lcom/foobnix/model/AppState;->searchQuery:Ljava/lang/String;

    invoke-static {p2}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_3

    .line 530
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchEditText:Landroid/widget/AutoCompleteTextView;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p3

    iget-object p3, p3, Lcom/foobnix/model/AppState;->searchQuery:Ljava/lang/String;

    invoke-virtual {p2, p3}, Landroid/widget/AutoCompleteTextView;->setText(Ljava/lang/CharSequence;)V

    .line 533
    :cond_3
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->onGridList()V

    .line 535
    invoke-static {}, Lcom/foobnix/pdf/info/Prefs;->get()Lcom/foobnix/pdf/info/Prefs;

    move-result-object p2

    .line 536
    invoke-static {}, Lcom/foobnix/model/AppProfile;->getCurrent()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3, v0}, Lcom/foobnix/pdf/info/Prefs;->isErrorExist(Ljava/lang/String;I)Z

    move-result p2

    .line 538
    iget-object p3, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->layoutError:Landroid/view/View;

    if-eqz p2, :cond_4

    goto :goto_1

    :cond_4
    move v0, v1

    :goto_1
    invoke-virtual {p3, v0}, Landroid/view/View;->setVisibility(I)V

    .line 539
    sget-boolean p3, Lcom/foobnix/ui2/BooksService;->isRunning:Z

    if-eqz p3, :cond_5

    .line 540
    iget-object p3, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->layoutError:Landroid/view/View;

    invoke-virtual {p3, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_5
    if-eqz p2, :cond_6

    .line 544
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchAndOrderAsync()V

    goto :goto_2

    .line 546
    :cond_6
    sget-wide p2, Lcom/foobnix/model/AppProfile;->bookCount:J

    .line 547
    const-string v0, "cound-db"

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string/jumbo v1, "worker-starts"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    const-wide/16 v0, 0x0

    cmp-long p2, p2, v0

    if-nez p2, :cond_7

    .line 549
    invoke-direct {p0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->seachAll()V

    goto :goto_2

    .line 551
    :cond_7
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->checkForDeleteBooks()V

    .line 552
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchAndOrderAsync()V

    .line 556
    :goto_2
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->initAutocomplition()V

    .line 557
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->onTintChanged()V

    .line 559
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance p3, Lcom/foobnix/ui2/fragment/SearchFragment2$19;

    invoke-direct {p3, p0}, Lcom/foobnix/ui2/fragment/SearchFragment2$19;-><init>(Lcom/foobnix/ui2/fragment/SearchFragment2;)V

    invoke-virtual {p2, p3}, Landroidx/recyclerview/widget/RecyclerView;->addOnScrollListener(Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;)V

    .line 565
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->myAutoCompleteImage:Landroid/widget/ImageView;

    new-instance p3, Lcom/foobnix/ui2/fragment/SearchFragment2$20;

    invoke-direct {p3, p0}, Lcom/foobnix/ui2/fragment/SearchFragment2$20;-><init>(Lcom/foobnix/ui2/fragment/SearchFragment2;)V

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 572
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->menu2:Landroid/widget/ImageView;

    new-instance p3, Lcom/foobnix/ui2/fragment/SearchFragment2$21;

    invoke-direct {p3, p0}, Lcom/foobnix/ui2/fragment/SearchFragment2$21;-><init>(Lcom/foobnix/ui2/fragment/SearchFragment2;)V

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 583
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    invoke-static {p2}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroidx/localbroadcastmanager/content/LocalBroadcastManager;

    move-result-object p2

    iget-object p3, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->broadcastReceiver:Landroid/content/BroadcastReceiver;

    new-instance v0, Landroid/content/IntentFilter;

    sget-object v1, Lcom/foobnix/ui2/BooksService;->INTENT_NAME:Ljava/lang/String;

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 584
    invoke-virtual {p2, p3, v0}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    return-object p1
.end method

.method public onDestroy()V
    .locals 2

    .line 1212
    invoke-super {p0}, Lcom/foobnix/ui2/fragment/UIFragment;->onDestroy()V

    const/4 v0, 0x0

    .line 1213
    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "SearchFragment2 onDestroy"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 1214
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroidx/localbroadcastmanager/content/LocalBroadcastManager;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->broadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 1215
    invoke-virtual {v0, v1}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    .line 1216
    sput-object v0, Lcom/foobnix/ui2/fragment/SearchFragment2;->cacheItems:Ljava/util/List;

    return-void
.end method

.method public onDoubleClick()V
    .locals 2

    .line 1122
    iget-boolean v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->isOnTop:Z

    if-eqz v0, :cond_0

    .line 1123
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iget v1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->rememberPos:I

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    goto :goto_0

    .line 1125
    :cond_0
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 1126
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/LinearLayoutManager;->findLastCompletelyVisibleItemPosition()I

    move-result v0

    iput v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->rememberPos:I

    .line 1127
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    .line 1129
    :goto_0
    iget-boolean v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->isOnTop:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->isOnTop:Z

    return-void
.end method

.method public onGridList()V
    .locals 4

    .line 312
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->libraryMode:I

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->onGridlList:Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    iget-object v3, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->authorsAdapter:Lcom/foobnix/ui2/adapter/AuthorsAdapter2;

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/foobnix/ui2/fragment/SearchFragment2;->onGridList(ILandroid/widget/ImageView;Lcom/foobnix/ui2/adapter/FileMetaAdapter;Lcom/foobnix/ui2/adapter/AuthorsAdapter2;)V

    return-void
.end method

.method public onResume()V
    .locals 3

    .line 659
    invoke-super {p0}, Lcom/foobnix/ui2/fragment/UIFragment;->onResume()V

    .line 660
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->menu2:Landroid/widget/ImageView;

    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    sget v2, Lcom/foobnix/pdf/info/R$id;->imageMenu1:I

    invoke-virtual {v1, v2}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    if-nez v1, :cond_0

    const/16 v1, 0x8

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method

.method public onShowTag(Lcom/foobnix/pdf/search/activity/msg/OpenTagMessage;)V
    .locals 3
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
    .end annotation

    .line 745
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchEditText:Landroid/widget/AutoCompleteTextView;

    if-eqz v0, :cond_0

    .line 746
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "@tags "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/msg/OpenTagMessage;->getTagName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/AutoCompleteTextView;->setText(Ljava/lang/CharSequence;)V

    .line 748
    :cond_0
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchAndOrderAsync()V

    return-void
.end method

.method public onStop()V
    .locals 0

    .line 664
    invoke-super {p0}, Lcom/foobnix/ui2/fragment/UIFragment;->onStop()V

    return-void
.end method

.method public onTextRecive(Ljava/lang/String;)V
    .locals 0

    .line 712
    invoke-virtual {p0, p1}, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchAndOrderExteral(Ljava/lang/String;)V

    return-void
.end method

.method public onTintChanged()V
    .locals 5

    .line 272
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->secondTopPanel:Landroid/view/View;

    sget v1, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/TintUtil;->setBackgroundFillColor(Landroid/view/View;I)V

    .line 275
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->appTheme:I

    const/4 v1, 0x1

    const/4 v2, 0x2

    if-eq v0, v2, :cond_1

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->appTheme:I

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 276
    :cond_0
    sget v0, Lcom/foobnix/pdf/info/TintUtil;->color:I

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, -0x1

    .line 277
    :goto_1
    iget-object v3, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->menu2:Landroid/widget/ImageView;

    invoke-static {v3, v0}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageNoAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 279
    invoke-static {}, Lcom/foobnix/pdf/info/TintUtil;->getColorInDayNighth()I

    move-result v0

    const/16 v3, 0xe6

    .line 280
    invoke-static {v0, v3}, Landroidx/core/graphics/ColorUtils;->setAlphaComponent(II)I

    move-result v0

    .line 282
    iget-object v3, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->countBooks:Landroid/widget/TextView;

    invoke-static {v3, v0}, Lcom/foobnix/pdf/info/TintUtil;->setUITextColor(Landroid/widget/TextView;I)V

    .line 284
    iget-object v3, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->cleanFilter:Landroid/widget/ImageView;

    invoke-static {v3, v0}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageNoAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 285
    iget-object v3, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->myAutoCompleteImage:Landroid/widget/ImageView;

    invoke-static {v3, v0}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageNoAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 287
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget v3, v3, Lcom/foobnix/model/AppState;->appTheme:I

    const/high16 v4, -0x1000000

    if-eq v3, v2, :cond_3

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget v2, v2, Lcom/foobnix/model/AppState;->appTheme:I

    if-ne v2, v1, :cond_2

    sget v1, Lcom/foobnix/pdf/info/TintUtil;->color:I

    if-ne v1, v4, :cond_2

    goto :goto_2

    .line 292
    :cond_2
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchEditText:Landroid/widget/AutoCompleteTextView;

    sget v2, Lcom/foobnix/pdf/info/R$drawable;->bg_search_edit:I

    invoke-virtual {v1, v2}, Landroid/widget/AutoCompleteTextView;->setBackgroundResource(I)V

    .line 293
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->menu2:Landroid/widget/ImageView;

    sget v2, Lcom/foobnix/pdf/info/R$drawable;->bg_search_edit:I

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    goto :goto_3

    .line 288
    :cond_3
    :goto_2
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchEditText:Landroid/widget/AutoCompleteTextView;

    sget v2, Lcom/foobnix/pdf/info/R$drawable;->bg_search_edit_night:I

    invoke-virtual {v1, v2}, Landroid/widget/AutoCompleteTextView;->setBackgroundResource(I)V

    .line 289
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->menu2:Landroid/widget/ImageView;

    sget v2, Lcom/foobnix/pdf/info/R$drawable;->bg_search_edit_night:I

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 295
    :goto_3
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchEditText:Landroid/widget/AutoCompleteTextView;

    sget v2, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-static {v1, v2}, Lcom/foobnix/pdf/info/TintUtil;->setStrokeColor(Landroid/view/View;I)V

    .line 296
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->menu2:Landroid/widget/ImageView;

    sget v2, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-static {v1, v2}, Lcom/foobnix/pdf/info/TintUtil;->setStrokeColor(Landroid/view/View;I)V

    .line 298
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchEditText:Landroid/widget/AutoCompleteTextView;

    invoke-static {v1, v0}, Lcom/foobnix/pdf/info/TintUtil;->setUITextColor(Landroid/widget/TextView;I)V

    .line 300
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->appTheme:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_4

    .line 301
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchEditText:Landroid/widget/AutoCompleteTextView;

    sget v1, Lcom/foobnix/pdf/info/R$drawable;->bg_search_edit:I

    invoke-virtual {v0, v1}, Landroid/widget/AutoCompleteTextView;->setBackgroundResource(I)V

    .line 302
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchEditText:Landroid/widget/AutoCompleteTextView;

    invoke-static {v0, v4}, Lcom/foobnix/pdf/info/TintUtil;->setStrokeColor(Landroid/view/View;I)V

    .line 303
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->menu2:Landroid/widget/ImageView;

    invoke-static {v0, v4}, Lcom/foobnix/pdf/info/TintUtil;->setStrokeColor(Landroid/view/View;I)V

    .line 304
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchEditText:Landroid/widget/AutoCompleteTextView;

    invoke-static {v0, v4}, Lcom/foobnix/pdf/info/TintUtil;->setUITextColor(Landroid/widget/TextView;I)V

    .line 305
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->countBooks:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_4
    return-void
.end method

.method public populateDataInUI(Ljava/util/List;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;)V"
        }
    .end annotation

    .line 896
    sput-object p1, Lcom/foobnix/ui2/fragment/SearchFragment2;->cacheItems:Ljava/util/List;

    .line 897
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->sortAndSeach:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 899
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchEditText:Landroid/widget/AutoCompleteTextView;

    invoke-virtual {v0}, Landroid/widget/AutoCompleteTextView;->getText()Landroid/text/Editable;

    move-result-object v0

    .line 900
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 901
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 902
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchEditText:Landroid/widget/AutoCompleteTextView;

    sget v2, Lcom/foobnix/pdf/info/R$string;->search:I

    invoke-virtual {v1, v2}, Landroid/widget/AutoCompleteTextView;->setHint(I)V

    .line 908
    const-string v1, "@@keycode_config"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    const-string v3, ""

    if-eqz v1, :cond_0

    .line 909
    new-instance v1, Lcom/foobnix/pdf/info/view/KeyCodeDialog;

    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v4

    invoke-direct {v1, v4, v2}, Lcom/foobnix/pdf/info/view/KeyCodeDialog;-><init>(Landroid/app/Activity;Ljava/lang/Runnable;)V

    .line 910
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchEditText:Landroid/widget/AutoCompleteTextView;

    invoke-virtual {v1, v3}, Landroid/widget/AutoCompleteTextView;->setText(Ljava/lang/CharSequence;)V

    .line 912
    :cond_0
    const-string v1, "@@keycode_margin"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v4, 0x4

    if-eqz v1, :cond_1

    .line 913
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    sget v5, Lcom/foobnix/pdf/info/R$id;->swipeRefreshLayout:I

    invoke-virtual {v1, v5}, Landroidx/fragment/app/FragmentActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    .line 914
    invoke-virtual {v1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Landroid/widget/FrameLayout$LayoutParams;

    .line 915
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenWidth()I

    move-result v6

    div-int/2addr v6, v4

    iput v6, v5, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 916
    invoke-virtual {v1, v5}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 917
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchEditText:Landroid/widget/AutoCompleteTextView;

    invoke-virtual {v1, v3}, Landroid/widget/AutoCompleteTextView;->setText(Ljava/lang/CharSequence;)V

    .line 920
    :cond_1
    const-string v1, "@@edit_autocomple"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 921
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchEditText:Landroid/widget/AutoCompleteTextView;

    invoke-virtual {v1, v3}, Landroid/widget/AutoCompleteTextView;->setText(Ljava/lang/CharSequence;)V

    .line 922
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->showAutoCompleteDialog()V

    .line 925
    :cond_2
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    const/16 v1, 0x8

    const/4 v5, 0x0

    if-eqz v0, :cond_3

    .line 926
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->cleanFilter:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    .line 928
    :cond_3
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->cleanFilter:Landroid/widget/ImageView;

    invoke-virtual {v0, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 931
    :goto_0
    new-array v0, v4, [Ljava/lang/Integer;

    const/4 v6, 0x1

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v0, v5

    const/4 v7, 0x3

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v0, v6

    const/4 v8, 0x2

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v0, v8

    const/4 v9, 0x7

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v0, v7

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 932
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v7

    iget v7, v7, Lcom/foobnix/model/AppState;->libraryMode:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v0, v7}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 933
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->libraryMode:I

    iput v1, v0, Lcom/foobnix/model/AppState;->previousLibraryMode:I

    .line 934
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchEditText:Landroid/widget/AutoCompleteTextView;

    invoke-virtual {v0, v6}, Landroid/widget/AutoCompleteTextView;->setEnabled(Z)V

    .line 935
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->sortBy:Landroid/widget/TextView;

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 936
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->sortOrder:Landroid/widget/ImageView;

    invoke-virtual {v0, v6}, Landroid/widget/ImageView;->setEnabled(Z)V

    .line 937
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isVisibleSorting:Z

    if-eqz v0, :cond_4

    .line 938
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->sortOrder:Landroid/widget/ImageView;

    invoke-virtual {v0, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 941
    :cond_4
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-virtual {v0}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->clearItems()V

    .line 942
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-virtual {v0}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->getItemsList()Ljava/util/List;

    move-result-object v0

    .line 943
    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 944
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-virtual {p1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->notifyDataSetChanged()V

    .line 945
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->handler:Landroid/os/Handler;

    new-instance v0, Lcom/foobnix/ui2/fragment/SearchFragment2$25;

    invoke-direct {v0, p0}, Lcom/foobnix/ui2/fragment/SearchFragment2$25;-><init>(Lcom/foobnix/ui2/fragment/SearchFragment2;)V

    const-wide/16 v1, 0x3e8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto/16 :goto_4

    .line 956
    :cond_5
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget p1, p1, Lcom/foobnix/model/AppState;->libraryMode:I

    iput p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->prevLibModeAuthors:I

    .line 957
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchEditText:Landroid/widget/AutoCompleteTextView;

    invoke-virtual {p1, v5}, Landroid/widget/AutoCompleteTextView;->setEnabled(Z)V

    .line 958
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->sortBy:Landroid/widget/TextView;

    invoke-virtual {p1, v5}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 959
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->sortBy:Landroid/widget/TextView;

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 960
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->sortOrder:Landroid/widget/ImageView;

    invoke-virtual {p1, v5}, Landroid/widget/ImageView;->setEnabled(Z)V

    .line 961
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->sortOrder:Landroid/widget/ImageView;

    invoke-virtual {p1, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 964
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget p1, p1, Lcom/foobnix/model/AppState;->libraryMode:I

    const/16 v0, 0xb

    const/16 v6, 0xa

    const-string/jumbo v7, "\u00a0"

    if-ne p1, v4, :cond_6

    .line 965
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchEditText:Landroid/widget/AutoCompleteTextView;

    sget v1, Lcom/foobnix/pdf/info/R$string;->author:I

    invoke-virtual {p1, v1}, Landroid/widget/AutoCompleteTextView;->setHint(I)V

    .line 966
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v1, Lcom/foobnix/pdf/info/R$string;->no_author:I

    invoke-virtual {p0, v1}, Lcom/foobnix/ui2/fragment/SearchFragment2;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_1

    .line 967
    :cond_6
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget p1, p1, Lcom/foobnix/model/AppState;->libraryMode:I

    const/4 v4, 0x6

    if-ne p1, v4, :cond_7

    .line 968
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchEditText:Landroid/widget/AutoCompleteTextView;

    sget v1, Lcom/foobnix/pdf/info/R$string;->serie:I

    invoke-virtual {p1, v1}, Landroid/widget/AutoCompleteTextView;->setHint(I)V

    .line 969
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v1, Lcom/foobnix/pdf/info/R$string;->no_serie:I

    invoke-virtual {p0, v1}, Lcom/foobnix/ui2/fragment/SearchFragment2;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_1

    .line 970
    :cond_7
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget p1, p1, Lcom/foobnix/model/AppState;->libraryMode:I

    const/4 v4, 0x5

    if-ne p1, v4, :cond_8

    .line 971
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchEditText:Landroid/widget/AutoCompleteTextView;

    sget v1, Lcom/foobnix/pdf/info/R$string;->genre:I

    invoke-virtual {p1, v1}, Landroid/widget/AutoCompleteTextView;->setHint(I)V

    .line 972
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v1, Lcom/foobnix/pdf/info/R$string;->no_genre:I

    invoke-virtual {p0, v1}, Lcom/foobnix/ui2/fragment/SearchFragment2;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_1

    .line 973
    :cond_8
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget p1, p1, Lcom/foobnix/model/AppState;->libraryMode:I

    const/16 v4, 0x9

    if-ne p1, v4, :cond_9

    .line 974
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchEditText:Landroid/widget/AutoCompleteTextView;

    sget v1, Lcom/foobnix/pdf/info/R$string;->keywords:I

    invoke-virtual {p1, v1}, Landroid/widget/AutoCompleteTextView;->setHint(I)V

    .line 975
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v1, Lcom/foobnix/pdf/info/R$string;->no_keywords:I

    invoke-virtual {p0, v1}, Lcom/foobnix/ui2/fragment/SearchFragment2;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_1

    .line 976
    :cond_9
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget p1, p1, Lcom/foobnix/model/AppState;->libraryMode:I

    if-ne p1, v1, :cond_a

    .line 977
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchEditText:Landroid/widget/AutoCompleteTextView;

    sget v1, Lcom/foobnix/pdf/info/R$string;->my_tags:I

    invoke-virtual {p1, v1}, Landroid/widget/AutoCompleteTextView;->setHint(I)V

    .line 978
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    sget v4, Lcom/foobnix/pdf/info/R$string;->no_tag:I

    invoke-virtual {v1, v4}, Landroidx/fragment/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_1

    .line 979
    :cond_a
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget p1, p1, Lcom/foobnix/model/AppState;->libraryMode:I

    if-ne p1, v6, :cond_b

    .line 980
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchEditText:Landroid/widget/AutoCompleteTextView;

    sget v1, Lcom/foobnix/pdf/info/R$string;->language:I

    invoke-virtual {p1, v1}, Landroid/widget/AutoCompleteTextView;->setHint(I)V

    .line 981
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    sget v4, Lcom/foobnix/pdf/info/R$string;->no_language:I

    invoke-virtual {v1, v4}, Landroidx/fragment/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 982
    :cond_b
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget p1, p1, Lcom/foobnix/model/AppState;->libraryMode:I

    if-ne p1, v0, :cond_c

    .line 983
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchEditText:Landroid/widget/AutoCompleteTextView;

    sget v1, Lcom/foobnix/pdf/info/R$string;->publication_date:I

    invoke-virtual {p1, v1}, Landroid/widget/AutoCompleteTextView;->setHint(I)V

    .line 984
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    sget v4, Lcom/foobnix/pdf/info/R$string;->empy:I

    invoke-virtual {v1, v4}, Landroidx/fragment/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 985
    :cond_c
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget p1, p1, Lcom/foobnix/model/AppState;->libraryMode:I

    const/16 v1, 0xc

    if-ne p1, v1, :cond_d

    .line 986
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchEditText:Landroid/widget/AutoCompleteTextView;

    sget v1, Lcom/foobnix/pdf/info/R$string;->publisher:I

    invoke-virtual {p1, v1}, Landroid/widget/AutoCompleteTextView;->setHint(I)V

    .line 987
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    sget v4, Lcom/foobnix/pdf/info/R$string;->empy:I

    invoke-virtual {v1, v4}, Landroidx/fragment/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_d
    move-object p1, v3

    .line 990
    :goto_1
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->authorsAdapter:Lcom/foobnix/ui2/adapter/AuthorsAdapter2;

    invoke-virtual {v1}, Lcom/foobnix/ui2/adapter/AuthorsAdapter2;->clearItems()V

    .line 991
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v1

    .line 992
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v4

    iget v4, v4, Lcom/foobnix/model/AppState;->libraryMode:I

    invoke-static {v4}, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->getByMode(I)Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/foobnix/ui2/AppDB;->getAll(Lcom/foobnix/ui2/AppDB$SEARCH_IN;)Ljava/util/List;

    move-result-object v1

    .line 993
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v4

    iget v4, v4, Lcom/foobnix/model/AppState;->libraryMode:I

    if-ne v4, v6, :cond_12

    .line 994
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 996
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_e
    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_11

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 997
    invoke-static {v6}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_f

    move-object v6, v3

    goto :goto_3

    .line 999
    :cond_f
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    if-le v7, v8, :cond_10

    .line 1000
    invoke-virtual {v6, v5, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    .line 1003
    :cond_10
    :goto_3
    invoke-static {v6}, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->getLanuageByCode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 1004
    sget-object v9, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v6, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    .line 1006
    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_e

    .line 1008
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v7, " ("

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v7, ")"

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v2, v6

    goto :goto_2

    :cond_11
    move-object v1, v4

    .line 1014
    :cond_12
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget v2, v2, Lcom/foobnix/model/AppState;->libraryMode:I

    if-ne v2, v0, :cond_13

    .line 1015
    invoke-static {v1}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    .line 1018
    :cond_13
    invoke-interface {v1, v5, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 1019
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->authorsAdapter:Lcom/foobnix/ui2/adapter/AuthorsAdapter2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/adapter/AuthorsAdapter2;->getItemsList()Ljava/util/List;

    move-result-object p1

    .line 1020
    invoke-interface {p1, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1021
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->authorsAdapter:Lcom/foobnix/ui2/adapter/AuthorsAdapter2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/adapter/AuthorsAdapter2;->notifyDataSetChanged()V

    .line 1023
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iget v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->rememberPos:I

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    .line 1027
    :goto_4
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->showBookCount()V

    return-void
.end method

.method public popupMenuTest()V
    .locals 1

    .line 1050
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->onGridlList:Landroid/widget/ImageView;

    invoke-direct {p0, v0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->popupMenu(Landroid/widget/ImageView;)V

    return-void
.end method

.method public prepareDataInBackground()Ljava/util/List;
    .locals 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;"
        }
    .end annotation

    .line 753
    const-string v0, "prepareDataInBackground"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "SeachFragment2"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 754
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchEditText:Landroid/widget/AutoCompleteTextView;

    invoke-virtual {v0}, Landroid/widget/AutoCompleteTextView;->getText()Landroid/text/Editable;

    move-result-object v0

    .line 755
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 756
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 757
    iput v1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->countTitles:I

    const/4 v2, 0x4

    .line 758
    new-array v2, v2, [Ljava/lang/Integer;

    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v1

    const/4 v4, 0x3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v2, v3

    const/4 v5, 0x2

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v2, v5

    const/4 v5, 0x7

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v2, v4

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    .line 759
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v4

    iget v4, v4, Lcom/foobnix/model/AppState;->libraryMode:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    const/4 v4, 0x0

    if-eqz v2, :cond_18

    .line 761
    iget-object v2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->prevText:Ljava/util/Stack;

    invoke-virtual {v2, v0}, Ljava/util/Stack;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 762
    iget-object v2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->prevText:Ljava/util/Stack;

    invoke-virtual {v2, v0}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 764
    :cond_0
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 765
    iget-object v2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->prevText:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/Stack;->clear()V

    .line 768
    :cond_1
    iget-object v2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->NO_SERIES:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    .line 769
    const-string v6, ""

    if-eqz v2, :cond_2

    .line 770
    iget-object v7, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->NO_SERIES:Ljava/lang/String;

    invoke-virtual {v0, v7, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 773
    :cond_2
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v7

    .line 774
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v8

    iget v8, v8, Lcom/foobnix/model/AppState;->sortBy:I

    invoke-static {v8}, Lcom/foobnix/ui2/AppDB$SORT_BY;->getByID(I)Lcom/foobnix/ui2/AppDB$SORT_BY;

    move-result-object v8

    .line 775
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v9

    iget-boolean v9, v9, Lcom/foobnix/model/AppState;->isSortAsc:Z

    .line 774
    invoke-virtual {v7, v0, v8, v9}, Lcom/foobnix/ui2/AppDB;->searchBy(Ljava/lang/String;Lcom/foobnix/ui2/AppDB$SORT_BY;Z)Ljava/util/List;

    move-result-object v7

    .line 777
    invoke-static {v7}, Lcom/foobnix/pdf/info/ExtUtils;->removeReadBooks(Ljava/util/List;)V

    .line 778
    invoke-static {v7}, Lcom/foobnix/pdf/info/ExtUtils;->removeNotFound(Ljava/util/List;)V

    .line 780
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 781
    sget-object v9, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->GENRE:Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    invoke-virtual {v9}, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->getDotPrefix()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    .line 782
    sget-object v10, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->AUTHOR:Lcom/foobnix/ui2/AppDB$SEARCH_IN;

    invoke-virtual {v10}, Lcom/foobnix/ui2/AppDB$SEARCH_IN;->getDotPrefix()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    .line 783
    const-string v11, "::"

    invoke-virtual {v0, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-nez v11, :cond_a

    if-nez v9, :cond_3

    if-eqz v10, :cond_a

    :cond_3
    if-eqz v2, :cond_5

    .line 785
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 786
    :cond_4
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b

    .line 787
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/foobnix/dao2/FileMeta;

    .line 788
    invoke-virtual {v1}, Lcom/foobnix/dao2/FileMeta;->getSequence()Ljava/lang/String;

    move-result-object v1

    .line 787
    invoke-static {v1}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 789
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    .line 796
    :cond_5
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v10, v1

    :cond_6
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/foobnix/dao2/FileMeta;

    .line 797
    invoke-virtual {v11}, Lcom/foobnix/dao2/FileMeta;->getSequence()Ljava/lang/String;

    move-result-object v11

    .line 798
    invoke-static {v11, v8, v3}, Lcom/foobnix/android/utils/TxtUtils;->addFilteredGenreSeries(Ljava/lang/String;Ljava/util/List;Z)V

    if-nez v10, :cond_6

    .line 799
    invoke-static {v11}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_6

    move v10, v3

    goto :goto_1

    .line 804
    :cond_7
    sget-object v2, Ljava/lang/String;->CASE_INSENSITIVE_ORDER:Ljava/util/Comparator;

    invoke-static {v8, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 805
    invoke-static {v8}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    if-eqz v9, :cond_8

    .line 807
    const-string v2, "@genre "

    goto :goto_2

    :cond_8
    const-string v2, "@author "

    :goto_2
    invoke-virtual {v0, v2, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 808
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_9

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 809
    new-instance v11, Lcom/foobnix/dao2/FileMeta;

    invoke-direct {v11}, Lcom/foobnix/dao2/FileMeta;-><init>()V

    .line 810
    invoke-virtual {v11, v5}, Lcom/foobnix/dao2/FileMeta;->setCusType(Ljava/lang/Integer;)V

    .line 811
    invoke-virtual {v11, v9}, Lcom/foobnix/dao2/FileMeta;->setSequence(Ljava/lang/String;)V

    .line 812
    invoke-interface {v7, v1, v11}, Ljava/util/List;->add(ILjava/lang/Object;)V

    goto :goto_3

    :cond_9
    if-eqz v10, :cond_a

    .line 814
    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_a

    .line 815
    new-instance v2, Lcom/foobnix/dao2/FileMeta;

    invoke-direct {v2}, Lcom/foobnix/dao2/FileMeta;-><init>()V

    .line 816
    invoke-virtual {v2, v5}, Lcom/foobnix/dao2/FileMeta;->setCusType(Ljava/lang/Integer;)V

    .line 817
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v5, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->NO_SERIES:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/foobnix/dao2/FileMeta;->setSequence(Ljava/lang/String;)V

    .line 818
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface {v7, v0, v2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 823
    :cond_a
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->sortBy:I

    sget-object v2, Lcom/foobnix/ui2/AppDB$SORT_BY;->PATH:Lcom/foobnix/ui2/AppDB$SORT_BY;

    invoke-virtual {v2}, Lcom/foobnix/ui2/AppDB$SORT_BY;->getIndex()I

    move-result v2

    if-eq v0, v2, :cond_c

    .line 824
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->sortBy:I

    sget-object v2, Lcom/foobnix/ui2/AppDB$SORT_BY;->LANGUAGE:Lcom/foobnix/ui2/AppDB$SORT_BY;

    invoke-virtual {v2}, Lcom/foobnix/ui2/AppDB$SORT_BY;->getIndex()I

    move-result v2

    if-eq v0, v2, :cond_c

    .line 825
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->sortBy:I

    sget-object v2, Lcom/foobnix/ui2/AppDB$SORT_BY;->PUBLICATION_YEAR:Lcom/foobnix/ui2/AppDB$SORT_BY;

    invoke-virtual {v2}, Lcom/foobnix/ui2/AppDB$SORT_BY;->getIndex()I

    move-result v2

    if-eq v0, v2, :cond_c

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->sortBy:I

    sget-object v2, Lcom/foobnix/ui2/AppDB$SORT_BY;->SERIES:Lcom/foobnix/ui2/AppDB$SORT_BY;

    invoke-virtual {v2}, Lcom/foobnix/ui2/AppDB$SORT_BY;->getIndex()I

    move-result v2

    if-eq v0, v2, :cond_c

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->sortBy:I

    sget-object v2, Lcom/foobnix/ui2/AppDB$SORT_BY;->PUBLISHER:Lcom/foobnix/ui2/AppDB$SORT_BY;

    invoke-virtual {v2}, Lcom/foobnix/ui2/AppDB$SORT_BY;->getIndex()I

    move-result v2

    if-ne v0, v2, :cond_b

    goto :goto_4

    :cond_b
    return-object v7

    .line 827
    :cond_c
    :goto_4
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 830
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    .line 831
    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    .line 838
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move v8, v1

    move-object v7, v4

    :goto_5
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    const-string v10, ")"

    const-string v11, " ("

    if-eqz v9, :cond_16

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/foobnix/dao2/FileMeta;

    .line 840
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v12

    iget v12, v12, Lcom/foobnix/model/AppState;->sortBy:I

    sget-object v13, Lcom/foobnix/ui2/AppDB$SORT_BY;->PUBLISHER:Lcom/foobnix/ui2/AppDB$SORT_BY;

    invoke-virtual {v13}, Lcom/foobnix/ui2/AppDB$SORT_BY;->getIndex()I

    move-result v13

    if-ne v12, v13, :cond_d

    .line 841
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9}, Lcom/foobnix/dao2/FileMeta;->getPublisher()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    goto/16 :goto_7

    .line 842
    :cond_d
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v12

    iget v12, v12, Lcom/foobnix/model/AppState;->sortBy:I

    sget-object v13, Lcom/foobnix/ui2/AppDB$SORT_BY;->SERIES:Lcom/foobnix/ui2/AppDB$SORT_BY;

    invoke-virtual {v13}, Lcom/foobnix/ui2/AppDB$SORT_BY;->getIndex()I

    move-result v13

    const-string v14, "---"

    if-ne v12, v13, :cond_e

    .line 843
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9}, Lcom/foobnix/dao2/FileMeta;->getSequence()Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Lcom/foobnix/android/utils/TxtUtils;->nullToEmpty(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 844
    const-string v13, ","

    invoke-virtual {v12, v13, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v12

    .line 845
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_13

    :goto_6
    move-object v12, v14

    goto :goto_7

    .line 848
    :cond_e
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v12

    iget v12, v12, Lcom/foobnix/model/AppState;->sortBy:I

    sget-object v13, Lcom/foobnix/ui2/AppDB$SORT_BY;->PUBLICATION_YEAR:Lcom/foobnix/ui2/AppDB$SORT_BY;

    invoke-virtual {v13}, Lcom/foobnix/ui2/AppDB$SORT_BY;->getIndex()I

    move-result v13

    if-ne v12, v13, :cond_f

    .line 849
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9}, Lcom/foobnix/dao2/FileMeta;->getYear()Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    goto :goto_7

    .line 850
    :cond_f
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v12

    iget v12, v12, Lcom/foobnix/model/AppState;->sortBy:I

    sget-object v13, Lcom/foobnix/ui2/AppDB$SORT_BY;->PATH:Lcom/foobnix/ui2/AppDB$SORT_BY;

    invoke-virtual {v13}, Lcom/foobnix/ui2/AppDB$SORT_BY;->getIndex()I

    move-result v13

    if-ne v12, v13, :cond_10

    .line 851
    invoke-virtual {v9}, Lcom/foobnix/dao2/FileMeta;->getParentPath()Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_13

    .line 853
    invoke-virtual {v12, v2, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v12

    goto :goto_7

    .line 855
    :cond_10
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v12

    iget v12, v12, Lcom/foobnix/model/AppState;->sortBy:I

    sget-object v13, Lcom/foobnix/ui2/AppDB$SORT_BY;->LANGUAGE:Lcom/foobnix/ui2/AppDB$SORT_BY;

    invoke-virtual {v13}, Lcom/foobnix/ui2/AppDB$SORT_BY;->getIndex()I

    move-result v13

    if-ne v12, v13, :cond_12

    .line 856
    invoke-virtual {v9}, Lcom/foobnix/dao2/FileMeta;->getLang()Ljava/lang/String;

    move-result-object v12

    .line 857
    invoke-static {v12}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_11

    goto :goto_6

    .line 860
    :cond_11
    invoke-static {v12}, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->getLanuageByCode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    goto :goto_7

    :cond_12
    move-object v12, v6

    :cond_13
    :goto_7
    add-int/lit8 v8, v8, 0x1

    if-eqz v12, :cond_15

    .line 864
    invoke-virtual {v12, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_15

    if-eqz v4, :cond_14

    .line 866
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getTitle()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Lcom/foobnix/dao2/FileMeta;->setTitle(Ljava/lang/String;)V

    .line 868
    :cond_14
    new-instance v4, Lcom/foobnix/dao2/FileMeta;

    invoke-direct {v4}, Lcom/foobnix/dao2/FileMeta;-><init>()V

    const/16 v7, 0xa

    .line 869
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v4, v7}, Lcom/foobnix/dao2/FileMeta;->setCusType(Ljava/lang/Integer;)V

    .line 870
    invoke-virtual {v4, v12}, Lcom/foobnix/dao2/FileMeta;->setTitle(Ljava/lang/String;)V

    .line 873
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 874
    iget v7, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->countTitles:I

    add-int/2addr v7, v3

    iput v7, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->countTitles:I

    move v8, v1

    move-object v7, v12

    .line 876
    :cond_15
    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_5

    :cond_16
    if-eqz v4, :cond_17

    .line 879
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getTitle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    add-int/2addr v8, v3

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Lcom/foobnix/dao2/FileMeta;->setTitle(Ljava/lang/String;)V

    :cond_17
    return-object v0

    :cond_18
    return-object v4
.end method

.method public resetFragment()V
    .locals 4

    .line 1200
    const-string v0, "resetFragment"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "SeachFragment2"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 1201
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->handler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    .line 1202
    new-instance v1, Lcom/foobnix/ui2/fragment/SearchFragment2$28;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/SearchFragment2$28;-><init>(Lcom/foobnix/ui2/fragment/SearchFragment2;)V

    const-wide/16 v2, 0x96

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method public searchAndOrderAsync()V
    .locals 4

    .line 724
    const-string v0, "searchAndOrderAsync"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "SeachFragment2"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 726
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/android/utils/Apps;->isDestroyedActivity(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 729
    :cond_0
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchEditText:Landroid/widget/AutoCompleteTextView;

    sget v1, Lcom/foobnix/pdf/info/R$string;->msg_loading:I

    invoke-virtual {v0, v1}, Landroid/widget/AutoCompleteTextView;->setHint(I)V

    .line 730
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->sortBy:Landroid/widget/TextView;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->sortBy:I

    invoke-static {v1}, Lcom/foobnix/ui2/AppDB$SORT_BY;->getByID(I)Lcom/foobnix/ui2/AppDB$SORT_BY;

    move-result-object v1

    .line 731
    invoke-virtual {v1}, Lcom/foobnix/ui2/AppDB$SORT_BY;->getResName()I

    move-result v1

    .line 730
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 733
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->sortOrder:Landroid/widget/ImageView;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isSortAsc:Z

    if-eqz v1, :cond_1

    sget v1, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_221_chevron_down:I

    goto :goto_0

    .line 734
    :cond_1
    sget v1, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_222_chevron_up:I

    .line 733
    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 736
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isSortAsc:Z

    if-eqz v0, :cond_2

    sget v0, Lcom/foobnix/pdf/info/R$string;->ascending:I

    goto :goto_1

    :cond_2
    sget v0, Lcom/foobnix/pdf/info/R$string;->descending:I

    :goto_1
    invoke-virtual {p0, v0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 737
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->sortBy:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget v3, Lcom/foobnix/pdf/info/R$string;->cd_sort_results:I

    invoke-virtual {p0, v3}, Lcom/foobnix/ui2/fragment/SearchFragment2;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->sortBy:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 738
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->sortOrder:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 740
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->populate()V

    return-void
.end method

.method public searchAndOrderExteral(Ljava/lang/String;)V
    .locals 1

    .line 716
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchEditText:Landroid/widget/AutoCompleteTextView;

    if-eqz v0, :cond_0

    .line 717
    invoke-virtual {v0, p1}, Landroid/widget/AutoCompleteTextView;->setText(Ljava/lang/CharSequence;)V

    .line 718
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchAndOrderAsync()V

    :cond_0
    return-void
.end method

.method public showAutoCompleteDialog()V
    .locals 9

    .line 598
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 599
    sget v1, Lcom/foobnix/pdf/info/R$string;->search_history_and_autocomplete:I

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 601
    new-instance v1, Landroid/widget/ListView;

    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    .line 603
    new-instance v7, Ljava/util/ArrayList;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-object v2, v2, Lcom/foobnix/model/AppState;->myAutoCompleteDb:Ljava/lang/String;

    invoke-static {v2}, Lcom/foobnix/android/utils/StringDB;->asList(Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v7, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 604
    invoke-static {v7}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 605
    new-instance v3, Lcom/foobnix/ui2/fragment/SearchFragment2$22;

    .line 606
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v5

    sget v6, Lcom/foobnix/pdf/info/R$layout;->path_item:I

    move-object v8, v7

    move-object v4, p0

    invoke-direct/range {v3 .. v8}, Lcom/foobnix/ui2/fragment/SearchFragment2$22;-><init>(Lcom/foobnix/ui2/fragment/SearchFragment2;Landroid/content/Context;ILjava/util/List;Ljava/util/List;)V

    .line 635
    invoke-virtual {v1, v3}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 637
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 639
    sget v1, Lcom/foobnix/pdf/info/R$string;->close:I

    new-instance v2, Lcom/foobnix/ui2/fragment/SearchFragment2$23;

    invoke-direct {v2, p0}, Lcom/foobnix/ui2/fragment/SearchFragment2$23;-><init>(Lcom/foobnix/ui2/fragment/SearchFragment2;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 645
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 646
    new-instance v1, Lcom/foobnix/ui2/fragment/SearchFragment2$24;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/SearchFragment2$24;-><init>(Lcom/foobnix/ui2/fragment/SearchFragment2;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 652
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 654
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/android/utils/Keyboards;->close(Landroid/app/Activity;)V

    return-void
.end method

.method public showBookCount()V
    .locals 4

    .line 1133
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->countBooks:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v2

    .line 1134
    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result v2

    iget v3, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->countTitles:I

    sub-int/2addr v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1133
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public showResult(Lcom/foobnix/pdf/search/activity/msg/MessageSyncFinish;)V
    .locals 4
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    .line 591
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->layoutError:Landroid/view/View;

    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v0

    .line 592
    invoke-virtual {v0}, Lcom/foobnix/ui2/AppDB;->getCount()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/16 v0, 0x8

    .line 591
    :goto_0
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public toastState(Ljava/lang/String;Z)V
    .locals 2

    .line 891
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " ["

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    if-eqz p2, :cond_0

    const-string p2, "ON"

    goto :goto_0

    :cond_0
    const-string p2, "OFF"

    :goto_0
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "]"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    invoke-static {v0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 892
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public updateFilterListAdapter()V
    .locals 4

    .line 336
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->autocomplitions:Ljava/util/Set;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 337
    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 338
    new-instance v1, Landroid/widget/ArrayAdapter;

    .line 339
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    const v3, 0x1090009

    invoke-direct {v1, v2, v3, v0}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 340
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchEditText:Landroid/widget/AutoCompleteTextView;

    invoke-virtual {v0, v1}, Landroid/widget/AutoCompleteTextView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 341
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchEditText:Landroid/widget/AutoCompleteTextView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/AutoCompleteTextView;->setThreshold(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 343
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method
