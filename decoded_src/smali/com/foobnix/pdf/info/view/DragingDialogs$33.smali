.class Lcom/foobnix/pdf/info/view/DragingDialogs$33;
.super Lcom/foobnix/pdf/info/view/DragingPopup;
.source "DragingDialogs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs;->dialogSlice(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;Lcom/foobnix/android/utils/ResultResponse;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field editPercent:Landroid/widget/EditText;

.field seek:Landroid/widget/SeekBar;

.field final updateUI:Ljava/lang/Runnable;

.field final synthetic val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

.field final synthetic val$onMoveCut:Lcom/foobnix/android/utils/ResultResponse;

.field final synthetic val$onRefreshDoc:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/widget/FrameLayout;IILcom/foobnix/android/utils/ResultResponse;Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;)V
    .locals 0

    .line 3123
    iput-object p5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$33;->val$onMoveCut:Lcom/foobnix/android/utils/ResultResponse;

    iput-object p6, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$33;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iput-object p7, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$33;->val$onRefreshDoc:Ljava/lang/Runnable;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/foobnix/pdf/info/view/DragingPopup;-><init>(Ljava/lang/String;Landroid/widget/FrameLayout;II)V

    .line 3126
    new-instance p1, Lcom/foobnix/pdf/info/view/DragingDialogs$33$1;

    invoke-direct {p1, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$33$1;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$33;)V

    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$33;->updateUI:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
    .locals 3

    .line 3138
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object v0

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/foobnix/pdf/search/activity/PageImageState;->isShowCuttingLine:Z

    .line 3140
    sget v0, Lcom/foobnix/pdf/info/R$layout;->slice_dialog:I

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 3141
    sget v0, Lcom/foobnix/pdf/info/R$id;->editPercent:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$33;->editPercent:Landroid/widget/EditText;

    .line 3143
    sget v0, Lcom/foobnix/pdf/info/R$id;->seekBar:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$33;->seek:Landroid/widget/SeekBar;

    const/16 v1, 0x64

    .line 3144
    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setMax(I)V

    .line 3146
    sget v0, Lcom/foobnix/pdf/info/R$id;->imagePlus:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$33$2;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$33$2;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$33;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3154
    sget v0, Lcom/foobnix/pdf/info/R$id;->imageMinus:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$33$3;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$33$3;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$33;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3162
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$33;->seek:Landroid/widget/SeekBar;

    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$33$4;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$33$4;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$33;)V

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 3183
    sget v0, Lcom/foobnix/pdf/info/R$id;->buttonCancel:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 3184
    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$33$5;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$33$5;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$33;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3199
    sget v0, Lcom/foobnix/pdf/info/R$id;->buttonApply:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    .line 3201
    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$33$6;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$33$6;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$33;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3216
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$33;->updateUI:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-object p1
.end method
