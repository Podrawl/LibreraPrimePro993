.class Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$43;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

.field final synthetic val$lc:Landroid/widget/LinearLayout;

.field final synthetic val$onDayColorImage:Landroid/widget/ImageView;

.field final synthetic val$onNigthColorImage:Landroid/widget/ImageView;

.field final synthetic val$padding:I

.field final synthetic val$textDayColor:Landroid/widget/TextView;

.field final synthetic val$textNigthColor:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43;Landroid/widget/LinearLayout;ILandroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ImageView;Landroid/widget/ImageView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 5620
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;->val$lc:Landroid/widget/LinearLayout;

    iput p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;->val$padding:I

    iput-object p4, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;->val$textDayColor:Landroid/widget/TextView;

    iput-object p5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;->val$textNigthColor:Landroid/widget/TextView;

    iput-object p6, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;->val$onDayColorImage:Landroid/widget/ImageView;

    iput-object p7, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;->val$onNigthColorImage:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 14

    .line 5624
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;->val$lc:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 5626
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->readColors:Ljava/lang/String;

    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v2, v0

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    const/4 v5, 0x2

    const/16 v6, 0x1e

    if-ge v4, v2, :cond_3

    aget-object v7, v0, v4

    .line 5627
    invoke-static {v7}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_0

    goto/16 :goto_1

    .line 5630
    :cond_0
    const-string v8, ","

    invoke-virtual {v7, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    .line 5631
    aget-object v8, v7, v3

    const/4 v9, 0x1

    aget-object v10, v7, v9

    aget-object v11, v7, v5

    filled-new-array {v8, v10, v11}, [Ljava/lang/Object;

    move-result-object v8

    const-string v10, "Split colors"

    invoke-static {v10, v8}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 5632
    aget-object v8, v7, v3

    .line 5633
    aget-object v10, v7, v9

    invoke-static {v10}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v10

    .line 5634
    aget-object v5, v7, v5

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    const/4 v11, 0x3

    .line 5635
    aget-object v7, v7, v11

    const-string v11, "0"

    invoke-virtual {v7, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    .line 5637
    new-instance v11, Lcom/foobnix/pdf/info/view/BorderTextView;

    iget-object v12, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

    iget-object v12, v12, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v12}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v12

    invoke-direct {v11, v12}, Lcom/foobnix/pdf/info/view/BorderTextView;-><init>(Landroid/content/Context;)V

    .line 5638
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v6}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v13

    .line 5639
    invoke-static {v6}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v6

    invoke-direct {v12, v13, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 5640
    iget v6, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;->val$padding:I

    invoke-virtual {v12, v6, v6, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 5641
    invoke-virtual {v11, v12}, Lcom/foobnix/pdf/info/view/BorderTextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v6, 0x11

    .line 5642
    invoke-virtual {v11, v6}, Lcom/foobnix/pdf/info/view/BorderTextView;->setGravity(I)V

    .line 5643
    invoke-virtual {v11, v10}, Lcom/foobnix/pdf/info/view/BorderTextView;->setBackgroundColor(I)V

    .line 5644
    iget-object v6, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

    iget-object v6, v6, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v6}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->isTextFormat()Z

    move-result v6

    if-nez v6, :cond_1

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v6

    iget-boolean v6, v6, Lcom/foobnix/model/AppState;->isCustomizeBgAndColors:Z

    if-eqz v6, :cond_2

    .line 5645
    :cond_1
    invoke-virtual {v11, v8}, Lcom/foobnix/pdf/info/view/BorderTextView;->setText(Ljava/lang/CharSequence;)V

    .line 5646
    invoke-virtual {v11, v5}, Lcom/foobnix/pdf/info/view/BorderTextView;->setTextColor(I)V

    const/4 v6, 0x0

    .line 5647
    invoke-virtual {v11, v6, v9}, Lcom/foobnix/pdf/info/view/BorderTextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 5650
    :cond_2
    new-instance v6, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29$1;

    invoke-direct {v6, p0, v7, v5, v10}, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29$1;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;ZII)V

    invoke-virtual {v11, v6}, Lcom/foobnix/pdf/info/view/BorderTextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 5679
    iget-object v5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;->val$lc:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    .line 5683
    :cond_3
    new-instance v0, Landroid/widget/ImageView;

    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

    iget-object v2, v2, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v2}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 5684
    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

    iget-object v2, v2, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    sget v4, Lcom/foobnix/pdf/info/R$string;->no_tint:I

    invoke-virtual {v2, v4}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 5685
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v6}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v4

    .line 5686
    invoke-static {v6}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v7

    invoke-direct {v2, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 5687
    iget v4, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;->val$padding:I

    invoke-virtual {v2, v4, v4, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 5688
    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 5689
    sget-object v2, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 5691
    invoke-static {v3}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->getBgImageDayDrawable(Z)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 5693
    new-instance v2, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29$2;

    invoke-direct {v2, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29$2;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;)V

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 5707
    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;->val$lc:Landroid/widget/LinearLayout;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v4

    iget-object v4, v4, Lcom/foobnix/model/AppState;->readColors:Ljava/lang/String;

    invoke-virtual {v4, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v1, v1

    div-int/2addr v1, v5

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    .line 5712
    new-instance v0, Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

    iget-object v1, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 5713
    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

    iget-object v1, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    sget v2, Lcom/foobnix/pdf/info/R$string;->no_tint:I

    invoke-virtual {v1, v2}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 5714
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v6}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v2

    .line 5715
    invoke-static {v6}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v4

    invoke-direct {v1, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 5716
    iget v2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;->val$padding:I

    invoke-virtual {v1, v2, v2, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 5717
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 5718
    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 5720
    invoke-static {v3}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->getBgImageNightDrawable(Z)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 5722
    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29$3;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29$3;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 5734
    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;->val$lc:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method
