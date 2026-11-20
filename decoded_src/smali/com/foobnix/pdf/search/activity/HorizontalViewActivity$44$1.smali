.class Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$44$1;
.super Ljava/lang/Object;
.source "HorizontalViewActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$44;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$44;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$44;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1972
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$44$1;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$44;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1976
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$44$1;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$44;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$44;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->showHideHistory()V

    .line 1977
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$44$1;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$44;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$44;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->showPagesHelper()V

    .line 1978
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$44$1;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$44;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$44;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$44$1;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$44;

    iget-object v1, v1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$44;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v1, v1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-virtual {v1}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->getCurrentPage()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->updateUI(I)V

    return-void
.end method
