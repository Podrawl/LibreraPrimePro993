.class Lcom/foobnix/pdf/info/view/DragingDialogs$33$4;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$33;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$33;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$33;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 3162
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$33$4;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$33;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 0

    const/16 p1, 0x14

    if-gt p2, p1, :cond_0

    move p2, p1

    :cond_0
    const/16 p1, 0x50

    if-lt p2, p1, :cond_1

    move p2, p1

    .line 3178
    :cond_1
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput p2, p1, Lcom/foobnix/model/AppState;->cutP:I

    .line 3179
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$33$4;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$33;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$33;->updateUI:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method
