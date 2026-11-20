.class Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$51$1;
.super Ljava/lang/Object;
.source "DocumentWrapperUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$51;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$51;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$51;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1932
    iput-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$51$1;->this$1:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$51;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1936
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$51$1;->this$1:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$51;

    iget-object v0, v0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$51;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v0, v0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->onCrop()V

    .line 1937
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$51$1;->this$1:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$51;

    iget-object v0, v0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$51;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->updateUI()V

    .line 1939
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/foobnix/model/AppState;->isEditMode:Z

    .line 1940
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$51$1;->this$1:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$51;

    iget-object v0, v0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$51;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->hideShow()V

    .line 1941
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$51$1;->this$1:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$51;

    iget-object v0, v0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$51;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->hideShowEditIcon()V

    return-void
.end method
