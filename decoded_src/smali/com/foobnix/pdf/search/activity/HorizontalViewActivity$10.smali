.class Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$10;
.super Ljava/lang/Object;
.source "HorizontalViewActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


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

.field final synthetic val$onMoveActionOnce:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;Ljava/lang/Runnable;)V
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

    .line 377
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$10;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iput-object p2, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$10;->val$onMoveActionOnce:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 381
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$10;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$10;->val$onMoveActionOnce:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 382
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$10;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$10;->val$onMoveActionOnce:Ljava/lang/Runnable;

    const-wide/16 v2, 0x96

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
