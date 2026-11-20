.class Lcom/foobnix/sys/VerticalModeController$8;
.super Ljava/lang/Object;
.source "VerticalModeController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/sys/VerticalModeController;->commit()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/sys/VerticalModeController;


# direct methods
.method constructor <init>(Lcom/foobnix/sys/VerticalModeController;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 657
    iput-object p1, p0, Lcom/foobnix/sys/VerticalModeController$8;->this$0:Lcom/foobnix/sys/VerticalModeController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 661
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController$8;->this$0:Lcom/foobnix/sys/VerticalModeController;

    invoke-static {v0}, Lcom/foobnix/sys/VerticalModeController;->-$$Nest$fgetctr(Lcom/foobnix/sys/VerticalModeController;)Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    move-result-object v0

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getZoomModel()Lorg/ebookdroid/core/models/ZoomModel;

    move-result-object v0

    invoke-virtual {v0}, Lorg/ebookdroid/core/models/ZoomModel;->commit()V

    return-void
.end method
