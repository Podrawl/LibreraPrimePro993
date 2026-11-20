.class Lcom/foobnix/pdf/info/view/DragingDialogs$14;
.super Lcom/foobnix/pdf/info/view/DragingPopup;
.source "DragingDialogs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs;->dialogSearchText(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$anchor:Landroid/widget/FrameLayout;

.field final synthetic val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

.field final synthetic val$text:Ljava/lang/String;


# direct methods
.method constructor <init>(ILandroid/widget/FrameLayout;IILjava/lang/String;Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
    .locals 0

    .line 1384
    iput-object p5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14;->val$text:Ljava/lang/String;

    iput-object p6, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14;->val$anchor:Landroid/widget/FrameLayout;

    iput-object p7, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/foobnix/pdf/info/view/DragingPopup;-><init>(ILandroid/widget/FrameLayout;II)V

    return-void
.end method


# virtual methods
.method public getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
    .locals 13

    .line 1386
    sget v0, Lcom/foobnix/pdf/info/R$layout;->search_dialog:I

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 1388
    sget v0, Lcom/foobnix/pdf/info/R$id;->edit1:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Landroid/widget/EditText;

    .line 1390
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14;->val$text:Ljava/lang/String;

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1391
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14;->val$text:Ljava/lang/String;

    invoke-virtual {v3, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 1393
    :cond_0
    sget-object v0, Lcom/foobnix/pdf/info/view/DragingDialogs;->lastSearchText:Ljava/lang/String;

    invoke-virtual {v3, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1396
    :goto_0
    sget v0, Lcom/foobnix/pdf/info/R$id;->progressBarSearch:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lcom/foobnix/pdf/info/view/MyProgressBar;

    .line 1397
    sget v0, Lcom/foobnix/pdf/info/R$id;->searching:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Landroid/widget/TextView;

    .line 1398
    sget v0, Lcom/foobnix/pdf/info/R$id;->grid1:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Landroid/widget/GridView;

    const/16 v0, 0x50

    .line 1399
    invoke-static {v0}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v0

    invoke-virtual {v6, v0}, Landroid/widget/GridView;->setColumnWidth(I)V

    .line 1401
    new-instance v7, Lcom/foobnix/pdf/info/view/DragingDialogs$14$1;

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14;->val$anchor:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x1090009

    invoke-direct {v7, p0, v0, v1}, Lcom/foobnix/pdf/info/view/DragingDialogs$14$1;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$14;Landroid/content/Context;I)V

    .line 1414
    invoke-virtual {v6, v7}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 1415
    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$2;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$14$2;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$14;)V

    invoke-virtual {v6, v0}, Landroid/widget/GridView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 1421
    sget v0, Lcom/foobnix/pdf/info/R$id;->imageClear:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 1422
    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$14$3;

    invoke-direct {v1, p0, v3, v4, v7}, Lcom/foobnix/pdf/info/view/DragingDialogs$14$3;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$14;Landroid/widget/EditText;Landroid/widget/TextView;Lcom/foobnix/android/utils/BaseItemLayoutAdapter;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1437
    sget v0, Lcom/foobnix/pdf/info/R$id;->onSearch:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 1438
    invoke-static {v0}, Lcom/foobnix/pdf/info/TintUtil;->setTintBg(Landroid/view/View;)V

    .line 1440
    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$14$4;

    invoke-direct {v1, p0, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$14$4;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$14;Landroid/view/View;)V

    invoke-static {v3, v1}, Lcom/foobnix/pdf/info/view/EditTextHelper;->enableKeyboardSearch(Landroid/widget/EditText;Ljava/lang/Runnable;)V

    .line 1446
    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14;->val$anchor:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/foobnix/pdf/info/R$string;->searching_please_wait_:I

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    .line 1447
    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getPageCount()I

    move-result v11

    .line 1449
    new-instance v8, Lcom/foobnix/pdf/info/view/DragingDialogs$14$5;

    move-object v9, v4

    move-object v4, v8

    move-object v8, v6

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v6

    move-object v12, v7

    move-object v7, v5

    move-object v5, p0

    invoke-direct/range {v4 .. v12}, Lcom/foobnix/pdf/info/view/DragingDialogs$14$5;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$14;Landroid/os/Looper;Lcom/foobnix/pdf/info/view/MyProgressBar;Landroid/widget/GridView;Landroid/widget/TextView;Ljava/lang/String;ILcom/foobnix/android/utils/BaseItemLayoutAdapter;)V

    move-object v5, v7

    move-object v7, v12

    .line 1485
    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$14$6;

    move-object v2, p0

    move-object v6, v8

    move-object v8, v4

    move-object v4, v9

    invoke-direct/range {v1 .. v8}, Lcom/foobnix/pdf/info/view/DragingDialogs$14$6;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$14;Landroid/widget/EditText;Landroid/widget/TextView;Lcom/foobnix/pdf/info/view/MyProgressBar;Landroid/widget/GridView;Lcom/foobnix/android/utils/BaseItemLayoutAdapter;Landroid/os/Handler;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p1
.end method
