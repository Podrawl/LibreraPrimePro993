.class Lcom/foobnix/ui2/fast/FastScroller$4;
.super Landroid/animation/AnimatorListenerAdapter;
.source "FastScroller.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fast/FastScroller;->hideBubble()V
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

    .line 406
    iput-object p1, p0, Lcom/foobnix/ui2/fast/FastScroller$4;->this$0:Lcom/foobnix/ui2/fast/FastScroller;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 1

    .line 417
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationCancel(Landroid/animation/Animator;)V

    .line 418
    iget-object p1, p0, Lcom/foobnix/ui2/fast/FastScroller$4;->this$0:Lcom/foobnix/ui2/fast/FastScroller;

    invoke-static {p1}, Lcom/foobnix/ui2/fast/FastScroller;->-$$Nest$fgetmBubbleView(Lcom/foobnix/ui2/fast/FastScroller;)Landroid/widget/TextView;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 419
    iget-object p1, p0, Lcom/foobnix/ui2/fast/FastScroller$4;->this$0:Lcom/foobnix/ui2/fast/FastScroller;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/foobnix/ui2/fast/FastScroller;->-$$Nest$fputmBubbleAnimator(Lcom/foobnix/ui2/fast/FastScroller;Landroid/view/ViewPropertyAnimator;)V

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 410
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationEnd(Landroid/animation/Animator;)V

    .line 411
    iget-object p1, p0, Lcom/foobnix/ui2/fast/FastScroller$4;->this$0:Lcom/foobnix/ui2/fast/FastScroller;

    invoke-static {p1}, Lcom/foobnix/ui2/fast/FastScroller;->-$$Nest$fgetmBubbleView(Lcom/foobnix/ui2/fast/FastScroller;)Landroid/widget/TextView;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 412
    iget-object p1, p0, Lcom/foobnix/ui2/fast/FastScroller$4;->this$0:Lcom/foobnix/ui2/fast/FastScroller;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/foobnix/ui2/fast/FastScroller;->-$$Nest$fputmBubbleAnimator(Lcom/foobnix/ui2/fast/FastScroller;Landroid/view/ViewPropertyAnimator;)V

    return-void
.end method
