.class Lcom/foobnix/pdf/info/view/DragingDialogs$36;
.super Lcom/foobnix/pdf/info/view/DragingPopup;
.source "DragingDialogs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs;->dialogStatusBarSettings(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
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

    .line 3305
    iput-object p5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iput-object p6, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36;->val$anchor:Landroid/widget/FrameLayout;

    iput-object p7, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36;->val$onRefresh:Ljava/lang/Runnable;

    iput-object p8, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36;->val$updateUIRefresh:Ljava/lang/Runnable;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/foobnix/pdf/info/view/DragingPopup;-><init>(ILandroid/widget/FrameLayout;II)V

    return-void
.end method

.method static synthetic lambda$getContentView$0(Ljava/lang/Runnable;Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 3395
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput-boolean p2, p1, Lcom/foobnix/model/AppState;->isShowRectangularTapZones:Z

    if-eqz p0, :cond_0

    .line 3397
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

.method static synthetic lambda$getContentView$1(Ljava/lang/Runnable;Lcom/foobnix/pdf/info/wrapper/DocumentController;Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 3406
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p2

    iput-boolean p3, p2, Lcom/foobnix/model/AppState;->isShowLineDividing:Z

    if-eqz p0, :cond_0

    .line 3408
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->updateRendering()V

    :cond_0
    return-void
.end method

.method static synthetic lambda$getContentView$2(Ljava/lang/Runnable;Lcom/foobnix/pdf/info/wrapper/DocumentController;Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 3418
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p2

    iput-boolean p3, p2, Lcom/foobnix/model/AppState;->isShowLastPageRed:Z

    if-eqz p0, :cond_0

    .line 3420
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->updateRendering()V

    :cond_0
    return-void
.end method


# virtual methods
.method public beforeCreate()V
    .locals 2

    .line 3307
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    sget v1, Lcom/foobnix/pdf/info/R$string;->preferences:I

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36;->titleAction:Ljava/lang/String;

    .line 3308
    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$1;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$36$1;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$36;)V

    iput-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36;->titleRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method public getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
    .locals 12

    .line 3316
    sget v0, Lcom/foobnix/pdf/info/R$layout;->dialog_status_bar_settings:I

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 3318
    sget v0, Lcom/foobnix/pdf/info/R$id;->isShowReadingProgress:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    .line 3319
    sget v1, Lcom/foobnix/pdf/info/R$id;->isShowChaptersOnProgress:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/CheckBox;

    .line 3320
    sget v3, Lcom/foobnix/pdf/info/R$id;->isShowSubChaptersOnProgress:I

    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/CheckBox;

    .line 3322
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v4

    iget-boolean v4, v4, Lcom/foobnix/model/AppState;->isShowReadingProgress:Z

    invoke-virtual {v0, v4}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 3323
    new-instance v4, Lcom/foobnix/pdf/info/view/DragingDialogs$36$2;

    invoke-direct {v4, p0, v1, v3}, Lcom/foobnix/pdf/info/view/DragingDialogs$36$2;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$36;Landroid/widget/CheckBox;Landroid/widget/CheckBox;)V

    invoke-virtual {v0, v4}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 3340
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v4

    iget-boolean v4, v4, Lcom/foobnix/model/AppState;->isShowChaptersOnProgress:Z

    invoke-virtual {v1, v4}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 3341
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v4

    iget-boolean v4, v4, Lcom/foobnix/model/AppState;->isShowReadingProgress:Z

    invoke-virtual {v1, v4}, Landroid/widget/CheckBox;->setEnabled(Z)V

    .line 3342
    new-instance v4, Lcom/foobnix/pdf/info/view/DragingDialogs$36$3;

    invoke-direct {v4, p0, v0, v3}, Lcom/foobnix/pdf/info/view/DragingDialogs$36$3;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$36;Landroid/widget/CheckBox;Landroid/widget/CheckBox;)V

    invoke-virtual {v1, v4}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 3358
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v4

    iget-boolean v4, v4, Lcom/foobnix/model/AppState;->isShowSubChaptersOnProgress:Z

    invoke-virtual {v3, v4}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 3359
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v4

    iget-boolean v4, v4, Lcom/foobnix/model/AppState;->isShowReadingProgress:Z

    invoke-virtual {v3, v4}, Landroid/widget/CheckBox;->setEnabled(Z)V

    .line 3360
    new-instance v4, Lcom/foobnix/pdf/info/view/DragingDialogs$36$4;

    invoke-direct {v4, p0, v1, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$36$4;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$36;Landroid/widget/CheckBox;Landroid/widget/CheckBox;)V

    invoke-virtual {v3, v4}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 3376
    sget v1, Lcom/foobnix/pdf/info/R$id;->musicText:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    .line 3377
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-object v3, v3, Lcom/foobnix/model/AppState;->musicText:Ljava/lang/String;

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 3378
    invoke-virtual {v1}, Landroid/widget/EditText;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    .line 3379
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v4

    iget v4, v4, Lcom/foobnix/model/AppSP;->readingMode:I

    const/16 v5, 0x8

    const/4 v6, 0x3

    if-ne v4, v6, :cond_0

    move v4, v2

    goto :goto_0

    :cond_0
    move v4, v5

    .line 3378
    :goto_0
    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    .line 3380
    sget v3, Lcom/foobnix/pdf/info/R$id;->musicTextOk:I

    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    new-instance v4, Lcom/foobnix/pdf/info/view/DragingDialogs$36$5;

    invoke-direct {v4, p0, v1}, Lcom/foobnix/pdf/info/view/DragingDialogs$36$5;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$36;Landroid/widget/EditText;)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3390
    sget v1, Lcom/foobnix/pdf/info/R$id;->isShowRectangularTapZones:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/CheckBox;

    .line 3392
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v3

    iget v3, v3, Lcom/foobnix/model/AppSP;->readingMode:I

    if-ne v3, v6, :cond_1

    move v3, v2

    goto :goto_1

    :cond_1
    move v3, v5

    .line 3391
    :goto_1
    invoke-virtual {v1, v3}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 3393
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->isShowRectangularTapZones:Z

    invoke-virtual {v1, v3}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 3394
    iget-object v3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36;->val$onRefresh:Ljava/lang/Runnable;

    new-instance v4, Lcom/foobnix/pdf/info/view/DragingDialogs$36$$ExternalSyntheticLambda0;

    invoke-direct {v4, v3}, Lcom/foobnix/pdf/info/view/DragingDialogs$36$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v1, v4}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 3401
    sget v1, Lcom/foobnix/pdf/info/R$id;->isShowLineDividing:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/CheckBox;

    .line 3403
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v3

    iget v3, v3, Lcom/foobnix/model/AppSP;->readingMode:I

    if-ne v3, v6, :cond_2

    move v3, v2

    goto :goto_2

    :cond_2
    move v3, v5

    .line 3402
    :goto_2
    invoke-virtual {v1, v3}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 3404
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->isShowLineDividing:Z

    invoke-virtual {v1, v3}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 3405
    iget-object v3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36;->val$onRefresh:Ljava/lang/Runnable;

    iget-object v4, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    new-instance v7, Lcom/foobnix/pdf/info/view/DragingDialogs$36$$ExternalSyntheticLambda1;

    invoke-direct {v7, v3, v4}, Lcom/foobnix/pdf/info/view/DragingDialogs$36$$ExternalSyntheticLambda1;-><init>(Ljava/lang/Runnable;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V

    invoke-virtual {v1, v7}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 3413
    sget v1, Lcom/foobnix/pdf/info/R$id;->isShowLastPageRed:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/CheckBox;

    .line 3415
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v3

    iget v3, v3, Lcom/foobnix/model/AppSP;->readingMode:I

    if-ne v3, v6, :cond_3

    move v3, v2

    goto :goto_3

    :cond_3
    move v3, v5

    .line 3414
    :goto_3
    invoke-virtual {v1, v3}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 3416
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->isShowLastPageRed:Z

    invoke-virtual {v1, v3}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 3417
    iget-object v3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36;->val$onRefresh:Ljava/lang/Runnable;

    iget-object v4, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    new-instance v6, Lcom/foobnix/pdf/info/view/DragingDialogs$36$$ExternalSyntheticLambda2;

    invoke-direct {v6, v3, v4}, Lcom/foobnix/pdf/info/view/DragingDialogs$36$$ExternalSyntheticLambda2;-><init>(Ljava/lang/Runnable;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V

    invoke-virtual {v1, v6}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 3428
    sget v1, Lcom/foobnix/pdf/info/R$id;->isRewindEnable:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/CheckBox;

    .line 3429
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->isRewindEnable:Z

    invoke-virtual {v1, v3}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 3430
    new-instance v3, Lcom/foobnix/pdf/info/view/DragingDialogs$36$6;

    invoke-direct {v3, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$36$6;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$36;)V

    invoke-virtual {v1, v3}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 3436
    sget v1, Lcom/foobnix/pdf/info/R$id;->isShowBookmarsPanelInMusicMode:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/CheckBox;

    .line 3438
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->isShowBookmarsPanelInMusicMode:Z

    invoke-virtual {v1, v3}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 3439
    new-instance v3, Lcom/foobnix/pdf/info/view/DragingDialogs$36$7;

    invoke-direct {v3, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$36$7;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$36;)V

    invoke-virtual {v1, v3}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 3448
    sget v1, Lcom/foobnix/pdf/info/R$id;->isShowBookmarsPanelInScrollMode:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/CheckBox;

    .line 3450
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->isShowBookmarsPanelInScrollMode:Z

    invoke-virtual {v1, v3}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 3451
    new-instance v3, Lcom/foobnix/pdf/info/view/DragingDialogs$36$8;

    invoke-direct {v3, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$36$8;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$36;)V

    invoke-virtual {v1, v3}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 3460
    sget v1, Lcom/foobnix/pdf/info/R$id;->isShowBookmarsPanelInBookMode:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/CheckBox;

    .line 3462
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->isShowBookmarsPanelInBookMode:Z

    invoke-virtual {v1, v3}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 3463
    new-instance v3, Lcom/foobnix/pdf/info/view/DragingDialogs$36$9;

    invoke-direct {v3, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$36$9;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$36;)V

    invoke-virtual {v1, v3}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 3472
    sget v1, Lcom/foobnix/pdf/info/R$id;->isShowBookmarsPanelText:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/CheckBox;

    .line 3473
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->isShowBookmarsPanelText:Z

    invoke-virtual {v1, v3}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 3474
    new-instance v3, Lcom/foobnix/pdf/info/view/DragingDialogs$36$10;

    invoke-direct {v3, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$36$10;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$36;)V

    invoke-virtual {v1, v3}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 3485
    sget v1, Lcom/foobnix/pdf/info/R$id;->isShowToolBar:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/CheckBox;

    .line 3486
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->isShowToolBar:Z

    invoke-virtual {v1, v3}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 3487
    new-instance v3, Lcom/foobnix/pdf/info/view/DragingDialogs$36$11;

    invoke-direct {v3, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$36$11;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$36;)V

    invoke-virtual {v1, v3}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 3497
    sget v3, Lcom/foobnix/pdf/info/R$id;->isShowPanelBookName:I

    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    move-object v11, v3

    check-cast v11, Landroid/widget/CheckBox;

    .line 3499
    iget-object v3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v3}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->isBookMode()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_5

    .line 3500
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget v3, v3, Lcom/foobnix/model/AppState;->statusBarPosition:I

    sget v6, Lcom/foobnix/model/AppState;->STATUSBAR_POSITION_TOP:I

    if-eq v3, v6, :cond_4

    move v3, v4

    goto :goto_4

    :cond_4
    move v3, v2

    :goto_4
    invoke-virtual {v11, v3}, Landroid/widget/CheckBox;->setEnabled(Z)V

    .line 3503
    :cond_5
    iget-object v3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v3}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->isBookMode()Z

    move-result v3

    if-eqz v3, :cond_6

    .line 3504
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->isShowPanelBookNameBookMode:Z

    goto :goto_5

    .line 3505
    :cond_6
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->isShowPanelBookNameScrollMode:Z

    .line 3503
    :goto_5
    invoke-virtual {v11, v3}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 3506
    new-instance v3, Lcom/foobnix/pdf/info/view/DragingDialogs$36$12;

    invoke-direct {v3, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$36$12;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$36;)V

    invoke-virtual {v11, v3}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 3520
    sget v3, Lcom/foobnix/pdf/info/R$id;->isShowTime:I

    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/CheckBox;

    .line 3521
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v6

    iget-boolean v6, v6, Lcom/foobnix/model/AppState;->isShowTime:Z

    invoke-virtual {v3, v6}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 3522
    new-instance v6, Lcom/foobnix/pdf/info/view/DragingDialogs$36$13;

    invoke-direct {v6, p0, v1}, Lcom/foobnix/pdf/info/view/DragingDialogs$36$13;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$36;Landroid/widget/CheckBox;)V

    invoke-virtual {v3, v6}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 3534
    sget v3, Lcom/foobnix/pdf/info/R$id;->isShowBattery:I

    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/CheckBox;

    .line 3535
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v6

    iget-boolean v6, v6, Lcom/foobnix/model/AppState;->isShowBattery:Z

    invoke-virtual {v3, v6}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 3536
    new-instance v6, Lcom/foobnix/pdf/info/view/DragingDialogs$36$14;

    invoke-direct {v6, p0, v1}, Lcom/foobnix/pdf/info/view/DragingDialogs$36$14;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$36;Landroid/widget/CheckBox;)V

    invoke-virtual {v3, v6}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const/4 v3, 0x2

    .line 3552
    new-array v6, v3, [Ljava/lang/Integer;

    sget v7, Lcom/foobnix/model/AppState;->STATUSBAR_POSITION_TOP:I

    .line 3553
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v6, v2

    sget v7, Lcom/foobnix/model/AppState;->STATUSBAR_POSITION_BOTTOM:I

    .line 3554
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v6, v4

    .line 3552
    invoke-static {v6}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v9

    .line 3557
    new-array v6, v3, [Ljava/lang/String;

    iget-object v7, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    sget v8, Lcom/foobnix/pdf/info/R$string;->top:I

    .line 3558
    invoke-virtual {v7, v8}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v2

    iget-object v7, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    sget v8, Lcom/foobnix/pdf/info/R$string;->bottom:I

    .line 3559
    invoke-virtual {v7, v8}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v4

    .line 3557
    invoke-static {v6}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v8

    .line 3562
    sget v6, Lcom/foobnix/pdf/info/R$id;->statusBarPositionParent:I

    invoke-virtual {p1, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    .line 3563
    sget v7, Lcom/foobnix/pdf/info/R$id;->statusBarPosition:I

    invoke-virtual {p1, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    move-object v10, v7

    check-cast v10, Landroid/widget/TextView;

    .line 3564
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v7

    iget v7, v7, Lcom/foobnix/model/AppState;->statusBarPosition:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v9, v7}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v7

    invoke-interface {v8, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/CharSequence;

    invoke-virtual {v10, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3565
    invoke-static {v10}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 3567
    iget-object v7, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v7}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v7

    instance-of v7, v7, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-static {v7}, Lcom/foobnix/android/utils/TxtUtils;->visibleIf(Z)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/view/View;->setVisibility(I)V

    .line 3569
    new-instance v6, Lcom/foobnix/pdf/info/view/DragingDialogs$36$15;

    move-object v7, p0

    invoke-direct/range {v6 .. v11}, Lcom/foobnix/pdf/info/view/DragingDialogs$36$15;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$36;Ljava/util/List;Ljava/util/List;Landroid/widget/TextView;Landroid/widget/CheckBox;)V

    invoke-virtual {v10, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3605
    new-array v6, v3, [Ljava/lang/Integer;

    .line 3606
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v6, v2

    .line 3607
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v6, v4

    .line 3605
    invoke-static {v6}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    .line 3610
    new-array v3, v3, [Ljava/lang/String;

    iget-object v8, v7, Lcom/foobnix/pdf/info/view/DragingDialogs$36;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    sget v9, Lcom/foobnix/pdf/info/R$string;->number:I

    .line 3611
    invoke-virtual {v8, v9}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v3, v2

    iget-object v8, v7, Lcom/foobnix/pdf/info/view/DragingDialogs$36;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    sget v9, Lcom/foobnix/pdf/info/R$string;->percent:I

    .line 3612
    invoke-virtual {v8, v9}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v3, v4

    .line 3610
    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    .line 3615
    sget v4, Lcom/foobnix/pdf/info/R$id;->pageNumberFormat:I

    invoke-virtual {p1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 3616
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v8

    iget v8, v8, Lcom/foobnix/model/AppState;->pageNumberFormat:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v6, v8}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v8

    invoke-interface {v3, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/CharSequence;

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3617
    invoke-static {v4}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 3619
    new-instance v8, Lcom/foobnix/pdf/info/view/DragingDialogs$36$16;

    invoke-direct {v8, p0, v3, v6, v4}, Lcom/foobnix/pdf/info/view/DragingDialogs$36$16;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$36;Ljava/util/List;Ljava/util/List;Landroid/widget/TextView;)V

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3645
    sget v3, Lcom/foobnix/pdf/info/R$id;->chapterFormat:I

    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 3646
    sget-object v4, Lcom/foobnix/pdf/info/OutlineHelper;->CHAPTER_STRINGS:Ljava/util/List;

    sget-object v6, Lcom/foobnix/pdf/info/OutlineHelper;->CHAPTER_FORMATS:Ljava/util/List;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v8

    iget v8, v8, Lcom/foobnix/model/AppState;->chapterFormat:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v6, v8}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v6

    invoke-interface {v4, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3647
    invoke-static {v3}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 3649
    new-instance v4, Lcom/foobnix/pdf/info/view/DragingDialogs$36$17;

    invoke-direct {v4, p0, v3}, Lcom/foobnix/pdf/info/view/DragingDialogs$36$17;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$36;Landroid/widget/TextView;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3676
    sget v3, Lcom/foobnix/pdf/info/R$id;->statusBarTextSize:I

    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/foobnix/pdf/info/view/CustomSeek;

    const/16 v4, 0x64

    .line 3677
    invoke-static {v4}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v6

    invoke-virtual {v3, v6}, Lcom/foobnix/pdf/info/view/CustomSeek;->setTitleTextWidth(I)V

    .line 3681
    iget-object v6, v7, Lcom/foobnix/pdf/info/view/DragingDialogs$36;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v6}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->isBookMode()Z

    move-result v6

    if-eqz v6, :cond_7

    .line 3682
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v6

    iget v6, v6, Lcom/foobnix/model/AppState;->statusBarTextSizeEasy:I

    goto :goto_6

    .line 3683
    :cond_7
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v6

    iget v6, v6, Lcom/foobnix/model/AppState;->statusBarTextSizeAdv:I

    :goto_6
    const/4 v8, 0x5

    const/16 v9, 0x1e

    .line 3679
    invoke-virtual {v3, v8, v9, v6}, Lcom/foobnix/pdf/info/view/CustomSeek;->init(III)V

    .line 3684
    new-instance v6, Lcom/foobnix/pdf/info/view/DragingDialogs$36$18;

    invoke-direct {v6, p0, v1}, Lcom/foobnix/pdf/info/view/DragingDialogs$36$18;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$36;Landroid/widget/CheckBox;)V

    invoke-virtual {v3, v6}, Lcom/foobnix/pdf/info/view/CustomSeek;->setOnSeekChanged(Lcom/foobnix/android/utils/IntegerResponse;)V

    .line 3700
    sget v3, Lcom/foobnix/pdf/info/R$id;->progressLineHeight:I

    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/foobnix/pdf/info/view/CustomSeek;

    .line 3701
    invoke-static {v4}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/foobnix/pdf/info/view/CustomSeek;->setTitleTextWidth(I)V

    .line 3702
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v4

    iget v4, v4, Lcom/foobnix/model/AppState;->progressLineHeight:I

    const/16 v6, 0xa

    invoke-virtual {v3, v2, v6, v4}, Lcom/foobnix/pdf/info/view/CustomSeek;->init(III)V

    .line 3703
    new-instance v4, Lcom/foobnix/pdf/info/view/DragingDialogs$36$19;

    invoke-direct {v4, p0, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$36$19;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$36;Landroid/widget/CheckBox;)V

    invoke-virtual {v3, v4}, Lcom/foobnix/pdf/info/view/CustomSeek;->setOnSeekChanged(Lcom/foobnix/android/utils/IntegerResponse;)V

    .line 3715
    sget v0, Lcom/foobnix/pdf/info/R$id;->statusBarColorDay:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/foobnix/pdf/info/view/CustomColorView;

    .line 3716
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-object v3, v3, Lcom/foobnix/model/AppState;->statusBarColorDays:Ljava/lang/String;

    .line 3717
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->getTextOrIconColor()I

    move-result v4

    .line 3716
    invoke-static {v3, v4}, Lcom/foobnix/android/utils/StringDB;->converToColor(Ljava/lang/String;I)Ljava/util/List;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/foobnix/pdf/info/view/CustomColorView;->withDefaultColors(Ljava/util/List;)V

    .line 3718
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget v3, v3, Lcom/foobnix/model/AppState;->statusBarColorDay:I

    invoke-virtual {v0, v3}, Lcom/foobnix/pdf/info/view/CustomColorView;->init(I)V

    .line 3719
    new-instance v3, Lcom/foobnix/pdf/info/view/DragingDialogs$36$20;

    invoke-direct {v3, p0, v1}, Lcom/foobnix/pdf/info/view/DragingDialogs$36$20;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$36;Landroid/widget/CheckBox;)V

    invoke-virtual {v0, v3}, Lcom/foobnix/pdf/info/view/CustomColorView;->setOnColorChanged(Lcom/foobnix/StringResponse;)V

    .line 3732
    new-instance v3, Lcom/foobnix/pdf/info/view/DragingDialogs$36$21;

    invoke-direct {v3, p0, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$36$21;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$36;Lcom/foobnix/pdf/info/view/CustomColorView;)V

    invoke-virtual {v0, v3}, Lcom/foobnix/pdf/info/view/CustomColorView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 3753
    sget v3, Lcom/foobnix/pdf/info/R$id;->statusBarColorNight:I

    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/foobnix/pdf/info/view/CustomColorView;

    .line 3754
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v4

    iget-object v4, v4, Lcom/foobnix/model/AppState;->statusBarColorNights:Ljava/lang/String;

    .line 3755
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->getTextOrIconColor()I

    move-result v6

    .line 3754
    invoke-static {v4, v6}, Lcom/foobnix/android/utils/StringDB;->converToColor(Ljava/lang/String;I)Ljava/util/List;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/foobnix/pdf/info/view/CustomColorView;->withDefaultColors(Ljava/util/List;)V

    .line 3756
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v4

    iget v4, v4, Lcom/foobnix/model/AppState;->statusBarColorNight:I

    invoke-virtual {v3, v4}, Lcom/foobnix/pdf/info/view/CustomColorView;->init(I)V

    .line 3757
    new-instance v4, Lcom/foobnix/pdf/info/view/DragingDialogs$36$22;

    invoke-direct {v4, p0, v1}, Lcom/foobnix/pdf/info/view/DragingDialogs$36$22;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$36;Landroid/widget/CheckBox;)V

    invoke-virtual {v3, v4}, Lcom/foobnix/pdf/info/view/CustomColorView;->setOnColorChanged(Lcom/foobnix/StringResponse;)V

    .line 3770
    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$36$23;

    invoke-direct {v1, p0, v3}, Lcom/foobnix/pdf/info/view/DragingDialogs$36$23;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$36;Lcom/foobnix/pdf/info/view/CustomColorView;)V

    invoke-virtual {v3, v1}, Lcom/foobnix/pdf/info/view/CustomColorView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 3795
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isDayNotInvert:Z

    if-eqz v1, :cond_8

    .line 3796
    invoke-virtual {v0, v2}, Lcom/foobnix/pdf/info/view/CustomColorView;->setVisibility(I)V

    .line 3797
    invoke-virtual {v3, v5}, Lcom/foobnix/pdf/info/view/CustomColorView;->setVisibility(I)V

    return-object p1

    .line 3799
    :cond_8
    invoke-virtual {v0, v5}, Lcom/foobnix/pdf/info/view/CustomColorView;->setVisibility(I)V

    .line 3800
    invoke-virtual {v3, v2}, Lcom/foobnix/pdf/info/view/CustomColorView;->setVisibility(I)V

    return-object p1
.end method
