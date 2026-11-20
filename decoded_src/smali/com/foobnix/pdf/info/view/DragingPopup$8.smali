.class Lcom/foobnix/pdf/info/view/DragingPopup$8;
.super Ljava/lang/Object;
.source "DragingPopup.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingPopup;->show(Ljava/lang/String;ZZ)Lcom/foobnix/pdf/info/view/DragingPopup;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private gestureDetector:Landroid/view/GestureDetector;

.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingPopup;

.field final synthetic val$draggbleTouchListener:Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingPopup;Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;)V
    .locals 1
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

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 318
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingPopup$8;->this$0:Lcom/foobnix/pdf/info/view/DragingPopup;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingPopup$8;->val$draggbleTouchListener:Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 320
    new-instance p2, Landroid/view/GestureDetector;

    invoke-static {p1}, Lcom/foobnix/pdf/info/view/DragingPopup;->-$$Nest$fgettopHeaderLayout(Lcom/foobnix/pdf/info/view/DragingPopup;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    new-instance v0, Lcom/foobnix/pdf/info/view/DragingPopup$8$1;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/info/view/DragingPopup$8$1;-><init>(Lcom/foobnix/pdf/info/view/DragingPopup$8;)V

    invoke-direct {p2, p1, v0}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingPopup$8;->gestureDetector:Landroid/view/GestureDetector;

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 1

    .line 330
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingPopup$8;->gestureDetector:Landroid/view/GestureDetector;

    invoke-virtual {v0, p2}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 331
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingPopup$8;->val$draggbleTouchListener:Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;

    invoke-virtual {v0, p1, p2}, Lcom/foobnix/pdf/info/widget/DraggbleTouchListener;->onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
