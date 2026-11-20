.class Lcom/foobnix/pdf/info/view/DragingDialogs$33$5;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$33;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$33;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$33;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 3184
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$33$5;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$33;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 3186
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object p1

    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/foobnix/pdf/search/activity/PageImageState;->isShowCuttingLine:Z

    .line 3187
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    iput-boolean v0, p1, Lcom/foobnix/model/AppSP;->isCut:Z

    .line 3188
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$33$5;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$33;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$33;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentBook()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lorg/ebookdroid/common/settings/SettingsManager;->getBookSettings(Ljava/lang/String;)Lcom/foobnix/model/AppBook;

    move-result-object p1

    .line 3189
    iget-boolean v1, p1, Lcom/foobnix/model/AppBook;->sp:Z

    .line 3190
    iput-boolean v0, p1, Lcom/foobnix/model/AppBook;->sp:Z

    .line 3191
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$33$5;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$33;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$33;->val$onRefreshDoc:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 3192
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$33$5;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$33;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/view/DragingDialogs$33;->closeDialog()V

    if-eqz v1, :cond_0

    .line 3194
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$33$5;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$33;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$33;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$33$5;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$33;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$33;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurentPage()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->onGoToPage(I)V

    :cond_0
    return-void
.end method
