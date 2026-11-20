.class Lcom/foobnix/pdf/search/activity/HorizontalModeController$1;
.super Ljava/lang/Object;
.source "HorizontalModeController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/search/activity/HorizontalModeController;->onCloseActivityFinal(Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

.field final synthetic val$run:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/search/activity/HorizontalModeController;Ljava/lang/Runnable;)V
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

    .line 435
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController$1;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    iput-object p2, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController$1;->val$run:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 438
    const-string v0, ""

    const-string v1, "SAVE"

    iget-object v2, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController$1;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    const/4 v3, 0x1

    invoke-static {v2, v3}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->-$$Nest$fputisClosed(Lcom/foobnix/pdf/search/activity/HorizontalModeController;Z)V

    .line 439
    iget-object v2, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController$1;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    iget-object v2, v2, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->codeDocument:Lorg/ebookdroid/core/codec/CodecDocument;

    if-eqz v2, :cond_0

    .line 440
    iget-object v2, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController$1;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    iget-object v2, v2, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->codeDocument:Lorg/ebookdroid/core/codec/CodecDocument;

    invoke-interface {v2}, Lorg/ebookdroid/core/codec/CodecDocument;->recycle()V

    .line 441
    iget-object v2, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController$1;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    const/4 v3, 0x0

    iput-object v3, v2, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->codeDocument:Lorg/ebookdroid/core/codec/CodecDocument;

    .line 444
    :cond_0
    :try_start_0
    iget-object v2, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController$1;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    iget-object v2, v2, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->bookPath:Ljava/lang/String;

    invoke-static {v2}, Lcom/foobnix/pdf/info/ExtUtils;->isTextFomat(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 445
    iget-object v2, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController$1;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-static {v2}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->-$$Nest$fgetmatrixSP(Lcom/foobnix/pdf/search/activity/HorizontalModeController;)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController$1;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    iget-object v4, v4, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->bookPath:Ljava/lang/String;

    .line 446
    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object v4

    .line 447
    invoke-virtual {v4}, Lcom/foobnix/pdf/search/activity/PageImageState;->getMatrixAsString()Ljava/lang/String;

    move-result-object v4

    .line 446
    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    .line 448
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 449
    const-string v2, "MATRIX"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController$1;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    iget-object v4, v4, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->bookPath:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object v3

    .line 450
    invoke-virtual {v3}, Lcom/foobnix/pdf/search/activity/PageImageState;->getMatrixAsString()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v1, v0, v3}, [Ljava/lang/Object;

    move-result-object v0

    .line 449
    invoke-static {v2, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const/4 v2, 0x0

    .line 453
    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 457
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController$1;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->getCurentPage()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v1, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "_PAGE"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 458
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 459
    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController$1;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-virtual {v1}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->getCurentPage()I

    move-result v1

    const-string v2, "page"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 460
    iget-object v1, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController$1;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-static {v1}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->access$000(Lcom/foobnix/pdf/search/activity/HorizontalModeController;)Landroid/app/Activity;

    move-result-object v1

    const/4 v2, -0x1

    invoke-virtual {v1, v2, v0}, Landroid/app/Activity;->setResult(ILandroid/content/Intent;)V

    .line 461
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController$1;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-static {v0}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->access$100(Lcom/foobnix/pdf/search/activity/HorizontalModeController;)Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    .line 463
    invoke-static {}, Lcom/foobnix/sys/ImageExtractor;->clearCodeDocument()V

    .line 464
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalModeController$1;->val$run:Ljava/lang/Runnable;

    if-eqz v0, :cond_2

    .line 465
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_2
    return-void
.end method
