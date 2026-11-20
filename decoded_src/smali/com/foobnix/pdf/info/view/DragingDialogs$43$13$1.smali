.class Lcom/foobnix/pdf/info/view/DragingDialogs$43$13$1;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$43$13;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$13;

.field final synthetic val$name:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43$13;Ljava/lang/String;)V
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

    .line 5331
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$13$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$13;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$13$1;->val$name:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 1

    .line 5333
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$13$1;->val$name:Ljava/lang/String;

    iput-object v0, p1, Lcom/foobnix/model/AppState;->characterEncoding:Ljava/lang/String;

    .line 5334
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$13$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$13;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$13;->val$characterEncoding:Landroid/widget/TextView;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->characterEncoding:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 5335
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$13$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$13;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$13;->val$characterEncoding:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    const/4 p1, 0x0

    return p1
.end method
