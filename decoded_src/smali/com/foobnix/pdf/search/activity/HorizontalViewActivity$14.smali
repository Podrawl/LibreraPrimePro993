.class Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$14;
.super Ljava/lang/Object;
.source "HorizontalViewActivity.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 449
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$14;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 3

    .line 453
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$14;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->anchor:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$14;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$14;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v1, v1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-virtual {v1}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->getCurentPageFirst1()I

    move-result v1

    iget-object v2, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$14;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v2, v2, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->onRefresh:Ljava/lang/Runnable;

    invoke-static {p1, v0, v1, v2}, Lcom/foobnix/pdf/info/view/Dialogs;->showDeltaPage(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;ILjava/lang/Runnable;)V

    const/4 p1, 0x1

    return p1
.end method
