.class Lcom/foobnix/pdf/info/wrapper/DocumentController$2;
.super Ljava/lang/Object;
.source "DocumentController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/pdf/info/wrapper/DocumentController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/wrapper/DocumentController;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 114
    iput-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController$2;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    const/4 v0, 0x0

    .line 119
    :try_start_0
    iget-object v1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController$2;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iget-object v1, v1, Lcom/foobnix/pdf/info/wrapper/DocumentController;->activity:Landroid/app/Activity;

    invoke-static {v1}, Lcom/foobnix/android/utils/Apps;->isDestroyedActivity(Landroid/app/Activity;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 120
    const-string v1, "Timer-Task Destroyed"

    new-array v2, v0, [Ljava/lang/Object;

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 123
    :cond_0
    iget-object v1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController$2;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-static {v1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->-$$Nest$fgettimerTask(Lcom/foobnix/pdf/info/wrapper/DocumentController;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    .line 124
    iget-object v1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController$2;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iget-object v1, v1, Lcom/foobnix/pdf/info/wrapper/DocumentController;->handler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController$2;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iget-object v2, v2, Lcom/foobnix/pdf/info/wrapper/DocumentController;->timer:Ljava/lang/Runnable;

    iget-object v3, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController$2;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-static {v3}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->-$$Nest$fgettimeout(Lcom/foobnix/pdf/info/wrapper/DocumentController;)I

    move-result v3

    int-to-long v3, v3

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v1

    .line 126
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method
