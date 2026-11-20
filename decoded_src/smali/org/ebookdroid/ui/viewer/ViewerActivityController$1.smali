.class Lorg/ebookdroid/ui/viewer/ViewerActivityController$1;
.super Ljava/lang/Object;
.source "ViewerActivityController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/ebookdroid/ui/viewer/ViewerActivityController;->startDecoding(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

.field final synthetic val$password:Ljava/lang/String;


# direct methods
.method constructor <init>(Lorg/ebookdroid/ui/viewer/ViewerActivityController;Ljava/lang/String;)V
    .locals 0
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

    .line 190
    iput-object p1, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$1;->this$0:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    iput-object p2, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$1;->val$password:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 194
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$1;->this$0:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-static {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->-$$Nest$fgetintent(Lorg/ebookdroid/ui/viewer/ViewerActivityController;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "password"

    iget-object v2, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$1;->val$password:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 196
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$1;->this$0:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    iget-object v0, v0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->onBookLoaded:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 197
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$1;->this$0:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    iget-object v0, v0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->onBookLoaded:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 200
    :cond_0
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$1;->this$0:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-static {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->-$$Nest$fgetcontroller(Lorg/ebookdroid/ui/viewer/ViewerActivityController;)Lcom/foobnix/sys/VerticalModeController;

    move-result-object v1

    invoke-virtual {v1}, Lcom/foobnix/sys/VerticalModeController;->getPageCount()I

    move-result v1

    iput v1, v0, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->pageCount:I

    .line 204
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$1;->this$0:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-static {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->-$$Nest$fgetintent(Lorg/ebookdroid/ui/viewer/ViewerActivityController;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "p"

    .line 205
    invoke-static {v0, v1}, Lcom/foobnix/android/utils/Intents;->getFloatAndClear(Landroid/content/Intent;Ljava/lang/String;)F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v1, v0, v1

    if-lez v1, :cond_1

    .line 208
    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    iget-object v2, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$1;->this$0:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    iget v2, v2, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->pageCount:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "startDecoding-onGoToPage"

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 209
    iget-object v1, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$1;->this$0:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-static {v1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->-$$Nest$fgetcontroller(Lorg/ebookdroid/ui/viewer/ViewerActivityController;)Lcom/foobnix/sys/VerticalModeController;

    move-result-object v1

    iget-object v2, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$1;->this$0:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    iget v2, v2, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->pageCount:I

    int-to-float v2, v2

    mul-float/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/foobnix/sys/VerticalModeController;->onGoToPage(I)V

    .line 213
    :cond_1
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$1;->this$0:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-static {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->-$$Nest$fgetcontroller(Lorg/ebookdroid/ui/viewer/ViewerActivityController;)Lcom/foobnix/sys/VerticalModeController;

    move-result-object v0

    new-instance v1, Lorg/ebookdroid/ui/viewer/ViewerActivityController$1$1;

    invoke-direct {v1, p0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController$1$1;-><init>(Lorg/ebookdroid/ui/viewer/ViewerActivityController$1;)V

    invoke-virtual {v0, v1}, Lcom/foobnix/sys/VerticalModeController;->loadOutline(Lcom/foobnix/android/utils/ResultResponse;)V

    return-void
.end method
