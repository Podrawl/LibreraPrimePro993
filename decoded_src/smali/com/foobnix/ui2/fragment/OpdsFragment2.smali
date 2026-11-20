.class public Lcom/foobnix/ui2/fragment/OpdsFragment2;
.super Lcom/foobnix/ui2/fragment/UIFragment;
.source "OpdsFragment2.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/foobnix/ui2/fragment/UIFragment<",
        "Lcom/foobnix/opds/Entry;",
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
.field public allCatalogs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/foobnix/opds/Entry;",
            ">;"
        }
    .end annotation
.end field

.field defaults:Landroid/widget/TextView;

.field enqueue:J

.field faq:Landroid/widget/TextView;

.field isNeedLoginPassword:Z

.field onPlus:Landroid/widget/ImageView;

.field onProxy:Landroid/widget/ImageView;

.field pathContainer:Landroid/view/View;

.field searchAdapter:Lcom/foobnix/ui2/adapter/EntryAdapter;

.field stack:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field starIcon:Landroid/widget/ImageView;

.field title:Ljava/lang/String;

.field titleView:Landroid/widget/TextView;

.field url:Ljava/lang/String;

.field urlRoot:Ljava/lang/String;

.field view1:Landroid/view/View;

.field view2:Landroid/view/View;


# direct methods
.method public static synthetic $r8$lambda$O5fStbzEoXoUBWYmtAE3FGd8W3c(Lcom/foobnix/ui2/fragment/OpdsFragment2;)V
    .locals 0

    invoke-direct {p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->lambda$populateDataInUI$0()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 79
    new-instance v0, Landroidx/core/util/Pair;

    sget v1, Lcom/foobnix/pdf/info/R$string;->network:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget v2, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_417_globe:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroidx/core/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    sput-object v0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->PAIR:Landroidx/core/util/Pair;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 95
    invoke-direct {p0}, Lcom/foobnix/ui2/fragment/UIFragment;-><init>()V

    .line 80
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->allCatalogs:Ljava/util/List;

    .line 83
    const-string v0, "/"

    iput-object v0, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->url:Ljava/lang/String;

    .line 84
    const-string v0, ""

    iput-object v0, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->urlRoot:Ljava/lang/String;

    .line 86
    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->stack:Ljava/util/Stack;

    const/4 v0, 0x0

    .line 92
    iput-boolean v0, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->isNeedLoginPassword:Z

    return-void
.end method

.method private synthetic lambda$populateDataInUI$0()V
    .locals 0

    .line 816
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->populate()V

    return-void
.end method

.method public static newInstance(Landroid/os/Bundle;)Lcom/foobnix/ui2/fragment/OpdsFragment2;
    .locals 1

    .line 99
    new-instance v0, Lcom/foobnix/ui2/fragment/OpdsFragment2;

    invoke-direct {v0}, Lcom/foobnix/ui2/fragment/OpdsFragment2;-><init>()V

    .line 100
    invoke-virtual {v0, p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->setArguments(Landroid/os/Bundle;)V

    return-object v0
.end method


# virtual methods
.method public clearEmpty()V
    .locals 11

    .line 697
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/pdf/info/model/BookCSS;->downlodsPath:Ljava/lang/String;

    invoke-static {v0}, Lcom/foobnix/pdf/info/ExtUtils;->isExteralSD(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 698
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->searchAdapter:Lcom/foobnix/ui2/adapter/EntryAdapter;

    invoke-virtual {v0}, Lcom/foobnix/ui2/adapter/EntryAdapter;->notifyDataSetChanged()V

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 703
    :try_start_0
    new-instance v1, Ljava/io/File;

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v2

    iget-object v2, v2, Lcom/foobnix/pdf/info/model/BookCSS;->downlodsPath:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 705
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_1

    .line 706
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 709
    :cond_1
    invoke-virtual {v1}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    move v4, v0

    :goto_0
    if-ge v4, v3, :cond_3

    aget-object v5, v2, v4

    .line 710
    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v1, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 711
    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v7

    const-wide/16 v9, 0x0

    cmp-long v5, v7, v9

    if-nez v5, :cond_2

    .line 712
    const-string v5, "Delete file"

    invoke-virtual {v6}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    invoke-static {v5, v7}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 713
    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 717
    :cond_3
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->searchAdapter:Lcom/foobnix/ui2/adapter/EntryAdapter;

    invoke-virtual {v1}, Lcom/foobnix/ui2/adapter/EntryAdapter;->notifyDataSetChanged()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v1

    .line 719
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public getAllCatalogs()Ljava/util/List;
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/foobnix/opds/Entry;",
            ">;"
        }
    .end annotation

    move-object/from16 v1, p0

    .line 111
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->allOPDSLinks:Ljava/lang/String;

    const-string v2, ";"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 112
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 114
    array-length v5, v3

    const/4 v6, 0x0

    move v7, v6

    move v8, v7

    :goto_0
    if-ge v7, v5, :cond_2

    aget-object v9, v3, v7

    .line 115
    invoke-static {v9}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 118
    :cond_0
    const-string v0, "star_1.png"

    invoke-virtual {v9, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v10, 0x1

    if-eqz v0, :cond_1

    move v8, v10

    goto :goto_1

    .line 122
    :cond_1
    const-string v0, ","

    invoke-virtual {v9, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 124
    :try_start_0
    new-instance v11, Lcom/foobnix/opds/Entry;

    aget-object v12, v0, v6

    aget-object v13, v0, v10

    const/4 v10, 0x2

    aget-object v14, v0, v10

    const/4 v10, 0x3

    aget-object v15, v0, v10

    const/16 v16, 0x1

    invoke-direct/range {v11 .. v16}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 125
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v11, Lcom/foobnix/opds/Entry;->appState:Ljava/lang/String;

    .line 126
    invoke-interface {v4, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 129
    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v9

    invoke-static {v0, v9}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :goto_1
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_2
    if-eqz v8, :cond_3

    .line 135
    new-instance v9, Lcom/foobnix/opds/Entry;

    sget v0, Lcom/foobnix/pdf/info/R$string;->favorites:I

    invoke-virtual {v1, v0}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->getString(I)Ljava/lang/String;

    move-result-object v11

    sget v0, Lcom/foobnix/pdf/info/R$string;->my_favorites_links:I

    invoke-virtual {v1, v0}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->getString(I)Ljava/lang/String;

    move-result-object v12

    const-string v13, "assets://opds/star_1.png"

    const/4 v14, 0x1

    const-string v10, "My:Favorites"

    invoke-direct/range {v9 .. v14}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-interface {v4, v6, v9}, Ljava/util/List;->add(ILjava/lang/Object;)V

    :cond_3
    return-object v4
.end method

.method public getHome()Ljava/lang/String;
    .locals 1

    .line 533
    const-string v0, "/"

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

    .line 143
    sget-object v0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->PAIR:Landroidx/core/util/Pair;

    return-object v0
.end method

.method public isBackPressed()Z
    .locals 3

    .line 878
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->isInProgress()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 879
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->getContext()Landroid/content/Context;

    move-result-object v0

    sget v1, Lcom/foobnix/pdf/info/R$string;->please_wait:I

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    const/4 v0, 0x1

    return v0

    .line 882
    :cond_0
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->onBackAction()Z

    move-result v0

    return v0
.end method

.method public notifyFragment()V
    .locals 1

    .line 887
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->searchAdapter:Lcom/foobnix/ui2/adapter/EntryAdapter;

    if-eqz v0, :cond_0

    .line 888
    invoke-virtual {v0}, Lcom/foobnix/ui2/adapter/EntryAdapter;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method

.method public onBackAction()Z
    .locals 4

    .line 508
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->popStack()Ljava/lang/String;

    move-result-object v0

    .line 510
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->getHome()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    .line 512
    iget-object v2, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->url:Ljava/lang/String;

    filled-new-array {v0, v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "URLAction"

    invoke-static {v3, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 514
    iget-object v2, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->url:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 515
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->popStack()Ljava/lang/String;

    move-result-object v0

    .line 517
    :cond_0
    iput-object v0, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->url:Ljava/lang/String;

    .line 518
    iget-object v2, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->stack:Ljava/util/Stack;

    invoke-virtual {v2, v0}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 519
    const-string v0, "ADD"

    iget-object v2, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->url:Ljava/lang/String;

    filled-new-array {v0, v2}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 521
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->populate()V

    return v1
.end method

.method public onClickLink(Lcom/foobnix/opds/Link;)V
    .locals 4

    .line 537
    iget-object v0, p1, Lcom/foobnix/opds/Link;->type:Ljava/lang/String;

    iget-object v1, p1, Lcom/foobnix/opds/Link;->href:Ljava/lang/String;

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "onClickLink"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 538
    iget-object v0, p1, Lcom/foobnix/opds/Link;->filePath:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 539
    new-instance v0, Lcom/foobnix/dao2/FileMeta;

    iget-object v1, p1, Lcom/foobnix/opds/Link;->filePath:Ljava/lang/String;

    invoke-direct {v0, v1}, Lcom/foobnix/dao2/FileMeta;-><init>(Ljava/lang/String;)V

    .line 540
    invoke-virtual {p1}, Lcom/foobnix/opds/Link;->getDownloadName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/foobnix/dao2/FileMeta;->setTitle(Ljava/lang/String;)V

    .line 541
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1, v0}, Lcom/foobnix/pdf/info/ExtUtils;->openFile(Landroid/app/Activity;Lcom/foobnix/dao2/FileMeta;)V

    return-void

    .line 542
    :cond_0
    invoke-virtual {p1}, Lcom/foobnix/opds/Link;->isDisabled()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 543
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    sget v0, Lcom/foobnix/pdf/info/R$string;->can_t_download:I

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 544
    :cond_1
    invoke-virtual {p1}, Lcom/foobnix/opds/Link;->isWebLink()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 545
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    iget-object p1, p1, Lcom/foobnix/opds/Link;->href:Ljava/lang/String;

    invoke-static {v0, p1}, Lcom/foobnix/pdf/info/Urls;->open(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 546
    :cond_2
    invoke-virtual {p1}, Lcom/foobnix/opds/Link;->isOpdsLink()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 547
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->url:Ljava/lang/String;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 548
    iget-object v0, p1, Lcom/foobnix/opds/Link;->href:Ljava/lang/String;

    iput-object v0, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->urlRoot:Ljava/lang/String;

    .line 550
    :cond_3
    iget-object p1, p1, Lcom/foobnix/opds/Link;->href:Ljava/lang/String;

    iput-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->url:Ljava/lang/String;

    .line 551
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->stack:Ljava/util/Stack;

    invoke-virtual {v0, p1}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 552
    const-string p1, "ADD"

    iget-object v0, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->url:Ljava/lang/String;

    filled-new-array {p1, v0}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "URLAction"

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 553
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->populate()V

    return-void

    .line 555
    :cond_4
    invoke-virtual {p1}, Lcom/foobnix/opds/Link;->isImageLink()Z

    move-result v0

    if-eqz v0, :cond_5

    return-void

    .line 557
    :cond_5
    iget-object v0, p1, Lcom/foobnix/opds/Link;->href:Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v2, "Download >>"

    invoke-static {v2, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 558
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->isInProgress()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 559
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v0, Lcom/foobnix/pdf/info/R$string;->please_wait:I

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 563
    :cond_6
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {p1}, Lcom/foobnix/opds/Link;->getDownloadName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    sget v3, Lcom/foobnix/pdf/info/R$string;->download:I

    invoke-virtual {v2, v3}, Landroidx/fragment/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/foobnix/ui2/fragment/OpdsFragment2$13;

    invoke-direct {v3, p0, p1}, Lcom/foobnix/ui2/fragment/OpdsFragment2$13;-><init>(Lcom/foobnix/ui2/fragment/OpdsFragment2;Lcom/foobnix/opds/Link;)V

    invoke-static {v0, v1, v2, v3}, Lcom/foobnix/pdf/info/view/AlertDialogs;->showDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    .line 154
    sget p3, Lcom/foobnix/pdf/info/R$layout;->fragment_opds2:I

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 156
    sget p2, Lcom/foobnix/pdf/info/R$id;->recyclerView:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/foobnix/ui2/fast/FastScrollRecyclerView;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 158
    sget p2, Lcom/foobnix/pdf/info/R$id;->titleView:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->titleView:Landroid/widget/TextView;

    .line 159
    sget p2, Lcom/foobnix/pdf/info/R$id;->onPlus:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->onPlus:Landroid/widget/ImageView;

    .line 160
    sget p2, Lcom/foobnix/pdf/info/R$id;->onProxy:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->onProxy:Landroid/widget/ImageView;

    .line 161
    sget p2, Lcom/foobnix/pdf/info/R$id;->starIcon:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->starIcon:Landroid/widget/ImageView;

    .line 162
    sget p2, Lcom/foobnix/pdf/info/R$id;->pathContainer:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->pathContainer:Landroid/view/View;

    .line 163
    sget p2, Lcom/foobnix/pdf/info/R$id;->view1:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->view1:Landroid/view/View;

    .line 164
    sget p2, Lcom/foobnix/pdf/info/R$id;->view2:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->view2:Landroid/view/View;

    .line 165
    sget p2, Lcom/foobnix/pdf/info/R$id;->MyProgressBarOPDS:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/foobnix/pdf/info/view/MyProgressBar;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->MyProgressBar:Lcom/foobnix/pdf/info/view/MyProgressBar;

    .line 166
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->MyProgressBar:Lcom/foobnix/pdf/info/view/MyProgressBar;

    const/16 p3, 0x8

    invoke-virtual {p2, p3}, Lcom/foobnix/pdf/info/view/MyProgressBar;->setVisibility(I)V

    .line 167
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->MyProgressBar:Lcom/foobnix/pdf/info/view/MyProgressBar;

    invoke-virtual {p2}, Lcom/foobnix/pdf/info/view/MyProgressBar;->getIndeterminateDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getCurrent()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    const/4 p3, -0x1

    invoke-static {p2, p3}, Lcom/foobnix/pdf/info/TintUtil;->setDrawableTint(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    .line 169
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->onPlus:Landroid/widget/ImageView;

    new-instance p3, Lcom/foobnix/ui2/fragment/OpdsFragment2$1;

    invoke-direct {p3, p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2$1;-><init>(Lcom/foobnix/ui2/fragment/OpdsFragment2;)V

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 183
    new-instance p2, Lcom/foobnix/ui2/adapter/EntryAdapter;

    invoke-direct {p2}, Lcom/foobnix/ui2/adapter/EntryAdapter;-><init>()V

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->searchAdapter:Lcom/foobnix/ui2/adapter/EntryAdapter;

    .line 185
    sget p2, Lcom/foobnix/pdf/info/R$id;->defaults:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->defaults:Landroid/widget/TextView;

    .line 186
    sget p2, Lcom/foobnix/pdf/info/R$id;->faq:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->faq:Landroid/widget/TextView;

    .line 187
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->defaults:Landroid/widget/TextView;

    new-instance p3, Lcom/foobnix/ui2/fragment/OpdsFragment2$2;

    invoke-direct {p3, p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2$2;-><init>(Lcom/foobnix/ui2/fragment/OpdsFragment2;)V

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 203
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->faq:Landroid/widget/TextView;

    new-instance p3, Lcom/foobnix/ui2/fragment/OpdsFragment2$3;

    invoke-direct {p3, p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2$3;-><init>(Lcom/foobnix/ui2/fragment/OpdsFragment2;)V

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 212
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->onGridList()V

    .line 214
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->searchAdapter:Lcom/foobnix/ui2/adapter/EntryAdapter;

    new-instance p3, Lcom/foobnix/ui2/fragment/OpdsFragment2$4;

    invoke-direct {p3, p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2$4;-><init>(Lcom/foobnix/ui2/fragment/OpdsFragment2;)V

    invoke-virtual {p2, p3}, Lcom/foobnix/ui2/adapter/EntryAdapter;->setOnItemClickListener(Lcom/foobnix/android/utils/ResultResponse;)V

    .line 229
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->searchAdapter:Lcom/foobnix/ui2/adapter/EntryAdapter;

    new-instance p3, Lcom/foobnix/ui2/fragment/OpdsFragment2$5;

    invoke-direct {p3, p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2$5;-><init>(Lcom/foobnix/ui2/fragment/OpdsFragment2;)V

    invoke-virtual {p2, p3}, Lcom/foobnix/ui2/adapter/EntryAdapter;->setOnRemoveLinkClickListener(Lcom/foobnix/android/utils/ResultResponse;)V

    .line 247
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->searchAdapter:Lcom/foobnix/ui2/adapter/EntryAdapter;

    new-instance p3, Lcom/foobnix/ui2/fragment/OpdsFragment2$6;

    invoke-direct {p3, p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2$6;-><init>(Lcom/foobnix/ui2/fragment/OpdsFragment2;)V

    invoke-virtual {p2, p3}, Lcom/foobnix/ui2/adapter/EntryAdapter;->setOnLinkClickListener(Lcom/foobnix/android/utils/ResultResponse;)V

    .line 256
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->searchAdapter:Lcom/foobnix/ui2/adapter/EntryAdapter;

    new-instance p3, Lcom/foobnix/ui2/fragment/OpdsFragment2$7;

    invoke-direct {p3, p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2$7;-><init>(Lcom/foobnix/ui2/fragment/OpdsFragment2;)V

    invoke-virtual {p2, p3}, Lcom/foobnix/ui2/adapter/EntryAdapter;->setOnItemLongClickListener(Lcom/foobnix/android/utils/ResultResponse;)V

    .line 272
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->starIcon:Landroid/widget/ImageView;

    new-instance p3, Lcom/foobnix/ui2/fragment/OpdsFragment2$8;

    invoke-direct {p3, p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2$8;-><init>(Lcom/foobnix/ui2/fragment/OpdsFragment2;)V

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 311
    sget p2, Lcom/foobnix/pdf/info/R$id;->onBack:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance p3, Lcom/foobnix/ui2/fragment/OpdsFragment2$9;

    invoke-direct {p3, p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2$9;-><init>(Lcom/foobnix/ui2/fragment/OpdsFragment2;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 319
    sget p2, Lcom/foobnix/pdf/info/R$id;->onHome:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance p3, Lcom/foobnix/ui2/fragment/OpdsFragment2$10;

    invoke-direct {p3, p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2$10;-><init>(Lcom/foobnix/ui2/fragment/OpdsFragment2;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 331
    sget p2, Lcom/foobnix/pdf/info/R$id;->onHome:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance p3, Lcom/foobnix/ui2/fragment/OpdsFragment2$11;

    invoke-direct {p3, p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2$11;-><init>(Lcom/foobnix/ui2/fragment/OpdsFragment2;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 347
    iget-object p2, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->onProxy:Landroid/widget/ImageView;

    new-instance p3, Lcom/foobnix/ui2/fragment/OpdsFragment2$12;

    invoke-direct {p3, p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2$12;-><init>(Lcom/foobnix/ui2/fragment/OpdsFragment2;)V

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 499
    invoke-static {}, Lcom/foobnix/opds/OPDS;->buildProxy()V

    .line 501
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->populate()V

    .line 502
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->onTintChanged()V

    return-object p1
.end method

.method public onGridList()V
    .locals 2

    .line 866
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->searchAdapter:Lcom/foobnix/ui2/adapter/EntryAdapter;

    if-nez v0, :cond_0

    return-void

    .line 870
    :cond_0
    new-instance v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    .line 871
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 872
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->searchAdapter:Lcom/foobnix/ui2/adapter/EntryAdapter;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    return-void
.end method

.method public onTintChanged()V
    .locals 2

    .line 148
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->pathContainer:Landroid/view/View;

    sget v1, Lcom/foobnix/pdf/info/TintUtil;->color:I

    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/TintUtil;->setBackgroundFillColor(Landroid/view/View;I)V

    .line 149
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    check-cast v0, Lcom/foobnix/ui2/fast/FastScrollRecyclerView;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fast/FastScrollRecyclerView;->myConfiguration()V

    return-void
.end method

.method public popStack()Ljava/lang/String;
    .locals 1

    .line 526
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->stack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 527
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->getHome()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 529
    :cond_0
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->stack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public populateDataInUI(Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/foobnix/opds/Entry;",
            ">;)V"
        }
    .end annotation

    .line 815
    iget-boolean v0, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->isNeedLoginPassword:Z

    if-eqz v0, :cond_0

    .line 816
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->url:Ljava/lang/String;

    new-instance v1, Lcom/foobnix/ui2/fragment/OpdsFragment2$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2$$ExternalSyntheticLambda0;-><init>(Lcom/foobnix/ui2/fragment/OpdsFragment2;)V

    invoke-static {p1, v0, v1}, Lcom/foobnix/pdf/info/widget/AddCatalogDialog;->showDialogLogin(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void

    .line 820
    :cond_0
    const-string v0, "/"

    if-eqz p1, :cond_8

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto/16 :goto_2

    .line 835
    :cond_1
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->searchAdapter:Lcom/foobnix/ui2/adapter/EntryAdapter;

    invoke-virtual {v1}, Lcom/foobnix/ui2/adapter/EntryAdapter;->clearItems()V

    .line 836
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->searchAdapter:Lcom/foobnix/ui2/adapter/EntryAdapter;

    invoke-virtual {v1}, Lcom/foobnix/ui2/adapter/EntryAdapter;->getItemsList()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 837
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->searchAdapter:Lcom/foobnix/ui2/adapter/EntryAdapter;

    invoke-virtual {p1, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 839
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->title:Ljava/lang/String;

    if-eqz p1, :cond_2

    .line 840
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->titleView:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->title:Ljava/lang/String;

    const-string v3, "[\n\r\t ]+"

    const-string v4, " "

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 842
    :cond_2
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->url:Ljava/lang/String;

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-ne p1, v0, :cond_3

    move p1, v1

    goto :goto_0

    :cond_3
    move p1, v2

    .line 843
    :goto_0
    iget-object v3, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->onPlus:Landroid/widget/ImageView;

    invoke-virtual {v3, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 844
    iget-object v3, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->defaults:Landroid/widget/TextView;

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 845
    iget-object v3, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->faq:Landroid/widget/TextView;

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 846
    iget-object v3, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->onProxy:Landroid/widget/ImageView;

    invoke-virtual {v3, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 847
    iget-object v3, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->view1:Landroid/view/View;

    invoke-virtual {v3, p1}, Landroid/view/View;->setVisibility(I)V

    .line 849
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->starIcon:Landroid/widget/ImageView;

    iget-object v3, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->url:Ljava/lang/String;

    if-ne v3, v0, :cond_4

    move v1, v2

    :cond_4
    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 850
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->allCatalogs:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/foobnix/opds/Entry;

    .line 851
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->url:Ljava/lang/String;

    iget-object v0, v0, Lcom/foobnix/opds/Entry;->homeUrl:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 852
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->starIcon:Landroid/widget/ImageView;

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 857
    :cond_6
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-object p1, p1, Lcom/foobnix/model/AppState;->allOPDSLinks:Ljava/lang/String;

    iget-object v0, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->url:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 858
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->starIcon:Landroid/widget/ImageView;

    sget v0, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_49_star:I

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_1

    .line 860
    :cond_7
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->starIcon:Landroid/widget/ImageView;

    sget v0, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_50_star_empty:I

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 862
    :goto_1
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->starIcon:Landroid/widget/ImageView;

    const/4 v0, -0x1

    invoke-static {p1, v0}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    return-void

    .line 821
    :cond_8
    :goto_2
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->url:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9

    return-void

    .line 824
    :cond_9
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->url:Ljava/lang/String;

    new-instance v1, Lcom/foobnix/ui2/fragment/OpdsFragment2$14;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2$14;-><init>(Lcom/foobnix/ui2/fragment/OpdsFragment2;)V

    invoke-static {p1, v0, v1}, Lcom/foobnix/pdf/info/Urls;->openWevView(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 831
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->popStack()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->url:Ljava/lang/String;

    return-void
.end method

.method public prepareDataInBackground()Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/foobnix/opds/Entry;",
            ">;"
        }
    .end annotation

    .line 726
    const-string v0, ""

    const/4 v1, 0x0

    :try_start_0
    const-string v2, "OPDS URL"

    iget-object v3, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->url:Ljava/lang/String;

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 727
    const-string v2, "/"

    iget-object v3, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->url:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 728
    sget v0, Lcom/foobnix/pdf/info/R$string;->catalogs:I

    invoke-virtual {p0, v0}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->title:Ljava/lang/String;

    .line 729
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->getAllCatalogs()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->allCatalogs:Ljava/util/List;

    return-object v0

    .line 732
    :cond_0
    iget-object v2, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->url:Ljava/lang/String;

    invoke-static {v2}, Lcom/foobnix/opds/SamlibOPDS;->isSamlibUrl(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 733
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->url:Ljava/lang/String;

    invoke-static {v0}, Lcom/foobnix/opds/SamlibOPDS;->getSamlibResult(Ljava/lang/String;)Landroidx/core/util/Pair;

    move-result-object v0

    .line 734
    iget-object v2, v0, Landroidx/core/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    .line 735
    iget-object v0, v0, Landroidx/core/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    const-string v3, "My:Favorites"

    sget v4, Lcom/foobnix/pdf/info/R$string;->favorites:I

    invoke-virtual {p0, v4}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "My:Awards"

    sget v4, Lcom/foobnix/pdf/info/R$string;->awards:I

    invoke-virtual {p0, v4}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->title:Ljava/lang/String;

    return-object v2

    .line 739
    :cond_1
    iget-object v2, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->url:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/foobnix/opds/OPDS;->getFeed(Ljava/lang/String;Landroid/content/Context;)Lcom/foobnix/opds/Feed;

    move-result-object v2

    if-nez v2, :cond_2

    .line 741
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 743
    :cond_2
    iget-boolean v3, v2, Lcom/foobnix/opds/Feed;->isNeedLoginPassword:Z

    iput-boolean v3, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->isNeedLoginPassword:Z

    .line 745
    const-string v3, "Load: >>>"

    iget-object v4, v2, Lcom/foobnix/opds/Feed;->title:Ljava/lang/String;

    iget-object v5, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->url:Ljava/lang/String;

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 747
    invoke-virtual {v2}, Lcom/foobnix/opds/Feed;->updateLinksForUI()V

    .line 749
    iget-object v3, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->urlRoot:Ljava/lang/String;

    const-string v4, "My:"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 750
    iget-object v3, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->url:Ljava/lang/String;

    iput-object v3, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->urlRoot:Ljava/lang/String;

    .line 753
    :cond_3
    iget-object v3, v2, Lcom/foobnix/opds/Feed;->title:Ljava/lang/String;

    iget-object v4, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->urlRoot:Ljava/lang/String;

    iget-object v5, v2, Lcom/foobnix/opds/Feed;->links:Ljava/util/List;

    invoke-virtual {p0, v3, v4, v5}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->updateLinks(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 755
    iget-object v3, v2, Lcom/foobnix/opds/Feed;->links:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/foobnix/opds/Link;

    .line 756
    const-string v5, "next"

    iget-object v6, v4, Lcom/foobnix/opds/Link;->rel:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 757
    iget-object v3, v2, Lcom/foobnix/opds/Feed;->entries:Ljava/util/List;

    new-instance v5, Lcom/foobnix/opds/Entry;

    const-string v6, "Next"

    const/4 v7, 0x1

    new-array v7, v7, [Lcom/foobnix/opds/Link;

    aput-object v4, v7, v1

    invoke-direct {v5, v6, v7}, Lcom/foobnix/opds/Entry;-><init>(Ljava/lang/String;[Lcom/foobnix/opds/Link;)V

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 762
    :cond_5
    iget-object v3, v2, Lcom/foobnix/opds/Feed;->entries:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_6
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/foobnix/opds/Entry;

    .line 763
    invoke-virtual {v4}, Lcom/foobnix/opds/Entry;->getTitle()Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->urlRoot:Ljava/lang/String;

    iget-object v7, v4, Lcom/foobnix/opds/Entry;->links:Ljava/util/List;

    invoke-virtual {p0, v5, v6, v7}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->updateLinks(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 764
    iget-object v5, v4, Lcom/foobnix/opds/Entry;->authorUrl:Ljava/lang/String;

    if-eqz v5, :cond_6

    .line 765
    iget-object v5, v4, Lcom/foobnix/opds/Entry;->authorUrl:Ljava/lang/String;

    iget-object v6, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->urlRoot:Ljava/lang/String;

    invoke-static {v5, v6}, Lcom/foobnix/opds/Hrefs;->fixHref(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/foobnix/opds/Entry;->authorUrl:Ljava/lang/String;

    goto :goto_0

    .line 768
    :cond_7
    iget-object v3, v2, Lcom/foobnix/opds/Feed;->title:Ljava/lang/String;

    invoke-static {v3}, Lcom/foobnix/android/utils/TxtUtils;->nullToEmpty(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "\r"

    invoke-virtual {v3, v4, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->title:Ljava/lang/String;

    .line 769
    iget-object v0, v2, Lcom/foobnix/opds/Feed;->entries:Ljava/util/List;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 771
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 772
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public resetFragment()V
    .locals 0

    .line 895
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->onGridList()V

    return-void
.end method

.method public updateLinks(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/foobnix/opds/Link;",
            ">;)V"
        }
    .end annotation

    .line 779
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/foobnix/opds/Link;

    .line 780
    invoke-static {v2, p2}, Lcom/foobnix/opds/Hrefs;->fixHref(Lcom/foobnix/opds/Link;Ljava/lang/String;)V

    .line 781
    iput-object p1, v2, Lcom/foobnix/opds/Link;->parentTitle:Ljava/lang/String;

    .line 782
    new-instance v3, Ljava/io/File;

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v4

    iget-object v4, v4, Lcom/foobnix/pdf/info/model/BookCSS;->downlodsPath:Ljava/lang/String;

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .line 783
    new-instance v3, Ljava/io/File;

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v4

    iget-object v4, v4, Lcom/foobnix/pdf/info/model/BookCSS;->downlodsPath:Ljava/lang/String;

    invoke-virtual {v2}, Lcom/foobnix/opds/Link;->getDownloadName()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 784
    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 785
    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/foobnix/opds/Link;->filePath:Ljava/lang/String;

    .line 787
    :cond_1
    iget-object v3, v2, Lcom/foobnix/opds/Link;->href:Ljava/lang/String;

    if-eqz v3, :cond_0

    .line 789
    iget-object v3, v2, Lcom/foobnix/opds/Link;->href:Ljava/lang/String;

    const-string v4, "http://manybooks.net/opds/"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 790
    const-string v3, "application/atom+xml"

    iput-object v3, v2, Lcom/foobnix/opds/Link;->type:Ljava/lang/String;

    .line 793
    :cond_2
    iget-object v3, v2, Lcom/foobnix/opds/Link;->href:Ljava/lang/String;

    const-string v4, "http://manybooks.net/send/1:epub:.epub:epub/"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 794
    iget-object v1, v2, Lcom/foobnix/opds/Link;->href:Ljava/lang/String;

    const-string v3, "http://idownload.manybooks.net/"

    invoke-virtual {v1, v4, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    .line 795
    new-instance v3, Lcom/foobnix/opds/Link;

    iget-object v4, v2, Lcom/foobnix/opds/Link;->type:Ljava/lang/String;

    invoke-direct {v3, v1, v4}, Lcom/foobnix/opds/Link;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 796
    iget-object v1, v2, Lcom/foobnix/opds/Link;->rel:Ljava/lang/String;

    iput-object v1, v3, Lcom/foobnix/opds/Link;->rel:Ljava/lang/String;

    .line 797
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "2."

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v3, Lcom/foobnix/opds/Link;->parentTitle:Ljava/lang/String;

    .line 798
    new-instance v1, Ljava/io/File;

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v2

    iget-object v2, v2, Lcom/foobnix/pdf/info/model/BookCSS;->downlodsPath:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 799
    new-instance v1, Ljava/io/File;

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v2

    iget-object v2, v2, Lcom/foobnix/pdf/info/model/BookCSS;->downlodsPath:Ljava/lang/String;

    invoke-virtual {v3}, Lcom/foobnix/opds/Link;->getDownloadName()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v2, v4}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 800
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 801
    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v3, Lcom/foobnix/opds/Link;->filePath:Ljava/lang/String;

    :cond_3
    move-object v1, v3

    goto/16 :goto_0

    :cond_4
    if-eqz v1, :cond_5

    .line 809
    invoke-interface {p3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5
    return-void
.end method
