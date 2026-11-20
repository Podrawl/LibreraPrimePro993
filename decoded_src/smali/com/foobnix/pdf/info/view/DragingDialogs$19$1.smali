.class Lcom/foobnix/pdf/info/view/DragingDialogs$19$1;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$19;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

.field final synthetic val$customsLayout:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$19;Landroid/widget/LinearLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1657
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$1;->val$customsLayout:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 1660
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$1;->val$customsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1661
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->customConfigColors:Ljava/lang/String;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_4

    aget-object v3, v0, v2

    .line 1662
    invoke-static {v3}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_2

    .line 1665
    :cond_0
    new-instance v4, Landroid/widget/ImageView;

    iget-object v5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    iget-object v5, v5, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v5}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1666
    const-string v5, "H"

    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 1667
    sget v5, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_695_text_background:I

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_1

    .line 1668
    :cond_1
    const-string v5, "U"

    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 1669
    sget v5, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_104_underline:I

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_1

    .line 1670
    :cond_2
    const-string v5, "S"

    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 1671
    sget v5, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_105_strikethrough:I

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_3
    :goto_1
    const/4 v5, 0x1

    .line 1673
    invoke-virtual {v3, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    .line 1674
    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    .line 1675
    invoke-static {v4, v5}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 1677
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v7, 0x23

    invoke-static {v7}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v8

    .line 1678
    invoke-static {v7}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v7

    invoke-direct {v6, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v7, 0x5

    .line 1679
    invoke-static {v7}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v7

    .line 1680
    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1681
    invoke-virtual {v4, v7, v7, v7, v7}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 1682
    iget-object v7, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$1;->val$customsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1684
    new-instance v6, Lcom/foobnix/pdf/info/view/DragingDialogs$19$1$1;

    invoke-direct {v6, p0, v3, v5}, Lcom/foobnix/pdf/info/view/DragingDialogs$19$1$1;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$19$1;Ljava/lang/String;I)V

    invoke-virtual {v4, v6}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1698
    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$19$1$2;

    invoke-direct {v5, p0, v3, v4}, Lcom/foobnix/pdf/info/view/DragingDialogs$19$1$2;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$19$1;Ljava/lang/String;Landroid/widget/ImageView;)V

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    return-void
.end method
