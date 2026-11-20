.class Lcom/foobnix/pdf/info/view/DragingDialogs$36$1;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$36;->beforeCreate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$36;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$36;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 3308
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$36;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 3310
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$36;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$36;->val$anchor:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$36;

    iget-object v1, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$36;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$36;

    iget-object v2, v2, Lcom/foobnix/pdf/info/view/DragingDialogs$36;->val$onRefresh:Ljava/lang/Runnable;

    iget-object v3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$36;

    iget-object v3, v3, Lcom/foobnix/pdf/info/view/DragingDialogs$36;->val$updateUIRefresh:Ljava/lang/Runnable;

    invoke-static {v0, v1, v2, v3}, Lcom/foobnix/pdf/info/view/DragingDialogs;->dialogPreferences(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    return-void
.end method
