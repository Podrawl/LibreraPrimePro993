.class Lcom/jmedeisis/draglinearlayout/DragLinearLayout$3$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "DragLinearLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmedeisis/draglinearlayout/DragLinearLayout$3;->onPreDraw()Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$3;

.field final synthetic val$switchAnimator:Landroid/animation/ObjectAnimator;


# direct methods
.method constructor <init>(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$3;Landroid/animation/ObjectAnimator;)V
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

    .line 472
    iput-object p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$3$1;->this$1:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$3;

    iput-object p2, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$3$1;->val$switchAnimator:Landroid/animation/ObjectAnimator;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 1

    .line 478
    iget-object p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$3$1;->this$1:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$3;

    iget-object p1, p1, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$3;->this$0:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    invoke-static {p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->-$$Nest$fgetmDraggableChildren(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;)Landroid/util/SparseArray;

    move-result-object p1

    iget-object v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$3$1;->this$1:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$3;

    iget v0, v0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$3;->val$originalPosition:I

    invoke-virtual {p1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DraggableChild;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DraggableChild;->-$$Nest$fputmValueAnimator(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DraggableChild;Landroid/animation/ValueAnimator;)V

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 1

    .line 474
    iget-object p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$3$1;->this$1:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$3;

    iget-object p1, p1, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$3;->this$0:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    invoke-static {p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->-$$Nest$fgetmDraggableChildren(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;)Landroid/util/SparseArray;

    move-result-object p1

    iget-object v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$3$1;->this$1:Lcom/jmedeisis/draglinearlayout/DragLinearLayout$3;

    iget v0, v0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$3;->val$originalPosition:I

    invoke-virtual {p1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DraggableChild;

    iget-object v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$3$1;->val$switchAnimator:Landroid/animation/ObjectAnimator;

    invoke-static {p1, v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DraggableChild;->-$$Nest$fputmValueAnimator(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DraggableChild;Landroid/animation/ValueAnimator;)V

    return-void
.end method
