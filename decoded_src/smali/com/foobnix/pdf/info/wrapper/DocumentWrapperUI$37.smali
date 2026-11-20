.class Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$37;
.super Ljava/lang/Object;
.source "DocumentWrapperUI.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->initUI(Lcom/foobnix/ui2/AdsFragmentActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1249
    iput-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$37;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 3

    .line 1253
    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$37;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object p1, p1, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->anchor:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$37;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v0, v0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iget-object v1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$37;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v1, v1, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurentPageFirst1()I

    move-result v1

    iget-object v2, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$37;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v2, v2, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->updateUIRunnable:Ljava/lang/Runnable;

    invoke-static {p1, v0, v1, v2}, Lcom/foobnix/pdf/info/view/Dialogs;->showDeltaPage(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;ILjava/lang/Runnable;)V

    const/4 p1, 0x1

    return p1
.end method
