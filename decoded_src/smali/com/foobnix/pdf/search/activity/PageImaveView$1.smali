.class Lcom/foobnix/pdf/search/activity/PageImaveView$1;
.super Ljava/lang/Object;
.source "PageImaveView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/pdf/search/activity/PageImaveView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/search/activity/PageImaveView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 80
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/PageImaveView$1;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 84
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView$1;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/PageImaveView;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 87
    :cond_0
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView$1;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/PageImaveView;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->computeScrollOffset()Z

    move-result v0

    .line 88
    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/PageImaveView$1;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    iget-object v1, v1, Lcom/foobnix/pdf/search/activity/PageImaveView;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v1}, Landroid/widget/Scroller;->getCurrX()I

    move-result v1

    .line 89
    iget-object v2, p0, Lcom/foobnix/pdf/search/activity/PageImaveView$1;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    iget-object v2, v2, Lcom/foobnix/pdf/search/activity/PageImaveView;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v2}, Landroid/widget/Scroller;->getCurrY()I

    move-result v2

    int-to-float v1, v1

    .line 91
    iget-object v3, p0, Lcom/foobnix/pdf/search/activity/PageImaveView$1;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    iget v3, v3, Lcom/foobnix/pdf/search/activity/PageImaveView;->x:F

    sub-float v3, v1, v3

    int-to-float v2, v2

    .line 92
    iget-object v4, p0, Lcom/foobnix/pdf/search/activity/PageImaveView$1;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    iget v4, v4, Lcom/foobnix/pdf/search/activity/PageImaveView;->y:F

    sub-float v4, v2, v4

    .line 94
    iget-object v5, p0, Lcom/foobnix/pdf/search/activity/PageImaveView$1;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-virtual {v5}, Lcom/foobnix/pdf/search/activity/PageImaveView;->imageMatrix()Landroid/graphics/Matrix;

    move-result-object v5

    invoke-virtual {v5, v3, v4}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 95
    iget-object v3, p0, Lcom/foobnix/pdf/search/activity/PageImaveView$1;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    iput v2, v3, Lcom/foobnix/pdf/search/activity/PageImaveView;->y:F

    .line 96
    iget-object v2, p0, Lcom/foobnix/pdf/search/activity/PageImaveView$1;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    iput v1, v2, Lcom/foobnix/pdf/search/activity/PageImaveView;->x:F

    .line 97
    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/PageImaveView$1;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-virtual {v1}, Lcom/foobnix/pdf/search/activity/PageImaveView;->invalidate()V

    if-eqz v0, :cond_1

    .line 100
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/PageImaveView$1;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    invoke-static {v0}, Lcom/foobnix/pdf/search/activity/PageImaveView;->-$$Nest$fgethandler(Lcom/foobnix/pdf/search/activity/PageImaveView;)Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/PageImaveView$1;->this$0:Lcom/foobnix/pdf/search/activity/PageImaveView;

    iget-object v1, v1, Lcom/foobnix/pdf/search/activity/PageImaveView;->scrolling:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1
    :goto_0
    return-void
.end method
