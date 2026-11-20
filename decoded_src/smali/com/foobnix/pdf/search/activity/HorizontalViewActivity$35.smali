.class Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$35;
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

    .line 1378
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$35;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    const/4 v0, 0x0

    .line 1382
    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "Update time and updateTimePower"

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 1384
    :try_start_0
    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$35;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v1, v1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->pagesTime:Landroid/widget/TextView;

    if-eqz v1, :cond_0

    .line 1385
    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$35;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v1, v1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->pagesTime:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$35;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-static {v2}, Lcom/foobnix/pdf/info/UiSystemUtils;->getSystemTime(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1386
    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$35;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v1, v1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->pagesTime1:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$35;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-static {v2}, Lcom/foobnix/pdf/info/UiSystemUtils;->getSystemTime(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1388
    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$35;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-static {v1}, Lcom/foobnix/pdf/info/UiSystemUtils;->getPowerLevel(Landroid/app/Activity;)I

    move-result v1

    .line 1389
    iget-object v2, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$35;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v2, v2, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->pagesPower:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "%"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 1392
    new-array v2, v0, [Ljava/lang/Object;

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 1394
    :cond_0
    :goto_0
    const-string v1, "Update time and power"

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 1395
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$35;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->handlerTimer:Landroid/os/Handler;

    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$35;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v1, v1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->updateTimePower:Ljava/lang/Runnable;

    sget-wide v2, Lcom/foobnix/model/AppState;->APP_UPDATE_TIME_IN_UI:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
