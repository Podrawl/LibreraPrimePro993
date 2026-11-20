.class Lcom/foobnix/pdf/info/view/DragingDialogs$10;
.super Lcom/foobnix/pdf/info/view/DragingPopup;
.source "DragingDialogs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs;->dialogOnMove(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

.field final synthetic val$updateUIRefresh:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/widget/FrameLayout;IILcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;)V
    .locals 0

    .line 663
    iput-object p5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$10;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iput-object p6, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$10;->val$updateUIRefresh:Ljava/lang/Runnable;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/foobnix/pdf/info/view/DragingPopup;-><init>(Ljava/lang/String;Landroid/widget/FrameLayout;II)V

    return-void
.end method


# virtual methods
.method public getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
    .locals 10

    .line 665
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$10;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    .line 666
    sget v0, Lcom/foobnix/pdf/info/R$layout;->dialog_move_manually:I

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 667
    sget v0, Lcom/foobnix/pdf/info/R$id;->onUp:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 668
    sget v1, Lcom/foobnix/pdf/info/R$id;->onDown:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 669
    sget v2, Lcom/foobnix/pdf/info/R$id;->onLeft:I

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    .line 670
    sget v3, Lcom/foobnix/pdf/info/R$id;->onRight:I

    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    .line 671
    sget v4, Lcom/foobnix/pdf/info/R$id;->onPlus:I

    invoke-virtual {p1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ImageView;

    .line 672
    sget v5, Lcom/foobnix/pdf/info/R$id;->onMinus:I

    invoke-virtual {p1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/ImageView;

    .line 673
    sget v6, Lcom/foobnix/pdf/info/R$id;->onCenter:I

    invoke-virtual {p1, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/ImageView;

    .line 674
    sget v7, Lcom/foobnix/pdf/info/R$id;->onCrop:I

    invoke-virtual {p1, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/ImageView;

    .line 676
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v8

    iget-boolean v8, v8, Lcom/foobnix/model/AppState;->isDayNotInvert:Z

    const/4 v9, -0x1

    if-eqz v8, :cond_0

    .line 677
    invoke-static {v0}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;)Landroid/widget/ImageView;

    .line 678
    invoke-static {v1}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;)Landroid/widget/ImageView;

    .line 679
    invoke-static {v2}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;)Landroid/widget/ImageView;

    .line 680
    invoke-static {v3}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;)Landroid/widget/ImageView;

    .line 681
    invoke-static {v4}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;)Landroid/widget/ImageView;

    .line 682
    invoke-static {v5}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;)Landroid/widget/ImageView;

    .line 683
    invoke-static {v6}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;)Landroid/widget/ImageView;

    .line 684
    invoke-static {v7}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;)Landroid/widget/ImageView;

    goto :goto_0

    .line 686
    :cond_0
    invoke-static {v0, v9}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 687
    invoke-static {v1, v9}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 688
    invoke-static {v2, v9}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 689
    invoke-static {v3, v9}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 690
    invoke-static {v4, v9}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 691
    invoke-static {v5, v9}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 692
    invoke-static {v6, v9}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 693
    invoke-static {v7, v9}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 696
    :goto_0
    new-instance v8, Lcom/foobnix/pdf/info/view/DragingDialogs$10$1;

    invoke-direct {v8, p0, v7}, Lcom/foobnix/pdf/info/view/DragingDialogs$10$1;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$10;Landroid/widget/ImageView;)V

    invoke-virtual {v7, v8}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 713
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v8

    iget-boolean v8, v8, Lcom/foobnix/model/AppSP;->isCrop:Z

    if-eqz v8, :cond_1

    .line 714
    sget v8, Lcom/foobnix/pdf/info/TintUtil;->COLOR_ORANGE:I

    invoke-static {v7, v8}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    goto :goto_1

    .line 717
    :cond_1
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v8

    iget-boolean v8, v8, Lcom/foobnix/model/AppState;->isDayNotInvert:Z

    if-eqz v8, :cond_2

    sget v9, Lcom/foobnix/pdf/info/TintUtil;->color:I

    .line 716
    :cond_2
    invoke-static {v7, v9}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 720
    :goto_1
    new-instance v7, Lcom/foobnix/pdf/info/view/DragingDialogs$10$2;

    invoke-direct {v7, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$10$2;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$10;)V

    .line 744
    invoke-virtual {v0, v7}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 745
    invoke-virtual {v1, v7}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 746
    invoke-virtual {v2, v7}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 747
    invoke-virtual {v3, v7}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 748
    invoke-virtual {v4, v7}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 749
    invoke-virtual {v5, v7}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 750
    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p1
.end method
