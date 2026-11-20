.class Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$13$2;
.super Ljava/lang/Object;
.source "DocumentWrapperUI.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$13;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$13;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$13;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 220
    iput-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$13$2;->this$1:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$13;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 2

    .line 224
    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$13$2;->this$1:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$13;

    iget-object p1, p1, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$13;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-static {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->-$$Nest$mcloseDialogs(Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;)Z

    .line 225
    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$13$2;->this$1:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$13;

    iget-object p1, p1, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$13;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object p1, p1, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->onModeChange:Landroid/widget/ImageView;

    sget v0, Lcom/foobnix/pdf/info/R$drawable;->my_glyphicons_page_split:I

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 226
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/foobnix/model/AppSP;->isCut:Z

    .line 227
    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$13$2;->this$1:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$13;

    iget-object p1, p1, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$13;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object p1, p1, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->onCut:Landroid/view/View$OnClickListener;

    const/4 v1, 0x0

    invoke-interface {p1, v1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    .line 228
    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$13$2;->this$1:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$13;

    iget-object p1, p1, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$13;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->hideShowEditIcon()V

    return v0
.end method
