.class Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;
.super Ljava/lang/Object;
.source "DragLinearLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmedeisis/draglinearlayout/DragLinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DragItem"
.end annotation


# instance fields
.field private mBitmapDrawable:Landroid/graphics/drawable/BitmapDrawable;

.field private mDetecting:Z

.field private mDragging:Z

.field private mHeight:I

.field private mMaxBottomOffset:I

.field private mMaxLeftOffset:I

.field private mMaxRightOffset:I

.field private mMaxTopOffset:I

.field private mPosition:I

.field private mSettleAnimation:Landroid/animation/ValueAnimator;

.field private mStartLeft:I

.field private mStartTop:I

.field private mStartVisibility:I

.field private mTargetLeftOffset:I

.field private mTargetTopOffset:I

.field private mTotalDragOffset:I

.field private mView:Landroid/view/View;

.field private mWidth:I

.field final synthetic this$0:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;


# direct methods
.method static bridge synthetic -$$Nest$fgetmBitmapDrawable(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)Landroid/graphics/drawable/BitmapDrawable;
    .locals 0

    iget-object p0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mBitmapDrawable:Landroid/graphics/drawable/BitmapDrawable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDetecting(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mDetecting:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmDragging(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mDragging:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmHeight(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)I
    .locals 0

    iget p0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mHeight:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmPosition(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)I
    .locals 0

    iget p0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mPosition:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmSettleAnimation(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)Landroid/animation/ValueAnimator;
    .locals 0

    iget-object p0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mSettleAnimation:Landroid/animation/ValueAnimator;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmStartLeft(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)I
    .locals 0

    iget p0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mStartLeft:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmStartTop(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)I
    .locals 0

    iget p0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mStartTop:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmTargetLeftOffset(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)I
    .locals 0

    iget p0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mTargetLeftOffset:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmTargetTopOffset(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)I
    .locals 0

    iget p0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mTargetTopOffset:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmTotalDragOffset(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)I
    .locals 0

    iget p0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mTotalDragOffset:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmView(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mView:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWidth(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;)I
    .locals 0

    iget p0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mWidth:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmPosition(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;I)V
    .locals 0

    iput p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mPosition:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmSettleAnimation(Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;Landroid/animation/ValueAnimator;)V
    .locals 0

    iput-object p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mSettleAnimation:Landroid/animation/ValueAnimator;

    return-void
.end method

.method public constructor <init>(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 123
    iput-object p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->this$0:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 124
    invoke-virtual {p0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->stopDetecting()V

    return-void
.end method

.method private updateTargetLeft()V
    .locals 2

    .line 175
    iget v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mStartLeft:I

    iget-object v1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getLeft()I

    move-result v1

    sub-int/2addr v0, v1

    iget v1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mTotalDragOffset:I

    add-int/2addr v0, v1

    iput v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mTargetLeftOffset:I

    return-void
.end method

.method private updateTargetTop()V
    .locals 2

    .line 179
    iget-object v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mView:Landroid/view/View;

    if-eqz v0, :cond_0

    .line 180
    iget v1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mStartTop:I

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v0

    sub-int/2addr v1, v0

    iget v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mTotalDragOffset:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mTargetTopOffset:I

    :cond_0
    return-void
.end method


# virtual methods
.method public onDragStart()V
    .locals 2

    .line 150
    iget-object v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mView:Landroid/view/View;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const/4 v0, 0x1

    .line 151
    iput-boolean v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mDragging:Z

    return-void
.end method

.method public onDragStop()V
    .locals 1

    const/4 v0, 0x0

    .line 185
    iput-boolean v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mDragging:Z

    return-void
.end method

.method public setTotalOffset(I)V
    .locals 1

    .line 155
    iput p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mTotalDragOffset:I

    .line 156
    iget-object p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->this$0:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    invoke-static {p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->-$$Nest$fgetmOverScrollable(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 157
    iget-object p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->this$0:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    invoke-virtual {p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->getOrientation()I

    move-result p1

    if-nez p1, :cond_0

    .line 158
    iget p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mMaxLeftOffset:I

    iget v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mTotalDragOffset:I

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    iget v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mMaxRightOffset:I

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mTotalDragOffset:I

    goto :goto_0

    .line 160
    :cond_0
    iget p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mMaxTopOffset:I

    iget v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mTotalDragOffset:I

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    iget v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mMaxBottomOffset:I

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mTotalDragOffset:I

    .line 163
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->updateTargetLocation()V

    return-void
.end method

.method public settling()Z
    .locals 1

    .line 189
    iget-object v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mSettleAnimation:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public startDetectingOnPossibleDrag(Landroid/view/View;I)V
    .locals 1

    .line 128
    iput-object p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mView:Landroid/view/View;

    .line 129
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v0

    iput v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mStartVisibility:I

    .line 130
    iget-object v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->this$0:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    invoke-static {v0, p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->-$$Nest$mgetDragDrawable(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;Landroid/view/View;)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v0

    iput-object v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mBitmapDrawable:Landroid/graphics/drawable/BitmapDrawable;

    .line 131
    iput p2, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mPosition:I

    .line 132
    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result p2

    iput p2, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mStartTop:I

    .line 133
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p2

    iput p2, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mHeight:I

    .line 134
    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result p2

    iput p2, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mStartLeft:I

    .line 135
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p2

    iput p2, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mWidth:I

    const/4 p2, 0x0

    .line 136
    iput p2, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mTotalDragOffset:I

    .line 137
    iput p2, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mTargetTopOffset:I

    .line 138
    iput p2, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mTargetLeftOffset:I

    const/4 p2, 0x0

    .line 139
    iput-object p2, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mSettleAnimation:Landroid/animation/ValueAnimator;

    .line 141
    iget p2, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mStartLeft:I

    neg-int p2, p2

    iput p2, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mMaxLeftOffset:I

    .line 142
    iget-object p2, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->this$0:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    invoke-virtual {p2}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->getWidth()I

    move-result p2

    invoke-virtual {p1}, Landroid/view/View;->getRight()I

    move-result v0

    sub-int/2addr p2, v0

    iput p2, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mMaxRightOffset:I

    .line 143
    iget p2, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mStartTop:I

    neg-int p2, p2

    iput p2, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mMaxTopOffset:I

    .line 144
    iget-object p2, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->this$0:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    invoke-virtual {p2}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->getHeight()I

    move-result p2

    invoke-virtual {p1}, Landroid/view/View;->getBottom()I

    move-result p1

    sub-int/2addr p2, p1

    iput p2, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mMaxBottomOffset:I

    const/4 p1, 0x1

    .line 146
    iput-boolean p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mDetecting:Z

    return-void
.end method

.method public stopDetecting()V
    .locals 3

    const/4 v0, 0x0

    .line 193
    iput-boolean v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mDetecting:Z

    .line 194
    iget-object v1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mView:Landroid/view/View;

    if-eqz v1, :cond_0

    iget v2, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mStartVisibility:I

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    const/4 v1, 0x0

    .line 195
    iput-object v1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mView:Landroid/view/View;

    const/4 v2, -0x1

    .line 196
    iput v2, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mStartVisibility:I

    .line 197
    iput-object v1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mBitmapDrawable:Landroid/graphics/drawable/BitmapDrawable;

    .line 198
    iput v2, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mPosition:I

    .line 199
    iput v2, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mStartTop:I

    .line 200
    iput v2, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mHeight:I

    .line 201
    iput v2, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mStartLeft:I

    .line 202
    iput v2, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mWidth:I

    .line 203
    iput v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mTotalDragOffset:I

    .line 204
    iput v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mTargetTopOffset:I

    .line 205
    iput v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mTargetLeftOffset:I

    .line 206
    iget-object v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mSettleAnimation:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->end()V

    .line 207
    :cond_1
    iput-object v1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->mSettleAnimation:Landroid/animation/ValueAnimator;

    return-void
.end method

.method public updateTargetLocation()V
    .locals 2

    .line 167
    iget-object v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->this$0:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    invoke-virtual {v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->getOrientation()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 168
    invoke-direct {p0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->updateTargetTop()V

    return-void

    .line 170
    :cond_0
    invoke-direct {p0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragItem;->updateTargetLeft()V

    return-void
.end method
