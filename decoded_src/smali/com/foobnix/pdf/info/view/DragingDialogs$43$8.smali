.class Lcom/foobnix/pdf/info/view/DragingDialogs$43$8;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$43;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

.field final synthetic val$pin:Landroid/widget/ImageView;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43;Landroid/widget/ImageView;)V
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

    .line 5246
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$8;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$8;->val$pin:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 5248
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isShowToolBar:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p1, Lcom/foobnix/model/AppState;->isShowToolBar:Z

    .line 5249
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$8;->val$pin:Landroid/widget/ImageView;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isShowToolBar:Z

    if-eqz v0, :cond_0

    .line 5250
    sget v0, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_415_push_pin:I

    goto :goto_0

    .line 5251
    :cond_0
    sget v0, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_305_no_symbol:I

    .line 5249
    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 5252
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$8;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$onRefresh:Ljava/lang/Runnable;

    if-eqz p1, :cond_1

    .line 5253
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$8;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$onRefresh:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_1
    return-void
.end method
