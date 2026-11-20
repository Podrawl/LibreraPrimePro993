.class Lcom/foobnix/pdf/info/view/DragingDialogs$43$2;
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

.field final synthetic val$onRotate:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43;Landroid/view/View;)V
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

    .line 5163
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$2;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$2;->val$onRotate:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 5166
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$2;->val$onRotate:Landroid/view/View;

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$2;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$updateUIRefresh:Ljava/lang/Runnable;

    const/4 v1, 0x0

    invoke-static {p1, v1, v0}, Lcom/foobnix/pdf/search/menu/MenuBuilderM;->addRotateMenu(Landroid/view/View;Landroid/widget/PopupMenu;Ljava/lang/Runnable;)Landroid/widget/PopupMenu;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/PopupMenu;->show()V

    return-void
.end method
