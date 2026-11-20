.class public Lcom/jmedeisis/draglinearlayout/DragLinearLayout$LongClickDragListener;
.super Ljava/lang/Object;
.source "DragLinearLayout.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmedeisis/draglinearlayout/DragLinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "LongClickDragListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;


# direct methods
.method public constructor <init>(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 846
    iput-object p1, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$LongClickDragListener;->this$0:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 2

    .line 849
    iget-object v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$LongClickDragListener;->this$0:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    invoke-static {v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->-$$Nest$fgetmIsLongClickDraggable(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 852
    :cond_0
    iget-object v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$LongClickDragListener;->this$0:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->-$$Nest$fputmIsEnterLongClick(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;Z)V

    .line 853
    iget-object v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$LongClickDragListener;->this$0:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    invoke-static {v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->-$$Nest$fgetmClickToDragListener(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;)Lcom/jmedeisis/draglinearlayout/DragLinearLayout$ILongClickToDragListener;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 854
    iget-object v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$LongClickDragListener;->this$0:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    invoke-static {v0}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->-$$Nest$fgetmClickToDragListener(Lcom/jmedeisis/draglinearlayout/DragLinearLayout;)Lcom/jmedeisis/draglinearlayout/DragLinearLayout$ILongClickToDragListener;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$ILongClickToDragListener;->onLongClickToDrag(Landroid/view/View;)V

    .line 856
    :cond_1
    iget-object v0, p0, Lcom/jmedeisis/draglinearlayout/DragLinearLayout$LongClickDragListener;->this$0:Lcom/jmedeisis/draglinearlayout/DragLinearLayout;

    invoke-virtual {v0, p1}, Lcom/jmedeisis/draglinearlayout/DragLinearLayout;->startDetectingDrag(Landroid/view/View;)V

    return v1
.end method
