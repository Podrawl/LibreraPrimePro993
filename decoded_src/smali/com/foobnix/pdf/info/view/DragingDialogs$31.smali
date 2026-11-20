.class Lcom/foobnix/pdf/info/view/DragingDialogs$31;
.super Lcom/foobnix/pdf/info/view/DragingPopup;
.source "DragingDialogs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs;->dialogShowContent(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$anchor:Landroid/widget/FrameLayout;

.field final synthetic val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

.field final synthetic val$onClickContent:Lcom/foobnix/pdf/info/view/ItemClickListenerWithReference;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/widget/FrameLayout;IILcom/foobnix/pdf/info/wrapper/DocumentController;Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/view/ItemClickListenerWithReference;)V
    .locals 0

    .line 2971
    iput-object p5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$31;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iput-object p6, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$31;->val$anchor:Landroid/widget/FrameLayout;

    iput-object p7, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$31;->val$onClickContent:Lcom/foobnix/pdf/info/view/ItemClickListenerWithReference;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/foobnix/pdf/info/view/DragingPopup;-><init>(Ljava/lang/String;Landroid/widget/FrameLayout;II)V

    return-void
.end method


# virtual methods
.method public getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
    .locals 10

    .line 2973
    sget v0, Lcom/foobnix/pdf/info/R$layout;->dialog_recent_books:I

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 2974
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$31;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    if-nez v0, :cond_0

    return-object p1

    .line 2978
    :cond_0
    sget v0, Lcom/foobnix/pdf/info/R$id;->mediaAttachments:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 2979
    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$31;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getMediaAttachments()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 2980
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    .line 2981
    sget v3, Lcom/foobnix/pdf/info/R$id;->mediaAttachmentsScroll:I

    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/view/View;->setVisibility(I)V

    .line 2982
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 2983
    const-string v4, ","

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 2984
    aget-object v4, v3, v2

    .line 2986
    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    const/4 v7, 0x1

    if-eqz v6, :cond_1

    .line 2987
    invoke-virtual {v4, v5}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v5

    add-int/2addr v5, v7

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    goto :goto_1

    :cond_1
    move-object v5, v4

    .line 2989
    :goto_1
    aget-object v3, v3, v7

    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6

    .line 2991
    new-instance v3, Landroid/widget/TextView;

    iget-object v8, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$31;->val$anchor:Landroid/widget/FrameLayout;

    invoke-virtual {v8}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v3, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2992
    new-instance v8, Ljava/lang/StringBuilder;

    const-string/jumbo v9, "\u25b6 "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, " ("

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {v6, v7}, Lcom/foobnix/pdf/info/ExtUtils;->readableFileSize(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ")"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/foobnix/android/utils/TxtUtils;->underline(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v5, 0x4

    .line 2993
    invoke-static {v5}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v6

    invoke-static {v5}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v7

    invoke-static {v5}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v8

    invoke-static {v5}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v5

    invoke-virtual {v3, v6, v7, v8, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2994
    sget v5, Lcom/foobnix/pdf/info/R$drawable;->bg_clickable:I

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 2995
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2996
    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$31$1;

    invoke-direct {v5, p0, v4}, Lcom/foobnix/pdf/info/view/DragingDialogs$31$1;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$31;Ljava/lang/String;)V

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto/16 :goto_0

    .line 3048
    :cond_2
    sget v0, Lcom/foobnix/pdf/info/R$id;->mediaAttachmentsScroll:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 3051
    :cond_3
    sget v0, Lcom/foobnix/pdf/info/R$id;->contentList:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    const v1, 0x106000d

    .line 3052
    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setSelector(I)V

    .line 3053
    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setVerticalScrollBarEnabled(Z)V

    .line 3055
    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$31$2;

    invoke-direct {v1, p0, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$31$2;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$31;Landroid/widget/ListView;)V

    const-wide/16 v2, 0x32

    .line 3078
    invoke-virtual {v0, v1, v2, v3}, Landroid/widget/ListView;->postDelayed(Ljava/lang/Runnable;J)Z

    return-object p1
.end method
