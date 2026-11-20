.class Lcom/foobnix/pdf/info/view/DragingDialogs$7;
.super Lcom/foobnix/pdf/info/view/DragingPopup;
.source "DragingDialogs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs;->dialogCustomCrop(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

.field final synthetic val$onCropChange:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(ILandroid/widget/FrameLayout;IILcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;)V
    .locals 0

    .line 492
    iput-object p5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$7;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iput-object p6, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$7;->val$onCropChange:Ljava/lang/Runnable;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/foobnix/pdf/info/view/DragingPopup;-><init>(ILandroid/widget/FrameLayout;II)V

    return-void
.end method


# virtual methods
.method public getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
    .locals 11

    .line 494
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$7;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    .line 495
    sget v0, Lcom/foobnix/pdf/info/R$layout;->dialog_custom_crop:I

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 498
    sget v0, Lcom/foobnix/pdf/info/R$id;->marginTop:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lcom/foobnix/pdf/info/view/CustomSeek;

    .line 499
    sget v0, Lcom/foobnix/pdf/info/R$id;->marginBottom:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lcom/foobnix/pdf/info/view/CustomSeek;

    .line 502
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->cropTop:I

    const/16 v1, 0x1e

    const-string v3, "%"

    invoke-virtual {v5, v2, v1, v0, v3}, Lcom/foobnix/pdf/info/view/CustomSeek;->init(IIILjava/lang/String;)V

    .line 503
    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$7$1;

    invoke-direct {v0, p0, v6}, Lcom/foobnix/pdf/info/view/DragingDialogs$7$1;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$7;Lcom/foobnix/pdf/info/view/CustomSeek;)V

    invoke-virtual {v5, v0}, Lcom/foobnix/pdf/info/view/CustomSeek;->setOnSeekChanged(Lcom/foobnix/android/utils/IntegerResponse;)V

    .line 514
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->cropBottom:I

    invoke-virtual {v6, v2, v1, v0, v3}, Lcom/foobnix/pdf/info/view/CustomSeek;->init(IIILjava/lang/String;)V

    .line 515
    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$7$2;

    invoke-direct {v0, p0, v5}, Lcom/foobnix/pdf/info/view/DragingDialogs$7$2;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$7;Lcom/foobnix/pdf/info/view/CustomSeek;)V

    invoke-virtual {v6, v0}, Lcom/foobnix/pdf/info/view/CustomSeek;->setOnSeekChanged(Lcom/foobnix/android/utils/IntegerResponse;)V

    .line 526
    sget v0, Lcom/foobnix/pdf/info/R$id;->marginLeft:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lcom/foobnix/pdf/info/view/CustomSeek;

    .line 527
    sget v0, Lcom/foobnix/pdf/info/R$id;->marginRight:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Lcom/foobnix/pdf/info/view/CustomSeek;

    .line 529
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->cropLeft:I

    invoke-virtual {v7, v2, v1, v0, v3}, Lcom/foobnix/pdf/info/view/CustomSeek;->init(IIILjava/lang/String;)V

    .line 530
    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$7$3;

    invoke-direct {v0, p0, v8}, Lcom/foobnix/pdf/info/view/DragingDialogs$7$3;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$7;Lcom/foobnix/pdf/info/view/CustomSeek;)V

    invoke-virtual {v7, v0}, Lcom/foobnix/pdf/info/view/CustomSeek;->setOnSeekChanged(Lcom/foobnix/android/utils/IntegerResponse;)V

    .line 541
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->cropRigth:I

    invoke-virtual {v8, v2, v1, v0, v3}, Lcom/foobnix/pdf/info/view/CustomSeek;->init(IIILjava/lang/String;)V

    .line 542
    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$7$4;

    invoke-direct {v0, p0, v7}, Lcom/foobnix/pdf/info/view/DragingDialogs$7$4;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$7;Lcom/foobnix/pdf/info/view/CustomSeek;)V

    invoke-virtual {v8, v0}, Lcom/foobnix/pdf/info/view/CustomSeek;->setOnSeekChanged(Lcom/foobnix/android/utils/IntegerResponse;)V

    .line 553
    sget v0, Lcom/foobnix/pdf/info/R$id;->isCropSymetry:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    .line 554
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppSP;->isCropSymetry:Z

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 555
    new-instance v3, Lcom/foobnix/pdf/info/view/DragingDialogs$7$5;

    move-object v4, v6

    move-object v6, v5

    move-object v5, v4

    move-object v4, v8

    move-object v8, v7

    move-object v7, v4

    move-object v4, p0

    invoke-direct/range {v3 .. v8}, Lcom/foobnix/pdf/info/view/DragingDialogs$7$5;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$7;Lcom/foobnix/pdf/info/view/CustomSeek;Lcom/foobnix/pdf/info/view/CustomSeek;Lcom/foobnix/pdf/info/view/CustomSeek;Lcom/foobnix/pdf/info/view/CustomSeek;)V

    move-object v10, v6

    move-object v6, v5

    move-object v5, v10

    move-object v10, v8

    move-object v8, v7

    move-object v7, v10

    invoke-virtual {v0, v3}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 565
    sget v0, Lcom/foobnix/pdf/info/R$id;->isCropNotification:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    .line 566
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-boolean v1, v1, Lcom/foobnix/model/AppState;->isCropNotification:Z

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 567
    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$7$6;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$7$6;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$7;)V

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 573
    sget v0, Lcom/foobnix/pdf/info/R$id;->isEnableCrop:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Landroid/widget/CheckBox;

    .line 574
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppSP;->isCrop:Z

    invoke-virtual {v9, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 575
    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$7$7;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$7$7;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$7;)V

    invoke-virtual {v9, v0}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 583
    new-instance v3, Lcom/foobnix/pdf/info/view/DragingDialogs$7$8;

    invoke-direct/range {v3 .. v9}, Lcom/foobnix/pdf/info/view/DragingDialogs$7$8;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$7;Lcom/foobnix/pdf/info/view/CustomSeek;Lcom/foobnix/pdf/info/view/CustomSeek;Lcom/foobnix/pdf/info/view/CustomSeek;Lcom/foobnix/pdf/info/view/CustomSeek;Landroid/widget/CheckBox;)V

    .line 603
    sget v0, Lcom/foobnix/pdf/info/R$id;->cropAuto:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$7$9;

    invoke-direct {v1, p0, v3}, Lcom/foobnix/pdf/info/view/DragingDialogs$7$9;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$7;Lcom/foobnix/android/utils/IntegerResponse;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 608
    sget v0, Lcom/foobnix/pdf/info/R$id;->v5:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$7$10;

    invoke-direct {v1, p0, v3}, Lcom/foobnix/pdf/info/view/DragingDialogs$7$10;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$7;Lcom/foobnix/android/utils/IntegerResponse;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 613
    sget v0, Lcom/foobnix/pdf/info/R$id;->v10:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$7$11;

    invoke-direct {v1, p0, v3}, Lcom/foobnix/pdf/info/view/DragingDialogs$7$11;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$7;Lcom/foobnix/android/utils/IntegerResponse;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 618
    sget v0, Lcom/foobnix/pdf/info/R$id;->v15:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$7$12;

    invoke-direct {v1, p0, v3}, Lcom/foobnix/pdf/info/view/DragingDialogs$7$12;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$7;Lcom/foobnix/android/utils/IntegerResponse;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p1
.end method
