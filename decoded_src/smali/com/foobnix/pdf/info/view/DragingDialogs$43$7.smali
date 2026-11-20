.class Lcom/foobnix/pdf/info/view/DragingDialogs$43$7;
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


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 5238
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$7;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 5240
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$7;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->closeDialog()V

    .line 5241
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$7;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$anchor:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$7;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-static {p1, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs;->dialogTextToSpeech(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V

    return-void
.end method
