.class Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$2;
.super Ljava/lang/Object;
.source "HorizontalViewActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;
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

    .line 176
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$2;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    const/4 v0, 0x0

    .line 180
    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "Close App"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 181
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$2;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    if-eqz v0, :cond_0

    .line 182
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$2;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->saveCurrentPageAsync()V

    .line 183
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$2;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->onCloseActivityAdnShowInterstial()V

    .line 184
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$2;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->closeActivity()V

    goto :goto_0

    .line 186
    :cond_0
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$2;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->finish()V

    .line 188
    :goto_0
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$2;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-static {v0}, Lcom/foobnix/ui2/MainTabs2;->closeApp(Landroid/content/Context;)V

    return-void
.end method
