.class public Lcom/foobnix/ui2/adapter/FileMetaAdapter;
.super Lcom/foobnix/ui2/AppRecycleAdapter;
.source "FileMetaAdapter.java"

# interfaces
.implements Lcom/foobnix/ui2/fast/FastScroller$SectionIndexer;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;,
        Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsTitleViewHolder;,
        Lcom/foobnix/ui2/adapter/FileMetaAdapter$NoneHolder;,
        Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;,
        Lcom/foobnix/ui2/adapter/FileMetaAdapter$TagViewHolder;,
        Lcom/foobnix/ui2/adapter/FileMetaAdapter$NameDividerViewHolder;,
        Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;,
        Lcom/foobnix/ui2/adapter/FileMetaAdapter$ContextViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/foobnix/ui2/AppRecycleAdapter<",
        "Lcom/foobnix/dao2/FileMeta;",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        ">;",
        "Lcom/foobnix/ui2/fast/FastScroller$SectionIndexer;"
    }
.end annotation


# static fields
.field public static final ADAPTER_COVERS:I = 0x3

.field public static final ADAPTER_GRID:I = 0x1

.field public static final ADAPTER_LIST:I = 0x0

.field public static final ADAPTER_LIST_COMPACT:I = 0x4

.field public static final DISPALY_TYPE_LAYOUT_STARS:I = 0x4

.field public static final DISPALY_TYPE_LAYOUT_TAG:I = 0x9

.field public static final DISPALY_TYPE_LAYOUT_TITLE_BOOKS:I = 0x6

.field public static final DISPALY_TYPE_LAYOUT_TITLE_DIVIDER:I = 0xa

.field public static final DISPALY_TYPE_LAYOUT_TITLE_FOLDERS:I = 0x5

.field public static final DISPALY_TYPE_LAYOUT_TITLE_NONE:I = 0x8

.field public static final DISPALY_TYPE_SERIES:I = 0x7

.field public static final DISPLAY_TYPE_DIRECTORY:I = 0x3

.field public static final DISPLAY_TYPE_FILE:I = 0x2

.field public static final DISPLAY_TYPE_NONE:I = -0x1

.field public static final DISPLAY_TYPE_PLAYLIST:I = 0xb

.field public static final TEMP2_NONE:I = 0x0

.field public static final TEMP2_RECENT_FROM_BOOK:I = 0x1

.field public static final TEMP_VALUE_FOLDER_PATH:I = 0x1

.field public static final TEMP_VALUE_NONE:I = 0x0

.field public static final TEMP_VALUE_SERIES:I = 0x3

.field public static final TEMP_VALUE_STAR_GRID_ITEM:I = 0x2


# instance fields
.field private adapterType:I

.field private clearAllStarredBooks:Ljava/lang/Runnable;

.field private clearAllStarredFolders:Ljava/lang/Runnable;

.field public fragment:Landroidx/fragment/app/Fragment;

.field private onAuthorClickListener:Lcom/foobnix/android/utils/ResultResponse;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private onDeleteClickListener:Lcom/foobnix/android/utils/ResultResponse;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;"
        }
    .end annotation
.end field

.field private onGridOrList:Lcom/foobnix/android/utils/ResultResponse;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Landroid/widget/ImageView;",
            ">;"
        }
    .end annotation
.end field

.field private onMenuClickListener:Lcom/foobnix/android/utils/ResultResponse;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;"
        }
    .end annotation
.end field

.field private onSeriesClickListener:Lcom/foobnix/android/utils/ResultResponse;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private onStarClickListener:Lcom/foobnix/android/utils/ResultResponse2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/foobnix/android/utils/ResultResponse2<",
            "Lcom/foobnix/dao2/FileMeta;",
            "Lcom/foobnix/ui2/adapter/FileMetaAdapter;",
            ">;"
        }
    .end annotation
.end field

.field private onTagClickListner:Lcom/foobnix/android/utils/ResultResponse;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public tempValue:I

.field public tempValue2:I


# direct methods
.method public static synthetic $r8$lambda$Vs1NNJQ09rfH7M7MXuS_0wJBT6I(Lcom/foobnix/ui2/adapter/FileMetaAdapter;IZLcom/foobnix/dao2/FileMeta;Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;Landroid/graphics/Bitmap;)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->lambda$onBindViewHolder$0(IZLcom/foobnix/dao2/FileMeta;Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;Landroid/graphics/Bitmap;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetclearAllStarredBooks(Lcom/foobnix/ui2/adapter/FileMetaAdapter;)Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->clearAllStarredBooks:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetclearAllStarredFolders(Lcom/foobnix/ui2/adapter/FileMetaAdapter;)Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->clearAllStarredFolders:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetonAuthorClickListener(Lcom/foobnix/ui2/adapter/FileMetaAdapter;)Lcom/foobnix/android/utils/ResultResponse;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->onAuthorClickListener:Lcom/foobnix/android/utils/ResultResponse;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetonDeleteClickListener(Lcom/foobnix/ui2/adapter/FileMetaAdapter;)Lcom/foobnix/android/utils/ResultResponse;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->onDeleteClickListener:Lcom/foobnix/android/utils/ResultResponse;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetonGridOrList(Lcom/foobnix/ui2/adapter/FileMetaAdapter;)Lcom/foobnix/android/utils/ResultResponse;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->onGridOrList:Lcom/foobnix/android/utils/ResultResponse;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetonMenuClickListener(Lcom/foobnix/ui2/adapter/FileMetaAdapter;)Lcom/foobnix/android/utils/ResultResponse;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->onMenuClickListener:Lcom/foobnix/android/utils/ResultResponse;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetonSeriesClickListener(Lcom/foobnix/ui2/adapter/FileMetaAdapter;)Lcom/foobnix/android/utils/ResultResponse;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->onSeriesClickListener:Lcom/foobnix/android/utils/ResultResponse;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetonStarClickListener(Lcom/foobnix/ui2/adapter/FileMetaAdapter;)Lcom/foobnix/android/utils/ResultResponse2;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->onStarClickListener:Lcom/foobnix/android/utils/ResultResponse2;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetonTagClickListner(Lcom/foobnix/ui2/adapter/FileMetaAdapter;)Lcom/foobnix/android/utils/ResultResponse;
    .locals 0

    iget-object p0, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->onTagClickListner:Lcom/foobnix/android/utils/ResultResponse;

    return-object p0
.end method

.method public constructor <init>()V
    .locals 1

    .line 58
    invoke-direct {p0}, Lcom/foobnix/ui2/AppRecycleAdapter;-><init>()V

    const/4 v0, 0x0

    .line 82
    iput v0, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->tempValue:I

    .line 83
    iput v0, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->tempValue2:I

    .line 85
    iput v0, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->adapterType:I

    return-void
.end method

.method static synthetic access$000(Lcom/foobnix/ui2/adapter/FileMetaAdapter;)Ljava/util/List;
    .locals 0

    .line 58
    iget-object p0, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->items:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$100(Lcom/foobnix/ui2/adapter/FileMetaAdapter;)Ljava/util/List;
    .locals 0

    .line 58
    iget-object p0, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->items:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$200(Lcom/foobnix/ui2/adapter/FileMetaAdapter;)Lcom/foobnix/android/utils/ResultResponse;
    .locals 0

    .line 58
    iget-object p0, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->onItemLongClickListener:Lcom/foobnix/android/utils/ResultResponse;

    return-object p0
.end method

.method static synthetic access$300(Lcom/foobnix/ui2/adapter/FileMetaAdapter;)Lcom/foobnix/android/utils/ResultResponse;
    .locals 0

    .line 58
    iget-object p0, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->onItemClickListener:Lcom/foobnix/android/utils/ResultResponse;

    return-object p0
.end method

.method static synthetic access$400(Lcom/foobnix/ui2/adapter/FileMetaAdapter;)Lcom/foobnix/android/utils/ResultResponse;
    .locals 0

    .line 58
    iget-object p0, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->onItemLongClickListener:Lcom/foobnix/android/utils/ResultResponse;

    return-object p0
.end method

.method static synthetic access$500(Lcom/foobnix/ui2/adapter/FileMetaAdapter;)Lcom/foobnix/android/utils/ResultResponse;
    .locals 0

    .line 58
    iget-object p0, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->onItemLongClickListener:Lcom/foobnix/android/utils/ResultResponse;

    return-object p0
.end method

.method private bindFileMetaView(Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;I)Lcom/foobnix/dao2/FileMeta;
    .locals 23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    .line 573
    iget-object v3, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->items:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-lt v2, v3, :cond_0

    .line 574
    new-instance v1, Lcom/foobnix/dao2/FileMeta;

    invoke-direct {v1}, Lcom/foobnix/dao2/FileMeta;-><init>()V

    return-object v1

    .line 576
    :cond_0
    invoke-virtual {v0, v2}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/foobnix/dao2/FileMeta;

    if-nez v2, :cond_1

    .line 579
    new-instance v1, Lcom/foobnix/dao2/FileMeta;

    invoke-direct {v1}, Lcom/foobnix/dao2/FileMeta;-><init>()V

    return-object v1

    .line 582
    :cond_1
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->title:Landroid/widget/TextView;

    invoke-static {v2}, Lcom/foobnix/android/utils/TxtUtils;->formatTitle(Lcom/foobnix/dao2/FileMeta;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 584
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->author:Landroid/widget/TextView;

    invoke-virtual {v2}, Lcom/foobnix/dao2/FileMeta;->getAuthor()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 586
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->isUiTextColor:Z

    if-eqz v3, :cond_2

    .line 587
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->author:Landroid/widget/TextView;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v4

    iget v4, v4, Lcom/foobnix/model/AppState;->uiTextColor:I

    invoke-static {v3, v4}, Lcom/foobnix/pdf/info/TintUtil;->setUITextColor(Landroid/widget/TextView;I)V

    .line 588
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->series:Landroid/widget/TextView;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v4

    iget v4, v4, Lcom/foobnix/model/AppState;->uiTextColor:I

    invoke-static {v3, v4}, Lcom/foobnix/pdf/info/TintUtil;->setUITextColor(Landroid/widget/TextView;I)V

    .line 591
    :cond_2
    invoke-virtual {v2}, Lcom/foobnix/dao2/FileMeta;->getAuthor()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x4

    const/4 v5, 0x1

    const/16 v6, 0x8

    const/4 v7, 0x0

    if-eqz v3, :cond_4

    .line 592
    iget v3, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->adapterType:I

    if-ne v3, v5, :cond_3

    .line 593
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->author:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 595
    :cond_3
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->author:Landroid/widget/TextView;

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0

    .line 598
    :cond_4
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->author:Landroid/widget/TextView;

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 601
    :goto_0
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->series:Landroid/widget/TextView;

    const-string v8, ""

    if-eqz v3, :cond_6

    iget-object v3, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->onSeriesClickListener:Lcom/foobnix/android/utils/ResultResponse;

    if-eqz v3, :cond_6

    .line 602
    invoke-virtual {v2}, Lcom/foobnix/dao2/FileMeta;->getSequence()Ljava/lang/String;

    move-result-object v3

    .line 603
    invoke-static {v3}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_5

    .line 604
    const-string v9, ","

    invoke-virtual {v3, v9, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    .line 605
    iget-object v9, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->series:Landroid/widget/TextView;

    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 606
    iget-object v9, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->series:Landroid/widget/TextView;

    invoke-virtual {v9, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 607
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->series:Landroid/widget/TextView;

    new-instance v9, Lcom/foobnix/ui2/adapter/FileMetaAdapter$9;

    invoke-direct {v9, v0, v2}, Lcom/foobnix/ui2/adapter/FileMetaAdapter$9;-><init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter;Lcom/foobnix/dao2/FileMeta;)V

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_1

    .line 617
    :cond_5
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->series:Landroid/widget/TextView;

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 618
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->series:Landroid/widget/TextView;

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 623
    :cond_6
    :goto_1
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->author:Landroid/widget/TextView;

    new-instance v9, Lcom/foobnix/ui2/adapter/FileMetaAdapter$10;

    invoke-direct {v9, v0, v2}, Lcom/foobnix/ui2/adapter/FileMetaAdapter$10;-><init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter;Lcom/foobnix/dao2/FileMeta;)V

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 634
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->tags:Landroid/widget/LinearLayout;

    if-eqz v3, :cond_9

    .line 635
    invoke-virtual {v2}, Lcom/foobnix/dao2/FileMeta;->getTag()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_8

    .line 636
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->tags:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 637
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->tags:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 638
    invoke-virtual {v2}, Lcom/foobnix/dao2/FileMeta;->getTag()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/foobnix/android/utils/StringDB;->asList(Ljava/lang/String;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_9

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 639
    new-instance v10, Landroid/widget/TextView;

    iget-object v11, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->tags:Landroid/widget/LinearLayout;

    invoke-virtual {v11}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v11

    invoke-direct {v10, v11}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 640
    sget v11, Lcom/foobnix/pdf/info/R$style;->textLink:I

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTextAppearance(I)V

    .line 641
    invoke-static {v10}, Lcom/foobnix/android/utils/TxtUtils;->bold(Landroid/widget/TextView;)V

    .line 642
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 643
    invoke-virtual {v10}, Landroid/widget/TextView;->setSingleLine()V

    const/high16 v11, 0x41400000    # 12.0f

    .line 644
    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v11, 0x10

    .line 645
    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setGravity(I)V

    .line 647
    new-instance v11, Landroid/util/TypedValue;

    invoke-direct {v11}, Landroid/util/TypedValue;-><init>()V

    .line 648
    iget-object v12, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->tags:Landroid/widget/LinearLayout;

    invoke-virtual {v12}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v12

    invoke-virtual {v12}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v12

    const v13, 0x101030e

    invoke-virtual {v12, v13, v11, v5}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 649
    iget v11, v11, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 651
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v11

    iget-boolean v11, v11, Lcom/foobnix/model/AppState;->isUiTextColor:Z

    if-eqz v11, :cond_7

    .line 652
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v11

    iget v11, v11, Lcom/foobnix/model/AppState;->uiTextColor:I

    invoke-static {v10, v11}, Lcom/foobnix/pdf/info/TintUtil;->setUITextColor(Landroid/widget/TextView;I)V

    .line 654
    :cond_7
    new-instance v11, Lcom/foobnix/ui2/adapter/FileMetaAdapter$11;

    invoke-direct {v11, v0, v9}, Lcom/foobnix/ui2/adapter/FileMetaAdapter$11;-><init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter;Ljava/lang/String;)V

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 664
    new-instance v9, Lcom/foobnix/ui2/adapter/FileMetaAdapter$12;

    invoke-direct {v9, v0, v2}, Lcom/foobnix/ui2/adapter/FileMetaAdapter$12;-><init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter;Lcom/foobnix/dao2/FileMeta;)V

    invoke-virtual {v10, v9}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 681
    iget-object v9, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->tags:Landroid/widget/LinearLayout;

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto/16 :goto_2

    .line 685
    :cond_8
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->tags:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 688
    :cond_9
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->path:Landroid/widget/TextView;

    const/4 v9, 0x3

    if-eqz v3, :cond_b

    .line 689
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->isDisplayAnnotation:Z

    if-eqz v3, :cond_a

    .line 690
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->path:Landroid/widget/TextView;

    invoke-virtual {v2}, Lcom/foobnix/dao2/FileMeta;->getAnnotation()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 691
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->path:Landroid/widget/TextView;

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 692
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->path:Landroid/widget/TextView;

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setLines(I)V

    goto :goto_3

    .line 694
    :cond_a
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->path:Landroid/widget/TextView;

    invoke-virtual {v2}, Lcom/foobnix/dao2/FileMeta;->getPathTxt()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 695
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->path:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->setSingleLine()V

    .line 699
    :cond_b
    :goto_3
    invoke-virtual {v2}, Lcom/foobnix/dao2/FileMeta;->getChild()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_c

    invoke-virtual {v2}, Lcom/foobnix/dao2/FileMeta;->getChild()Ljava/lang/String;

    move-result-object v3

    goto :goto_4

    :cond_c
    invoke-virtual {v2}, Lcom/foobnix/dao2/FileMeta;->getExt()Ljava/lang/String;

    move-result-object v3

    .line 700
    :goto_4
    iget-object v10, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->browserExt:Landroid/widget/TextView;

    invoke-virtual {v10, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 702
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->size:Landroid/widget/TextView;

    if-eqz v3, :cond_e

    .line 703
    invoke-virtual {v2}, Lcom/foobnix/dao2/FileMeta;->getPages()Ljava/lang/Integer;

    move-result-object v3

    if-eqz v3, :cond_d

    invoke-virtual {v2}, Lcom/foobnix/dao2/FileMeta;->getPages()Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-eqz v3, :cond_d

    .line 704
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->size:Landroid/widget/TextView;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Lcom/foobnix/dao2/FileMeta;->getSizeTxt()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, " ("

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v2}, Lcom/foobnix/dao2/FileMeta;->getPages()Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, ")"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_5

    .line 706
    :cond_d
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->size:Landroid/widget/TextView;

    invoke-virtual {v2}, Lcom/foobnix/dao2/FileMeta;->getSizeTxt()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 710
    :cond_e
    :goto_5
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->date:Landroid/widget/TextView;

    if-eqz v3, :cond_f

    .line 711
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->date:Landroid/widget/TextView;

    invoke-virtual {v2}, Lcom/foobnix/dao2/FileMeta;->getDateTxt()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 714
    :cond_f
    invoke-virtual {v2}, Lcom/foobnix/dao2/FileMeta;->getIsRecentProgress()Ljava/lang/Float;

    move-result-object v3

    const-wide/16 v10, 0x0

    if-nez v3, :cond_10

    move-wide v12, v10

    goto :goto_6

    :cond_10
    invoke-virtual {v2}, Lcom/foobnix/dao2/FileMeta;->getIsRecentProgress()Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Float;->floatValue()F

    move-result v3

    float-to-double v12, v3

    .line 717
    :goto_6
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->idProgressColor:Landroid/view/View;

    const-string v14, "%"

    const-wide/high16 v15, 0x4059000000000000L    # 100.0

    if-eqz v3, :cond_12

    cmpl-double v3, v12, v10

    if-lez v3, :cond_12

    .line 718
    invoke-static {v12, v13}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    move-wide/from16 v17, v10

    const-string v10, "getIsRecentProgress"

    invoke-static {v10, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 719
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->progresLayout:Landroid/view/View;

    invoke-virtual {v3, v7}, Landroid/view/View;->setVisibility(I)V

    .line 720
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->idPercentText:Landroid/widget/TextView;

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 721
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->idProgressColor:Landroid/view/View;

    sget v10, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-virtual {v3, v10}, Landroid/view/View;->setBackgroundColor(I)V

    .line 722
    iget v3, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->adapterType:I

    if-ne v3, v4, :cond_11

    const/16 v3, 0x64

    goto :goto_7

    :cond_11
    const/16 v3, 0xc8

    :goto_7
    invoke-static {v3}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v3

    .line 724
    iget-object v10, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->idProgressBg:Landroid/view/View;

    invoke-virtual {v10}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v10

    iput v3, v10, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 725
    iget-object v10, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->idProgressColor:Landroid/view/View;

    invoke-virtual {v10}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v10

    int-to-float v3, v3

    float-to-double v6, v3

    mul-double/2addr v6, v12

    invoke-static {v6, v7}, Ljava/lang/Math;->round(D)J

    move-result-wide v6

    long-to-int v3, v6

    iput v3, v10, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 726
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->idProgressColor:Landroid/view/View;

    iget-object v6, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->idProgressColor:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 727
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->idPercentText:Landroid/widget/TextView;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    mul-double v19, v12, v15

    move-wide/from16 v21, v12

    invoke-static/range {v19 .. v20}, Ljava/lang/Math;->round(D)J

    move-result-wide v11

    invoke-virtual {v6, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_8

    :cond_12
    move-wide/from16 v17, v10

    move-wide/from16 v21, v12

    .line 729
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->progresLayout:Landroid/view/View;

    if-eqz v3, :cond_13

    .line 730
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->progresLayout:Landroid/view/View;

    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    .line 731
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->idPercentText:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 734
    :cond_13
    :goto_8
    iget v3, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->adapterType:I

    const/16 v6, 0x4a

    if-ne v3, v5, :cond_15

    cmpl-double v10, v21, v17

    if-lez v10, :cond_15

    .line 735
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->idPercentText:Landroid/widget/TextView;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    mul-double v12, v21, v15

    double-to-int v8, v12

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 736
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget v3, v3, Lcom/foobnix/model/AppState;->coverBigSize:I

    if-ge v3, v6, :cond_14

    .line 737
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->browserExt:Landroid/widget/TextView;

    const/16 v8, 0x8

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_9

    .line 739
    :cond_14
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->browserExt:Landroid/widget/TextView;

    const/4 v11, 0x0

    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_9

    :cond_15
    const/4 v11, 0x0

    if-ne v3, v5, :cond_16

    .line 742
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->idPercentText:Landroid/widget/TextView;

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 743
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->browserExt:Landroid/widget/TextView;

    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setVisibility(I)V

    .line 747
    :cond_16
    :goto_9
    invoke-virtual {v2}, Lcom/foobnix/dao2/FileMeta;->getIsStar()Ljava/lang/Boolean;

    move-result-object v3

    if-eqz v3, :cond_18

    invoke-virtual {v2}, Lcom/foobnix/dao2/FileMeta;->getIsStar()Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-nez v3, :cond_17

    goto :goto_a

    .line 750
    :cond_17
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->star:Landroid/widget/ImageView;

    sget v7, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_49_star:I

    invoke-virtual {v3, v7}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_b

    .line 748
    :cond_18
    :goto_a
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->star:Landroid/widget/ImageView;

    sget v7, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_50_star_empty:I

    invoke-virtual {v3, v7}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 752
    :goto_b
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->star:Landroid/widget/ImageView;

    iget-object v7, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->parent:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    instance-of v7, v7, Lcom/foobnix/ui2/MainTabs2;

    if-eqz v7, :cond_19

    invoke-static {}, Lcom/foobnix/pdf/info/TintUtil;->getColorInDayNighth()I

    move-result v7

    goto :goto_c

    :cond_19
    invoke-static {}, Lcom/foobnix/pdf/info/TintUtil;->getColorInDayNighthBook()I

    move-result v7

    :goto_c
    invoke-static {v3, v7}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 754
    iget-object v3, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->onStarClickListener:Lcom/foobnix/android/utils/ResultResponse2;

    if-eqz v3, :cond_1b

    .line 755
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->star:Landroid/widget/ImageView;

    iget-object v7, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->c:Landroid/content/Context;

    invoke-virtual {v2}, Lcom/foobnix/dao2/FileMeta;->getIsStar()Ljava/lang/Boolean;

    move-result-object v8

    if-eqz v8, :cond_1a

    invoke-virtual {v2}, Lcom/foobnix/dao2/FileMeta;->getIsStar()Ljava/lang/Boolean;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    if-eqz v8, :cond_1a

    sget v8, Lcom/foobnix/pdf/info/R$string;->remove_from_favorites:I

    goto :goto_d

    :cond_1a
    sget v8, Lcom/foobnix/pdf/info/R$string;->add_to_favorites:I

    :goto_d
    invoke-virtual {v7, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 756
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->star:Landroid/widget/ImageView;

    new-instance v7, Lcom/foobnix/ui2/adapter/FileMetaAdapter$13;

    invoke-direct {v7, v0, v2}, Lcom/foobnix/ui2/adapter/FileMetaAdapter$13;-><init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter;Lcom/foobnix/dao2/FileMeta;)V

    invoke-virtual {v3, v7}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 764
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->star:Landroid/widget/ImageView;

    new-instance v7, Lcom/foobnix/ui2/adapter/FileMetaAdapter$14;

    invoke-direct {v7, v0, v2}, Lcom/foobnix/ui2/adapter/FileMetaAdapter$14;-><init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter;Lcom/foobnix/dao2/FileMeta;)V

    invoke-virtual {v3, v7}, Landroid/widget/ImageView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 779
    :cond_1b
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->star:Landroid/widget/ImageView;

    invoke-virtual {v2}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/foobnix/pdf/info/ExtUtils;->isExteralSD(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_1c

    const/16 v7, 0x8

    goto :goto_e

    :cond_1c
    const/4 v7, 0x0

    :goto_e
    invoke-virtual {v3, v7}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 781
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->signIcon:Landroid/widget/ImageView;

    if-eqz v3, :cond_1e

    .line 782
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->signIcon:Landroid/widget/ImageView;

    new-instance v7, Lcom/foobnix/ui2/adapter/FileMetaAdapter$15;

    invoke-direct {v7, v0, v2, v1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter$15;-><init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter;Lcom/foobnix/dao2/FileMeta;Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;)V

    invoke-virtual {v3, v7}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 795
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->signIcon:Landroid/widget/ImageView;

    invoke-virtual {v2}, Lcom/foobnix/dao2/FileMeta;->getTag()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_1d

    sget v7, Lcom/foobnix/pdf/info/TintUtil;->COLOR_TINT_GRAY:I

    goto :goto_f

    :cond_1d
    sget v7, Lcom/foobnix/pdf/info/TintUtil;->color:I

    :goto_f
    invoke-static {v3, v7}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 798
    :cond_1e
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->parent:Landroid/view/View;

    invoke-virtual {v0, v3, v2}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->bindItemClickAndLongClickListeners(Landroid/view/View;Ljava/lang/Object;)V

    .line 800
    iget v3, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->adapterType:I

    const v7, 0x3fb33333    # 1.4f

    const/4 v8, -0x2

    const/4 v10, 0x2

    if-eq v3, v5, :cond_21

    if-ne v3, v9, :cond_1f

    goto :goto_10

    .line 827
    :cond_1f
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->path:Landroid/widget/TextView;

    const/4 v11, 0x0

    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setVisibility(I)V

    .line 828
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->size:Landroid/widget/TextView;

    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setVisibility(I)V

    .line 830
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->imageParent:Landroid/view/View;

    invoke-static {v3}, Lcom/foobnix/pdf/info/IMG;->updateImageSizeSmall(Landroid/view/View;)Landroid/view/ViewGroup$LayoutParams;

    .line 832
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->image:Landroid/widget/ImageView;

    invoke-virtual {v3}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    .line 834
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v12

    iget-boolean v12, v12, Lcom/foobnix/model/AppState;->isCropBookCovers:Z

    if-eqz v12, :cond_20

    .line 835
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v8

    iget v8, v8, Lcom/foobnix/model/AppState;->coverSmallSize:I

    invoke-static {v8}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v8

    iput v8, v3, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 836
    iget v8, v3, Landroid/view/ViewGroup$LayoutParams;->width:I

    int-to-float v8, v8

    mul-float/2addr v8, v7

    float-to-int v7, v8

    iput v7, v3, Landroid/view/ViewGroup$LayoutParams;->height:I

    goto :goto_12

    .line 839
    :cond_20
    iput v8, v3, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 840
    iput v8, v3, Landroid/view/ViewGroup$LayoutParams;->height:I

    goto :goto_12

    .line 801
    :cond_21
    :goto_10
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->path:Landroid/widget/TextView;

    if-eqz v3, :cond_22

    .line 802
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->path:Landroid/widget/TextView;

    const/16 v12, 0x8

    invoke-virtual {v3, v12}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_11

    :cond_22
    const/16 v12, 0x8

    .line 804
    :goto_11
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->size:Landroid/widget/TextView;

    if-eqz v3, :cond_23

    .line 805
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->size:Landroid/widget/TextView;

    invoke-virtual {v3, v12}, Landroid/widget/TextView;->setVisibility(I)V

    .line 808
    :cond_23
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget v3, v3, Lcom/foobnix/model/AppState;->coverBigSize:I

    .line 809
    iget v12, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->tempValue:I

    if-ne v12, v10, :cond_24

    .line 810
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget v3, v3, Lcom/foobnix/model/AppState;->coverSmallSize:I

    const/16 v12, 0x50

    invoke-static {v12, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 813
    :cond_24
    iget-object v12, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->imageParent:Landroid/view/View;

    invoke-static {v12, v3}, Lcom/foobnix/pdf/info/IMG;->updateImageSizeBig(Landroid/view/View;I)V

    .line 815
    iget-object v12, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->image:Landroid/widget/ImageView;

    invoke-virtual {v12}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v12

    .line 818
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v13

    iget-boolean v13, v13, Lcom/foobnix/model/AppState;->isCropBookCovers:Z

    if-eqz v13, :cond_25

    .line 819
    invoke-static {v3}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v3

    iput v3, v12, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 820
    iget v3, v12, Landroid/view/ViewGroup$LayoutParams;->width:I

    int-to-float v3, v3

    mul-float/2addr v3, v7

    float-to-int v3, v3

    iput v3, v12, Landroid/view/ViewGroup$LayoutParams;->height:I

    goto :goto_12

    .line 822
    :cond_25
    iput v8, v12, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 823
    iput v8, v12, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 844
    :goto_12
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->date:Landroid/widget/TextView;

    if-eqz v3, :cond_26

    .line 845
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->date:Landroid/widget/TextView;

    const/4 v11, 0x0

    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setVisibility(I)V

    .line 846
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->size:Landroid/widget/TextView;

    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setVisibility(I)V

    .line 847
    iget v3, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->adapterType:I

    if-ne v3, v4, :cond_26

    .line 848
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->date:Landroid/widget/TextView;

    const/16 v8, 0x8

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setVisibility(I)V

    .line 849
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->size:Landroid/widget/TextView;

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setVisibility(I)V

    .line 853
    :cond_26
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->isBorderAndShadow:Z

    if-nez v3, :cond_27

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->isCropBookCovers:Z

    if-nez v3, :cond_28

    .line 854
    :cond_27
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->imageParent:Landroid/view/View;

    const/4 v11, 0x0

    invoke-virtual {v3, v11}, Landroid/view/View;->setBackgroundColor(I)V

    .line 860
    :cond_28
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->isCropBookCovers:Z

    if-eqz v3, :cond_29

    .line 861
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->image:Landroid/widget/ImageView;

    sget-object v7, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v3, v7}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    goto :goto_13

    .line 863
    :cond_29
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->image:Landroid/widget/ImageView;

    sget-object v7, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v3, v7}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 866
    :goto_13
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->layoutBootom:Landroid/view/View;

    if-eqz v3, :cond_2b

    .line 867
    iget v3, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->adapterType:I

    if-ne v3, v9, :cond_2a

    .line 868
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->layoutBootom:Landroid/view/View;

    const/16 v8, 0x8

    invoke-virtual {v3, v8}, Landroid/view/View;->setVisibility(I)V

    .line 869
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->infoLayout:Landroid/view/View;

    invoke-virtual {v3, v8}, Landroid/view/View;->setVisibility(I)V

    goto :goto_14

    .line 871
    :cond_2a
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->layoutBootom:Landroid/view/View;

    const/4 v11, 0x0

    invoke-virtual {v3, v11}, Landroid/view/View;->setVisibility(I)V

    .line 872
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->infoLayout:Landroid/view/View;

    invoke-virtual {v3, v11}, Landroid/view/View;->setVisibility(I)V

    goto :goto_15

    :cond_2b
    :goto_14
    const/4 v11, 0x0

    .line 876
    :goto_15
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->authorParent:Landroid/view/View;

    invoke-virtual {v3, v11}, Landroid/view/View;->setVisibility(I)V

    .line 878
    iget v3, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->adapterType:I

    if-eqz v3, :cond_2c

    if-ne v3, v4, :cond_2e

    .line 879
    :cond_2c
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget v3, v3, Lcom/foobnix/model/AppState;->coverSmallSize:I

    if-lt v3, v6, :cond_2d

    .line 880
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->title:Landroid/widget/TextView;

    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 881
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->title:Landroid/widget/TextView;

    invoke-virtual {v3, v10}, Landroid/widget/TextView;->setLines(I)V

    .line 882
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->path:Landroid/widget/TextView;

    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setVisibility(I)V

    .line 883
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->title:Landroid/widget/TextView;

    const/high16 v6, 0x41800000    # 16.0f

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextSize(F)V

    goto :goto_16

    .line 885
    :cond_2d
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->title:Landroid/widget/TextView;

    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 886
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->title:Landroid/widget/TextView;

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setLines(I)V

    .line 887
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->title:Landroid/widget/TextView;

    const/high16 v6, 0x41600000    # 14.0f

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 889
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->path:Landroid/widget/TextView;

    const/16 v8, 0x8

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setVisibility(I)V

    .line 890
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->infoLayout:Landroid/view/View;

    invoke-virtual {v3, v11}, Landroid/view/View;->setVisibility(I)V

    .line 895
    :cond_2e
    :goto_16
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->menu:Landroid/widget/ImageView;

    iget-object v6, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->parent:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    instance-of v6, v6, Lcom/foobnix/ui2/MainTabs2;

    if-eqz v6, :cond_2f

    invoke-static {}, Lcom/foobnix/pdf/info/TintUtil;->getColorInDayNighth()I

    move-result v6

    goto :goto_17

    :cond_2f
    invoke-static {}, Lcom/foobnix/pdf/info/TintUtil;->getColorInDayNighthBook()I

    move-result v6

    :goto_17
    invoke-static {v3, v6}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 897
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->remove:Landroid/view/View;

    if-eqz v3, :cond_30

    .line 898
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->remove:Landroid/view/View;

    new-instance v6, Lcom/foobnix/ui2/adapter/FileMetaAdapter$16;

    invoke-direct {v6, v0, v2}, Lcom/foobnix/ui2/adapter/FileMetaAdapter$16;-><init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter;Lcom/foobnix/dao2/FileMeta;)V

    invoke-virtual {v3, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 906
    iget-object v3, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->onDeleteClickListener:Lcom/foobnix/android/utils/ResultResponse;

    if-nez v3, :cond_30

    .line 907
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->remove:Landroid/view/View;

    const/16 v8, 0x8

    invoke-virtual {v3, v8}, Landroid/view/View;->setVisibility(I)V

    .line 911
    :cond_30
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->menu:Landroid/widget/ImageView;

    new-instance v6, Lcom/foobnix/ui2/adapter/FileMetaAdapter$17;

    invoke-direct {v6, v0, v2}, Lcom/foobnix/ui2/adapter/FileMetaAdapter$17;-><init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter;Lcom/foobnix/dao2/FileMeta;)V

    invoke-virtual {v3, v6}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 921
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->parent:Landroid/view/View;

    new-instance v6, Lcom/foobnix/ui2/adapter/FileMetaAdapter$18;

    invoke-direct {v6, v0, v2}, Lcom/foobnix/ui2/adapter/FileMetaAdapter$18;-><init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter;Lcom/foobnix/dao2/FileMeta;)V

    invoke-virtual {v3, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 928
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->parent:Landroid/view/View;

    new-instance v6, Lcom/foobnix/ui2/adapter/FileMetaAdapter$19;

    invoke-direct {v6, v0, v2}, Lcom/foobnix/ui2/adapter/FileMetaAdapter$19;-><init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter;Lcom/foobnix/dao2/FileMeta;)V

    invoke-virtual {v3, v6}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 938
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->isBorderAndShadow:Z

    if-nez v3, :cond_31

    .line 939
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->parent:Landroid/view/View;

    const/4 v11, 0x0

    invoke-virtual {v3, v11}, Landroid/view/View;->setBackgroundColor(I)V

    .line 941
    :cond_31
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget v3, v3, Lcom/foobnix/model/AppState;->appTheme:I

    if-ne v3, v10, :cond_32

    iget v3, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->tempValue2:I

    if-eq v3, v5, :cond_32

    .line 942
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->parent:Landroid/view/View;

    const/high16 v6, -0x1000000

    invoke-virtual {v3, v6}, Landroid/view/View;->setBackgroundColor(I)V

    .line 945
    :cond_32
    iget v3, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->tempValue:I

    if-ne v3, v9, :cond_34

    .line 946
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->menu:Landroid/widget/ImageView;

    const/16 v8, 0x8

    invoke-virtual {v3, v8}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 947
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->star:Landroid/widget/ImageView;

    invoke-virtual {v3, v8}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 948
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->tags:Landroid/widget/LinearLayout;

    if-eqz v3, :cond_33

    .line 949
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->tags:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 951
    :cond_33
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->title:Landroid/widget/TextView;

    invoke-static {v2}, Lcom/foobnix/android/utils/TxtUtils;->formatTitle(Lcom/foobnix/dao2/FileMeta;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 954
    :cond_34
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->isShowOnlyOriginalFileNames:Z

    if-eqz v3, :cond_36

    .line 955
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->path:Landroid/widget/TextView;

    if-eqz v3, :cond_35

    .line 956
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->path:Landroid/widget/TextView;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 958
    :cond_35
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->author:Landroid/widget/TextView;

    const/16 v8, 0x8

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setVisibility(I)V

    .line 959
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->series:Landroid/widget/TextView;

    if-eqz v3, :cond_37

    .line 960
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->series:Landroid/widget/TextView;

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_18

    :cond_36
    const/16 v8, 0x8

    .line 964
    :cond_37
    :goto_18
    new-array v3, v8, [Landroid/view/View;

    iget-object v6, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->title:Landroid/widget/TextView;

    const/4 v11, 0x0

    aput-object v6, v3, v11

    iget-object v6, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->author:Landroid/widget/TextView;

    aput-object v6, v3, v5

    iget-object v6, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->path:Landroid/widget/TextView;

    aput-object v6, v3, v10

    iget-object v6, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->browserExt:Landroid/widget/TextView;

    aput-object v6, v3, v9

    iget-object v6, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->size:Landroid/widget/TextView;

    aput-object v6, v3, v4

    const/4 v4, 0x5

    iget-object v6, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->date:Landroid/widget/TextView;

    aput-object v6, v3, v4

    const/4 v4, 0x6

    iget-object v6, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->series:Landroid/widget/TextView;

    aput-object v6, v3, v4

    const/4 v4, 0x7

    iget-object v6, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->idPercentText:Landroid/widget/TextView;

    aput-object v6, v3, v4

    invoke-static {v3}, Lcom/foobnix/android/utils/TxtUtils;->setInkTextView([Landroid/view/View;)V

    .line 966
    new-array v3, v10, [Landroid/view/View;

    iget-object v4, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->star:Landroid/widget/ImageView;

    const/4 v11, 0x0

    aput-object v4, v3, v11

    iget-object v1, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->menu:Landroid/widget/ImageView;

    aput-object v1, v3, v5

    invoke-static {v3}, Lcom/foobnix/android/utils/Apps;->accessibilityButtonSize([Landroid/view/View;)V

    return-object v2
.end method

.method private synthetic lambda$onBindViewHolder$0(IZLcom/foobnix/dao2/FileMeta;Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 235
    :try_start_0
    iget-object p5, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->items:Ljava/util/List;

    invoke-interface {p5}, Ljava/util/List;->size()I

    move-result p5

    if-ge p1, p5, :cond_0

    if-eqz p2, :cond_0

    .line 236
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object p2

    invoke-virtual {p3}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Lcom/foobnix/ui2/AppDB;->load(Ljava/lang/String;)Lcom/foobnix/dao2/FileMeta;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 239
    iget-object p3, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->items:Ljava/util/List;

    invoke-interface {p3, p1, p2}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 240
    invoke-direct {p0, p4, p1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->bindFileMetaView(Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;I)Lcom/foobnix/dao2/FileMeta;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    move-exception p1

    const/4 p2, 0x0

    .line 244
    new-array p2, p2, [Ljava/lang/Object;

    invoke-static {p1, p2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public getItemViewType(I)I
    .locals 1

    .line 978
    invoke-virtual {p0, p1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/foobnix/dao2/FileMeta;

    const/4 v0, 0x2

    if-nez p1, :cond_0

    return v0

    .line 982
    :cond_0
    invoke-virtual {p1}, Lcom/foobnix/dao2/FileMeta;->getCusType()Ljava/lang/Integer;

    move-result-object p1

    if-nez p1, :cond_1

    return v0

    .line 986
    :cond_1
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method public getSectionText(I)Ljava/lang/String;
    .locals 2

    .line 973
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 16

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move/from16 v2, p2

    .line 173
    invoke-virtual {v1, v2}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lcom/foobnix/dao2/FileMeta;

    .line 176
    instance-of v3, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsTitleViewHolder;

    if-eqz v3, :cond_3

    .line 177
    move-object v3, v0

    check-cast v3, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsTitleViewHolder;

    .line 178
    iget-object v5, v3, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsTitleViewHolder;->clearAllFolders:Landroid/widget/TextView;

    if-eqz v5, :cond_0

    .line 179
    iget-object v5, v3, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsTitleViewHolder;->clearAllFolders:Landroid/widget/TextView;

    invoke-static {v5}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object v5

    new-instance v6, Lcom/foobnix/ui2/adapter/FileMetaAdapter$1;

    invoke-direct {v6, v1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter$1;-><init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter;)V

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 188
    :cond_0
    iget-object v5, v3, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsTitleViewHolder;->clearAllBooks:Landroid/widget/TextView;

    if-eqz v5, :cond_1

    .line 189
    iget-object v5, v3, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsTitleViewHolder;->clearAllBooks:Landroid/widget/TextView;

    invoke-static {v5}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object v5

    new-instance v6, Lcom/foobnix/ui2/adapter/FileMetaAdapter$2;

    invoke-direct {v6, v1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter$2;-><init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter;)V

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 198
    :cond_1
    iget-object v5, v3, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsTitleViewHolder;->onGridList:Landroid/widget/ImageView;

    if-eqz v5, :cond_2

    .line 199
    iget-object v5, v3, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsTitleViewHolder;->onGridList:Landroid/widget/ImageView;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v6

    iget v6, v6, Lcom/foobnix/model/AppState;->starsMode:I

    invoke-static {v5, v6}, Lcom/foobnix/pdf/info/wrapper/PopupHelper;->updateGridOrListIcon(Landroid/widget/ImageView;I)V

    .line 200
    iget-object v5, v3, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsTitleViewHolder;->onGridList:Landroid/widget/ImageView;

    new-instance v6, Lcom/foobnix/ui2/adapter/FileMetaAdapter$3;

    invoke-direct {v6, v1, v3}, Lcom/foobnix/ui2/adapter/FileMetaAdapter$3;-><init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter;Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsTitleViewHolder;)V

    invoke-virtual {v5, v6}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 209
    :cond_2
    iget-object v3, v3, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsTitleViewHolder;->parent:Landroid/view/View;

    sget v5, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-static {v3, v5}, Lcom/foobnix/pdf/info/TintUtil;->setBackgroundFillColor(Landroid/view/View;I)V

    .line 211
    :cond_3
    instance-of v3, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;

    const/4 v5, 0x3

    const-string v6, " "

    const/4 v7, 0x1

    const/16 v8, 0x8

    const/4 v9, 0x0

    if-eqz v3, :cond_6

    .line 213
    check-cast v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;

    .line 215
    iget-object v3, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->parent:Landroid/view/View;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    sget v11, Lcom/foobnix/pdf/info/R$string;->book:I

    invoke-virtual {v0, v11}, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->getString(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getAuthor()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getTitle()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getExt()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 217
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->isShowImages:Z

    if-nez v3, :cond_4

    iget v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->adapterType:I

    if-ne v3, v5, :cond_4

    .line 218
    iput v7, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->adapterType:I

    .line 221
    :cond_4
    iget-object v3, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->items:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/foobnix/dao2/FileMeta;

    invoke-virtual {v3}, Lcom/foobnix/dao2/FileMeta;->getTitle()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v5, "bindFileMetaView-1"

    invoke-static {v5, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 222
    invoke-direct {v1, v0, v2}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->bindFileMetaView(Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;I)Lcom/foobnix/dao2/FileMeta;

    .line 224
    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getPathTxt()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v3

    .line 232
    iget-object v5, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->image:Landroid/widget/ImageView;

    invoke-virtual {v5}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v7

    move-object v5, v0

    new-instance v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$$ExternalSyntheticLambda0;

    invoke-direct/range {v0 .. v5}, Lcom/foobnix/ui2/adapter/FileMetaAdapter$$ExternalSyntheticLambda0;-><init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter;IZLcom/foobnix/dao2/FileMeta;Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;)V

    invoke-static {v6, v7, v0}, Lcom/foobnix/pdf/info/IMG;->getCoverPageWithEffect(Landroid/content/Context;Ljava/lang/String;Lcom/foobnix/pdf/info/IMG$ResourceReady;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v0

    iget-object v2, v5, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->image:Landroid/widget/ImageView;

    .line 247
    invoke-virtual {v0, v2}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    .line 249
    iget-object v0, v5, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->imageParent:Landroid/view/View;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/model/AppState;->isShowImages:Z

    if-eqz v2, :cond_5

    move v8, v9

    :cond_5
    invoke-virtual {v0, v8}, Landroid/view/View;->setVisibility(I)V

    .line 251
    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 252
    iget-object v2, v5, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->cloudImage:Landroid/widget/ImageView;

    invoke-static {v2, v0}, Lcom/foobnix/pdf/info/Clouds;->showHideCloudImage(Landroid/widget/ImageView;Ljava/lang/String;)Z

    return-void

    .line 254
    :cond_6
    instance-of v3, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$TagViewHolder;

    const/high16 v10, -0x1000000

    const/4 v11, 0x2

    if-eqz v3, :cond_7

    .line 255
    check-cast v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$TagViewHolder;

    .line 256
    iget-object v2, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$TagViewHolder;->title:Landroid/widget/TextView;

    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getPathTxt()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 257
    iget-object v2, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$TagViewHolder;->image:Landroid/widget/ImageView;

    invoke-static {v2}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;)Landroid/widget/ImageView;

    .line 258
    iget-object v2, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$TagViewHolder;->parent:Landroid/view/View;

    invoke-virtual {v1, v2, v4}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->bindItemClickAndLongClickListeners(Landroid/view/View;Ljava/lang/Object;)V

    .line 260
    new-array v2, v7, [Landroid/view/View;

    iget-object v3, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$TagViewHolder;->title:Landroid/widget/TextView;

    aput-object v3, v2, v9

    invoke-static {v2}, Lcom/foobnix/android/utils/TxtUtils;->setInkTextView([Landroid/view/View;)V

    .line 262
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget v2, v2, Lcom/foobnix/model/AppState;->appTheme:I

    if-ne v2, v11, :cond_1e

    iget v2, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->tempValue2:I

    if-eq v2, v7, :cond_1e

    .line 263
    iget-object v0, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$TagViewHolder;->parent:Landroid/view/View;

    invoke-virtual {v0, v10}, Landroid/view/View;->setBackgroundColor(I)V

    return-void

    .line 267
    :cond_7
    instance-of v3, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$NameDividerViewHolder;

    if-eqz v3, :cond_8

    .line 268
    check-cast v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$NameDividerViewHolder;

    .line 269
    iget-object v0, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$NameDividerViewHolder;->title:Landroid/widget/TextView;

    invoke-static {v4}, Lcom/foobnix/android/utils/TxtUtils;->formatTitle(Lcom/foobnix/dao2/FileMeta;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 272
    :cond_8
    instance-of v3, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;

    const-string v12, ""

    const-string v13, ")"

    if-eqz v3, :cond_1a

    .line 273
    check-cast v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;

    .line 274
    iget-object v3, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->parent:Landroid/view/View;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    sget v15, Lcom/foobnix/pdf/info/R$string;->folder:I

    invoke-virtual {v0, v15}, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->getString(I)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getTitle()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 276
    iget-object v3, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->play:Landroid/widget/TextView;

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setVisibility(I)V

    .line 277
    iget-object v3, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->title:Landroid/widget/TextView;

    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getPathTxt()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 278
    iget-object v3, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->path:Landroid/widget/TextView;

    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 280
    iget-object v3, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->starIcon:Landroid/widget/ImageView;

    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/foobnix/pdf/info/ExtUtils;->isExteralSD(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_9

    move v6, v8

    goto :goto_0

    :cond_9
    move v6, v9

    :goto_0
    invoke-virtual {v3, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 282
    iget-object v3, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->imageCloud:Landroid/widget/ImageView;

    invoke-virtual {v3, v8}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 291
    iget-object v3, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->parent:Landroid/view/View;

    invoke-virtual {v1, v3, v4}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->bindItemClickAndLongClickListeners(Landroid/view/View;Ljava/lang/Object;)V

    .line 293
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->isBorderAndShadow:Z

    if-nez v3, :cond_a

    .line 294
    iget-object v3, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->parent:Landroid/view/View;

    invoke-virtual {v3, v9}, Landroid/view/View;->setBackgroundColor(I)V

    .line 297
    :cond_a
    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getIsStar()Ljava/lang/Boolean;

    move-result-object v3

    if-eqz v3, :cond_b

    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getIsStar()Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_b

    .line 298
    iget-object v3, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->starIcon:Landroid/widget/ImageView;

    sget v6, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_49_star:I

    invoke-virtual {v3, v6}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_1

    .line 300
    :cond_b
    iget-object v3, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->starIcon:Landroid/widget/ImageView;

    sget v6, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_50_star_empty:I

    invoke-virtual {v3, v6}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 303
    :goto_1
    iget-object v3, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->image:Landroid/widget/ImageView;

    invoke-static {v3}, Lcom/foobnix/pdf/info/TintUtil;->setNoTintImage(Landroid/widget/ImageView;)Landroid/widget/ImageView;

    .line 305
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->isFolderPreview:Z

    if-eqz v3, :cond_c

    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getFilesCount()Ljava/lang/Integer;

    move-result-object v3

    if-eqz v3, :cond_c

    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getFilesCount()Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-lez v3, :cond_c

    .line 306
    iget-object v3, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->count:Landroid/widget/TextView;

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 308
    iget-object v3, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->count:Landroid/widget/TextView;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getFilesCount()Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 309
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->isHideReadBook:Z

    if-eqz v3, :cond_d

    .line 310
    iget-object v3, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->count:Landroid/widget/TextView;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getFilesCount()Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v12, "/"

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getReadCount()Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 313
    :cond_c
    iget-object v3, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->count:Landroid/widget/TextView;

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setVisibility(I)V

    .line 316
    :cond_d
    :goto_2
    new-instance v3, Ljava/io/File;

    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v6

    const-string v12, "Fonts"

    invoke-direct {v3, v6, v12}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_e

    .line 317
    iget-object v2, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->image:Landroid/widget/ImageView;

    iget-object v3, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->image:Landroid/widget/ImageView;

    invoke-virtual {v3}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/foobnix/android/utils/Apps;->getApplicationImage(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_4

    .line 319
    :cond_e
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->isFolderPreview:Z

    if-eqz v3, :cond_f

    .line 320
    iget-object v3, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->image:Landroid/widget/ImageView;

    invoke-static {v3}, Lcom/foobnix/pdf/info/IMG;->updateImageSizeSmallDir(Landroid/view/View;)Landroid/view/ViewGroup$LayoutParams;

    .line 321
    iget-object v3, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->image:Landroid/widget/ImageView;

    invoke-virtual {v3}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v6

    new-instance v12, Lcom/foobnix/ui2/adapter/FileMetaAdapter$4;

    invoke-direct {v12, v1, v4, v2, v0}, Lcom/foobnix/ui2/adapter/FileMetaAdapter$4;-><init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter;Lcom/foobnix/dao2/FileMeta;ILcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;)V

    invoke-static {v3, v6, v12}, Lcom/foobnix/pdf/info/IMG;->getCoverPageWithEffect(Landroid/content/Context;Ljava/lang/String;Lcom/foobnix/pdf/info/IMG$ResourceReady;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v2

    iget-object v3, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->image:Landroid/widget/ImageView;

    .line 345
    invoke-virtual {v2, v3}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    goto :goto_4

    .line 347
    :cond_f
    iget-object v2, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->image:Landroid/widget/ImageView;

    sget v3, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_145_folder_open:I

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 348
    iget-object v2, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->image:Landroid/widget/ImageView;

    iget-object v3, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->image:Landroid/widget/ImageView;

    invoke-virtual {v3}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v3

    instance-of v3, v3, Lcom/foobnix/ui2/MainTabs2;

    if-eqz v3, :cond_10

    invoke-static {}, Lcom/foobnix/pdf/info/TintUtil;->getColorInDayNighth()I

    move-result v3

    goto :goto_3

    :cond_10
    invoke-static {}, Lcom/foobnix/pdf/info/TintUtil;->getColorInDayNighthBook()I

    move-result v3

    :goto_3
    invoke-static {v2, v3}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 353
    :goto_4
    iget-object v2, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->starIcon:Landroid/widget/ImageView;

    iget-object v3, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->starIcon:Landroid/widget/ImageView;

    invoke-virtual {v3}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v3

    instance-of v3, v3, Lcom/foobnix/ui2/MainTabs2;

    if-eqz v3, :cond_11

    invoke-static {}, Lcom/foobnix/pdf/info/TintUtil;->getColorInDayNighth()I

    move-result v3

    goto :goto_5

    :cond_11
    invoke-static {}, Lcom/foobnix/pdf/info/TintUtil;->getColorInDayNighthBook()I

    move-result v3

    :goto_5
    invoke-static {v2, v3}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 356
    iget-object v2, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->onStarClickListener:Lcom/foobnix/android/utils/ResultResponse2;

    if-eqz v2, :cond_12

    .line 357
    iget-object v2, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->starIcon:Landroid/widget/ImageView;

    new-instance v3, Lcom/foobnix/ui2/adapter/FileMetaAdapter$5;

    invoke-direct {v3, v1, v4}, Lcom/foobnix/ui2/adapter/FileMetaAdapter$5;-><init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter;Lcom/foobnix/dao2/FileMeta;)V

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 366
    :cond_12
    iget v2, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->adapterType:I

    if-eq v2, v7, :cond_15

    if-ne v2, v5, :cond_13

    goto :goto_6

    .line 371
    :cond_13
    iget v2, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->tempValue:I

    if-ne v2, v7, :cond_14

    .line 372
    iget-object v2, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->path:Landroid/widget/TextView;

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_7

    .line 374
    :cond_14
    iget-object v2, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->path:Landroid/widget/TextView;

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_7

    .line 368
    :cond_15
    :goto_6
    iget-object v2, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->path:Landroid/widget/TextView;

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setVisibility(I)V

    .line 378
    :goto_7
    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getCusType()Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_18

    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getCusType()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/16 v3, 0xb

    if-ne v2, v3, :cond_18

    .line 379
    iget-object v2, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->image:Landroid/widget/ImageView;

    sget v3, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_160_playlist:I

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 380
    iget-object v2, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->starIcon:Landroid/widget/ImageView;

    invoke-virtual {v2, v8}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 381
    iget-object v2, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->path:Landroid/widget/TextView;

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setVisibility(I)V

    .line 382
    iget-object v2, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->play:Landroid/widget/TextView;

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 383
    iget-object v2, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->count:Landroid/widget/TextView;

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 385
    iget-object v2, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->play:Landroid/widget/TextView;

    iget-object v3, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->play:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v3, v6}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 386
    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getPathTxt()Ljava/lang/String;

    move-result-object v2

    const-string v3, "("

    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    .line 387
    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getPathTxt()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v13}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    if-lez v2, :cond_16

    if-le v3, v2, :cond_16

    .line 390
    iget-object v6, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->count:Landroid/widget/TextView;

    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getPathTxt()Ljava/lang/String;

    move-result-object v12

    add-int/lit8 v13, v2, 0x1

    invoke-virtual {v12, v13, v3}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 391
    iget-object v3, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->title:Landroid/widget/TextView;

    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getPathTxt()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v9, v2}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 392
    iget-object v2, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->count:Landroid/widget/TextView;

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_8

    .line 394
    :cond_16
    iget-object v2, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->count:Landroid/widget/TextView;

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setVisibility(I)V

    .line 397
    :goto_8
    iget-object v2, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->play:Landroid/widget/TextView;

    invoke-static {v2}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 399
    iget-object v2, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->play:Landroid/widget/TextView;

    new-instance v3, Lcom/foobnix/ui2/adapter/FileMetaAdapter$6;

    invoke-direct {v3, v1, v4}, Lcom/foobnix/ui2/adapter/FileMetaAdapter$6;-><init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter;Lcom/foobnix/dao2/FileMeta;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 406
    iget v2, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->tempValue:I

    if-eq v11, v2, :cond_17

    new-instance v2, Ljava/io/File;

    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v12, 0x0

    cmp-long v2, v2, v12

    if-nez v2, :cond_18

    .line 407
    :cond_17
    iget-object v2, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->play:Landroid/widget/TextView;

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setVisibility(I)V

    .line 411
    :cond_18
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget v2, v2, Lcom/foobnix/model/AppState;->appTheme:I

    if-ne v2, v11, :cond_19

    iget v2, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->tempValue2:I

    if-eq v2, v7, :cond_19

    .line 412
    iget-object v2, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->parent:Landroid/view/View;

    invoke-virtual {v2, v10}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_19
    const/4 v2, 0x4

    .line 415
    new-array v2, v2, [Landroid/view/View;

    iget-object v3, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->title:Landroid/widget/TextView;

    aput-object v3, v2, v9

    iget-object v3, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->path:Landroid/widget/TextView;

    aput-object v3, v2, v7

    iget-object v3, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->play:Landroid/widget/TextView;

    aput-object v3, v2, v11

    iget-object v0, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;->count:Landroid/widget/TextView;

    aput-object v0, v2, v5

    invoke-static {v2}, Lcom/foobnix/android/utils/TxtUtils;->setInkTextView([Landroid/view/View;)V

    return-void

    .line 417
    :cond_1a
    instance-of v2, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;

    if-eqz v2, :cond_1d

    .line 418
    move-object v3, v0

    check-cast v3, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;

    .line 419
    new-instance v4, Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-direct {v4}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;-><init>()V

    .line 420
    iget-object v0, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->onItemClickListener:Lcom/foobnix/android/utils/ResultResponse;

    invoke-virtual {v4, v0}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->setOnItemClickListener(Lcom/foobnix/android/utils/ResultResponse;)V

    .line 421
    iget-object v0, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->onItemLongClickListener:Lcom/foobnix/android/utils/ResultResponse;

    invoke-virtual {v4, v0}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->setOnItemLongClickListener(Lcom/foobnix/android/utils/ResultResponse;)V

    .line 423
    iget-object v0, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->onMenuClickListener:Lcom/foobnix/android/utils/ResultResponse;

    invoke-virtual {v4, v0}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->setOnMenuClickListener(Lcom/foobnix/android/utils/ResultResponse;)V

    .line 424
    iget-object v0, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->onStarClickListener:Lcom/foobnix/android/utils/ResultResponse2;

    invoke-virtual {v4, v0}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->setOnStarClickListener(Lcom/foobnix/android/utils/ResultResponse2;)V

    .line 426
    iget-object v0, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->onAuthorClickListener:Lcom/foobnix/android/utils/ResultResponse;

    invoke-virtual {v4, v0}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->setOnAuthorClickListener(Lcom/foobnix/android/utils/ResultResponse;)V

    .line 427
    iget-object v0, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->onSeriesClickListener:Lcom/foobnix/android/utils/ResultResponse;

    invoke-virtual {v4, v0}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->setOnSeriesClickListener(Lcom/foobnix/android/utils/ResultResponse;)V

    .line 429
    invoke-virtual {v4, v7}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->setAdapterType(I)V

    .line 430
    iput v11, v4, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->tempValue:I

    .line 431
    iget v0, v1, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->tempValue2:I

    iput v0, v4, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->tempValue2:I

    .line 432
    iget-object v0, v3, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, v4}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 434
    invoke-virtual {v4}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->getItemsList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 436
    iget-object v0, v3, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;->panelRecent:Landroid/view/View;

    sget v2, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-static {v0, v2}, Lcom/foobnix/pdf/info/TintUtil;->setBackgroundFillColor(Landroid/view/View;I)V

    .line 437
    iget-object v0, v3, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;->panelStars:Landroid/view/View;

    sget v2, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-static {v0, v2}, Lcom/foobnix/pdf/info/TintUtil;->setBackgroundFillColor(Landroid/view/View;I)V

    .line 439
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object v0

    invoke-virtual {v0, v9}, Lcom/foobnix/model/AppData;->getAllFavoriteFiles(Z)Ljava/util/List;

    move-result-object v6

    .line 441
    iget-object v0, v3, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;->c:Landroid/content/Context;

    invoke-static {v0}, Lcom/foobnix/pdf/info/Playlists;->getAllPlaylistsMeta(Landroid/content/Context;)Ljava/util/List;

    move-result-object v5

    .line 443
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget v2, Lcom/foobnix/pdf/info/R$string;->starred:I

    invoke-virtual {v3, v2}, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v2, v8}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v8, " ("

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 445
    iget-object v0, v3, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;->recentName:Landroid/widget/TextView;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    sget v11, Lcom/foobnix/pdf/info/R$string;->recent:I

    invoke-virtual {v3, v11}, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;->getString(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->getItemCount()I

    move-result v11

    sub-int/2addr v11, v7

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 446
    iget-object v0, v3, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;->starredNameIcon:Landroid/widget/ImageView;

    sget v7, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_49_star:I

    invoke-virtual {v0, v7}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 447
    iget-object v0, v3, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;->starredNameIcon:Landroid/widget/ImageView;

    const/4 v7, -0x1

    invoke-static {v0, v7}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageNoAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 449
    iget-object v0, v3, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;->starredName:Landroid/widget/TextView;

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 450
    iget-object v10, v3, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;->starredName:Landroid/widget/TextView;

    new-instance v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;

    invoke-direct/range {v0 .. v5}, Lcom/foobnix/ui2/adapter/FileMetaAdapter$7;-><init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter;Ljava/lang/String;Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;Lcom/foobnix/ui2/adapter/FileMetaAdapter;Ljava/util/List;)V

    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 521
    invoke-virtual {v4}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->getItemsList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 522
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->recentTag:Ljava/lang/String;

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 523
    iget-object v0, v3, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;->starredNameIcon:Landroid/widget/ImageView;

    sget v5, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_49_star:I

    invoke-virtual {v0, v5}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 524
    iget-object v0, v3, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;->starredNameIcon:Landroid/widget/ImageView;

    invoke-static {v0, v7}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageNoAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 526
    iget-object v0, v3, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;->starredName:Landroid/widget/TextView;

    invoke-static {v0, v2}, Lcom/foobnix/android/utils/TxtUtils;->underline(Landroid/widget/TextView;Ljava/lang/String;)Landroid/widget/TextView;

    .line 527
    invoke-virtual {v4}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->getItemsList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v6}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto/16 :goto_9

    .line 529
    :cond_1b
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->recentTag:Ljava/lang/String;

    const-string v2, ".playlist"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 530
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget v2, Lcom/foobnix/pdf/info/R$string;->playlists:I

    invoke-virtual {v3, v2}, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 532
    iget-object v2, v3, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;->starredNameIcon:Landroid/widget/ImageView;

    sget v6, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_160_playlist:I

    invoke-virtual {v2, v6}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 533
    iget-object v2, v3, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;->starredNameIcon:Landroid/widget/ImageView;

    invoke-static {v2, v7}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageNoAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 535
    iget-object v2, v3, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;->starredName:Landroid/widget/TextView;

    invoke-static {v2, v0}, Lcom/foobnix/android/utils/TxtUtils;->underline(Landroid/widget/TextView;Ljava/lang/String;)Landroid/widget/TextView;

    .line 536
    invoke-virtual {v4}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->getItemsList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v5}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_9

    .line 540
    :cond_1c
    iget-object v0, v3, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;->starredNameIcon:Landroid/widget/ImageView;

    sget v2, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_67_tags:I

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 541
    iget-object v0, v3, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;->starredNameIcon:Landroid/widget/ImageView;

    invoke-static {v0, v7}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageNoAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 543
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "@tags "

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v5

    iget-object v5, v5, Lcom/foobnix/model/AppState;->recentTag:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v5, Lcom/foobnix/ui2/AppDB$SORT_BY;->FILE_NAME:Lcom/foobnix/ui2/AppDB$SORT_BY;

    invoke-virtual {v0, v2, v5, v9}, Lcom/foobnix/ui2/AppDB;->searchBy(Ljava/lang/String;Lcom/foobnix/ui2/AppDB$SORT_BY;Z)Ljava/util/List;

    move-result-object v0

    .line 544
    invoke-virtual {v4}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->getItemsList()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 546
    iget-object v2, v3, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;->starredName:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v5

    iget-object v5, v5, Lcom/foobnix/model/AppState;->recentTag:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/foobnix/android/utils/TxtUtils;->underline(Landroid/widget/TextView;Ljava/lang/String;)Landroid/widget/TextView;

    .line 550
    :goto_9
    invoke-virtual {v4}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->notifyDataSetChanged()V

    return-void

    .line 552
    :cond_1d
    instance-of v2, v0, Lcom/foobnix/ui2/adapter/AuthorsAdapter2$AuthorViewHolder;

    if-eqz v2, :cond_1e

    .line 553
    check-cast v0, Lcom/foobnix/ui2/adapter/AuthorsAdapter2$AuthorViewHolder;

    .line 554
    invoke-virtual {v4}, Lcom/foobnix/dao2/FileMeta;->getSequence()Ljava/lang/String;

    move-result-object v2

    const-string v3, ","

    invoke-virtual {v2, v3, v12}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    .line 555
    invoke-virtual {v0, v0, v2}, Lcom/foobnix/ui2/adapter/AuthorsAdapter2$AuthorViewHolder;->onBindViewHolder(Lcom/foobnix/ui2/adapter/AuthorsAdapter2$AuthorViewHolder;Ljava/lang/String;)V

    .line 556
    iget-object v0, v0, Lcom/foobnix/ui2/adapter/AuthorsAdapter2$AuthorViewHolder;->parent:Landroid/view/View;

    new-instance v3, Lcom/foobnix/ui2/adapter/FileMetaAdapter$8;

    invoke-direct {v3, v1, v2}, Lcom/foobnix/ui2/adapter/FileMetaAdapter$8;-><init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter;Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_1e
    return-void
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 4

    const/4 v0, 0x7

    if-ne p2, v0, :cond_0

    .line 102
    new-instance v0, Lcom/foobnix/ui2/adapter/AuthorsAdapter2;

    invoke-direct {v0}, Lcom/foobnix/ui2/adapter/AuthorsAdapter2;-><init>()V

    invoke-virtual {v0, p1, p2}, Lcom/foobnix/ui2/adapter/AuthorsAdapter2;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/foobnix/ui2/adapter/AuthorsAdapter2$AuthorViewHolder;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 v0, 0x4

    const/4 v1, 0x0

    if-ne p2, v0, :cond_1

    .line 106
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lcom/foobnix/pdf/info/R$layout;->layout_stars:I

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 107
    new-instance p2, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;

    invoke-direct {p2, p0, p1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsLayoutViewHolder;-><init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter;Landroid/view/View;)V

    return-object p2

    :cond_1
    const/4 v2, 0x5

    if-ne p2, v2, :cond_2

    .line 111
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lcom/foobnix/pdf/info/R$layout;->fragment_starred_title_folders:I

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 112
    new-instance p2, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsTitleViewHolder;

    invoke-direct {p2, p0, p1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsTitleViewHolder;-><init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter;Landroid/view/View;)V

    return-object p2

    :cond_2
    const/4 v2, 0x6

    if-ne p2, v2, :cond_3

    .line 116
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lcom/foobnix/pdf/info/R$layout;->fragment_starred_title_books:I

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 117
    new-instance p2, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsTitleViewHolder;

    invoke-direct {p2, p0, p1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter$StarsTitleViewHolder;-><init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter;Landroid/view/View;)V

    return-object p2

    :cond_3
    const/16 v2, 0x8

    if-ne p2, v2, :cond_4

    .line 120
    new-instance p2, Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {p2, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 121
    new-instance p1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$NoneHolder;

    invoke-direct {p1, p0, p2}, Lcom/foobnix/ui2/adapter/FileMetaAdapter$NoneHolder;-><init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter;Landroid/view/View;)V

    return-object p1

    :cond_4
    const/4 v2, 0x3

    if-ne p2, v2, :cond_5

    .line 125
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lcom/foobnix/pdf/info/R$layout;->browse_dir:I

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 126
    new-instance p2, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;

    invoke-direct {p2, p0, p1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;-><init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter;Landroid/view/View;)V

    return-object p2

    :cond_5
    const/16 v3, 0xb

    if-ne p2, v3, :cond_6

    .line 129
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lcom/foobnix/pdf/info/R$layout;->browse_dir:I

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 130
    new-instance p2, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;

    invoke-direct {p2, p0, p1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter$DirectoryViewHolder;-><init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter;Landroid/view/View;)V

    return-object p2

    :cond_6
    const/16 v3, 0x9

    if-ne p2, v3, :cond_7

    .line 134
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lcom/foobnix/pdf/info/R$layout;->browse_tag:I

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 135
    new-instance p2, Lcom/foobnix/ui2/adapter/FileMetaAdapter$TagViewHolder;

    invoke-direct {p2, p0, p1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter$TagViewHolder;-><init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter;Landroid/view/View;)V

    return-object p2

    :cond_7
    const/16 v3, 0xa

    if-ne p2, v3, :cond_8

    .line 139
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lcom/foobnix/pdf/info/R$layout;->layout_meta_item_divider:I

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 140
    new-instance p2, Lcom/foobnix/ui2/adapter/FileMetaAdapter$NameDividerViewHolder;

    invoke-direct {p2, p0, p1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter$NameDividerViewHolder;-><init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter;Landroid/view/View;)V

    return-object p2

    :cond_8
    const/4 v3, 0x2

    if-ne p2, v3, :cond_d

    .line 144
    iget p2, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->adapterType:I

    if-eqz p2, :cond_b

    if-ne p2, v0, :cond_9

    goto :goto_0

    .line 147
    :cond_9
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lcom/foobnix/pdf/info/R$layout;->browse_item_grid:I

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 148
    iget p2, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->tempValue:I

    if-eq p2, v3, :cond_a

    if-ne p2, v2, :cond_c

    .line 149
    :cond_a
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    const/4 v0, -0x2

    iput v0, p2, Landroid/view/ViewGroup$LayoutParams;->width:I

    goto :goto_1

    .line 145
    :cond_b
    :goto_0
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lcom/foobnix/pdf/info/R$layout;->browse_item_list:I

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 153
    :cond_c
    :goto_1
    new-instance p2, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;

    invoke-direct {p2, p0, p1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;-><init>(Lcom/foobnix/ui2/adapter/FileMetaAdapter;Landroid/view/View;)V

    return-object p2

    :cond_d
    const/4 p1, 0x0

    return-object p1
.end method

.method public onViewRecycled(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
    .locals 1

    .line 160
    invoke-super {p0, p1}, Lcom/foobnix/ui2/AppRecycleAdapter;->onViewRecycled(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V

    .line 161
    instance-of v0, p1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;

    if-eqz v0, :cond_0

    .line 162
    check-cast p1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;

    .line 166
    iget-object p1, p1, Lcom/foobnix/ui2/adapter/FileMetaAdapter$FileMetaViewHolder;->image:Landroid/widget/ImageView;

    invoke-static {p1}, Lcom/foobnix/pdf/info/IMG;->clear(Landroid/widget/ImageView;)V

    :cond_0
    return-void
.end method

.method public setAdapterType(I)V
    .locals 0

    .line 1006
    iput p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->adapterType:I

    return-void
.end method

.method public setClearAllStarredBooks(Ljava/lang/Runnable;)V
    .locals 0

    .line 1018
    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->clearAllStarredBooks:Ljava/lang/Runnable;

    return-void
.end method

.method public setClearAllStarredFolders(Ljava/lang/Runnable;)V
    .locals 0

    .line 1014
    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->clearAllStarredFolders:Ljava/lang/Runnable;

    return-void
.end method

.method public setOnAuthorClickListener(Lcom/foobnix/android/utils/ResultResponse;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 998
    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->onAuthorClickListener:Lcom/foobnix/android/utils/ResultResponse;

    return-void
.end method

.method public setOnDeleteClickListener(Lcom/foobnix/android/utils/ResultResponse;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;)V"
        }
    .end annotation

    .line 994
    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->onDeleteClickListener:Lcom/foobnix/android/utils/ResultResponse;

    return-void
.end method

.method public setOnGridOrList(Lcom/foobnix/android/utils/ResultResponse;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Landroid/widget/ImageView;",
            ">;)V"
        }
    .end annotation

    .line 1022
    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->onGridOrList:Lcom/foobnix/android/utils/ResultResponse;

    return-void
.end method

.method public setOnMenuClickListener(Lcom/foobnix/android/utils/ResultResponse;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Lcom/foobnix/dao2/FileMeta;",
            ">;)V"
        }
    .end annotation

    .line 990
    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->onMenuClickListener:Lcom/foobnix/android/utils/ResultResponse;

    return-void
.end method

.method public setOnSeriesClickListener(Lcom/foobnix/android/utils/ResultResponse;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1002
    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->onSeriesClickListener:Lcom/foobnix/android/utils/ResultResponse;

    return-void
.end method

.method public setOnStarClickListener(Lcom/foobnix/android/utils/ResultResponse2;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/foobnix/android/utils/ResultResponse2<",
            "Lcom/foobnix/dao2/FileMeta;",
            "Lcom/foobnix/ui2/adapter/FileMetaAdapter;",
            ">;)V"
        }
    .end annotation

    .line 1010
    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->onStarClickListener:Lcom/foobnix/android/utils/ResultResponse2;

    return-void
.end method

.method public setOnTagClickListner(Lcom/foobnix/android/utils/ResultResponse;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1026
    iput-object p1, p0, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->onTagClickListner:Lcom/foobnix/android/utils/ResultResponse;

    return-void
.end method
