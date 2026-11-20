.class Lcom/foobnix/pdf/info/view/DragingPopup$8$1;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "DragingPopup.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/pdf/info/view/DragingPopup$8;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/view/DragingPopup$8;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingPopup$8;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 320
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingPopup$8$1;->this$1:Lcom/foobnix/pdf/info/view/DragingPopup$8;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 323
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingPopup$8$1;->this$1:Lcom/foobnix/pdf/info/view/DragingPopup$8;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingPopup$8;->this$0:Lcom/foobnix/pdf/info/view/DragingPopup;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/DragingPopup;->closeDialog()V

    .line 324
    invoke-super {p0, p1}, Landroid/view/GestureDetector$SimpleOnGestureListener;->onDoubleTap(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
