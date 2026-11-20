.class Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$6$1;
.super Ljava/lang/Object;
.source "HorizontalViewActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$6;->onMenuItemClick(Landroid/view/MenuItem;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$6;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$6;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 806
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$6$1;->this$2:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$6;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 810
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$6$1;->this$2:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$6;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$6;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->cleanImageMatrix()V

    .line 811
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$6$1;->this$2:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$6;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$6;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->reloadDoc:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 812
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$6$1;->this$2:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$6;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26$6;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$26;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->authoFit()V

    return-void
.end method
