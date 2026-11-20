.class Lcom/foobnix/pdf/info/view/DragingDialogs$36$8;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$36;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$36;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$36;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 3451
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$8;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$36;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 3453
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput-boolean p2, p1, Lcom/foobnix/model/AppState;->isShowBookmarsPanelInScrollMode:Z

    .line 3454
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$8;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$36;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$36;->val$onRefresh:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 3455
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$8;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$36;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$36;->val$onRefresh:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method
