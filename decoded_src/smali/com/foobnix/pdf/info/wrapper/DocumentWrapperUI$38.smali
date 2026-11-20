.class Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$38;
.super Ljava/lang/Object;
.source "DocumentWrapperUI.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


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

    .line 1283
    iput-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$38;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .locals 2

    .line 1287
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$38;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v0, v0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->anchor:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getX()F

    move-result v0

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    .line 1288
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$38;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v0, v0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->anchor:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setX(F)V

    .line 1290
    :cond_0
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$38;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v0, v0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->anchor:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getY()F

    move-result v0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_1

    .line 1291
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$38;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v0, v0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->anchor:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setY(F)V

    :cond_1
    return-void
.end method
