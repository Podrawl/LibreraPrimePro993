.class Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$17;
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

.field final synthetic val$onFullScreen:Landroid/widget/ImageView;


# direct methods
.method public static synthetic $r8$lambda$eSfDz7AgQk2yQcIzAmm2EfYUogg(Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$17;Landroid/widget/ImageView;I)Z
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$17;->lambda$onClick$0(Landroid/widget/ImageView;I)Z

    move-result p0

    return p0
.end method

.method constructor <init>(Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;Landroid/widget/ImageView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 501
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$17;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iput-object p2, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$17;->val$onFullScreen:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private synthetic lambda$onClick$0(Landroid/widget/ImageView;I)Z
    .locals 1

    .line 510
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iput p2, v0, Lcom/foobnix/model/AppState;->fullScreenMode:I

    .line 511
    iget-object p2, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$17;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->fullScreenMode:I

    invoke-static {p2, v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->chooseFullScreen(Landroid/app/Activity;I)V

    .line 512
    iget-object p2, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$17;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->fullScreenMode:I

    invoke-static {p2, v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getFullScreenIcon(Landroid/app/Activity;I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 513
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$17;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->isTextFormat()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 514
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$17;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->onRefresh:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 515
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$17;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->onRefresh:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 517
    :cond_0
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$17;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->nullAdapter()V

    .line 518
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$17;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->restartActivity()V

    :cond_1
    const/4 p1, 0x1

    return p1
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 505
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$17;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    if-nez v0, :cond_0

    return-void

    .line 509
    :cond_0
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$17;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->getActivity()Landroid/app/Activity;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$17;->val$onFullScreen:Landroid/widget/ImageView;

    new-instance v2, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$17$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v1}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$17$$ExternalSyntheticLambda0;-><init>(Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$17;Landroid/widget/ImageView;)V

    .line 521
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->fullScreenMode:I

    .line 509
    invoke-static {v0, p1, v2, v1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->showFullScreenPopup(Landroid/app/Activity;Landroid/view/View;Lcom/foobnix/android/utils/IntegerResponse;I)V

    return-void
.end method
