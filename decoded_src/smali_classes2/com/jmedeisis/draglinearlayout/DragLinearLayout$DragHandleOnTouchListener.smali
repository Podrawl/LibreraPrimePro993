.class Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragHandleOnTouchListener;
.super Ljava/lang/Object;
.source "DragLinearLayout.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmedeisis/draglinearlayout/DragLinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DragHandleOnTouchListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

.field private final view:Landroid/view/View;


# direct methods
.method public constructor <init>(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x10
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 772
    iput-object p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragHandleOnTouchListener;->this$0:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 773
    iput-object p2, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragHandleOnTouchListener;->view:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 777
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragHandleOnTouchListener;->this$0:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    invoke-static {p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->-$$Nest$fgetmDraggable(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 778
    iget-object p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragHandleOnTouchListener;->this$0:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    iget-object p2, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$DragHandleOnTouchListener;->view:Landroid/view/View;

    invoke-virtual {p1, p2}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->startDetectingDrag(Landroid/view/View;)V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
