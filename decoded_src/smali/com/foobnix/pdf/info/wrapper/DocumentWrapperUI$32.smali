.class Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$32;
.super Ljava/lang/Object;
.source "DocumentWrapperUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->initUI(Lcom/foobnix/ui2/AdsFragmentActivity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1006
    iput-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$32;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 1010
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$32;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v0, v0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->anchorX:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getX()F

    move-result v0

    iget-object v1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$32;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v1, v1, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->anchorX:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    add-float v5, v0, v1

    .line 1011
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$32;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v0, v0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->anchorX:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getY()F

    move-result v0

    iget-object v1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$32;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v1, v1, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->anchorX:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    add-float v6, v0, v1

    .line 1013
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$32;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v0, v0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->anchorY:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getX()F

    move-result v7

    .line 1014
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$32;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v0, v0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->anchorY:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getY()F

    move-result v8

    .line 1015
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v2, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;

    sget v3, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;->TYPE_SELECT_TEXT:I

    iget-object v1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$32;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v1, v1, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    .line 1016
    invoke-virtual {v1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurentPage()I

    move-result v4

    invoke-direct/range {v2 .. v8}, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;-><init>(IIFFFF)V

    invoke-virtual {v0, v2}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void
.end method
