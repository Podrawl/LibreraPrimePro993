.class Lcom/foobnix/pdf/info/view/DragingDialogs$19$10;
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

.field final synthetic val$selectedText:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$19;Ljava/lang/String;)V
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

    .line 1964
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$10;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$10;->val$selectedText:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1966
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$10;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->clearSelectedText()V

    .line 1967
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$10;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$anchor:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$10;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$10;->val$selectedText:Ljava/lang/String;

    invoke-static {p1, v0, v1}, Lcom/foobnix/pdf/info/view/DragingDialogs;->dialogSearchText(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/String;)V

    return-void
.end method
