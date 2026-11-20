.class Lcom/jmedeisis/draglinearlayout/DragLinearLayout$5;
.super Ljava/lang/Object;
.source "DragLinearLayout.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->onDrag(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

.field final synthetic val$originalPosition:I

.field final synthetic val$switchView:Landroid/view/View;

.field final synthetic val$switchViewObserver:Landroid/view/ViewTreeObserver;

.field final synthetic val$switchViewStartX:F


# direct methods
.method constructor <init>(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;Landroid/view/ViewTreeObserver;Landroid/view/View;FI)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 554
    iput-object p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$5;->this$0:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    iput-object p2, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$5;->val$switchViewObserver:Landroid/view/ViewTreeObserver;

    iput-object p3, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$5;->val$switchView:Landroid/view/View;

    iput p4, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$5;->val$switchViewStartX:F

    iput p5, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$5;->val$originalPosition:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreDraw()Z
    .locals 5

    .line 556
    iget-object v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$5;->val$switchViewObserver:Landroid/view/ViewTreeObserver;

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 558
    iget-object v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$5;->val$switchView:Landroid/view/View;

    iget v1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$5;->val$switchViewStartX:F

    .line 559
    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v2

    int-to-float v2, v2

    const/4 v3, 0x2

    new-array v3, v3, [F

    const/4 v4, 0x0

    aput v1, v3, v4

    const/4 v1, 0x1

    aput v2, v3, v1

    const-string v2, "x"

    invoke-static {v0, v2, v3}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    iget-object v2, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$5;->this$0:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    iget-object v3, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$5;->val$switchView:Landroid/view/View;

    .line 561
    invoke-virtual {v3}, Landroid/view/View;->getLeft()I

    move-result v3

    int-to-float v3, v3

    iget v4, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$5;->val$switchViewStartX:F

    sub-float/2addr v3, v4

    .line 560
    invoke-static {v2, v3}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->-$$Nest$mgetTranslateAnimationDuration(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;F)J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 562
    new-instance v2, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$5$1;

    invoke-direct {v2, p0, v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$5$1;-><init>(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$5;Landroid/animation/ObjectAnimator;)V

    invoke-virtual {v0, v2}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 571
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    return v1
.end method
