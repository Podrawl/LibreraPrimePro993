.class Lcom/foobnix/pdf/info/view/DragingDialogs$10$2;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$10;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$10;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$10;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 720
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$10$2;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$10;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 722
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    .line 725
    sget v0, Lcom/foobnix/pdf/info/R$id;->onUp:I

    if-ne p1, v0, :cond_0

    .line 726
    sget p1, Lcom/foobnix/pdf/search/activity/msg/MovePageAction;->UP:I

    goto :goto_0

    .line 727
    :cond_0
    sget v0, Lcom/foobnix/pdf/info/R$id;->onDown:I

    if-ne p1, v0, :cond_1

    .line 728
    sget p1, Lcom/foobnix/pdf/search/activity/msg/MovePageAction;->DOWN:I

    goto :goto_0

    .line 729
    :cond_1
    sget v0, Lcom/foobnix/pdf/info/R$id;->onLeft:I

    if-ne p1, v0, :cond_2

    .line 730
    sget p1, Lcom/foobnix/pdf/search/activity/msg/MovePageAction;->LEFT:I

    goto :goto_0

    .line 731
    :cond_2
    sget v0, Lcom/foobnix/pdf/info/R$id;->onRight:I

    if-ne p1, v0, :cond_3

    .line 732
    sget p1, Lcom/foobnix/pdf/search/activity/msg/MovePageAction;->RIGHT:I

    goto :goto_0

    .line 733
    :cond_3
    sget v0, Lcom/foobnix/pdf/info/R$id;->onPlus:I

    if-ne p1, v0, :cond_4

    .line 734
    sget p1, Lcom/foobnix/pdf/search/activity/msg/MovePageAction;->ZOOM_PLUS:I

    goto :goto_0

    .line 735
    :cond_4
    sget v0, Lcom/foobnix/pdf/info/R$id;->onMinus:I

    if-ne p1, v0, :cond_5

    .line 736
    sget p1, Lcom/foobnix/pdf/search/activity/msg/MovePageAction;->ZOOM_MINUS:I

    goto :goto_0

    .line 737
    :cond_5
    sget v0, Lcom/foobnix/pdf/info/R$id;->onCenter:I

    if-ne p1, v0, :cond_6

    .line 738
    sget p1, Lcom/foobnix/pdf/search/activity/msg/MovePageAction;->CENTER:I

    goto :goto_0

    :cond_6
    const/4 p1, -0x1

    .line 740
    :goto_0
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/search/activity/msg/MovePageAction;

    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$10$2;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$10;

    iget-object v2, v2, Lcom/foobnix/pdf/info/view/DragingDialogs$10;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v2}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurentPage()I

    move-result v2

    invoke-direct {v1, p1, v2}, Lcom/foobnix/pdf/search/activity/msg/MovePageAction;-><init>(II)V

    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void
.end method
