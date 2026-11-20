.class Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$29;
.super Ljava/lang/Object;
.source "DocumentWrapperUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;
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

    .line 938
    iput-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$29;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 942
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$29;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v0, v0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->saveCurrentPageAsync()V

    .line 943
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$29;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->initToolBarPlusMinus()V

    .line 944
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$29;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->updateSeekBarColorAndSize()V

    .line 945
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$29;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->hideShow()V

    .line 946
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$29;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->updateUI()V

    .line 947
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/tts/TTSEngine;->stop()V

    .line 948
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$29;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v0, v0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->overlay:Landroid/view/View;

    invoke-static {v0}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->updateOverlay(Landroid/view/View;)V

    .line 949
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$29;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->showPagesHelper()V

    .line 950
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$29;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->hideShowPrevNext()V

    return-void
.end method
