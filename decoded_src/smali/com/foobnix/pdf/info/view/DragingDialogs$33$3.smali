.class Lcom/foobnix/pdf/info/view/DragingDialogs$33$3;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 3154
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$33$3;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$33;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 3156
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget p1, p1, Lcom/foobnix/model/AppState;->cutP:I

    const/16 v0, 0x14

    if-le p1, v0, :cond_0

    .line 3157
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget v0, p1, Lcom/foobnix/model/AppState;->cutP:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p1, Lcom/foobnix/model/AppState;->cutP:I

    .line 3159
    :cond_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$33$3;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$33;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$33;->updateUI:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method
