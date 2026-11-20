.class Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DraggableChild;
.super Ljava/lang/Object;
.source "DragLinearLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmedeisis/draglinearlayout/DragLinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DraggableChild"
.end annotation


# instance fields
.field private mValueAnimator:Landroid/animation/ValueAnimator;


# direct methods
.method static bridge synthetic -$$Nest$fputmValueAnimator(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DraggableChild;Landroid/animation/ValueAnimator;)V
    .locals 0

    iput-object p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DraggableChild;->mValueAnimator:Landroid/animation/ValueAnimator;

    return-void
.end method

.method private constructor <init>(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;Lcom/jmedeisis/draglinearlayout/DragLinearLayout-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DraggableChild;-><init>(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;)V

    return-void
.end method


# virtual methods
.method public cancelExistingAnimation()V
    .locals 1

    .line 84
    iget-object v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DraggableChild;->mValueAnimator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_0
    return-void
.end method

.method public endExistingAnimation()V
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DraggableChild;->mValueAnimator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->end()V

    :cond_0
    return-void
.end method
