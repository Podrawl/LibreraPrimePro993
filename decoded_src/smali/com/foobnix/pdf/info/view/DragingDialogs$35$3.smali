.class Lcom/foobnix/pdf/info/view/DragingDialogs$35$3;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$35;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$35;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$35;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 3259
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$35$3;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$35;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 3261
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput-boolean p2, p1, Lcom/foobnix/model/AppState;->isShowToolBar:Z

    .line 3262
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$35$3;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$35;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$35;->val$onRefresh:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 3263
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$35$3;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$35;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$35;->val$onRefresh:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method
