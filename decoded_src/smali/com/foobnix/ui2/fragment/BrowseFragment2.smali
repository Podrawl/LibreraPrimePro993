.class public Lcom/foobnix/ui2/fragment/BrowseFragment2;
.super Lcom/foobnix/ui2/fragment/UIFragment;
.source "BrowseFragment2.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/foobnix/ui2/fragment/UIFragment<",
        "Lcom/foobnix/dao2/FileMeta;",
        ">;"
    }
.end annotation


# static fields
.field public static final EXTRA_INIT_PATH:Ljava/lang/String; = "EXTRA_PATH"

.field public static final EXTRA_TEXT:Ljava/lang/String; = "EXTRA_TEXT"

.field public static final EXTRA_TYPE:Ljava/lang/String; = "EXTRA_TYPE"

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

.field public static TYPE_CREATE_FILE:I

.field public static TYPE_DEFAULT:I

.field public static TYPE_SELECT_FILE:I

.field public static TYPE_SELECT_FILE_OR_FOLDER:I

.field public static TYPE_SELECT_FOLDER:I


# instance fields
.field public cloudStorage:Lcom/cloudrail/si/interfaces/CloudStorage;

.field private createFolder:Landroid/widget/ImageView;

.field private editPath:Landroid/widget/EditText;

.field private fragmentText:Ljava/lang/String;

.field private fragmentType:I

.field isRestorePos:Z

.field itemsCount:I

.field private onAction:Landroid/view/View;

.field private onClose:Landroid/view/View;

.field private onCloseAction:Lcom/foobnix/android/utils/ResultResponse;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field onCloseButtonActoin:Landroid/view/View$OnClickListener;

.field private onListGrid:Landroid/widget/ImageView;

.field private onPositiveAction:Lcom/foobnix/android/utils/ResultResponse;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field onSelectAction:Landroid/view/View$OnClickListener;

.field private onSort:Landroid/widget/ImageView;

.field private openAsBook:Landroid/view/View;

.field private openAsbookImage:Landroid/widget/ImageView;

.field private pasteFrom:Landroid/widget/ImageView;

.field private pathContainer:Landroid/view/View;

.field private paths:Landroid/widget/LinearLayout;

.field readCount:I

.field rememberPos:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field scroller:Landroid/widget/HorizontalScrollView;

.field searchAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

.field private sortOrder:Landroid/widget/ImageView;

.field private starIcon:Landroid/widget/ImageView;

.field private starIconDir:Landroid/widget/ImageView;

.field private stub:Landroid/widget/TextView;


# direct methods
.method public static synthetic $r8$lambda$FODbL1JhtmGIu2sryLrt2BaNbgg(Lcom/foobnix/ui2/fragment/BrowseFragment2;)V
    .locals 0

    invoke-direct {p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->lambda$showPathHeader$1()V

    return-void
.end method

.method public static synthetic $r8$lambda$IT1fkM50Id_GZyC3EVIkBraHIyg(Lcom/foobnix/ui2/fragment/BrowseFragment2;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->lambda$onCreateView$0(Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$XHCKrgwicvVoEEMLhQq9e1ScshQ(Lcom/foobnix/ui2/fragment/BrowseFragment2;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->lambda$showPathHeader$2(Landroid/view/View;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgeteditPath(Lcom/foobnix/ui2/fragment/BrowseFragment2;)Landroid/widget/EditText;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->editPath:Landroid/widget/EditText;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetfragmentText(Lcom/foobnix/ui2/fragment/BrowseFragment2;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->fragmentText:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetfragmentType(Lcom/foobnix/ui2/fragment/BrowseFragment2;)I
    .locals 0

    iget p0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->fragmentType:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetonCloseAction(Lcom/foobnix/ui2/fragment/BrowseFragment2;)Lcom/foobnix/android/utils/ResultResponse;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->onCloseAction:Lcom/foobnix/android/utils/ResultResponse;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetonListGrid(Lcom/foobnix/ui2/fragment/BrowseFragment2;)Landroid/widget/ImageView;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->onListGrid:Landroid/widget/ImageView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetonPositiveAction(Lcom/foobnix/ui2/fragment/BrowseFragment2;)Lcom/foobnix/android/utils/ResultResponse;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->onPositiveAction:Lcom/foobnix/android/utils/ResultResponse;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetonSort(Lcom/foobnix/ui2/fragment/BrowseFragment2;)Landroid/widget/ImageView;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->onSort:Landroid/widget/ImageView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsortOrder(Lcom/foobnix/ui2/fragment/BrowseFragment2;)Landroid/widget/ImageView;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->sortOrder:Landroid/widget/ImageView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetstarIcon(Lcom/foobnix/ui2/fragment/BrowseFragment2;)Landroid/widget/ImageView;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->starIcon:Landroid/widget/ImageView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetstarIconDir(Lcom/foobnix/ui2/fragment/BrowseFragment2;)Landroid/widget/ImageView;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->starIconDir:Landroid/widget/ImageView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mdeleteFolderPopup(Lcom/foobnix/ui2/fragment/BrowseFragment2;Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->deleteFolderPopup(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpopupMenu(Lcom/foobnix/ui2/fragment/BrowseFragment2;Landroid/widget/ImageView;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->popupMenu(Landroid/widget/ImageView;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 98
    new-instance v0, Landroidx/core/util/Pair;

    sget v1, Lcom/foobnix/pdf/info/R$string;->folders:I

    .line 99
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget v2, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_145_folder_open:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroidx/core/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    sput-object v0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->PAIR:Landroidx/core/util/Pair;

    const/4 v0, 0x0

    .line 103
    sput v0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->TYPE_DEFAULT:I

    const/4 v0, 0x1

    .line 104
    sput v0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->TYPE_SELECT_FOLDER:I

    const/4 v0, 0x2

    .line 105
    sput v0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->TYPE_SELECT_FILE:I

    const/4 v0, 0x4

    .line 106
    sput v0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->TYPE_SELECT_FILE_OR_FOLDER:I

    const/4 v0, 0x3

    .line 108
    sput v0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->TYPE_CREATE_FILE:I

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 160
    invoke-direct {p0}, Lcom/foobnix/ui2/fragment/UIFragment;-><init>()V

    .line 112
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->rememberPos:Ljava/util/Map;

    const/4 v0, 0x0

    .line 114
    iput-boolean v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->isRestorePos:Z

    .line 123
    sget v0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->TYPE_DEFAULT:I

    iput v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->fragmentType:I

    .line 124
    const-string v0, ""

    iput-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->fragmentText:Ljava/lang/String;

    .line 126
    new-instance v0, Lcom/foobnix/ui2/fragment/BrowseFragment2$1;

    invoke-direct {v0, p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2$1;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2;)V

    iput-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->onSelectAction:Landroid/view/View$OnClickListener;

    .line 149
    new-instance v0, Lcom/foobnix/ui2/fragment/BrowseFragment2$2;

    invoke-direct {v0, p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2$2;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2;)V

    iput-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->onCloseButtonActoin:Landroid/view/View$OnClickListener;

    return-void
.end method

.method private deleteFolderPopup(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 2

    .line 1373
    sget v0, Lcom/foobnix/pdf/info/R$string;->delete_the_directory_all_the_files_in_the_directory_:I

    invoke-virtual {p0, v0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/foobnix/ui2/fragment/BrowseFragment2$22;

    invoke-direct {v1, p0, p2, p1}, Lcom/foobnix/ui2/fragment/BrowseFragment2$22;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2;Ljava/lang/String;Landroid/app/Activity;)V

    invoke-static {p1, v0, v1}, Lcom/foobnix/pdf/info/view/AlertDialogs;->showOkDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method private synthetic lambda$onCreateView$0(Landroid/view/View;)V
    .locals 1

    .line 232
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/foobnix/pdf/info/Android6;->checkPermissions(Landroid/app/Activity;Z)V

    return-void
.end method

.method private synthetic lambda$showPathHeader$1()V
    .locals 0

    .line 1211
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->resetFragment()V

    return-void
.end method

.method private synthetic lambda$showPathHeader$2(Landroid/view/View;)V
    .locals 2

    .line 1211
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->displayPath:Ljava/lang/String;

    new-instance v1, Lcom/foobnix/ui2/fragment/BrowseFragment2$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2$$ExternalSyntheticLambda5;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2;)V

    invoke-static {p1, v0, v1}, Lcom/foobnix/pdf/info/widget/ShareDialog;->dirLongPress(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method public static newInstance(Landroid/os/Bundle;)Lcom/foobnix/ui2/fragment/BrowseFragment2;
    .locals 1

    .line 164
    new-instance v0, Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-direct {v0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;-><init>()V

    .line 165
    invoke-virtual {v0, p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->setArguments(Landroid/os/Bundle;)V

    return-object v0
.end method

.method private popupMenu(Landroid/widget/ImageView;)V
    .locals 11

    .line 1415
    new-instance v6, Lcom/foobnix/pdf/info/view/MyPopupMenu;

    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-direct {v6, v0, p1}, Lcom/foobnix/pdf/info/view/MyPopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 1416
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v6, v0}, Lcom/foobnix/pdf/info/wrapper/PopupHelper;->addPROIcon(Lcom/foobnix/pdf/info/view/MyPopupMenu;Landroid/content/Context;)V

    const/4 v0, 0x4

    .line 1418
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

    .line 1419
    new-array v2, v0, [Ljava/lang/Integer;

    sget v3, Lcom/foobnix/pdf/info/R$drawable;->my_glyphicons_114_paragraph_justify:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v5

    sget v3, Lcom/foobnix/pdf/info/R$drawable;->my_glyphicons_114_justify_compact:I

    .line 1420
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v7

    sget v3, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_157_thumbnails:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v8

    sget v3, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_158_thumbnails_small:I

    .line 1421
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v9

    .line 1419
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    .line 1422
    new-array v0, v0, [Ljava/lang/Integer;

    .line 1423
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

    .line 1425
    invoke-virtual {v6}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v3

    sget v7, Lcom/foobnix/pdf/info/R$string;->folder_preview:I

    .line 1426
    invoke-virtual {p0, v7}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v8

    iget-boolean v8, v8, Lcom/foobnix/model/AppState;->isFolderPreview:Z

    new-instance v9, Lcom/foobnix/ui2/fragment/BrowseFragment2$23;

    invoke-direct {v9, p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2$23;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2;)V

    invoke-virtual {v3, v7, v8, v9}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->addCheckbox(Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    .line 1435
    invoke-virtual {v6}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v3

    sget v7, Lcom/foobnix/pdf/info/R$string;->show_hidden:I

    .line 1436
    invoke-virtual {p0, v7}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v8

    iget-boolean v8, v8, Lcom/foobnix/model/AppState;->isDisplayAllFilesInFolder:Z

    new-instance v9, Lcom/foobnix/ui2/fragment/BrowseFragment2$24;

    invoke-direct {v9, p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2$24;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2;)V

    invoke-virtual {v3, v7, v8, v9}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->addCheckbox(Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    .line 1444
    invoke-virtual {v6}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v3

    sget v7, Lcom/foobnix/pdf/info/R$string;->hide_read_books:I

    .line 1445
    invoke-virtual {p0, v7}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v8

    iget-boolean v8, v8, Lcom/foobnix/model/AppState;->isHideReadBook:Z

    new-instance v9, Lcom/foobnix/ui2/fragment/BrowseFragment2$25;

    invoke-direct {v9, p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2$25;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2;)V

    invoke-virtual {v3, v7, v8, v9}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->addCheckbox(Ljava/lang/String;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move v3, v5

    .line 1455
    :goto_0
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v5

    if-ge v3, v5, :cond_0

    .line 1457
    invoke-virtual {v6}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v5

    .line 1458
    invoke-interface {v10, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-virtual {v5, v7}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v5

    .line 1459
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    invoke-virtual {v5, v7}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setIcon(I)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v7

    move-object v5, v2

    move-object v2, v0

    new-instance v0, Lcom/foobnix/ui2/fragment/BrowseFragment2$26;

    move-object v1, p0

    move-object v4, p1

    invoke-direct/range {v0 .. v5}, Lcom/foobnix/ui2/fragment/BrowseFragment2$26;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2;Ljava/util/List;ILandroid/widget/ImageView;Ljava/util/List;)V

    .line 1460
    invoke-virtual {v7, v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    add-int/lit8 v3, v3, 0x1

    move-object v0, v2

    move-object v2, v5

    goto :goto_0

    .line 1471
    :cond_0
    invoke-virtual {v6}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->show()V

    return-void
.end method

.method public static sortItems(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;)V"
        }
    .end annotation

    .line 170
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->sortByBrowse:I

    if-nez v0, :cond_0

    .line 171
    sget-object v0, Lcom/foobnix/pdf/info/FileMetaComparators;->BY_PATH_NUMBER:Ljava/util/Comparator;

    invoke-static {p0, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    goto :goto_0

    .line 172
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->sortByBrowse:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 173
    sget-object v0, Lcom/foobnix/pdf/info/FileMetaComparators;->BY_DATE:Ljava/util/Comparator;

    invoke-static {p0, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    goto :goto_0

    .line 174
    :cond_1
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->sortByBrowse:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    .line 175
    sget-object v0, Lcom/foobnix/pdf/info/FileMetaComparators;->BY_SIZE:Ljava/util/Comparator;

    invoke-static {p0, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    goto :goto_0

    .line 176
    :cond_2
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->sortByBrowse:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_3

    .line 177
    sget-object v0, Lcom/foobnix/pdf/info/FileMetaComparators;->BR_BY_NUMBER1:Ljava/util/Comparator;

    invoke-static {p0, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    goto :goto_0

    .line 178
    :cond_3
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->sortByBrowse:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_4

    .line 179
    sget-object v0, Lcom/foobnix/pdf/info/FileMetaComparators;->BR_BY_PAGES:Ljava/util/Comparator;

    invoke-static {p0, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    goto :goto_0

    .line 180
    :cond_4
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->sortByBrowse:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_5

    .line 181
    sget-object v0, Lcom/foobnix/pdf/info/FileMetaComparators;->BR_BY_TITLE:Ljava/util/Comparator;

    invoke-static {p0, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    goto :goto_0

    .line 182
    :cond_5
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->sortByBrowse:I

    const/4 v1, 0x6

    if-ne v0, v1, :cond_6

    .line 183
    sget-object v0, Lcom/foobnix/pdf/info/FileMetaComparators;->BR_BY_EXT:Ljava/util/Comparator;

    invoke-static {p0, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    goto :goto_0

    .line 184
    :cond_6
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->sortByBrowse:I

    const/4 v1, 0x7

    if-ne v0, v1, :cond_7

    .line 185
    sget-object v0, Lcom/foobnix/pdf/info/FileMetaComparators;->BR_BY_AUTHOR:Ljava/util/Comparator;

    invoke-static {p0, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 187
    :cond_7
    :goto_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->sortByReverse:Z

    if-eqz v0, :cond_8

    .line 188
    invoke-static {p0}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    :cond_8
    return-void
.end method


# virtual methods
.method public closeQuietly(Ljava/lang/AutoCloseable;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 1081
    :try_start_0
    invoke-static {p1}, Lcom/foobnix/pdf/info/model/BookCSS$$ExternalSyntheticBackport0;->m(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void

    :catch_1
    move-exception p1

    .line 1083
    throw p1

    :cond_0
    return-void
.end method

.method public displayAnyPath(Ljava/lang/String;)V
    .locals 2

    .line 1067
    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1068
    const-string p1, "/"

    .line 1070
    :cond_0
    const-string v0, "Display-path"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    const/4 v0, 0x0

    .line 1071
    iput-boolean v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->isRestorePos:Z

    .line 1072
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iput-object p1, v0, Lcom/foobnix/model/AppState;->displayPath:Ljava/lang/String;

    .line 1073
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    iput-object p1, v0, Lcom/foobnix/pdf/info/model/BookCSS;->dirLastPath:Ljava/lang/String;

    .line 1075
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->populate()V

    return-void
.end method

.method public displayItems(Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;)V"
        }
    .end annotation

    .line 1090
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    iput v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->itemsCount:I

    .line 1091
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->searchAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 1095
    :cond_0
    invoke-virtual {v0}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->clearItems()V

    const/4 v0, 0x0

    .line 1098
    :try_start_0
    invoke-static {p1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->sortItems(Ljava/util/List;)V

    .line 1099
    sget-object v1, Lcom/foobnix/pdf/info/FileMetaComparators;->DIRS:Ljava/util/Comparator;

    invoke-static {p1, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 1102
    new-array v2, v0, [Ljava/lang/Object;

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :goto_0
    move v1, v0

    .line 1105
    :goto_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    const/16 v3, 0x8

    if-ge v1, v2, :cond_2

    .line 1106
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/foobnix/dao2/FileMeta;

    .line 1107
    invoke-virtual {v2}, Lcom/foobnix/dao2/FileMeta;->getCusType()Ljava/lang/Integer;

    move-result-object v2

    if-nez v2, :cond_1

    .line 1108
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v4, "DISPALY_TYPE_LAYOUT_TITLE_FOLDERS"

    invoke-static {v4, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 1109
    new-instance v2, Lcom/foobnix/dao2/FileMeta;

    invoke-direct {v2}, Lcom/foobnix/dao2/FileMeta;-><init>()V

    .line 1110
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/foobnix/dao2/FileMeta;->setCusType(Ljava/lang/Integer;)V

    .line 1111
    invoke-interface {p1, v1, v2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    goto :goto_2

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 1116
    :cond_2
    :goto_2
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->searchAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-virtual {v1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->getItemsList()Ljava/util/List;

    move-result-object v1

    .line 1117
    invoke-interface {v1, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1118
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v2, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->searchAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 1120
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->scroller:Landroid/widget/HorizontalScrollView;

    new-instance v2, Lcom/foobnix/ui2/fragment/BrowseFragment2$15;

    invoke-direct {v2, p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2$15;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2;)V

    const-wide/16 v4, 0x64

    invoke-virtual {v1, v2, v4, v5}, Landroid/widget/HorizontalScrollView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1128
    new-instance v1, Ljava/io/File;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-object v2, v2, Lcom/foobnix/model/AppState;->displayPath:Ljava/lang/String;

    const-string v4, "SUMMARY.md"

    invoke-direct {v1, v2, v4}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 1129
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->openAsBook:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_3

    .line 1130
    :cond_3
    invoke-static {p1}, Lorg/ebookdroid/droids/FolderContext;->isFolderWithImage(Ljava/util/List;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 1131
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->openAsBook:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_3

    .line 1133
    :cond_4
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->openAsBook:Landroid/view/View;

    invoke-virtual {p1, v3}, Landroid/view/View;->setVisibility(I)V

    :goto_3
    return-void
.end method

.method public getInitPath()Ljava/lang/String;
    .locals 3

    .line 844
    :try_start_0
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "EXTRA_PATH"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, ""

    .line 845
    :goto_0
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v1, :cond_1

    return-object v0

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 849
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 852
    :cond_1
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/pdf/info/model/BookCSS;->dirLastPath:Ljava/lang/String;

    if-nez v0, :cond_2

    sget-object v0, Lcom/foobnix/model/AppProfile;->DOWNLOADS_DIR:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_2
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/pdf/info/model/BookCSS;->dirLastPath:Ljava/lang/String;

    .line 853
    :goto_1
    invoke-static {v0}, Lcom/foobnix/pdf/info/ExtUtils;->isExteralSD(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_2

    .line 856
    :cond_3
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_4

    :goto_2
    return-object v0

    .line 859
    :cond_4
    sget-object v0, Lcom/foobnix/model/AppProfile;->DOWNLOADS_DIR:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    return-object v0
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

    .line 193
    sget-object v0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->PAIR:Landroidx/core/util/Pair;

    return-object v0
.end method

.method public isBackPressed()Z
    .locals 1

    .line 1476
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->onBackAction()Z

    move-result v0

    return v0
.end method

.method public notifyFragment()V
    .locals 2

    .line 1488
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->searchAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    if-eqz v0, :cond_0

    .line 1489
    invoke-virtual {v0}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->notifyDataSetChanged()V

    .line 1490
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->sortOrder:Landroid/widget/ImageView;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isVisibleSorting:Z

    invoke-static {v1}, Lcom/foobnix/android/utils/TxtUtils;->visibleIf(Z)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method public onBackAction()Z
    .locals 6

    .line 1024
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isHideReadBook:Z

    .line 1028
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/pdf/info/model/BookCSS;->dirLastPath:Ljava/lang/String;

    invoke-static {v0}, Lcom/foobnix/pdf/info/ExtUtils;->isExteralSD(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    .line 1029
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/pdf/info/model/BookCSS;->dirLastPath:Ljava/lang/String;

    .line 1030
    const-string v3, "pathBack before"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 1031
    const-string v3, "%2F"

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    const-string v5, "%3A"

    if-eqz v4, :cond_0

    .line 1032
    invoke-virtual {v0, v3}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 1034
    :cond_0
    invoke-virtual {v0, v5}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v3

    add-int/lit8 v3, v3, 0x3

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 1036
    :goto_0
    const-string v3, "pathBack after"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 1038
    invoke-virtual {v0, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 1039
    invoke-virtual {p0, v0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->displayAnyPath(Ljava/lang/String;)V

    return v2

    .line 1042
    :cond_1
    invoke-virtual {p0, v0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->displayAnyPath(Ljava/lang/String;)V

    return v1

    .line 1047
    :cond_2
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-object v3, v3, Lcom/foobnix/model/AppState;->displayPath:Ljava/lang/String;

    invoke-direct {v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1048
    invoke-virtual {v0}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v0

    .line 1050
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    return v2

    .line 1054
    :cond_3
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    const-string v3, "/"

    if-nez v2, :cond_4

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_5

    .line 1055
    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-object v2, v2, Lcom/foobnix/model/AppState;->displayPath:Ljava/lang/String;

    invoke-static {v2}, Lcom/foobnix/pdf/info/Clouds;->getPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1058
    :cond_5
    const-string v2, "parent"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 1060
    invoke-virtual {p0, v0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->displayAnyPath(Ljava/lang/String;)V

    .line 1061
    iput-boolean v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->isRestorePos:Z

    return v1
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 6

    .line 208
    sget p3, Lcom/foobnix/pdf/info/R$layout;->fragment_browse2:I

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 210
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getArguments()Landroid/os/Bundle;

    move-result-object p2

    .line 212
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p3

    iget-object p3, p3, Lcom/foobnix/model/AppState;->displayPath:Ljava/lang/String;

    filled-new-array {p3}, [Ljava/lang/Object;

    move-result-object p3

    const-string v1, "displayPath-start"

    invoke-static {v1, p3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 213
    sget-object p3, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {p3}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object p3

    filled-new-array {p3}, [Ljava/lang/Object;

    move-result-object p3

    const-string v1, "displayPath-start2"

    invoke-static {v1, p3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 215
    sget p3, Lcom/foobnix/pdf/info/R$id;->pathContainer:I

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    iput-object p3, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->pathContainer:Landroid/view/View;

    .line 216
    sget p3, Lcom/foobnix/pdf/info/R$id;->onCloseActionPaner:I

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    .line 217
    sget v1, Lcom/foobnix/pdf/info/R$id;->onClose:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->onClose:Landroid/view/View;

    .line 218
    sget v1, Lcom/foobnix/pdf/info/R$id;->openAsBook:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->openAsBook:Landroid/view/View;

    .line 219
    sget v1, Lcom/foobnix/pdf/info/R$id;->openAsbookImage:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->openAsbookImage:Landroid/widget/ImageView;

    .line 221
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    instance-of v2, v2, Lcom/foobnix/ui2/MainTabs2;

    if-eqz v2, :cond_0

    invoke-static {}, Lcom/foobnix/pdf/info/TintUtil;->getColorInDayNighth()I

    move-result v2

    goto :goto_0

    .line 222
    :cond_0
    invoke-static {}, Lcom/foobnix/pdf/info/TintUtil;->getColorInDayNighthBook()I

    move-result v2

    .line 220
    :goto_0
    invoke-static {v1, v2}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 224
    sget v1, Lcom/foobnix/pdf/info/R$id;->starIcon:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->starIcon:Landroid/widget/ImageView;

    .line 225
    sget v1, Lcom/foobnix/pdf/info/R$id;->starIconDir:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->starIconDir:Landroid/widget/ImageView;

    .line 226
    sget v1, Lcom/foobnix/pdf/info/R$id;->onSort:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->onSort:Landroid/widget/ImageView;

    .line 227
    sget v1, Lcom/foobnix/pdf/info/R$id;->sortOrder:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->sortOrder:Landroid/widget/ImageView;

    .line 228
    sget v1, Lcom/foobnix/pdf/info/R$id;->pasteFrom:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->pasteFrom:Landroid/widget/ImageView;

    .line 230
    sget v1, Lcom/foobnix/pdf/info/R$id;->layoutOnGrant:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 231
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/foobnix/pdf/info/Android6;->canWrite(Landroid/content/Context;)Z

    move-result v2

    const/4 v3, 0x1

    xor-int/2addr v2, v3

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/Views;->visible(Landroid/view/View;Z)V

    .line 232
    new-instance v2, Lcom/foobnix/ui2/fragment/BrowseFragment2$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2$$ExternalSyntheticLambda3;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 234
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->sortOrder:Landroid/widget/ImageView;

    new-instance v2, Lcom/foobnix/ui2/fragment/BrowseFragment2$3;

    invoke-direct {v2, p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2$3;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2;)V

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 248
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->sortOrder:Landroid/widget/ImageView;

    new-instance v2, Lcom/foobnix/ui2/fragment/BrowseFragment2$4;

    invoke-direct {v2, p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2$4;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2;)V

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 257
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->onSort:Landroid/widget/ImageView;

    new-instance v2, Lcom/foobnix/ui2/fragment/BrowseFragment2$5;

    invoke-direct {v2, p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2$5;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2;)V

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 265
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->sortOrder:Landroid/widget/ImageView;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/model/AppState;->isVisibleSorting:Z

    invoke-static {v2}, Lcom/foobnix/android/utils/TxtUtils;->visibleIf(Z)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 267
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->openAsBook:Landroid/view/View;

    new-instance v2, Lcom/foobnix/ui2/fragment/BrowseFragment2$6;

    invoke-direct {v2, p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2$6;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 280
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->openAsBook:Landroid/view/View;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 282
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->onSort:Landroid/widget/ImageView;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v4

    iget-boolean v4, v4, Lcom/foobnix/model/AppState;->sortByReverse:Z

    if-eqz v4, :cond_1

    sget v4, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_477_sort_attributes_alt:I

    goto :goto_1

    .line 283
    :cond_1
    sget v4, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_476_sort_attributes:I

    .line 282
    :goto_1
    invoke-virtual {v1, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 284
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->sortOrder:Landroid/widget/ImageView;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v4

    iget-boolean v4, v4, Lcom/foobnix/model/AppState;->sortByReverse:Z

    if-eqz v4, :cond_2

    sget v4, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_222_chevron_up:I

    goto :goto_2

    .line 285
    :cond_2
    sget v4, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_221_chevron_down:I

    .line 284
    :goto_2
    invoke-virtual {v1, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 287
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->sortOrder:Landroid/widget/ImageView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget v5, Lcom/foobnix/pdf/info/R$string;->ascending:I

    invoke-virtual {p0, v5}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    sget v5, Lcom/foobnix/pdf/info/R$string;->descending:I

    invoke-virtual {p0, v5}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 288
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->onSort:Landroid/widget/ImageView;

    sget v4, Lcom/foobnix/pdf/info/R$string;->cd_sort_results:I

    invoke-virtual {p0, v4}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 290
    sget v1, Lcom/foobnix/pdf/info/R$id;->onAction:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->onAction:Landroid/view/View;

    .line 291
    sget v1, Lcom/foobnix/pdf/info/R$id;->editPath:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    iput-object v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->editPath:Landroid/widget/EditText;

    .line 293
    sget v1, Lcom/foobnix/ui2/fragment/BrowseFragment2;->TYPE_DEFAULT:I

    iput v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->fragmentType:I

    if-eqz p2, :cond_3

    .line 295
    const-string v4, "EXTRA_TYPE"

    invoke-virtual {p2, v4, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->fragmentType:I

    .line 296
    const-string v1, "EXTRA_TEXT"

    invoke-virtual {p2, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->fragmentText:Ljava/lang/String;

    .line 297
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->editPath:Landroid/widget/EditText;

    invoke-virtual {v1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 300
    :cond_3
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->onClose:Landroid/view/View;

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->onCloseButtonActoin:Landroid/view/View$OnClickListener;

    invoke-virtual {p2, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 301
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->onAction:Landroid/view/View;

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->onSelectAction:Landroid/view/View$OnClickListener;

    invoke-virtual {p2, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 303
    sget p2, Lcom/foobnix/pdf/info/R$id;->createFolder:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->createFolder:Landroid/widget/ImageView;

    .line 305
    sget p2, Lcom/foobnix/ui2/fragment/BrowseFragment2;->TYPE_DEFAULT:I

    iget v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->fragmentType:I

    if-ne p2, v1, :cond_4

    .line 306
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->editPath:Landroid/widget/EditText;

    invoke-virtual {p2, v2}, Landroid/widget/EditText;->setVisibility(I)V

    .line 307
    invoke-virtual {p3, v2}, Landroid/view/View;->setVisibility(I)V

    .line 309
    :cond_4
    sget p2, Lcom/foobnix/ui2/fragment/BrowseFragment2;->TYPE_SELECT_FOLDER:I

    iget v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->fragmentType:I

    if-ne p2, v1, :cond_5

    .line 310
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->editPath:Landroid/widget/EditText;

    invoke-virtual {p2, v0}, Landroid/widget/EditText;->setVisibility(I)V

    .line 311
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->editPath:Landroid/widget/EditText;

    invoke-virtual {p2, v0}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 312
    invoke-virtual {p3, v0}, Landroid/view/View;->setVisibility(I)V

    .line 315
    :cond_5
    sget p2, Lcom/foobnix/ui2/fragment/BrowseFragment2;->TYPE_SELECT_FILE:I

    iget v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->fragmentType:I

    if-ne p2, v1, :cond_6

    .line 316
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->editPath:Landroid/widget/EditText;

    invoke-virtual {p2, v0}, Landroid/widget/EditText;->setVisibility(I)V

    .line 317
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->editPath:Landroid/widget/EditText;

    invoke-virtual {p2, v0}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 318
    invoke-virtual {p3, v0}, Landroid/view/View;->setVisibility(I)V

    .line 320
    :cond_6
    sget p2, Lcom/foobnix/ui2/fragment/BrowseFragment2;->TYPE_CREATE_FILE:I

    iget v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->fragmentType:I

    if-ne p2, v1, :cond_7

    .line 321
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->editPath:Landroid/widget/EditText;

    invoke-virtual {p2, v0}, Landroid/widget/EditText;->setVisibility(I)V

    .line 322
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->editPath:Landroid/widget/EditText;

    invoke-virtual {p2, v3}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 323
    invoke-virtual {p3, v0}, Landroid/view/View;->setVisibility(I)V

    .line 325
    :cond_7
    sget p2, Lcom/foobnix/ui2/fragment/BrowseFragment2;->TYPE_SELECT_FILE_OR_FOLDER:I

    iget v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->fragmentType:I

    if-ne p2, v1, :cond_8

    .line 326
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->editPath:Landroid/widget/EditText;

    invoke-virtual {p2, v0}, Landroid/widget/EditText;->setVisibility(I)V

    .line 327
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->editPath:Landroid/widget/EditText;

    invoke-virtual {p2, v0}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 328
    invoke-virtual {p3, v0}, Landroid/view/View;->setVisibility(I)V

    .line 331
    :cond_8
    sget p2, Lcom/foobnix/pdf/info/R$id;->onBack:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    .line 332
    sget p3, Lcom/foobnix/pdf/info/R$id;->recyclerView:I

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Lcom/foobnix/ui2/fast/FastScrollRecyclerView;

    iput-object p3, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 334
    sget p3, Lcom/foobnix/pdf/info/R$id;->paths:I

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/LinearLayout;

    iput-object p3, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->paths:Landroid/widget/LinearLayout;

    .line 335
    sget p3, Lcom/foobnix/pdf/info/R$id;->scroller:I

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/HorizontalScrollView;

    iput-object p3, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->scroller:Landroid/widget/HorizontalScrollView;

    .line 336
    sget p3, Lcom/foobnix/pdf/info/R$id;->onHome:I

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    .line 337
    sget v1, Lcom/foobnix/pdf/info/R$id;->onListGrid:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->onListGrid:Landroid/widget/ImageView;

    .line 338
    new-instance v4, Lcom/foobnix/ui2/fragment/BrowseFragment2$7;

    invoke-direct {v4, p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2$7;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2;)V

    invoke-virtual {v1, v4}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 345
    new-instance v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-direct {v1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;-><init>()V

    iput-object v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->searchAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    .line 346
    invoke-virtual {p0, v1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->bindAdapter(Lcom/foobnix/ui2/adapter/FileMetaAdapter;)V

    .line 347
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->searchAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-virtual {p0, v1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->bindAuthorsSeriesAdapter(Lcom/foobnix/ui2/adapter/FileMetaAdapter;)V

    .line 349
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->onGridList()V

    .line 351
    new-instance v1, Lcom/foobnix/ui2/fragment/BrowseFragment2$8;

    invoke-direct {v1, p0, p3}, Lcom/foobnix/ui2/fragment/BrowseFragment2$8;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2;Landroid/view/View;)V

    invoke-virtual {p3, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 603
    new-instance p3, Lcom/foobnix/ui2/fragment/BrowseFragment2$9;

    invoke-direct {p3, p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2$9;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 610
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->searchAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    new-instance p3, Lcom/foobnix/ui2/fragment/BrowseFragment2$10;

    invoke-direct {p3, p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2$10;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2;)V

    invoke-virtual {p2, p3}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->setOnItemClickListener(Lcom/foobnix/android/utils/ResultResponse;)V

    .line 645
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->searchAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    new-instance p3, Lcom/foobnix/ui2/fragment/BrowseFragment2$11;

    invoke-direct {p3, p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2$11;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2;)V

    invoke-virtual {p2, p3}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->setOnItemLongClickListener(Lcom/foobnix/android/utils/ResultResponse;)V

    .line 667
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->onSort:Landroid/widget/ImageView;

    new-instance p3, Lcom/foobnix/ui2/fragment/BrowseFragment2$12;

    invoke-direct {p3, p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2$12;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2;)V

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 712
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getInitPath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->displayAnyPath(Ljava/lang/String;)V

    .line 713
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->onTintChanged()V

    .line 715
    sget p2, Lcom/foobnix/pdf/info/R$id;->MyProgressBarBrowse:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/foobnix/pdf/info/view/MyProgressBar;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->MyProgressBar:Lcom/foobnix/pdf/info/view/MyProgressBar;

    .line 716
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->MyProgressBar:Lcom/foobnix/pdf/info/view/MyProgressBar;

    invoke-virtual {p2, v2}, Lcom/foobnix/pdf/info/view/MyProgressBar;->setVisibility(I)V

    .line 717
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->MyProgressBar:Lcom/foobnix/pdf/info/view/MyProgressBar;

    invoke-virtual {p2}, Lcom/foobnix/pdf/info/view/MyProgressBar;->getIndeterminateDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    .line 718
    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getCurrent()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    const/4 p3, -0x1

    .line 717
    invoke-static {p2, p3}, Lcom/foobnix/pdf/info/TintUtil;->setDrawableTint(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    .line 720
    sget p2, Lcom/foobnix/pdf/info/R$id;->bankSpace:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    .line 722
    new-instance p3, Lcom/foobnix/ui2/fragment/BrowseFragment2$13;

    invoke-direct {p3, p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2$13;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 736
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p2

    iget p2, p2, Lcom/foobnix/model/AppState;->appTheme:I

    const/4 p3, 0x2

    if-ne p2, p3, :cond_a

    .line 737
    sget p2, Lcom/foobnix/pdf/info/R$id;->openAsBookBg:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    const/high16 p3, -0x1000000

    .line 738
    invoke-virtual {p2, p3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 740
    iget p2, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->fragmentType:I

    sget p3, Lcom/foobnix/ui2/fragment/BrowseFragment2;->TYPE_DEFAULT:I

    if-ne p2, p3, :cond_9

    .line 741
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->searchAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    iput v0, p2, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->tempValue2:I

    goto :goto_3

    .line 743
    :cond_9
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->searchAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    iput v3, p2, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->tempValue2:I

    .line 747
    :cond_a
    :goto_3
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->createFolder:Landroid/widget/ImageView;

    new-instance p3, Lcom/foobnix/ui2/fragment/BrowseFragment2$14;

    invoke-direct {p3, p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2$14;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2;)V

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p1
.end method

.method public onGridList()V
    .locals 4

    .line 1410
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->broseMode:I

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->onListGrid:Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->searchAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->onGridList(ILandroid/widget/ImageView;Lcom/foobnix/ui2/adapter/FileMetaAdapter;Lcom/foobnix/ui2/adapter/AuthorsAdapter2;)V

    return-void
.end method

.method public onReviceOpenDir(Ljava/lang/String;)V
    .locals 0

    .line 839
    invoke-virtual {p0, p1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->displayAnyPath(Ljava/lang/String;)V

    return-void
.end method

.method public onTintChanged()V
    .locals 2

    .line 197
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->pathContainer:Landroid/view/View;

    sget v1, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/TintUtil;->setBackgroundFillColor(Landroid/view/View;I)V

    .line 198
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->onClose:Landroid/view/View;

    sget v1, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/TintUtil;->setBackgroundFillColor(Landroid/view/View;I)V

    .line 199
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->onAction:Landroid/view/View;

    sget v1, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/TintUtil;->setBackgroundFillColor(Landroid/view/View;I)V

    .line 200
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->openAsbookImage:Landroid/widget/ImageView;

    .line 201
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    instance-of v1, v1, Lcom/foobnix/ui2/MainTabs2;

    if-eqz v1, :cond_0

    invoke-static {}, Lcom/foobnix/pdf/info/TintUtil;->getColorInDayNighth()I

    move-result v1

    goto :goto_0

    .line 202
    :cond_0
    invoke-static {}, Lcom/foobnix/pdf/info/TintUtil;->getColorInDayNighthBook()I

    move-result v1

    .line 200
    :goto_0
    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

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

    .line 1010
    invoke-virtual {p0, p1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->displayItems(Ljava/util/List;)V

    .line 1011
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->showPathHeader()V

    .line 1013
    iget-boolean p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->isRestorePos:Z

    if-eqz p1, :cond_1

    .line 1014
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->rememberPos:Ljava/util/Map;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->displayPath:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 1015
    :cond_0
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->rememberPos:Ljava/util/Map;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->displayPath:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 1016
    :goto_0
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v0

    .line 1017
    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->scrollToPosition(I)V

    .line 1018
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->displayPath:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {v0, p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "rememberPos go"

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    :cond_1
    return-void
.end method

.method public prepareDataInBackground()Ljava/util/List;
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;"
        }
    .end annotation

    move-object/from16 v1, p0

    const/4 v2, 0x0

    .line 866
    :try_start_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->displayPath:Ljava/lang/String;

    const-string v3, "cloud-"

    invoke-virtual {v0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v3, 0x3

    if-eqz v0, :cond_4

    .line 867
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v0

    .line 868
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v4

    iget-object v4, v4, Lcom/foobnix/model/AppState;->displayPath:Ljava/lang/String;

    invoke-virtual {v0, v4}, Lcom/foobnix/pdf/info/Clouds;->cloud(Ljava/lang/String;)Lcom/cloudrail/si/interfaces/CloudStorage;

    move-result-object v0

    iput-object v0, v1, Lcom/foobnix/ui2/fragment/BrowseFragment2;->cloudStorage:Lcom/cloudrail/si/interfaces/CloudStorage;

    .line 869
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->displayPath:Ljava/lang/String;

    invoke-static {v0}, Lcom/foobnix/pdf/info/Clouds;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 870
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 871
    const-string v0, "/"

    .line 873
    :cond_0
    const-string v4, "Open clound path"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 874
    iget-object v4, v1, Lcom/foobnix/ui2/fragment/BrowseFragment2;->cloudStorage:Lcom/cloudrail/si/interfaces/CloudStorage;

    invoke-virtual {v4, v0}, Lcom/cloudrail/si/interfaces/CloudStorage;->getChildren(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 876
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 878
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/cloudrail/si/types/CloudMetaData;

    .line 879
    invoke-virtual {v5}, Lcom/cloudrail/si/types/CloudMetaData;->getPath()Ljava/lang/String;

    move-result-object v6

    .line 880
    invoke-virtual {v5}, Lcom/cloudrail/si/types/CloudMetaData;->getName()Ljava/lang/String;

    move-result-object v7

    .line 881
    invoke-virtual {v5}, Lcom/cloudrail/si/types/CloudMetaData;->getModifiedAt()Ljava/lang/Long;

    move-result-object v8

    .line 882
    invoke-virtual {v5}, Lcom/cloudrail/si/types/CloudMetaData;->getSize()J

    move-result-wide v9

    .line 884
    const-string v11, "CloudMetaData"

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    invoke-virtual {v5}, Lcom/cloudrail/si/types/CloudMetaData;->getImageMetaData()Ljava/lang/String;

    move-result-object v13

    filled-new-array {v6, v7, v8, v12, v13}, [Ljava/lang/Object;

    move-result-object v12

    invoke-static {v11, v12}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 886
    new-instance v11, Lcom/foobnix/dao2/FileMeta;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v13

    iget-object v13, v13, Lcom/foobnix/model/AppState;->displayPath:Ljava/lang/String;

    invoke-static {v13}, Lcom/foobnix/pdf/info/Clouds;->getPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v11, v6}, Lcom/foobnix/dao2/FileMeta;-><init>(Ljava/lang/String;)V

    .line 888
    invoke-virtual {v5}, Lcom/cloudrail/si/types/CloudMetaData;->getFolder()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 889
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v11, v5}, Lcom/foobnix/dao2/FileMeta;->setCusType(Ljava/lang/Integer;)V

    .line 892
    :cond_1
    invoke-virtual {v11, v7}, Lcom/foobnix/dao2/FileMeta;->setTitle(Ljava/lang/String;)V

    .line 893
    invoke-virtual {v11, v7}, Lcom/foobnix/dao2/FileMeta;->setPathTxt(Ljava/lang/String;)V

    .line 895
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v11, v5}, Lcom/foobnix/dao2/FileMeta;->setSize(Ljava/lang/Long;)V

    .line 896
    invoke-static {v9, v10}, Lcom/foobnix/pdf/info/ExtUtils;->readableFileSize(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v11, v5}, Lcom/foobnix/dao2/FileMeta;->setSizeTxt(Ljava/lang/String;)V

    if-eqz v8, :cond_2

    .line 899
    invoke-virtual {v11, v8}, Lcom/foobnix/dao2/FileMeta;->setDate(Ljava/lang/Long;)V

    .line 900
    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    invoke-static {v5, v6}, Lcom/foobnix/pdf/info/ExtUtils;->getDateFormat(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v11, v5}, Lcom/foobnix/dao2/FileMeta;->setDateTxt(Ljava/lang/String;)V

    .line 902
    :cond_2
    sget v5, Lcom/foobnix/ui2/FileMetaCore;->STATE_FULL:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v11, v5}, Lcom/foobnix/dao2/FileMeta;->setState(Ljava/lang/Integer;)V

    .line 904
    invoke-interface {v4, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_3
    return-object v4

    .line 910
    :cond_4
    invoke-virtual {v1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getInitPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/pdf/info/ExtUtils;->isExteralSD(Ljava/lang/String;)Z

    move-result v0

    const/4 v4, 0x1

    if-eqz v0, :cond_b

    .line 912
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 914
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->displayPath:Ljava/lang/String;

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v6

    .line 916
    invoke-virtual {v1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v7

    .line 919
    invoke-virtual {v1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v6}, Lcom/foobnix/pdf/info/ExtUtils;->getChildUri(Landroid/content/Context;Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object v8

    if-eqz v8, :cond_a

    .line 923
    const-string v0, "newNode uri >> "

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v9

    invoke-static {v0, v9}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 924
    const-string v0, "newNode childrenUri >> "

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v9

    invoke-static {v0, v9}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    const/4 v0, 0x7

    .line 926
    new-array v9, v0, [Ljava/lang/String;

    const-string v0, "_display_name"

    aput-object v0, v9, v2

    const-string v0, "document_id"

    aput-object v0, v9, v4

    const-string v0, "icon"

    const/4 v13, 0x2

    aput-object v0, v9, v13

    const-string v0, "last_modified"

    aput-object v0, v9, v3

    const-string v0, "mime_type"

    const/4 v14, 0x4

    aput-object v0, v9, v14

    const-string v0, "_size"

    const/4 v15, 0x5

    aput-object v0, v9, v15

    const-string v0, "summary"

    const/4 v10, 0x6

    aput-object v0, v9, v10

    const/4 v11, 0x0

    const/4 v12, 0x0

    move/from16 v16, v10

    const/4 v10, 0x0

    invoke-virtual/range {v7 .. v12}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v7
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 937
    :goto_1
    :try_start_1
    invoke-interface {v7}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 938
    invoke-interface {v7, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    .line 939
    invoke-interface {v7, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 940
    invoke-interface {v7, v13}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v9

    .line 941
    invoke-interface {v7, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10

    .line 942
    invoke-interface {v7, v14}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v11

    .line 943
    invoke-interface {v7, v15}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v12

    move/from16 v16, v3

    const/4 v3, 0x6

    .line 944
    invoke-interface {v7, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 946
    const-string v3, "found- child 2="

    filled-new-array {v8, v0, v9}, [Ljava/lang/Object;

    move-result-object v9

    invoke-static {v3, v9}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 948
    new-instance v3, Lcom/foobnix/dao2/FileMeta;

    invoke-direct {v3}, Lcom/foobnix/dao2/FileMeta;-><init>()V

    .line 949
    const-string/jumbo v9, "\u00a0"

    invoke-virtual {v3, v9}, Lcom/foobnix/dao2/FileMeta;->setAuthor(Ljava/lang/String;)V

    .line 951
    invoke-static {v6, v0}, Landroid/provider/DocumentsContract;->buildDocumentUriUsingTree(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 952
    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v9}, Lcom/foobnix/dao2/FileMeta;->setPath(Ljava/lang/String;)V

    .line 953
    const-string v9, "newNode"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v9, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 955
    const-string v0, "vnd.android.document/directory"

    invoke-virtual {v0, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 956
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/foobnix/dao2/FileMeta;->setCusType(Ljava/lang/Integer;)V

    .line 957
    invoke-virtual {v3, v8}, Lcom/foobnix/dao2/FileMeta;->setPathTxt(Ljava/lang/String;)V

    .line 958
    invoke-virtual {v3, v8}, Lcom/foobnix/dao2/FileMeta;->setTitle(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_5

    :cond_5
    if-eqz v12, :cond_6

    .line 963
    :try_start_2
    invoke-static {v12}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v11

    .line 964
    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/foobnix/dao2/FileMeta;->setSize(Ljava/lang/Long;)V

    .line 965
    invoke-static {v11, v12}, Lcom/foobnix/pdf/info/ExtUtils;->readableFileSize(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/foobnix/dao2/FileMeta;->setSizeTxt(Ljava/lang/String;)V

    goto :goto_2

    :catch_0
    move-exception v0

    goto :goto_3

    :cond_6
    :goto_2
    if-eqz v10, :cond_7

    .line 968
    invoke-static {v10}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v9

    invoke-static {v9, v10}, Lcom/foobnix/pdf/info/ExtUtils;->getDateFormat(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/foobnix/dao2/FileMeta;->setDateTxt(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_4

    .line 971
    :goto_3
    :try_start_3
    new-array v9, v2, [Ljava/lang/Object;

    invoke-static {v0, v9}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 973
    :cond_7
    :goto_4
    invoke-static {v8}, Lcom/foobnix/pdf/info/ExtUtils;->getFileExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/foobnix/dao2/FileMeta;->setExt(Ljava/lang/String;)V

    .line 975
    sget-object v0, Lorg/ebookdroid/BookType;->FB2:Lorg/ebookdroid/BookType;

    invoke-virtual {v0, v8}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 976
    invoke-static {v8}, Lcom/foobnix/android/utils/TxtUtils;->encode1251(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Lcom/foobnix/dao2/FileMeta;->setTitle(Ljava/lang/String;)V

    goto :goto_5

    .line 978
    :cond_8
    invoke-virtual {v3, v8}, Lcom/foobnix/dao2/FileMeta;->setTitle(Ljava/lang/String;)V

    .line 982
    :goto_5
    invoke-interface {v5, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    move/from16 v3, v16

    goto/16 :goto_1

    .line 986
    :cond_9
    :try_start_4
    invoke-virtual {v1, v7}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->closeQuietly(Ljava/lang/AutoCloseable;)V

    goto :goto_6

    :catchall_0
    move-exception v0

    invoke-virtual {v1, v7}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->closeQuietly(Ljava/lang/AutoCloseable;)V

    .line 987
    throw v0

    :cond_a
    :goto_6
    return-object v5

    .line 992
    :cond_b
    sget-object v0, Lcom/foobnix/model/AppProfile;->DOWNLOADS_DIR:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 993
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-object v3, v3, Lcom/foobnix/model/AppState;->displayPath:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isDisplayAllFilesInFolder:Z

    if-eqz v0, :cond_c

    goto :goto_7

    :cond_c
    move v0, v2

    goto :goto_8

    :cond_d
    :goto_7
    move v0, v4

    .line 994
    :goto_8
    const-string v3, "isDisplayAllFilesInFolder1"

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v3, v5}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 996
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-object v3, v3, Lcom/foobnix/model/AppState;->displayPath:Ljava/lang/String;

    iget v5, v1, Lcom/foobnix/ui2/fragment/BrowseFragment2;->fragmentType:I

    sget v6, Lcom/foobnix/ui2/fragment/BrowseFragment2;->TYPE_DEFAULT:I

    if-ne v5, v6, :cond_e

    goto :goto_9

    :cond_e
    move v4, v2

    :goto_9
    invoke-static {v3, v4, v0}, Lcom/foobnix/pdf/info/io/SearchCore;->getFilesAndDirs(Ljava/lang/String;ZZ)Ljava/util/List;

    move-result-object v0

    .line 998
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    .line 999
    invoke-static {v0}, Lcom/foobnix/pdf/info/ExtUtils;->removeReadBooks(Ljava/util/List;)V

    .line 1000
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    sub-int/2addr v3, v4

    iput v3, v1, Lcom/foobnix/ui2/fragment/BrowseFragment2;->readCount:I
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    return-object v0

    :catch_1
    move-exception v0

    .line 1004
    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 1006
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public resetFragment()V
    .locals 4

    const/4 v0, 0x0

    .line 1496
    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "Browse resetFragment"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 1497
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/foobnix/ui2/fragment/BrowseFragment2$27;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2$27;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2;)V

    const-wide/16 v2, 0x96

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public setOnCloseAction(Lcom/foobnix/android/utils/ResultResponse;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1484
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->onCloseAction:Lcom/foobnix/android/utils/ResultResponse;

    return-void
.end method

.method public setOnPositiveAction(Lcom/foobnix/android/utils/ResultResponse;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1480
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->onPositiveAction:Lcom/foobnix/android/utils/ResultResponse;

    return-void
.end method

.method public showPathHeader()V
    .locals 12

    .line 1139
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->paths:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1141
    sget v0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->TYPE_SELECT_FILE_OR_FOLDER:I

    iget v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->fragmentType:I

    if-ne v0, v1, :cond_0

    .line 1142
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->editPath:Landroid/widget/EditText;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/model/AppState;->displayPath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1145
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->displayPath:Ljava/lang/String;

    invoke-static {v0}, Lcom/foobnix/pdf/info/ExtUtils;->isExteralSD(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 1146
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-object v3, v3, Lcom/foobnix/model/AppState;->displayPath:Ljava/lang/String;

    invoke-static {v0, v3}, Lcom/foobnix/pdf/info/ExtUtils;->getExtSDDisplayName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1148
    new-instance v3, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1149
    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1150
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->requireContext()Landroid/content/Context;

    move-result-object v0

    sget v4, Lcom/foobnix/pdf/info/R$color;->white:I

    invoke-static {v0, v4}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1151
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->paths:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto/16 :goto_5

    .line 1154
    :cond_1
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->displayPath:Ljava/lang/String;

    invoke-static {v0}, Lcom/foobnix/pdf/info/Clouds;->getPrefix(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1155
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-object v3, v3, Lcom/foobnix/model/AppState;->displayPath:Ljava/lang/String;

    invoke-static {v3}, Lcom/foobnix/pdf/info/Clouds;->getPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1156
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v4

    iget-object v4, v4, Lcom/foobnix/model/AppState;->displayPath:Ljava/lang/String;

    invoke-static {v4}, Lcom/foobnix/pdf/info/Clouds;->getPrefixName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1158
    const-string v5, "/"

    invoke-virtual {v3, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 1160
    new-instance v6, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v7

    invoke-direct {v6, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1161
    array-length v7, v3

    if-nez v7, :cond_2

    .line 1162
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, ": "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v7

    .line 1163
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v8

    iget-object v8, v8, Lcom/foobnix/model/AppState;->displayPath:Ljava/lang/String;

    invoke-virtual {v7, v8}, Lcom/foobnix/pdf/info/Clouds;->getUserLogin(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, " "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1162
    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 1165
    :cond_2
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, ":"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1167
    :goto_0
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->requireContext()Landroid/content/Context;

    move-result-object v4

    sget v7, Lcom/foobnix/pdf/info/R$color;->white:I

    invoke-static {v4, v7}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1168
    new-instance v4, Lcom/foobnix/ui2/fragment/BrowseFragment2$16;

    invoke-direct {v4, p0, v0}, Lcom/foobnix/ui2/fragment/BrowseFragment2$16;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2;Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1174
    iget-object v4, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->paths:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1176
    array-length v4, v3

    if-nez v4, :cond_3

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v4

    iget-object v4, v4, Lcom/foobnix/model/AppState;->displayPath:Ljava/lang/String;

    invoke-static {v4}, Lcom/foobnix/pdf/info/Clouds;->isCloud(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 1177
    new-instance v4, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v6

    invoke-direct {v4, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1178
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v6

    sget v7, Lcom/foobnix/pdf/info/R$string;->logout:I

    invoke-virtual {v6, v7}, Landroidx/fragment/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/foobnix/android/utils/TxtUtils;->underline(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1179
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->requireContext()Landroid/content/Context;

    move-result-object v6

    sget v7, Lcom/foobnix/pdf/info/R$color;->white:I

    invoke-static {v6, v7}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1180
    new-instance v6, Lcom/foobnix/ui2/fragment/BrowseFragment2$17;

    invoke-direct {v6, p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2$17;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2;)V

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1207
    iget-object v6, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->paths:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1210
    :cond_3
    iget-object v4, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->pasteFrom:Landroid/widget/ImageView;

    new-instance v6, Lcom/foobnix/ui2/fragment/BrowseFragment2$$ExternalSyntheticLambda4;

    invoke-direct {v6, p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2$$ExternalSyntheticLambda4;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2;)V

    invoke-virtual {v4, v6}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1212
    iget-object v4, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->pasteFrom:Landroid/widget/ImageView;

    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v6

    iget-object v6, v6, Lcom/foobnix/sys/TempHolder;->copyFromPath:Ljava/lang/String;

    const/4 v7, 0x1

    if-eqz v6, :cond_4

    move v6, v7

    goto :goto_1

    :cond_4
    move v6, v2

    :goto_1
    invoke-static {v4, v6}, Lcom/foobnix/android/utils/Views;->visible(Landroid/view/View;Z)V

    move v4, v2

    .line 1214
    :goto_2
    array-length v6, v3

    if-ge v4, v6, :cond_7

    .line 1216
    aget-object v6, v3, v4

    .line 1217
    invoke-static {v6}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_5

    goto/16 :goto_3

    .line 1220
    :cond_5
    new-instance v8, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v9

    invoke-direct {v8, v9}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1221
    const-string v9, " / "

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1222
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->requireContext()Landroid/content/Context;

    move-result-object v9

    sget v10, Lcom/foobnix/pdf/info/R$color;->white:I

    invoke-static {v9, v10}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v9

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1224
    new-instance v9, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v10

    invoke-direct {v9, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1225
    invoke-virtual {v9, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v6, 0x11

    .line 1226
    invoke-virtual {v9, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 1227
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->requireContext()Landroid/content/Context;

    move-result-object v6

    sget v10, Lcom/foobnix/pdf/info/R$color;->white:I

    invoke-static {v6, v10}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v6

    invoke-virtual {v9, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1228
    invoke-virtual {v9}, Landroid/widget/TextView;->setSingleLine()V

    .line 1229
    new-instance v6, Landroid/util/TypedValue;

    invoke-direct {v6}, Landroid/util/TypedValue;-><init>()V

    .line 1230
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-virtual {v10}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v10

    const v11, 0x101030e

    .line 1231
    invoke-virtual {v10, v11, v6, v7}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 1232
    iget v6, v6, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {v9, v6}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 1234
    array-length v6, v3

    sub-int/2addr v6, v7

    if-ne v4, v6, :cond_6

    .line 1235
    sget-object v6, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v9, v6, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 1236
    sget v6, Lcom/foobnix/android/utils/Dips;->DP_40:I

    invoke-virtual {v9, v6}, Landroid/widget/TextView;->setMinimumWidth(I)V

    const/16 v6, 0x13

    .line 1237
    invoke-virtual {v9, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 1240
    :cond_6
    new-instance v6, Lcom/foobnix/ui2/fragment/BrowseFragment2$18;

    invoke-direct {v6, p0, v4, v3, v0}, Lcom/foobnix/ui2/fragment/BrowseFragment2$18;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2;I[Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v9, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1261
    new-instance v6, Lcom/foobnix/ui2/fragment/BrowseFragment2$19;

    invoke-direct {v6, p0, v4, v3, v0}, Lcom/foobnix/ui2/fragment/BrowseFragment2$19;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2;I[Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v9, v6}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 1287
    iget-object v6, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->paths:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1288
    iget-object v6, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->paths:Landroid/widget/LinearLayout;

    new-instance v8, Landroid/view/ViewGroup$LayoutParams;

    const/4 v10, -0x2

    invoke-direct {v8, v10, v1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v9, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :goto_3
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_2

    .line 1292
    :cond_7
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v4

    invoke-direct {v0, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1294
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v4

    iget-boolean v4, v4, Lcom/foobnix/model/AppState;->isHideReadBook:Z

    const-string v6, ") "

    const-string v8, " ("

    if-eqz v4, :cond_8

    .line 1295
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v8, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->itemsCount:I

    iget v9, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->readCount:I

    add-int/2addr v8, v9

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->readCount:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_4

    .line 1297
    :cond_8
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v5, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->itemsCount:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1299
    :goto_4
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->requireContext()Landroid/content/Context;

    move-result-object v4

    sget v5, Lcom/foobnix/pdf/info/R$color;->white:I

    invoke-static {v4, v5}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1300
    invoke-virtual {v0}, Landroid/widget/TextView;->setSingleLine()V

    .line 1301
    iget-object v4, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->paths:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1303
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/String;

    array-length v5, v3

    sub-int/2addr v5, v7

    aget-object v3, v3, v5

    aput-object v3, v4, v2

    sget v3, Lcom/foobnix/pdf/info/R$string;->folder_selected:I

    invoke-virtual {p0, v3}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getString(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v4, v7

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, ""

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v5, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->itemsCount:I

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x2

    aput-object v3, v4, v5

    invoke-static {v0, v4}, Lcom/foobnix/android/utils/Apps;->accessibilityText(Landroid/content/Context;[Ljava/lang/String;)V

    .line 1308
    :goto_5
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v0

    .line 1309
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-object v3, v3, Lcom/foobnix/model/AppState;->displayPath:Ljava/lang/String;

    invoke-virtual {v0, v3}, Lcom/foobnix/ui2/AppDB;->isStarFolder(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 1310
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->starIcon:Landroid/widget/ImageView;

    sget v3, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_49_star:I

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_6

    .line 1312
    :cond_9
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->starIcon:Landroid/widget/ImageView;

    sget v3, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_50_star_empty:I

    invoke-virtual {v0, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 1314
    :goto_6
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->starIcon:Landroid/widget/ImageView;

    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 1316
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->starIcon:Landroid/widget/ImageView;

    new-instance v1, Lcom/foobnix/ui2/fragment/BrowseFragment2$20;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2$20;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1334
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->searchAdapter:Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-virtual {v0}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->getItemsList()Ljava/util/List;

    move-result-object v0

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/model/AppState;->displayPath:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lorg/ebookdroid/droids/FolderContext;->genarateXML(Ljava/util/List;Ljava/lang/String;Z)Ljava/io/File;

    move-result-object v0

    .line 1335
    invoke-virtual {v0}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1336
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v1

    .line 1337
    invoke-virtual {v1, v0}, Lcom/foobnix/ui2/AppDB;->isStarFolder(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 1338
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->starIconDir:Landroid/widget/ImageView;

    sget v2, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_49_star:I

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_7

    .line 1340
    :cond_a
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->starIconDir:Landroid/widget/ImageView;

    sget v2, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_50_star_empty:I

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 1342
    :goto_7
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->starIconDir:Landroid/widget/ImageView;

    .line 1343
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    instance-of v2, v2, Lcom/foobnix/ui2/MainTabs2;

    if-eqz v2, :cond_b

    invoke-static {}, Lcom/foobnix/pdf/info/TintUtil;->getColorInDayNighth()I

    move-result v2

    goto :goto_8

    .line 1344
    :cond_b
    invoke-static {}, Lcom/foobnix/pdf/info/TintUtil;->getColorInDayNighthBook()I

    move-result v2

    .line 1342
    :goto_8
    invoke-static {v1, v2}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 1346
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->starIconDir:Landroid/widget/ImageView;

    new-instance v2, Lcom/foobnix/ui2/fragment/BrowseFragment2$21;

    invoke-direct {v2, p0, v0}, Lcom/foobnix/ui2/fragment/BrowseFragment2$21;-><init>(Lcom/foobnix/ui2/fragment/BrowseFragment2;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
