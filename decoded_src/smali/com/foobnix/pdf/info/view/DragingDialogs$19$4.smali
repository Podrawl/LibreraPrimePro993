.class Lcom/foobnix/pdf/info/view/DragingDialogs$19$4;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$19;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

.field final synthetic val$editText:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$19;Landroid/widget/EditText;)V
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

    .line 1837
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$4;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$4;->val$editText:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    .line 1839
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$4;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->clearSelectedText()V

    .line 1840
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$4;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->closeDialog()V

    .line 1841
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$4;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    iget-object v0, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$4;->val$editText:Landroid/widget/EditText;

    .line 1845
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 1841
    invoke-static/range {v0 .. v5}, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper;->showAddDialog(Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/util/List;Ljava/util/List;Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method
