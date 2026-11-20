.class Lcom/jmedeisis/draglinearlayout/DragLinearLayout$1;
.super Ljava/lang/Object;
.source "DragLinearLayout.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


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

    .line 377
    iput-object p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$1;->this$0:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 379
    iget-object v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$1;->this$0:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    invoke-static {v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->-$$Nest$fgetmDragItem(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;)Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    move-result-object v0

    invoke-static {v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->-$$Nest$fgetmDetecting(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 381
    :cond_0
    iget-object v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$1;->this$0:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    invoke-static {v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->-$$Nest$fgetmDragItem(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;)Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;

    move-result-object v0

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->intValue()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->setTotalOffset(I)V

    .line 383
    iget-object p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$1;->this$0:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    invoke-virtual {p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->invalidate()V

    return-void
.end method
