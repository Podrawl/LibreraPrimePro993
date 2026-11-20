.class Lcom/foobnix/ui2/fast/FastScroller$2;
.super Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;
.source "FastScroller.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/ui2/fast/FastScroller;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/fast/FastScroller;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fast/FastScroller;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 87
    iput-object p1, p0, Lcom/foobnix/ui2/fast/FastScroller$2;->this$0:Lcom/foobnix/ui2/fast/FastScroller;

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScrollStateChanged(Landroidx/recyclerview/widget/RecyclerView;I)V
    .locals 2

    .line 98
    invoke-super {p0, p1, p2}, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;->onScrollStateChanged(Landroidx/recyclerview/widget/RecyclerView;I)V

    .line 100
    iget-object p1, p0, Lcom/foobnix/ui2/fast/FastScroller$2;->this$0:Lcom/foobnix/ui2/fast/FastScroller;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fast/FastScroller;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_2

    if-eqz p2, :cond_1

    const/4 p1, 0x1

    if-eq p2, p1, :cond_0

    goto :goto_0

    .line 103
    :cond_0
    iget-object p1, p0, Lcom/foobnix/ui2/fast/FastScroller$2;->this$0:Lcom/foobnix/ui2/fast/FastScroller;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fast/FastScroller;->getHandler()Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/foobnix/ui2/fast/FastScroller$2;->this$0:Lcom/foobnix/ui2/fast/FastScroller;

    invoke-static {p2}, Lcom/foobnix/ui2/fast/FastScroller;->-$$Nest$fgetmScrollbarHider(Lcom/foobnix/ui2/fast/FastScroller;)Ljava/lang/Runnable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 104
    iget-object p1, p0, Lcom/foobnix/ui2/fast/FastScroller$2;->this$0:Lcom/foobnix/ui2/fast/FastScroller;

    invoke-static {p1}, Lcom/foobnix/ui2/fast/FastScroller;->-$$Nest$fgetmScrollbarAnimator(Lcom/foobnix/ui2/fast/FastScroller;)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/foobnix/ui2/fast/FastScroller;->-$$Nest$mcancelAnimation(Lcom/foobnix/ui2/fast/FastScroller;Landroid/view/ViewPropertyAnimator;)V

    .line 106
    iget-object p1, p0, Lcom/foobnix/ui2/fast/FastScroller$2;->this$0:Lcom/foobnix/ui2/fast/FastScroller;

    invoke-static {p1}, Lcom/foobnix/ui2/fast/FastScroller;->-$$Nest$fgetmScrollbar(Lcom/foobnix/ui2/fast/FastScroller;)Landroid/view/View;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/foobnix/ui2/fast/FastScroller;->-$$Nest$misViewVisible(Lcom/foobnix/ui2/fast/FastScroller;Landroid/view/View;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 107
    iget-object p1, p0, Lcom/foobnix/ui2/fast/FastScroller$2;->this$0:Lcom/foobnix/ui2/fast/FastScroller;

    invoke-static {p1}, Lcom/foobnix/ui2/fast/FastScroller;->-$$Nest$mshowScrollbar(Lcom/foobnix/ui2/fast/FastScroller;)V

    return-void

    .line 113
    :cond_1
    iget-object p1, p0, Lcom/foobnix/ui2/fast/FastScroller$2;->this$0:Lcom/foobnix/ui2/fast/FastScroller;

    invoke-static {p1}, Lcom/foobnix/ui2/fast/FastScroller;->-$$Nest$fgetmHideScrollbar(Lcom/foobnix/ui2/fast/FastScroller;)Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/foobnix/ui2/fast/FastScroller$2;->this$0:Lcom/foobnix/ui2/fast/FastScroller;

    invoke-static {p1}, Lcom/foobnix/ui2/fast/FastScroller;->-$$Nest$fgetmHandleView(Lcom/foobnix/ui2/fast/FastScroller;)Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/ImageView;->isSelected()Z

    move-result p1

    if-nez p1, :cond_2

    .line 114
    iget-object p1, p0, Lcom/foobnix/ui2/fast/FastScroller$2;->this$0:Lcom/foobnix/ui2/fast/FastScroller;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fast/FastScroller;->getHandler()Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/foobnix/ui2/fast/FastScroller$2;->this$0:Lcom/foobnix/ui2/fast/FastScroller;

    invoke-static {p2}, Lcom/foobnix/ui2/fast/FastScroller;->-$$Nest$fgetmScrollbarHider(Lcom/foobnix/ui2/fast/FastScroller;)Ljava/lang/Runnable;

    move-result-object p2

    const-wide/16 v0, 0x1f4

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_2
    :goto_0
    return-void
.end method

.method public onScrolled(Landroidx/recyclerview/widget/RecyclerView;II)V
    .locals 0

    .line 91
    iget-object p2, p0, Lcom/foobnix/ui2/fast/FastScroller$2;->this$0:Lcom/foobnix/ui2/fast/FastScroller;

    invoke-static {p2}, Lcom/foobnix/ui2/fast/FastScroller;->-$$Nest$fgetmHandleView(Lcom/foobnix/ui2/fast/FastScroller;)Landroid/widget/ImageView;

    move-result-object p2

    invoke-virtual {p2}, Landroid/widget/ImageView;->isSelected()Z

    move-result p2

    if-nez p2, :cond_0

    iget-object p2, p0, Lcom/foobnix/ui2/fast/FastScroller$2;->this$0:Lcom/foobnix/ui2/fast/FastScroller;

    invoke-virtual {p2}, Lcom/foobnix/ui2/fast/FastScroller;->isEnabled()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 92
    iget-object p2, p0, Lcom/foobnix/ui2/fast/FastScroller$2;->this$0:Lcom/foobnix/ui2/fast/FastScroller;

    invoke-static {p2, p1}, Lcom/foobnix/ui2/fast/FastScroller;->-$$Nest$mgetScrollProportion(Lcom/foobnix/ui2/fast/FastScroller;Landroidx/recyclerview/widget/RecyclerView;)F

    move-result p1

    invoke-static {p2, p1}, Lcom/foobnix/ui2/fast/FastScroller;->-$$Nest$msetViewPositions(Lcom/foobnix/ui2/fast/FastScroller;F)V

    :cond_0
    return-void
.end method
