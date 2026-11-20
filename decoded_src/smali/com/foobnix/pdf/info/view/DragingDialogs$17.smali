.class Lcom/foobnix/pdf/info/view/DragingDialogs$17;
.super Lcom/foobnix/pdf/info/view/DragingPopup;
.source "DragingDialogs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs;->dialogFooterNotes(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

.field final synthetic val$updateLinks:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(ILandroid/widget/FrameLayout;IILcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;)V
    .locals 0

    .line 1571
    iput-object p5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$17;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iput-object p6, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$17;->val$updateLinks:Ljava/lang/Runnable;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/foobnix/pdf/info/view/DragingPopup;-><init>(ILandroid/widget/FrameLayout;II)V

    return-void
.end method


# virtual methods
.method public getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
    .locals 9

    .line 1573
    sget v0, Lcom/foobnix/pdf/info/R$layout;->dialog_footer_notes:I

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 1574
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/sys/TempHolder;->linkPage:I

    add-int/lit8 v0, v0, 0x1

    .line 1575
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/model/AppState;->selectedText:Ljava/lang/String;

    .line 1577
    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$17;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v2}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurentPageFirst1()I

    move-result v2

    .line 1579
    sget v3, Lcom/foobnix/pdf/info/R$id;->goTo:I

    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 1580
    sget v4, Lcom/foobnix/pdf/info/R$id;->footerNumber:I

    invoke-virtual {p1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 1581
    sget v5, Lcom/foobnix/pdf/info/R$id;->goBack:I

    invoke-virtual {p1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 1582
    sget v6, Lcom/foobnix/pdf/info/R$id;->text:I

    invoke-virtual {p1, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    .line 1583
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v7

    iget v7, v7, Lcom/foobnix/pdf/info/model/BookCSS;->fontSizeSp:I

    int-to-float v7, v7

    const v8, 0x3f59999a    # 0.85f

    mul-float/2addr v7, v8

    const/high16 v8, 0x41600000    # 14.0f

    invoke-static {v8, v7}, Ljava/lang/Math;->max(FF)F

    move-result v7

    .line 1584
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1585
    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    filled-new-array {v7, v1}, [Ljava/lang/Object;

    move-result-object v7

    const-string v8, "FONT-SIZE"

    invoke-static {v8, v7}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 1587
    invoke-static {v1}, Lcom/foobnix/android/utils/TxtUtils;->getFooterNoteNumber(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1589
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$17;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    sget v8, Lcom/foobnix/pdf/info/R$string;->go_to_page_dialog:I

    invoke-virtual {v7, v8}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, " "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1590
    iget-object v4, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$17;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v4}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentChapterFile()Ljava/lang/String;

    move-result-object v4

    .line 1592
    iget-object v7, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$17;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v7, v1, v4}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getFootNote(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1593
    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    if-eqz v0, :cond_0

    .line 1594
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppSP;->isDouble:Z

    if-eqz v1, :cond_1

    :cond_0
    const/16 v1, 0x8

    .line 1595
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1596
    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1599
    :cond_1
    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$17;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getOffsetY()F

    move-result v1

    float-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 1601
    new-instance v4, Lcom/foobnix/pdf/info/view/DragingDialogs$17$1;

    invoke-direct {v4, p0, v1, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$17$1;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$17;Ljava/lang/Integer;I)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1614
    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$17$2;

    invoke-direct {v0, p0, v2, v1}, Lcom/foobnix/pdf/info/view/DragingDialogs$17$2;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$17;ILjava/lang/Integer;)V

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1624
    invoke-static {v3}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 1625
    invoke-static {v5}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    return-object p1
.end method
