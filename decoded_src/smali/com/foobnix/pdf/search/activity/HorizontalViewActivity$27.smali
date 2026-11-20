.class Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$27;
.super Ljava/lang/Object;
.source "HorizontalViewActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 838
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$27;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    .line 842
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$27;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$27;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->getCurrentBook()Ljava/io/File;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 845
    :cond_0
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$27;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->getCurrentBook()Ljava/io/File;

    move-result-object v1

    new-instance v2, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$27$1;

    invoke-direct {v2, p0}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$27$1;-><init>(Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$27;)V

    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$27;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    .line 855
    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->getCurentPage()I

    move-result v3

    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$27;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v4, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    new-instance v5, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$27$2;

    invoke-direct {v5, p0}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$27$2;-><init>(Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$27;)V

    .line 845
    invoke-static/range {v0 .. v5}, Lcom/foobnix/pdf/info/widget/ShareDialog;->show(Landroid/app/Activity;Ljava/io/File;Ljava/lang/Runnable;ILcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;)V

    .line 863
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$27;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-static {p1}, Lcom/foobnix/android/utils/Keyboards;->hideNavigation(Landroid/app/Activity;)V

    .line 864
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$27;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->hideAds()V

    :cond_1
    :goto_0
    return-void
.end method
