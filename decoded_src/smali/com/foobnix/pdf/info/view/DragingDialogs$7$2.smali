.class Lcom/foobnix/pdf/info/view/DragingDialogs$7$2;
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

.field final synthetic val$marginTop:Lcom/foobnix/pdf/info/view/CustomSeek;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$7;Lcom/foobnix/pdf/info/view/CustomSeek;)V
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

    .line 515
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$7$2;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$7;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$7$2;->val$marginTop:Lcom/foobnix/pdf/info/view/CustomSeek;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResultRecive(I)Z
    .locals 1

    .line 517
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iput p1, v0, Lcom/foobnix/model/AppState;->cropBottom:I

    .line 518
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$7$2;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$7;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$7;->val$onCropChange:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 519
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppSP;->isCropSymetry:Z

    if-eqz v0, :cond_0

    .line 520
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$7$2;->val$marginTop:Lcom/foobnix/pdf/info/view/CustomSeek;

    invoke-virtual {v0, p1}, Lcom/foobnix/pdf/info/view/CustomSeek;->reset(I)V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
