.class Lcom/foobnix/pdf/info/view/DragingDialogs$43$31;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

.field final synthetic val$colorsLine:Ljava/lang/Runnable;

.field final synthetic val$padding:I


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43;ILjava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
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

    .line 5799
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

    iput p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31;->val$padding:I

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31;->val$colorsLine:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 18

    move-object/from16 v1, p0

    .line 5801
    new-instance v8, Landroid/app/AlertDialog$Builder;

    iget-object v0, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-direct {v8, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 5802
    sget v0, Lcom/foobnix/pdf/info/R$string;->customize:I

    invoke-virtual {v8, v0}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 5804
    new-instance v9, Landroid/widget/LinearLayout;

    iget-object v0, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-direct {v9, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v10, 0x1

    .line 5805
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 5807
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->readColors:Ljava/lang/String;

    const-string v2, ";"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v11

    array-length v12, v11

    const/4 v13, 0x0

    move v14, v13

    :goto_0
    if-ge v14, v12, :cond_1

    aget-object v0, v11, v14

    .line 5808
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    move/from16 v17, v10

    goto/16 :goto_1

    .line 5811
    :cond_0
    const-string v2, ","

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    .line 5812
    aget-object v2, v6, v13

    aget-object v3, v6, v10

    const/4 v4, 0x2

    aget-object v5, v6, v4

    filled-new-array {v2, v3, v5}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "Split colors"

    invoke-static {v3, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 5813
    aget-object v5, v6, v13

    .line 5814
    aget-object v2, v6, v10

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    .line 5815
    aget-object v3, v6, v4

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    const/4 v7, 0x3

    .line 5816
    aget-object v7, v6, v7

    const-string v15, "0"

    invoke-virtual {v7, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    move v15, v7

    .line 5818
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v4, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

    iget-object v4, v4, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v4}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v4

    invoke-direct {v7, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 5819
    invoke-virtual {v7, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 5820
    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 5822
    new-instance v0, Landroid/widget/TextView;

    iget-object v4, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

    iget-object v4, v4, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v4}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v4

    invoke-direct {v0, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 5823
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v16, 0x3c

    invoke-static/range {v16 .. v16}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v13

    const/16 v16, 0x1e

    .line 5824
    invoke-static/range {v16 .. v16}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v10

    invoke-direct {v4, v13, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 5825
    iget v10, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31;->val$padding:I

    invoke-virtual {v4, v10, v10, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 5826
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v4, 0x11

    .line 5827
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 5828
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 5829
    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5830
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v4, 0x0

    const/4 v10, 0x1

    .line 5831
    invoke-virtual {v0, v4, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 5832
    invoke-static {v15}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 5834
    new-instance v4, Landroid/widget/TextView;

    iget-object v13, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

    iget-object v13, v13, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v13}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v13

    invoke-direct {v4, v13}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 5835
    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setEms(I)V

    .line 5837
    new-instance v10, Landroid/widget/TextView;

    iget-object v13, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

    iget-object v13, v13, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v13}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v13

    invoke-direct {v10, v13}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/4 v13, 0x2

    .line 5838
    invoke-virtual {v10, v13}, Landroid/widget/TextView;->setEms(I)V

    .line 5840
    new-instance v13, Landroid/widget/TextView;

    iget-object v15, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

    iget-object v15, v15, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v15}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v15

    invoke-direct {v13, v15}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/16 v17, 0x1

    .line 5841
    aget-object v15, v6, v17

    invoke-static {v15}, Lcom/foobnix/android/utils/TxtUtils;->underline(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v15

    invoke-virtual {v13, v15}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v15, 0x5

    .line 5842
    invoke-virtual {v13, v15}, Landroid/widget/TextView;->setEms(I)V

    .line 5843
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v13, v2}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    move v2, v3

    .line 5845
    new-instance v3, Landroid/widget/TextView;

    iget-object v15, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

    iget-object v15, v15, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v15}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v15

    invoke-direct {v3, v15}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/4 v15, 0x2

    .line 5846
    aget-object v15, v6, v15

    invoke-static {v15}, Lcom/foobnix/android/utils/TxtUtils;->underline(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v15

    invoke-virtual {v3, v15}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v15, 0x5

    .line 5847
    invoke-virtual {v3, v15}, Landroid/widget/TextView;->setEms(I)V

    .line 5848
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 5850
    invoke-virtual {v7, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 5851
    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 5852
    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 5853
    invoke-virtual {v7, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 5854
    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object v2, v0

    .line 5856
    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1;

    move-object v4, v13

    invoke-direct/range {v0 .. v7}, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$1;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43$31;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Ljava/lang/String;[Ljava/lang/String;Landroid/widget/LinearLayout;)V

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 5890
    invoke-virtual {v9, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :goto_1
    add-int/lit8 v14, v14, 0x1

    move/from16 v10, v17

    const/4 v13, 0x0

    goto/16 :goto_0

    .line 5893
    :cond_1
    invoke-virtual {v8, v9}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 5895
    sget v0, Lcom/foobnix/pdf/info/R$string;->apply:I

    new-instance v2, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$2;

    invoke-direct {v2, v1, v9}, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$2;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43$31;Landroid/widget/LinearLayout;)V

    invoke-virtual {v8, v0, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 5908
    sget v0, Lcom/foobnix/pdf/info/R$string;->cancel:I

    new-instance v2, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$3;

    invoke-direct {v2, v1}, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31$3;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43$31;)V

    invoke-virtual {v8, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 5914
    invoke-virtual {v8}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method
