.class Lcom/foobnix/pdf/info/view/DragingDialogs$38;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs;->dialogPerformanceSettings(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

.field final synthetic val$initHash:I

.field final synthetic val$onRefresh:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(ILjava/lang/Runnable;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 4586
    iput p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$38;->val$initHash:I

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$38;->val$onRefresh:Ljava/lang/Runnable;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$38;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 4588
    iget v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$38;->val$initHash:I

    invoke-static {}, Lcom/foobnix/android/utils/Objects;->appHash()I

    move-result v1

    if-eq v0, v1, :cond_1

    .line 4589
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$38;->val$onRefresh:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 4590
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 4592
    :cond_0
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$38;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->restartActivity()V

    :cond_1
    return-void
.end method
