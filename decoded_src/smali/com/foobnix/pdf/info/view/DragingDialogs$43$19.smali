.class Lcom/foobnix/pdf/info/view/DragingDialogs$43$19;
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

.field final synthetic val$textFontName:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43;Landroid/widget/TextView;)V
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

    .line 5418
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$19;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$19;->val$textFontName:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 5420
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$19;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object p1

    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$19$1;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$43$19$1;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43$19;)V

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$19;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

    iget-object v1, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-static {p1, v0, v1}, Lcom/foobnix/pdf/info/widget/FontDialog;->show(Landroid/content/Context;Ljava/lang/Runnable;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V

    return-void
.end method
