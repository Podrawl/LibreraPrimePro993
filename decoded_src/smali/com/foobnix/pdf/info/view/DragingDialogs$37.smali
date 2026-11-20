.class Lcom/foobnix/pdf/info/view/DragingDialogs$37;
.super Lcom/foobnix/pdf/info/view/DragingPopup;
.source "DragingDialogs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs;->dialogPerformanceSettings(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$anchor:Landroid/widget/FrameLayout;

.field final synthetic val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

.field final synthetic val$initHash:I

.field final synthetic val$onRefresh:Ljava/lang/Runnable;

.field final synthetic val$updateUIRefresh:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(ILandroid/widget/FrameLayout;IILcom/foobnix/pdf/info/wrapper/DocumentController;ILandroid/widget/FrameLayout;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 0

    .line 3818
    iput-object p5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iput p6, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37;->val$initHash:I

    iput-object p7, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37;->val$anchor:Landroid/widget/FrameLayout;

    iput-object p8, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37;->val$onRefresh:Ljava/lang/Runnable;

    iput-object p9, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37;->val$updateUIRefresh:Ljava/lang/Runnable;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/foobnix/pdf/info/view/DragingPopup;-><init>(ILandroid/widget/FrameLayout;II)V

    return-void
.end method

.method static synthetic lambda$getContentView$0(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 3899
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p0

    iput-boolean p1, p0, Lcom/foobnix/model/AppState;->isSelectTexByTouch:Z

    return-void
.end method

.method static synthetic lambda$getContentView$1(Landroid/widget/CheckBox;Landroid/widget/CheckBox;Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 3904
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p2

    iput-boolean p3, p2, Lcom/foobnix/model/AppState;->isAllowTextSelection:Z

    if-nez p3, :cond_0

    .line 3906
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p2

    const/4 v0, 0x0

    iput-boolean v0, p2, Lcom/foobnix/model/AppState;->selectingByLetters:Z

    .line 3907
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p2

    iput-boolean v0, p2, Lcom/foobnix/model/AppState;->isSelectTexByTouch:Z

    .line 3908
    invoke-virtual {p0, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 3909
    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 3912
    :cond_0
    invoke-virtual {p1, p3}, Landroid/widget/CheckBox;->setEnabled(Z)V

    .line 3913
    invoke-virtual {p0, p3}, Landroid/widget/CheckBox;->setEnabled(Z)V

    return-void
.end method

.method static synthetic lambda$getContentView$2(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 3921
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p0

    iput-boolean p1, p0, Lcom/foobnix/model/AppState;->isZoomInOutWithVolueKeys:Z

    return-void
.end method

.method static synthetic lambda$getContentView$3(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 3927
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p0

    iput-boolean p1, p0, Lcom/foobnix/model/AppState;->isZoomInOutWithLock:Z

    return-void
.end method

.method static synthetic lambda$getContentView$4(I)Z
    .locals 1

    .line 3933
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iput p0, v0, Lcom/foobnix/model/AppState;->mouseWheelSpeed:I

    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$getContentView$5(Ljava/lang/Runnable;Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 3993
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput-boolean p2, p1, Lcom/foobnix/model/AppState;->isShowContrastButton:Z

    .line 3994
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$getContentView$6(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 4066
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p0

    iput-boolean p1, p0, Lcom/foobnix/model/AppState;->isBionicMode:Z

    return-void
.end method


# virtual methods
.method public beforeCreate()V
    .locals 2

    .line 3820
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    sget v1, Lcom/foobnix/pdf/info/R$string;->preferences:I

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37;->titleAction:Ljava/lang/String;

    .line 3821
    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$1;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$37$1;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37;)V

    iput-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37;->titleRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method public getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
    .locals 18

    move-object/from16 v0, p0

    .line 3840
    sget v1, Lcom/foobnix/pdf/info/R$layout;->dialog_adv_preferences:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 v4, p1

    invoke-virtual {v4, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    .line 3842
    sget v2, Lcom/foobnix/pdf/info/R$id;->isLoopAutoplay:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    .line 3843
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v4

    iget-boolean v4, v4, Lcom/foobnix/model/AppState;->isLoopAutoplay:Z

    invoke-virtual {v2, v4}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 3847
    new-instance v4, Lcom/foobnix/pdf/info/view/DragingDialogs$37$2;

    invoke-direct {v4, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$37$2;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37;)V

    invoke-virtual {v2, v4}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 3853
    sget v2, Lcom/foobnix/pdf/info/R$id;->isScrollSpeedByVolumeKeys:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    .line 3854
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v4

    iget-boolean v4, v4, Lcom/foobnix/model/AppState;->isScrollSpeedByVolumeKeys:Z

    invoke-virtual {v2, v4}, Landroid/widget/CheckBox;->setChecked(Z)V

    const/16 v4, 0x8

    .line 3855
    invoke-virtual {v2, v4}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 3856
    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$37$3;

    invoke-direct {v5, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$37$3;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37;)V

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 3862
    sget v2, Lcom/foobnix/pdf/info/R$id;->isBrighrnessEnable:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    .line 3863
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v5

    iget-boolean v5, v5, Lcom/foobnix/model/AppState;->isBrightnessEnable:Z

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 3864
    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$37$4;

    invoke-direct {v5, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$37$4;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37;)V

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 3870
    sget v2, Lcom/foobnix/pdf/info/R$id;->isAllowMinBrigthness:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    .line 3871
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v5

    iget-boolean v5, v5, Lcom/foobnix/model/AppState;->isAllowMinBrigthness:Z

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 3872
    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$37$5;

    invoke-direct {v5, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$37$5;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37;)V

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 3879
    sget v2, Lcom/foobnix/pdf/info/R$id;->isShowLongBackDialog:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    .line 3880
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v5

    iget-boolean v5, v5, Lcom/foobnix/model/AppState;->isShowLongBackDialog:Z

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 3881
    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$37$6;

    invoke-direct {v5, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$37$6;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37;)V

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 3887
    sget v2, Lcom/foobnix/pdf/info/R$id;->highlightByLetters:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    .line 3888
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v5

    iget-boolean v5, v5, Lcom/foobnix/model/AppState;->selectingByLetters:Z

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 3889
    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$37$7;

    invoke-direct {v5, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$37$7;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37;)V

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 3895
    sget v5, Lcom/foobnix/pdf/info/R$id;->isSelectTexByTouch:I

    invoke-virtual {v1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/CheckBox;

    .line 3896
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v6

    iget-boolean v6, v6, Lcom/foobnix/model/AppState;->isSelectTexByTouch:Z

    invoke-virtual {v5, v6}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 3897
    iget-object v6, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$37;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v6}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->isBookMode()Z

    move-result v6

    invoke-static {v6}, Lcom/foobnix/android/utils/TxtUtils;->visibleIf(Z)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 3898
    new-instance v6, Lcom/foobnix/pdf/info/view/DragingDialogs$37$$ExternalSyntheticLambda0;

    invoke-direct {v6}, Lcom/foobnix/pdf/info/view/DragingDialogs$37$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v5, v6}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 3901
    sget v6, Lcom/foobnix/pdf/info/R$id;->isAllowTextSelection:I

    invoke-virtual {v1, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/CheckBox;

    .line 3902
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v7

    iget-boolean v7, v7, Lcom/foobnix/model/AppState;->isAllowTextSelection:Z

    invoke-virtual {v6, v7}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 3903
    new-instance v7, Lcom/foobnix/pdf/info/view/DragingDialogs$37$$ExternalSyntheticLambda1;

    invoke-direct {v7, v5, v2}, Lcom/foobnix/pdf/info/view/DragingDialogs$37$$ExternalSyntheticLambda1;-><init>(Landroid/widget/CheckBox;Landroid/widget/CheckBox;)V

    invoke-virtual {v6, v7}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 3915
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v6

    iget-boolean v6, v6, Lcom/foobnix/model/AppState;->isAllowTextSelection:Z

    invoke-virtual {v2, v6}, Landroid/widget/CheckBox;->setEnabled(Z)V

    .line 3916
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/model/AppState;->isAllowTextSelection:Z

    invoke-virtual {v5, v2}, Landroid/widget/CheckBox;->setEnabled(Z)V

    .line 3918
    sget v2, Lcom/foobnix/pdf/info/R$id;->isZoomInOutWithVolueKeys:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    .line 3919
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v5

    iget-boolean v5, v5, Lcom/foobnix/model/AppState;->isZoomInOutWithVolueKeys:Z

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 3920
    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$37$$ExternalSyntheticLambda2;

    invoke-direct {v5}, Lcom/foobnix/pdf/info/view/DragingDialogs$37$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 3924
    sget v2, Lcom/foobnix/pdf/info/R$id;->isZoomInOutWithLock:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    .line 3925
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v5

    iget-boolean v5, v5, Lcom/foobnix/model/AppState;->isZoomInOutWithLock:Z

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 3926
    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$37$$ExternalSyntheticLambda3;

    invoke-direct {v5}, Lcom/foobnix/pdf/info/view/DragingDialogs$37$$ExternalSyntheticLambda3;-><init>()V

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 3929
    sget v2, Lcom/foobnix/pdf/info/R$id;->seekWheelSpeed:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/foobnix/pdf/info/view/CustomSeek;

    .line 3930
    invoke-virtual {v2}, Lcom/foobnix/pdf/info/view/CustomSeek;->getTitleText()Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 3931
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v5

    iget v5, v5, Lcom/foobnix/model/AppState;->mouseWheelSpeed:I

    const/4 v6, 0x1

    const/16 v7, 0xc8

    invoke-virtual {v2, v6, v7, v5}, Lcom/foobnix/pdf/info/view/CustomSeek;->init(III)V

    .line 3932
    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$37$$ExternalSyntheticLambda4;

    invoke-direct {v5}, Lcom/foobnix/pdf/info/view/DragingDialogs$37$$ExternalSyntheticLambda4;-><init>()V

    invoke-virtual {v2, v5}, Lcom/foobnix/pdf/info/view/CustomSeek;->setOnSeekChanged(Lcom/foobnix/android/utils/IntegerResponse;)V

    .line 3937
    sget v2, Lcom/foobnix/pdf/info/R$id;->isScrollAnimation:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    .line 3939
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v5

    iget v5, v5, Lcom/foobnix/model/AppSP;->readingMode:I

    const/4 v7, 0x2

    if-ne v5, v7, :cond_0

    move v5, v3

    goto :goto_0

    :cond_0
    move v5, v4

    .line 3938
    :goto_0
    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 3940
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v5

    iget-boolean v5, v5, Lcom/foobnix/model/AppState;->isScrollAnimation:Z

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 3941
    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$37$8;

    invoke-direct {v5, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$37$8;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37;)V

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 3947
    sget v2, Lcom/foobnix/pdf/info/R$id;->isEnableVerticalSwipe:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    .line 3949
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v5

    iget v5, v5, Lcom/foobnix/model/AppSP;->readingMode:I

    if-ne v5, v7, :cond_1

    move v5, v3

    goto :goto_1

    :cond_1
    move v5, v4

    .line 3948
    :goto_1
    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 3950
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v5

    iget-boolean v5, v5, Lcom/foobnix/model/AppState;->isEnableVerticalSwipe:Z

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 3951
    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$37$9;

    invoke-direct {v5, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$37$9;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37;)V

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 3957
    sget v2, Lcom/foobnix/pdf/info/R$id;->isSwipeGestureReverse:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    .line 3959
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v5

    iget v5, v5, Lcom/foobnix/model/AppSP;->readingMode:I

    if-ne v5, v7, :cond_2

    move v5, v3

    goto :goto_2

    :cond_2
    move v5, v4

    .line 3958
    :goto_2
    invoke-virtual {v2, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 3960
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v5

    iget-boolean v5, v5, Lcom/foobnix/model/AppState;->isSwipeGestureReverse:Z

    if-eqz v5, :cond_3

    .line 3961
    sget v5, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_212_arrow_up:I

    goto :goto_3

    .line 3962
    :cond_3
    sget v5, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_211_arrow_down:I

    .line 3960
    :goto_3
    invoke-virtual {v2, v5}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 3963
    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$37$10;

    invoke-direct {v5, v0, v2}, Lcom/foobnix/pdf/info/view/DragingDialogs$37$10;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37;Landroid/widget/ImageView;)V

    invoke-virtual {v2, v5}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3972
    sget v2, Lcom/foobnix/pdf/info/R$id;->isEnableHorizontalSwipe:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    .line 3974
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v5

    iget v5, v5, Lcom/foobnix/model/AppSP;->readingMode:I

    if-ne v5, v7, :cond_4

    move v5, v3

    goto :goto_4

    :cond_4
    move v5, v4

    .line 3973
    :goto_4
    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 3975
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v5

    iget-boolean v5, v5, Lcom/foobnix/model/AppState;->isEnableHorizontalSwipe:Z

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 3976
    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$37$11;

    invoke-direct {v5, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$37$11;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37;)V

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 3982
    sget v2, Lcom/foobnix/pdf/info/R$id;->isVibration:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    .line 3983
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v5

    iget-boolean v5, v5, Lcom/foobnix/model/AppState;->isVibration:Z

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 3984
    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$37$12;

    invoke-direct {v5, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$37$12;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37;)V

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 3990
    sget v2, Lcom/foobnix/pdf/info/R$id;->isShowContrastButton:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    .line 3991
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v5

    iget-boolean v5, v5, Lcom/foobnix/model/AppState;->isShowContrastButton:Z

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 3992
    iget-object v5, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$37;->val$onRefresh:Ljava/lang/Runnable;

    new-instance v8, Lcom/foobnix/pdf/info/view/DragingDialogs$37$$ExternalSyntheticLambda5;

    invoke-direct {v8, v5}, Lcom/foobnix/pdf/info/view/DragingDialogs$37$$ExternalSyntheticLambda5;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v2, v8}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 3998
    sget v2, Lcom/foobnix/pdf/info/R$id;->isExperimental:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    .line 3999
    sget-object v5, Lorg/ebookdroid/BookType;->EPUB:Lorg/ebookdroid/BookType;

    iget-object v8, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$37;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v8}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentBook()Ljava/io/File;

    move-result-object v8

    .line 4000
    invoke-virtual {v8}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v8

    .line 3999
    invoke-virtual {v5, v8}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v5

    invoke-static {v5}, Lcom/foobnix/android/utils/TxtUtils;->visibleIf(Z)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 4001
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Landroid/widget/CheckBox;->getText()Ljava/lang/CharSequence;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, " (SVG, MathML)"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 4002
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v5

    iget-boolean v5, v5, Lcom/foobnix/model/AppState;->isExperimental:Z

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 4003
    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$37$13;

    invoke-direct {v5, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$37$13;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37;)V

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 4009
    sget v2, Lcom/foobnix/pdf/info/R$id;->isReferenceMode:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    .line 4010
    sget-object v5, Lorg/ebookdroid/BookType;->EPUB:Lorg/ebookdroid/BookType;

    iget-object v8, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$37;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v8}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentBook()Ljava/io/File;

    move-result-object v8

    .line 4011
    invoke-virtual {v8}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v8

    .line 4010
    invoke-virtual {v5, v8}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v5

    invoke-static {v5}, Lcom/foobnix/android/utils/TxtUtils;->visibleIf(Z)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 4012
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v5

    iget-boolean v5, v5, Lcom/foobnix/model/AppState;->isReferenceMode:Z

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 4013
    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$37$14;

    invoke-direct {v5, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$37$14;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37;)V

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 4019
    sget v2, Lcom/foobnix/pdf/info/R$id;->isShowPageNumbers:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    .line 4020
    sget-object v5, Lorg/ebookdroid/BookType;->EPUB:Lorg/ebookdroid/BookType;

    iget-object v8, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$37;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v8}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentBook()Ljava/io/File;

    move-result-object v8

    .line 4021
    invoke-virtual {v8}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v8

    .line 4020
    invoke-virtual {v5, v8}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v5

    invoke-static {v5}, Lcom/foobnix/android/utils/TxtUtils;->visibleIf(Z)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 4022
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v5

    iget-boolean v5, v5, Lcom/foobnix/model/AppState;->isShowPageNumbers:Z

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 4023
    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$37$15;

    invoke-direct {v5, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$37$15;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37;)V

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 4030
    sget v2, Lcom/foobnix/pdf/info/R$id;->isOLED:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    .line 4031
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v5

    iget-boolean v5, v5, Lcom/foobnix/model/AppState;->isOLED:Z

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 4032
    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$37$16;

    invoke-direct {v5, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$37$16;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37;)V

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 4038
    sget v2, Lcom/foobnix/pdf/info/R$id;->isLockPDF:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    .line 4039
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v5

    iget-boolean v5, v5, Lcom/foobnix/model/AppState;->isLockPDF:Z

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 4040
    iget-object v5, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$37;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v5}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->isTextFormat()Z

    move-result v5

    if-eqz v5, :cond_5

    move v5, v4

    goto :goto_5

    :cond_5
    move v5, v3

    :goto_5
    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 4041
    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$37$17;

    invoke-direct {v5, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$37$17;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37;)V

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 4047
    sget v2, Lcom/foobnix/pdf/info/R$id;->alwaysTwoPages:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    .line 4048
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v5

    iget v5, v5, Lcom/foobnix/model/AppSP;->readingMode:I

    if-ne v5, v7, :cond_6

    move v5, v6

    goto :goto_6

    :cond_6
    move v5, v3

    :goto_6
    invoke-static {v5}, Lcom/foobnix/android/utils/TxtUtils;->visibleIf(Z)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 4049
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v5

    iget-boolean v5, v5, Lcom/foobnix/model/AppState;->alwaysTwoPages:Z

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 4050
    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$37$18;

    invoke-direct {v5, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$37$18;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37;)V

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 4056
    sget v2, Lcom/foobnix/pdf/info/R$id;->isMirrorImage:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    .line 4057
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v5

    iget-boolean v5, v5, Lcom/foobnix/model/AppState;->isMirrorImage:Z

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 4058
    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$37$19;

    invoke-direct {v5, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$37$19;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37;)V

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 4064
    sget v2, Lcom/foobnix/pdf/info/R$id;->isBionicMode:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    .line 4065
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v5

    iget-boolean v5, v5, Lcom/foobnix/model/AppState;->isBionicMode:Z

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 4066
    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$37$$ExternalSyntheticLambda6;

    invoke-direct {v5}, Lcom/foobnix/pdf/info/view/DragingDialogs$37$$ExternalSyntheticLambda6;-><init>()V

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 4068
    iget-object v5, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$37;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v5}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->isTextFormat()Z

    move-result v5

    if-eqz v5, :cond_7

    move v5, v3

    goto :goto_7

    :cond_7
    move v5, v4

    :goto_7
    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 4070
    invoke-virtual {v2}, Landroid/widget/CheckBox;->getText()Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/foobnix/android/utils/TxtUtils;->toBionicText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 4071
    invoke-static {v5}, Lcom/foobnix/android/utils/TxtUtils;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 4073
    sget v2, Lcom/foobnix/pdf/info/R$id;->isCropPDF:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    .line 4074
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v5

    iget-boolean v5, v5, Lcom/foobnix/model/AppState;->isCropPDF:Z

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 4075
    iget-object v5, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$37;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v5}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->isTextFormat()Z

    move-result v5

    if-eqz v5, :cond_8

    move v5, v4

    goto :goto_8

    :cond_8
    move v5, v3

    :goto_8
    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 4076
    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$37$20;

    invoke-direct {v5, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$37$20;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37;)V

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 4082
    sget v2, Lcom/foobnix/pdf/info/R$id;->isCustomizeBgAndColors:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    .line 4083
    iget-object v5, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$37;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v5}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->isTextFormat()Z

    move-result v5

    if-eqz v5, :cond_9

    move v5, v4

    goto :goto_9

    :cond_9
    move v5, v3

    :goto_9
    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 4084
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v5

    iget-boolean v5, v5, Lcom/foobnix/model/AppState;->isCustomizeBgAndColors:Z

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 4085
    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$37$21;

    invoke-direct {v5, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$37$21;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37;)V

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 4100
    sget v2, Lcom/foobnix/pdf/info/R$id;->isReplaceWhite:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    .line 4101
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v5

    iget-boolean v5, v5, Lcom/foobnix/model/AppState;->isReplaceWhite:Z

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 4102
    iget-object v5, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$37;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v5}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->isTextFormat()Z

    move-result v5

    if-eqz v5, :cond_a

    move v5, v3

    goto :goto_a

    :cond_a
    move v5, v4

    :goto_a
    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 4104
    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$37$22;

    invoke-direct {v5, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$37$22;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37;)V

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 4110
    sget v2, Lcom/foobnix/pdf/info/R$id;->isIgnoreAnnotatations:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    .line 4111
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v5

    iget-boolean v5, v5, Lcom/foobnix/model/AppState;->isIgnoreAnnotatations:Z

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 4112
    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$37$23;

    invoke-direct {v5, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$37$23;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37;)V

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 4118
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v5

    iget v5, v5, Lcom/foobnix/model/AppSP;->readingMode:I

    if-eq v5, v7, :cond_b

    sget-object v5, Lorg/ebookdroid/BookType;->PDF:Lorg/ebookdroid/BookType;

    iget-object v8, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$37;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    .line 4119
    invoke-virtual {v8}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentBook()Ljava/io/File;

    move-result-object v8

    invoke-virtual {v8}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_b

    move v5, v3

    goto :goto_b

    :cond_b
    move v5, v4

    .line 4118
    :goto_b
    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 4123
    sget v2, Lcom/foobnix/pdf/info/R$id;->isSaveAnnotatationsAutomatically:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    .line 4124
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v5

    iget-boolean v5, v5, Lcom/foobnix/model/AppState;->isSaveAnnotatationsAutomatically:Z

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 4125
    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$37$24;

    invoke-direct {v5, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$37$24;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37;)V

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 4132
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v5

    iget v5, v5, Lcom/foobnix/model/AppSP;->readingMode:I

    if-eq v5, v7, :cond_c

    sget-object v5, Lorg/ebookdroid/BookType;->PDF:Lorg/ebookdroid/BookType;

    iget-object v8, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$37;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    .line 4133
    invoke-virtual {v8}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentBook()Ljava/io/File;

    move-result-object v8

    invoke-virtual {v8}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Lorg/ebookdroid/BookType;->is(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_c

    move v5, v3

    goto :goto_c

    :cond_c
    move v5, v4

    .line 4131
    :goto_c
    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 4135
    sget v2, Lcom/foobnix/pdf/info/R$id;->isCutRTL:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/CheckBox;

    .line 4136
    invoke-virtual {v2, v4}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 4137
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v5

    iget-boolean v5, v5, Lcom/foobnix/model/AppState;->isCutRTL:Z

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 4138
    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$37$25;

    invoke-direct {v5, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$37$25;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37;)V

    invoke-virtual {v2, v5}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 4144
    sget v2, Lcom/foobnix/pdf/info/R$id;->pageQuality:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 4145
    invoke-virtual {v2}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v5

    check-cast v5, Landroid/view/ViewGroup;

    .line 4146
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v8

    iget v8, v8, Lcom/foobnix/model/AppSP;->readingMode:I

    if-ne v8, v7, :cond_d

    iget-object v8, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$37;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    .line 4147
    invoke-virtual {v8}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentBook()Ljava/io/File;

    move-result-object v8

    invoke-virtual {v8}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/foobnix/pdf/info/ExtUtils;->isTextFomat(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_d

    move v8, v3

    goto :goto_d

    :cond_d
    move v8, v4

    .line 4145
    :goto_d
    invoke-virtual {v5, v8}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 4148
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v8

    iget v8, v8, Lcom/foobnix/model/AppState;->pageQuality:F

    const/high16 v9, 0x42c80000    # 100.0f

    mul-float/2addr v8, v9

    float-to-int v8, v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, "%"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4149
    invoke-static {v2}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 4150
    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$37$26;

    invoke-direct {v5, v0, v2}, Lcom/foobnix/pdf/info/view/DragingDialogs$37$26;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37;Landroid/widget/TextView;)V

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4170
    sget v2, Lcom/foobnix/pdf/info/R$id;->pagesInMemory:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 4171
    invoke-virtual {v2}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v5

    check-cast v5, Landroid/view/ViewGroup;

    .line 4172
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v9

    iget v9, v9, Lcom/foobnix/model/AppSP;->readingMode:I

    if-ne v9, v7, :cond_e

    move v9, v3

    goto :goto_e

    :cond_e
    move v9, v4

    .line 4171
    :goto_e
    invoke-virtual {v5, v9}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 4174
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v9, ""

    invoke-direct {v5, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v10

    iget v10, v10, Lcom/foobnix/model/AppState;->pagesInMemory:I

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4175
    invoke-static {v2}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 4176
    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$37$27;

    invoke-direct {v5, v0, v2}, Lcom/foobnix/pdf/info/view/DragingDialogs$37$27;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37;Landroid/widget/TextView;)V

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4212
    sget v2, Lcom/foobnix/pdf/info/R$id;->inactivityTime:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 4213
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v5

    iget v5, v5, Lcom/foobnix/model/AppState;->inactivityTime:I

    const/4 v10, -0x1

    if-ne v5, v10, :cond_f

    .line 4214
    iget-object v5, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$37;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    sget v11, Lcom/foobnix/pdf/info/R$string;->system:I

    invoke-virtual {v5, v11}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v5

    goto :goto_f

    .line 4215
    :cond_f
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v11

    iget v11, v11, Lcom/foobnix/model/AppState;->inactivityTime:I

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 4213
    :goto_f
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4216
    invoke-static {v2}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 4217
    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$37$28;

    invoke-direct {v5, v0, v2}, Lcom/foobnix/pdf/info/view/DragingDialogs$37$28;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37;Landroid/widget/TextView;)V

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4266
    sget v2, Lcom/foobnix/pdf/info/R$id;->rotate:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 4267
    invoke-virtual {v2}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v5

    check-cast v5, Landroid/view/ViewGroup;

    .line 4268
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v11

    iget v11, v11, Lcom/foobnix/model/AppSP;->readingMode:I

    if-ne v11, v7, :cond_10

    move v11, v3

    goto :goto_10

    :cond_10
    move v11, v4

    .line 4267
    :goto_10
    invoke-virtual {v5, v11}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 4270
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v11

    iget v11, v11, Lcom/foobnix/model/AppState;->rotate:I

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string/jumbo v11, "\u00b0"

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4271
    invoke-static {v2}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 4272
    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$37$29;

    invoke-direct {v5, v0, v2}, Lcom/foobnix/pdf/info/view/DragingDialogs$37$29;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37;Landroid/widget/TextView;)V

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4283
    sget v2, Lcom/foobnix/pdf/info/R$id;->tapzoneSize:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 4284
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v11

    iget v11, v11, Lcom/foobnix/model/AppState;->tapzoneSize:I

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4285
    invoke-static {v2}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 4286
    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$37$30;

    invoke-direct {v5, v0, v2}, Lcom/foobnix/pdf/info/view/DragingDialogs$37$30;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37;Landroid/widget/TextView;)V

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4308
    sget v2, Lcom/foobnix/pdf/info/R$id;->antiAliasLevel:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 4309
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v8

    iget v8, v8, Lcom/foobnix/model/AppState;->antiAliasLevel:I

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4310
    invoke-static {v2}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 4311
    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$37$31;

    invoke-direct {v5, v0, v2}, Lcom/foobnix/pdf/info/view/DragingDialogs$37$31;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37;Landroid/widget/TextView;)V

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/16 v2, 0xa

    .line 4332
    new-array v5, v2, [Ljava/lang/String;

    iget-object v8, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$37;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    sget v11, Lcom/foobnix/pdf/info/R$string;->db_auto_scroll:I

    .line 4333
    invoke-virtual {v8, v11}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v5, v3

    iget-object v8, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$37;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    sget v11, Lcom/foobnix/pdf/info/R$string;->db_auto_alignemnt:I

    .line 4335
    invoke-virtual {v8, v11}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v5, v6

    iget-object v8, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$37;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    sget v11, Lcom/foobnix/pdf/info/R$string;->db_auto_center_horizontally:I

    .line 4337
    invoke-virtual {v8, v11}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v5, v7

    iget-object v8, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$37;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    sget v11, Lcom/foobnix/pdf/info/R$string;->zoom_in_zoom_out:I

    .line 4339
    invoke-virtual {v8, v11}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v8

    const/4 v11, 0x3

    aput-object v8, v5, v11

    iget-object v8, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$37;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    sget v12, Lcom/foobnix/pdf/info/R$string;->close_book:I

    .line 4341
    invoke-virtual {v8, v12}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v8

    const/4 v12, 0x4

    aput-object v8, v5, v12

    iget-object v8, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$37;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    sget v13, Lcom/foobnix/pdf/info/R$string;->close_book_and_application:I

    .line 4343
    invoke-virtual {v8, v13}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v8

    const/4 v13, 0x5

    aput-object v8, v5, v13

    iget-object v8, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$37;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    sget v14, Lcom/foobnix/pdf/info/R$string;->hide_app:I

    .line 4345
    invoke-virtual {v8, v14}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v8

    const/4 v14, 0x6

    aput-object v8, v5, v14

    iget-object v8, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$37;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    sget v15, Lcom/foobnix/pdf/info/R$string;->db_do_nothing:I

    .line 4347
    invoke-virtual {v8, v15}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v8

    const/4 v15, 0x7

    aput-object v8, v5, v15

    iget-object v8, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$37;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    move/from16 v16, v3

    sget v3, Lcom/foobnix/pdf/info/R$string;->read_out_loud_with_tts:I

    .line 4349
    invoke-virtual {v8, v3}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v5, v4

    iget-object v3, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$37;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    sget v8, Lcom/foobnix/pdf/info/R$string;->share_as_image:I

    .line 4351
    invoke-virtual {v3, v8}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/16 v8, 0x9

    aput-object v3, v5, v8

    .line 4332
    invoke-static {v5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    .line 4356
    new-array v5, v2, [Ljava/lang/Integer;

    .line 4357
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    aput-object v17, v5, v16

    .line 4358
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    aput-object v17, v5, v6

    .line 4359
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    aput-object v17, v5, v7

    .line 4360
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    aput-object v17, v5, v11

    .line 4361
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    aput-object v11, v5, v12

    .line 4362
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    aput-object v11, v5, v13

    .line 4363
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    aput-object v11, v5, v14

    .line 4364
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    aput-object v11, v5, v15

    .line 4365
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    aput-object v11, v5, v4

    .line 4366
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    aput-object v11, v5, v8

    .line 4356
    invoke-static {v5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    .line 4368
    sget v8, Lcom/foobnix/pdf/info/R$id;->doubleTapValue:I

    invoke-virtual {v1, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/TextView;

    .line 4369
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v11

    iget v11, v11, Lcom/foobnix/model/AppState;->doubleClickAction1:I

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v5, v11}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v11

    invoke-interface {v3, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/CharSequence;

    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4370
    invoke-static {v8}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 4372
    new-instance v11, Lcom/foobnix/pdf/info/view/DragingDialogs$37$32;

    invoke-direct {v11, v0, v3, v5, v8}, Lcom/foobnix/pdf/info/view/DragingDialogs$37$32;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37;Ljava/util/List;Ljava/util/List;Landroid/widget/TextView;)V

    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4391
    sget v3, Lcom/foobnix/pdf/info/R$id;->tapzoneCustomize:I

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 4392
    invoke-static {v3}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 4393
    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$37$33;

    invoke-direct {v5, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$37$33;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37;)V

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4399
    sget v3, Lcom/foobnix/pdf/info/R$id;->allocatedMemorySize:I

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 4400
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v8

    iget v8, v8, Lcom/foobnix/model/AppState;->allocatedMemorySize:I

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, "Mb"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4401
    invoke-static {v3}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 4402
    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$37$34;

    invoke-direct {v5, v0, v3}, Lcom/foobnix/pdf/info/view/DragingDialogs$37$34;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37;Landroid/widget/TextView;)V

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4424
    sget v3, Lcom/foobnix/pdf/info/R$id;->remindRestTime:I

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 4425
    iget-object v5, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$37;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    sget v8, Lcom/foobnix/pdf/info/R$string;->minutes:I

    invoke-virtual {v5, v8}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v5

    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v5, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    .line 4426
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v8

    iget v8, v8, Lcom/foobnix/model/AppState;->remindRestTime:I

    if-ne v8, v10, :cond_11

    .line 4427
    sget v8, Lcom/foobnix/pdf/info/R$string;->never:I

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setText(I)V

    goto :goto_11

    .line 4429
    :cond_11
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v9

    iget v9, v9, Lcom/foobnix/model/AppState;->remindRestTime:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4431
    :goto_11
    invoke-static {v3}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 4432
    new-instance v8, Lcom/foobnix/pdf/info/view/DragingDialogs$37$35;

    invoke-direct {v8, v0, v3, v5}, Lcom/foobnix/pdf/info/view/DragingDialogs$37$35;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37;Landroid/widget/TextView;Ljava/lang/String;)V

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4468
    sget v3, Lcom/foobnix/pdf/info/R$id;->rotateViewPager:I

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 4469
    invoke-virtual {v3}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v5

    check-cast v5, Landroid/view/ViewGroup;

    .line 4470
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v8

    iget v8, v8, Lcom/foobnix/model/AppSP;->readingMode:I

    if-ne v8, v7, :cond_12

    move/from16 v8, v16

    goto :goto_12

    :cond_12
    move v8, v4

    .line 4469
    :goto_12
    invoke-virtual {v5, v8}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 4471
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v5

    iget v5, v5, Lcom/foobnix/model/AppState;->rotateViewPager:I

    if-nez v5, :cond_13

    sget v5, Lcom/foobnix/pdf/info/R$string;->horizontal:I

    goto :goto_13

    :cond_13
    sget v5, Lcom/foobnix/pdf/info/R$string;->vertical:I

    :goto_13
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(I)V

    .line 4472
    invoke-static {v3}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 4473
    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$37$36;

    invoke-direct {v5, v0, v3}, Lcom/foobnix/pdf/info/view/DragingDialogs$37$36;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37;Landroid/widget/TextView;)V

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4504
    sget v3, Lcom/foobnix/pdf/info/R$id;->rtlText:I

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 4505
    invoke-virtual {v3}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v5

    check-cast v5, Landroid/view/ViewGroup;

    .line 4506
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v8

    iget v8, v8, Lcom/foobnix/model/AppSP;->readingMode:I

    if-ne v8, v7, :cond_14

    move/from16 v4, v16

    .line 4505
    :cond_14
    invoke-virtual {v5, v4}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 4507
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v4

    iget-boolean v4, v4, Lcom/foobnix/model/AppState;->isRTLByDefault:Z

    if-eqz v4, :cond_15

    .line 4508
    sget v4, Lcom/foobnix/pdf/info/R$string;->right_to_left:I

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(I)V

    goto :goto_14

    .line 4510
    :cond_15
    sget v4, Lcom/foobnix/pdf/info/R$string;->left_to_rigth:I

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(I)V

    .line 4512
    :goto_14
    invoke-static {v3}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 4513
    new-instance v4, Lcom/foobnix/pdf/info/view/DragingDialogs$37$37;

    invoke-direct {v4, v0, v3}, Lcom/foobnix/pdf/info/view/DragingDialogs$37$37;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37;Landroid/widget/TextView;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4556
    sget v3, Lcom/foobnix/pdf/info/R$id;->decodingThreadPriority:I

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/foobnix/pdf/info/view/CustomSeek;

    .line 4559
    invoke-static {}, Lorg/ebookdroid/common/settings/CoreSettings;->get()Lorg/ebookdroid/common/settings/CoreSettings;

    move-result-object v4

    iget v4, v4, Lorg/ebookdroid/common/settings/CoreSettings;->decodingThreadPriority:I

    .line 4557
    invoke-virtual {v3, v6, v2, v4}, Lcom/foobnix/pdf/info/view/CustomSeek;->init(III)V

    .line 4560
    new-instance v4, Lcom/foobnix/pdf/info/view/DragingDialogs$37$38;

    invoke-direct {v4, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$37$38;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37;)V

    invoke-virtual {v3, v4}, Lcom/foobnix/pdf/info/view/CustomSeek;->setOnSeekChanged(Lcom/foobnix/android/utils/IntegerResponse;)V

    .line 4567
    invoke-static {v3}, Lcom/foobnix/android/utils/Views;->visibleInBeta(Landroid/view/View;)V

    .line 4569
    sget v3, Lcom/foobnix/pdf/info/R$id;->drawThreadPriority:I

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/foobnix/pdf/info/view/CustomSeek;

    .line 4572
    invoke-static {}, Lorg/ebookdroid/common/settings/CoreSettings;->get()Lorg/ebookdroid/common/settings/CoreSettings;

    move-result-object v4

    iget v4, v4, Lorg/ebookdroid/common/settings/CoreSettings;->drawThreadPriority:I

    .line 4570
    invoke-virtual {v3, v6, v2, v4}, Lcom/foobnix/pdf/info/view/CustomSeek;->init(III)V

    .line 4573
    new-instance v2, Lcom/foobnix/pdf/info/view/DragingDialogs$37$39;

    invoke-direct {v2, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$37$39;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37;)V

    invoke-virtual {v3, v2}, Lcom/foobnix/pdf/info/view/CustomSeek;->setOnSeekChanged(Lcom/foobnix/android/utils/IntegerResponse;)V

    .line 4580
    invoke-static {v3}, Lcom/foobnix/android/utils/Views;->visibleInBeta(Landroid/view/View;)V

    return-object v1
.end method
