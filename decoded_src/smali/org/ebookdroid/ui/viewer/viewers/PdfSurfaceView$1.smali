.class Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView$1;
.super Ljava/lang/Object;
.source "PdfSurfaceView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->scrollTo(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;

.field final synthetic val$x:I

.field final synthetic val$y:I


# direct methods
.method constructor <init>(Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;II)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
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

    .line 182
    iput-object p1, p0, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView$1;->this$0:Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;

    iput p2, p0, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView$1;->val$x:I

    iput p3, p0, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView$1;->val$y:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 186
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView$1;->this$0:Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;

    iget-object v0, v0, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->base:Lorg/ebookdroid/ui/viewer/IActivityController;

    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object v0

    .line 187
    invoke-interface {v0}, Lorg/ebookdroid/ui/viewer/IViewController;->getScrollLimits()Landroid/graphics/Rect;

    move-result-object v0

    .line 189
    iget v1, p0, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView$1;->val$x:I

    iget v2, v0, Landroid/graphics/Rect;->left:I

    iget v3, v0, Landroid/graphics/Rect;->right:I

    invoke-static {v1, v2, v3}, Lorg/emdev/utils/MathUtils;->adjust(III)I

    move-result v1

    .line 190
    iget v2, p0, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView$1;->val$y:I

    iget v3, v0, Landroid/graphics/Rect;->top:I

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    invoke-static {v2, v3, v0}, Lorg/emdev/utils/MathUtils;->adjust(III)I

    move-result v0

    .line 191
    iget-object v2, p0, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView$1;->this$0:Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;

    invoke-static {v2, v1, v0}, Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;->access$001(Lorg/ebookdroid/ui/viewer/viewers/PdfSurfaceView;II)V

    .line 192
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;

    sget v2, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;->TYPE_HIDE:I

    invoke-direct {v1, v2}, Lcom/foobnix/pdf/search/activity/msg/MessagePageXY;-><init>(I)V

    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void
.end method
