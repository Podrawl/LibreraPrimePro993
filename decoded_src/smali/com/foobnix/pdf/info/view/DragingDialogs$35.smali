.class Lcom/foobnix/pdf/info/view/DragingDialogs$35;
.super Lcom/foobnix/pdf/info/view/DragingPopup;
.source "DragingDialogs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs;->dialogPageFlipping(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$onRefresh:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/widget/FrameLayout;IILjava/lang/Runnable;)V
    .locals 0

    .line 3235
    iput-object p5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$35;->val$onRefresh:Ljava/lang/Runnable;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/foobnix/pdf/info/view/DragingPopup;-><init>(Ljava/lang/String;Landroid/widget/FrameLayout;II)V

    return-void
.end method


# virtual methods
.method public getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
    .locals 4

    .line 3237
    sget v0, Lcom/foobnix/pdf/info/R$layout;->dialog_flipping_pages:I

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 3239
    sget v0, Lcom/foobnix/pdf/info/R$id;->isScrollAnimation:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    .line 3241
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppSP;->readingMode:I

    const/4 v3, 0x2

    if-ne v1, v3, :cond_0

    goto :goto_0

    :cond_0
    const/16 v2, 0x8

    .line 3240
    :goto_0
    invoke-virtual {v0, v2}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 3242
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isScrollAnimation:Z

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 3243
    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$35$1;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$35$1;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$35;)V

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 3249
    sget v0, Lcom/foobnix/pdf/info/R$id;->isLoopAutoplay:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    .line 3250
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isLoopAutoplay:Z

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 3251
    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$35$2;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$35$2;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$35;)V

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 3257
    sget v0, Lcom/foobnix/pdf/info/R$id;->isShowToolBar:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    .line 3258
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isShowToolBar:Z

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 3259
    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$35$3;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$35$3;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$35;)V

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 3268
    sget v0, Lcom/foobnix/pdf/info/R$id;->flippingInterval:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/foobnix/pdf/info/view/CustomSeek;

    .line 3269
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->flippingInterval:I

    const/4 v2, 0x1

    const/16 v3, 0xf0

    invoke-virtual {v0, v2, v3, v1}, Lcom/foobnix/pdf/info/view/CustomSeek;->init(III)V

    .line 3270
    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$35$4;

    invoke-direct {v1, p0, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$35$4;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$35;Lcom/foobnix/pdf/info/view/CustomSeek;)V

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/view/CustomSeek;->setOnSeekChanged(Lcom/foobnix/android/utils/IntegerResponse;)V

    .line 3277
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget v2, v2, Lcom/foobnix/model/AppState;->flippingInterval:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/view/CustomSeek;->setValueText(Ljava/lang/String;)V

    .line 3279
    sget v0, Lcom/foobnix/pdf/info/R$id;->flippingStart:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$35$5;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$35$5;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$35;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3285
    sget v0, Lcom/foobnix/pdf/info/R$id;->flippingStop:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$35$6;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$35$6;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$35;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p1
.end method
