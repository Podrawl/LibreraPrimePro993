.class Lcom/foobnix/pdf/info/view/DragingDialogs$7$8;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Lcom/foobnix/android/utils/IntegerResponse;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$7;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$7;

.field final synthetic val$isEnableCrop:Landroid/widget/CheckBox;

.field final synthetic val$marginBottom:Lcom/foobnix/pdf/info/view/CustomSeek;

.field final synthetic val$marginLeft:Lcom/foobnix/pdf/info/view/CustomSeek;

.field final synthetic val$marginRight:Lcom/foobnix/pdf/info/view/CustomSeek;

.field final synthetic val$marginTop:Lcom/foobnix/pdf/info/view/CustomSeek;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$7;Lcom/foobnix/pdf/info/view/CustomSeek;Lcom/foobnix/pdf/info/view/CustomSeek;Lcom/foobnix/pdf/info/view/CustomSeek;Lcom/foobnix/pdf/info/view/CustomSeek;Landroid/widget/CheckBox;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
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

    .line 583
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$7$8;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$7;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$7$8;->val$marginTop:Lcom/foobnix/pdf/info/view/CustomSeek;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$7$8;->val$marginBottom:Lcom/foobnix/pdf/info/view/CustomSeek;

    iput-object p4, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$7$8;->val$marginLeft:Lcom/foobnix/pdf/info/view/CustomSeek;

    iput-object p5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$7$8;->val$marginRight:Lcom/foobnix/pdf/info/view/CustomSeek;

    iput-object p6, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$7$8;->val$isEnableCrop:Landroid/widget/CheckBox;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResultRecive(I)Z
    .locals 1

    .line 585
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$7$8;->val$marginTop:Lcom/foobnix/pdf/info/view/CustomSeek;

    invoke-virtual {v0, p1}, Lcom/foobnix/pdf/info/view/CustomSeek;->reset(I)V

    .line 586
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$7$8;->val$marginBottom:Lcom/foobnix/pdf/info/view/CustomSeek;

    invoke-virtual {v0, p1}, Lcom/foobnix/pdf/info/view/CustomSeek;->reset(I)V

    .line 587
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$7$8;->val$marginLeft:Lcom/foobnix/pdf/info/view/CustomSeek;

    invoke-virtual {v0, p1}, Lcom/foobnix/pdf/info/view/CustomSeek;->reset(I)V

    .line 588
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$7$8;->val$marginRight:Lcom/foobnix/pdf/info/view/CustomSeek;

    invoke-virtual {v0, p1}, Lcom/foobnix/pdf/info/view/CustomSeek;->reset(I)V

    .line 590
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iput p1, v0, Lcom/foobnix/model/AppState;->cropTop:I

    .line 591
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iput p1, v0, Lcom/foobnix/model/AppState;->cropBottom:I

    .line 592
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iput p1, v0, Lcom/foobnix/model/AppState;->cropLeft:I

    .line 593
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iput p1, v0, Lcom/foobnix/model/AppState;->cropRigth:I

    .line 595
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/foobnix/model/AppSP;->isCrop:Z

    .line 596
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$7$8;->val$isEnableCrop:Landroid/widget/CheckBox;

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 597
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$7$8;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$7;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$7;->val$onCropChange:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    const/4 p1, 0x0

    return p1
.end method
