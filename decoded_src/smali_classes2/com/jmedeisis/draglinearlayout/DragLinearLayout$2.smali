.class Lcom/jmedeisis/draglinearlayout/DragLinearLayout$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "DragLinearLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->onDragStop()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;


# direct methods
.method constructor <init>(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 386
    iput-object p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$2;->this$0:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 392
    iget-object p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$2;->this$0:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    invoke-static {p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->-$$Nest$fgetmDragItem(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;)Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    move-result-object p1

    invoke-static {p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fgetmDetecting(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 396
    :cond_0
    iget-object p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$2;->this$0:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    invoke-static {p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->-$$Nest$fgetmDragItem(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;)Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fputmSettleAnimation(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;Landroid/animation/ValueAnimator;)V

    .line 397
    iget-object p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$2;->this$0:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    invoke-static {p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->-$$Nest$fgetmDragItem(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;)Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    move-result-object p1

    invoke-virtual {p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->stopDetecting()V

    .line 400
    iget-object p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$2;->this$0:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    invoke-static {p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->-$$Nest$fgetmLayoutTransition(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;)Landroid/animation/LayoutTransition;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$2;->this$0:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    invoke-virtual {p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->getLayoutTransition()Landroid/animation/LayoutTransition;

    move-result-object p1

    if-nez p1, :cond_1

    .line 401
    iget-object p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$2;->this$0:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    invoke-static {p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->-$$Nest$fgetmLayoutTransition(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;)Landroid/animation/LayoutTransition;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->setLayoutTransition(Landroid/animation/LayoutTransition;)V

    .line 403
    :cond_1
    iget-object p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$2;->this$0:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    invoke-static {p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->-$$Nest$fgetmSwapListener(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;)Lcom/jmedeisis/draglinearlayout/DragLinearLayout$OnViewSwapListener;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 404
    iget-object p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$2;->this$0:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    invoke-static {p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->-$$Nest$fgetmSwapListener(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;)Lcom/jmedeisis/draglinearlayout/DragLinearLayout$OnViewSwapListener;

    move-result-object p1

    invoke-interface {p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$OnViewSwapListener;->onSwapFinish()V

    :cond_2
    :goto_0
    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 0

    .line 388
    iget-object p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$2;->this$0:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    invoke-static {p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->-$$Nest$fgetmDragItem(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;)Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    move-result-object p1

    invoke-virtual {p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->onDragStop()V

    return-void
.end method
