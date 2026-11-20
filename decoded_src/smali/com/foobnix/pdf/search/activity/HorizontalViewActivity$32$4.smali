.class Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32$4;
.super Ljava/lang/Object;
.source "HorizontalViewActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->onPostExecute(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1147
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32$4;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1151
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/foobnix/model/AppState;->isEditMode:Z

    .line 1152
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32$4;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->hideShow()V

    .line 1153
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32$4;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->anchor:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32$4;->this$1:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;

    iget-object v1, v1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v1, v1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/view/DragingDialogs;->dialogTextToSpeech(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V

    return-void
.end method
