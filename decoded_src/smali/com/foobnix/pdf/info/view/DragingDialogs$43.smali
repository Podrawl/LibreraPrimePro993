.class Lcom/foobnix/pdf/info/view/DragingDialogs$43;
.super Lcom/foobnix/pdf/info/view/DragingPopup;
.source "DragingDialogs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs;->dialogPreferences(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$anchor:Landroid/widget/FrameLayout;

.field final synthetic val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

.field final synthetic val$onRefresh:Ljava/lang/Runnable;

.field final synthetic val$updateUIRefresh:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(ILandroid/widget/FrameLayout;IILcom/foobnix/pdf/info/wrapper/DocumentController;Landroid/widget/FrameLayout;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 0

    .line 5141
    iput-object p5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iput-object p6, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$anchor:Landroid/widget/FrameLayout;

    iput-object p7, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$updateUIRefresh:Ljava/lang/Runnable;

    iput-object p8, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$onRefresh:Ljava/lang/Runnable;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/foobnix/pdf/info/view/DragingPopup;-><init>(ILandroid/widget/FrameLayout;II)V

    return-void
.end method

.method static synthetic lambda$getContentView$0(Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;I)Z
    .locals 1

    .line 5226
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iput p2, v0, Lcom/foobnix/model/AppState;->fullScreenMode:I

    .line 5227
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object p2

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->fullScreenMode:I

    invoke-static {p2, v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->chooseFullScreen(Landroid/app/Activity;I)V

    .line 5228
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->isTextFormat()Z

    move-result p2

    if-eqz p2, :cond_1

    if-eqz p1, :cond_0

    .line 5230
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 5232
    :cond_0
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->restartActivity()V

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$getContentView$1(Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 2

    .line 5225
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/foobnix/pdf/info/view/DragingDialogs$43$$ExternalSyntheticLambda0;-><init>(Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;)V

    .line 5235
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p0

    iget p0, p0, Lcom/foobnix/model/AppState;->fullScreenMode:I

    .line 5225
    invoke-static {v0, p2, v1, p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->showFullScreenPopup(Landroid/app/Activity;Landroid/view/View;Lcom/foobnix/android/utils/IntegerResponse;I)V

    return-void
.end method


# virtual methods
.method public getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
    .locals 13

    .line 5143
    sget v0, Lcom/foobnix/pdf/info/R$layout;->dialog_prefs:I

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 5146
    sget v0, Lcom/foobnix/pdf/info/R$id;->topPanelLine:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 5147
    sget v1, Lcom/foobnix/pdf/info/R$id;->topPanelLineDiv:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const/16 v3, 0x8

    .line 5150
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 5151
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->isTextFormat()Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 5155
    sget v0, Lcom/foobnix/pdf/info/R$id;->onRecent:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 5156
    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$1;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$43$1;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 5162
    sget v0, Lcom/foobnix/pdf/info/R$id;->onRotate:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 5163
    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$2;

    invoke-direct {v1, p0, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$43$2;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43;Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 5170
    sget v0, Lcom/foobnix/pdf/info/R$id;->onPageFlip:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$3;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$43$3;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 5177
    sget v0, Lcom/foobnix/pdf/info/R$id;->onBrightness:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 5178
    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$4;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$43$4;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 5184
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isDayNotInvert:Z

    if-nez v1, :cond_1

    .line 5185
    sget v1, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_232_sun:I

    goto :goto_1

    .line 5186
    :cond_1
    sget v1, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_231_moon:I

    .line 5184
    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 5188
    sget v0, Lcom/foobnix/pdf/info/R$id;->onCrop:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 5191
    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$5;

    invoke-direct {v1, p0, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$43$5;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43;Landroid/widget/ImageView;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 5200
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppSP;->isCrop:Z

    const v4, -0x333334

    if-nez v1, :cond_2

    sget v1, Lcom/foobnix/pdf/info/TintUtil;->COLOR_TINT_GRAY:I

    goto :goto_2

    :cond_2
    move v1, v4

    :goto_2
    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 5202
    sget v0, Lcom/foobnix/pdf/info/R$id;->bookCut:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 5205
    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$6;

    invoke-direct {v1, p0, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$43$6;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43;Landroid/widget/ImageView;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 5221
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppSP;->isCut:Z

    if-nez v1, :cond_3

    sget v4, Lcom/foobnix/pdf/info/TintUtil;->COLOR_TINT_GRAY:I

    :cond_3
    invoke-static {v0, v4}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 5223
    sget v0, Lcom/foobnix/pdf/info/R$id;->onFullScreen:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iget-object v4, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$onRefresh:Ljava/lang/Runnable;

    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$43$$ExternalSyntheticLambda1;

    invoke-direct {v5, v1, v4}, Lcom/foobnix/pdf/info/view/DragingDialogs$43$$ExternalSyntheticLambda1;-><init>(Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 5237
    sget v0, Lcom/foobnix/pdf/info/R$id;->onTTS:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 5238
    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$7;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$43$7;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 5245
    sget v0, Lcom/foobnix/pdf/info/R$id;->onPin:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 5246
    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$8;

    invoke-direct {v1, p0, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$43$8;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43;Landroid/widget/ImageView;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 5257
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isShowToolBar:Z

    if-eqz v1, :cond_4

    .line 5258
    sget v1, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_415_push_pin:I

    goto :goto_3

    .line 5259
    :cond_4
    sget v1, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_305_no_symbol:I

    .line 5257
    :goto_3
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 5263
    sget v0, Lcom/foobnix/pdf/info/R$id;->isPreText:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    .line 5264
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isPreText:Z

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 5265
    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$9;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$43$9;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43;)V

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 5271
    sget-object v1, Lorg/ebookdroid/BookType;->TXT:Lorg/ebookdroid/BookType;

    iget-object v4, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v4}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentBook()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v1

    const/4 v4, 0x1

    if-nez v1, :cond_6

    sget-object v1, Lorg/ebookdroid/BookType;->ZIP:Lorg/ebookdroid/BookType;

    iget-object v5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    .line 5272
    invoke-virtual {v5}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentBook()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v5}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v5

    .line 5271
    invoke-virtual {v1, v5}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    goto :goto_4

    :cond_5
    move v1, v2

    goto :goto_5

    :cond_6
    :goto_4
    move v1, v4

    :goto_5
    if-eqz v1, :cond_7

    move v5, v2

    goto :goto_6

    :cond_7
    move v5, v3

    .line 5273
    :goto_6
    invoke-virtual {v0, v5}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 5275
    sget v0, Lcom/foobnix/pdf/info/R$id;->isLineBreaksText:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    .line 5276
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v5

    iget-boolean v5, v5, Lcom/foobnix/model/AppState;->isLineBreaksText:Z

    invoke-virtual {v0, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 5277
    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$43$10;

    invoke-direct {v5, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$43$10;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43;)V

    invoke-virtual {v0, v5}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 5284
    invoke-virtual {v0, v3}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 5288
    sget v0, Lcom/foobnix/pdf/info/R$id;->isLineTitleBoldText:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    .line 5289
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v5

    iget-boolean v5, v5, Lcom/foobnix/model/AppState;->isLineTitleBoldText:Z

    invoke-virtual {v0, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 5290
    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$43$11;

    invoke-direct {v5, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$43$11;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43;)V

    invoke-virtual {v0, v5}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 5296
    invoke-virtual {v0, v3}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 5302
    sget v0, Lcom/foobnix/pdf/info/R$id;->isCharacterEncoding:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    .line 5304
    invoke-virtual {v0}, Landroid/widget/CheckBox;->getParent()Landroid/view/ViewParent;

    move-result-object v5

    check-cast v5, Landroid/view/View;

    if-nez v1, :cond_9

    .line 5305
    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentBook()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    const-string v6, ".pdb"

    invoke-virtual {v1, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8

    goto :goto_7

    :cond_8
    move v1, v3

    goto :goto_8

    :cond_9
    :goto_7
    move v1, v2

    .line 5304
    :goto_8
    invoke-virtual {v5, v1}, Landroid/view/View;->setVisibility(I)V

    .line 5308
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isCharacterEncoding:Z

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 5309
    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$12;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$43$12;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43;)V

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 5315
    sget v0, Lcom/foobnix/pdf/info/R$id;->characterEncoding:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 5316
    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->isTextFormat()Z

    move-result v1

    if-eqz v1, :cond_a

    move v1, v2

    goto :goto_9

    :cond_a
    move v1, v3

    :goto_9
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 5317
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/model/AppState;->characterEncoding:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5318
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 5320
    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$13;

    invoke-direct {v1, p0, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$43$13;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43;Landroid/widget/TextView;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 5344
    sget v0, Lcom/foobnix/pdf/info/R$id;->moreSettings:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 5345
    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->isTextFormat()Z

    move-result v1

    if-eqz v1, :cond_b

    move v1, v2

    goto :goto_a

    :cond_b
    move v1, v3

    :goto_a
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 5346
    sget v1, Lcom/foobnix/pdf/info/R$id;->moreSettingsDiv:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iget-object v5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v5}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->isTextFormat()Z

    move-result v5

    if-eqz v5, :cond_c

    move v5, v2

    goto :goto_b

    :cond_c
    move v5, v3

    :goto_b
    invoke-virtual {v1, v5}, Landroid/view/View;->setVisibility(I)V

    .line 5354
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$14;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$43$14;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 5360
    sget v0, Lcom/foobnix/pdf/info/R$id;->performanceSettigns:I

    .line 5361
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object v0

    .line 5362
    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$15;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$43$15;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 5368
    sget v0, Lcom/foobnix/pdf/info/R$id;->statusBarSettings:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object v0

    .line 5369
    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$16;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$43$16;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 5375
    sget v0, Lcom/foobnix/pdf/info/R$id;->fontSizeSp:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/foobnix/pdf/info/view/CustomSeek;

    .line 5376
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/pdf/info/model/BookCSS;->fontSizeSp:I

    const/16 v5, 0xa

    const/16 v6, 0x46

    invoke-virtual {v0, v5, v6, v1}, Lcom/foobnix/pdf/info/view/CustomSeek;->init(III)V

    .line 5377
    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$17;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$43$17;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43;)V

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/view/CustomSeek;->setOnSeekChanged(Lcom/foobnix/android/utils/IntegerResponse;)V

    .line 5383
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v5, ""

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v5

    iget v5, v5, Lcom/foobnix/pdf/info/model/BookCSS;->fontSizeSp:I

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/view/CustomSeek;->setValueText(Ljava/lang/String;)V

    .line 5385
    sget v0, Lcom/foobnix/pdf/info/R$id;->fontSizeLayout:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentBook()Ljava/io/File;

    move-result-object v1

    .line 5386
    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    .line 5385
    invoke-static {v1}, Lcom/foobnix/pdf/info/ExtUtils;->isTextFomat(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_d

    move v1, v2

    goto :goto_c

    :cond_d
    move v1, v3

    :goto_c
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 5389
    sget v0, Lcom/foobnix/pdf/info/R$id;->fontNameSelectionLayout:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 5390
    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentBook()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/foobnix/pdf/info/ExtUtils;->isTextFomat(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_e

    move v1, v2

    goto :goto_d

    :cond_e
    move v1, v3

    :goto_d
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 5394
    sget v0, Lcom/foobnix/pdf/info/R$id;->textFontName:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 5395
    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$18;

    invoke-direct {v1, p0, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$43$18;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43;Landroid/widget/TextView;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 5415
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/pdf/info/model/BookCSS;->displayFontName:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/TxtUtils;->underline(Landroid/widget/TextView;Ljava/lang/String;)Landroid/widget/TextView;

    .line 5417
    sget v1, Lcom/foobnix/pdf/info/R$id;->moreFontSettings:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 5418
    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$43$19;

    invoke-direct {v5, p0, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$43$19;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43;Landroid/widget/TextView;)V

    invoke-virtual {v1, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 5428
    sget v1, Lcom/foobnix/pdf/info/R$id;->downloadFonts:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 5429
    invoke-static {}, Lcom/foobnix/pdf/info/FontExtractor;->hasZipFonts()Z

    move-result v5

    if-eqz v5, :cond_f

    move v2, v3

    :cond_f
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 5430
    new-instance v2, Lcom/foobnix/pdf/info/view/DragingDialogs$43$20;

    invoke-direct {v2, p0, v1, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$43$20;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43;Landroid/view/View;Landroid/widget/TextView;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 5437
    sget v0, Lcom/foobnix/pdf/info/R$id;->isCropBorders:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    .line 5438
    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->isCropCurrentBook()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 5439
    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$21;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$43$21;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43;)V

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 5446
    sget v0, Lcom/foobnix/pdf/info/R$id;->isReverseKyes:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    .line 5447
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isReverseKeys:Z

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 5448
    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$22;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$43$22;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43;)V

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 5454
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isUseVolumeKeys:Z

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setEnabled(Z)V

    .line 5456
    sget v1, Lcom/foobnix/pdf/info/R$id;->isUseVolumeKeys:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/CheckBox;

    .line 5457
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/model/AppState;->isUseVolumeKeys:Z

    invoke-virtual {v1, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 5458
    new-instance v2, Lcom/foobnix/pdf/info/view/DragingDialogs$43$23;

    invoke-direct {v2, p0, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$43$23;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43;Landroid/widget/CheckBox;)V

    invoke-virtual {v1, v2}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 5467
    sget v0, Lcom/foobnix/pdf/info/R$id;->screenOrientation:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 5468
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getRotationText()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 5469
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 5471
    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$24;

    invoke-direct {v1, p0, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$43$24;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43;Landroid/widget/TextView;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 5493
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$onRefresh:Ljava/lang/Runnable;

    invoke-static {v0, p1, v1}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->showBlueLigthDialogAndBrightness(Landroid/app/Activity;Landroid/view/View;Ljava/lang/Runnable;)V

    .line 5497
    sget v0, Lcom/foobnix/pdf/info/R$id;->selectedDictionaly:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 5498
    invoke-static {}, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->getSelectedDictionaryUnderline()Landroid/text/Spanned;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5499
    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$25;

    invoke-direct {v1, p0, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$43$25;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43;Landroid/widget/TextView;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 5509
    sget v0, Lcom/foobnix/pdf/info/R$id;->isRememberDictionary:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isRememberDictionary:Z

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 5510
    sget v0, Lcom/foobnix/pdf/info/R$id;->isRememberDictionary:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$26;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$43$26;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43;)V

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 5518
    sget v0, Lcom/foobnix/pdf/info/R$id;->textCustomizeFontBGColor:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 5519
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isCustomizeBgAndColors:Z

    if-nez v1, :cond_11

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->isTextFormat()Z

    move-result v1

    if-eqz v1, :cond_10

    goto :goto_e

    .line 5522
    :cond_10
    sget v1, Lcom/foobnix/pdf/info/R$string;->customize_background_color:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    goto :goto_f

    .line 5520
    :cond_11
    :goto_e
    sget v1, Lcom/foobnix/pdf/info/R$string;->customize_font_background_colors:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 5525
    :goto_f
    sget v0, Lcom/foobnix/pdf/info/R$id;->onDayColorImage:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Landroid/widget/ImageView;

    .line 5526
    sget v0, Lcom/foobnix/pdf/info/R$id;->onDayColor:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object v7

    .line 5527
    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$27;

    invoke-direct {v0, p0, v7, v9}, Lcom/foobnix/pdf/info/view/DragingDialogs$43$27;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43;Landroid/widget/TextView;Landroid/widget/ImageView;)V

    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 5562
    sget v0, Lcom/foobnix/pdf/info/R$id;->onNigthColorImage:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Landroid/widget/ImageView;

    .line 5563
    sget v0, Lcom/foobnix/pdf/info/R$id;->onNigthColor:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object v8

    .line 5564
    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$28;

    invoke-direct {v0, p0, v8, v10}, Lcom/foobnix/pdf/info/view/DragingDialogs$43$28;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43;Landroid/widget/TextView;Landroid/widget/ImageView;)V

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 5596
    sget v0, Lcom/foobnix/pdf/info/R$id;->preColors:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 5598
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->colorDayText:I

    invoke-static {v9, v1}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 5599
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->colorNigthText:I

    invoke-static {v10, v1}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 5601
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->colorNigthText:I

    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 5602
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->colorNigthBg:I

    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 5603
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->colorDayText:I

    invoke-virtual {v7, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 5604
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->colorDayBg:I

    invoke-virtual {v7, v1}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 5606
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isUseBGImageDay:Z

    if-eqz v1, :cond_12

    const/high16 v1, -0x1000000

    .line 5607
    invoke-virtual {v7, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 5608
    invoke-static {v4}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->getBgImageDayDrawable(Z)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v7, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 5610
    :cond_12
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isUseBGImageNight:Z

    if-eqz v1, :cond_13

    const/4 v1, -0x1

    .line 5611
    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 5612
    invoke-static {v4}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->getBgImageNightDrawable(Z)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_13
    const/4 v1, 0x3

    .line 5619
    invoke-static {v1}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v1

    .line 5620
    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;

    move-object v6, p0

    move-object v11, v9

    move-object v12, v10

    move-object v9, v7

    move-object v10, v8

    move-object v7, v0

    move v8, v1

    invoke-direct/range {v5 .. v12}, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43;Landroid/widget/LinearLayout;ILandroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ImageView;Landroid/widget/ImageView;)V

    move v0, v8

    move-object v7, v9

    move-object v8, v10

    move-object v9, v11

    move-object v10, v12

    .line 5738
    invoke-interface {v5}, Ljava/lang/Runnable;->run()V

    .line 5740
    sget v1, Lcom/foobnix/pdf/info/R$id;->onDefaultColor:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    move-result-object v1

    move-object v11, v5

    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$43$30;

    invoke-direct/range {v5 .. v11}, Lcom/foobnix/pdf/info/view/DragingDialogs$43$30;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ImageView;Landroid/widget/ImageView;Ljava/lang/Runnable;)V

    move-object v2, v5

    move-object v5, v11

    .line 5741
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 5799
    sget v1, Lcom/foobnix/pdf/info/R$id;->moreReadColorSettings:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    new-instance v2, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31;

    invoke-direct {v2, p0, v0, v5}, Lcom/foobnix/pdf/info/view/DragingDialogs$43$31;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43;ILjava/lang/Runnable;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p1
.end method
