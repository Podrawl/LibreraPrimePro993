.class Lcom/foobnix/pdf/info/view/DragingDialogs$37$32;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$37;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$37;

.field final synthetic val$doubleClickAction1:Landroid/widget/TextView;

.field final synthetic val$doubleTapIDS:Ljava/util/List;

.field final synthetic val$doubleTapNames:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37;Ljava/util/List;Ljava/util/List;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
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

    .line 4372
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$32;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$37;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$32;->val$doubleTapNames:Ljava/util/List;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$32;->val$doubleTapIDS:Ljava/util/List;

    iput-object p4, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$32;->val$doubleClickAction1:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 4374
    new-instance v0, Lcom/foobnix/pdf/info/view/MyPopupMenu;

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$32;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$37;

    iget-object v1, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$37;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lcom/foobnix/pdf/info/view/MyPopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    const/4 p1, 0x0

    .line 4375
    :goto_0
    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$32;->val$doubleTapNames:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_0

    .line 4377
    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$32;->val$doubleTapNames:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 4378
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(Ljava/lang/String;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v1

    new-instance v2, Lcom/foobnix/pdf/info/view/DragingDialogs$37$32$1;

    invoke-direct {v2, p0, p1}, Lcom/foobnix/pdf/info/view/DragingDialogs$37$32$1;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37$32;I)V

    invoke-virtual {v1, v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 4387
    :cond_0
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->show()V

    return-void
.end method
