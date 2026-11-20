.class Lcom/foobnix/sys/VerticalModeController$10;
.super Ljava/lang/Object;
.source "VerticalModeController.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/sys/VerticalModeController;->onCloseActivityAdnShowInterstial()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/sys/VerticalModeController;

.field final synthetic val$path:Ljava/lang/StringBuilder;


# direct methods
.method constructor <init>(Lcom/foobnix/sys/VerticalModeController;Ljava/lang/StringBuilder;)V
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

    .line 731
    iput-object p1, p0, Lcom/foobnix/sys/VerticalModeController$10;->this$0:Lcom/foobnix/sys/VerticalModeController;

    iput-object p2, p0, Lcom/foobnix/sys/VerticalModeController$10;->val$path:Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 734
    iget-object p1, p0, Lcom/foobnix/sys/VerticalModeController$10;->val$path:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lcom/foobnix/sys/VerticalModeController$10;->this$0:Lcom/foobnix/sys/VerticalModeController;

    invoke-virtual {p2}, Lcom/foobnix/sys/VerticalModeController;->getCurrentBook()Ljava/io/File;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 p2, 0x0

    if-nez p1, :cond_0

    .line 735
    iget-object p1, p0, Lcom/foobnix/sys/VerticalModeController$10;->val$path:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "Save TO new file"

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 736
    new-instance p1, Ljava/io/File;

    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController$10;->val$path:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 737
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 739
    :try_start_0
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController$10;->this$0:Lcom/foobnix/sys/VerticalModeController;

    invoke-virtual {v0}, Lcom/foobnix/sys/VerticalModeController;->getCurrentBook()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/foobnix/sys/VerticalModeController;->copy(Ljava/io/File;Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 742
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController$10;->this$0:Lcom/foobnix/sys/VerticalModeController;

    invoke-static {v0}, Lcom/foobnix/sys/VerticalModeController;->access$000(Lcom/foobnix/sys/VerticalModeController;)Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 746
    :cond_0
    :goto_0
    iget-object p1, p0, Lcom/foobnix/sys/VerticalModeController$10;->this$0:Lcom/foobnix/sys/VerticalModeController;

    invoke-virtual {p1}, Lcom/foobnix/sys/VerticalModeController;->getActivity()Landroid/app/Activity;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController$10;->this$0:Lcom/foobnix/sys/VerticalModeController;

    invoke-virtual {v0}, Lcom/foobnix/sys/VerticalModeController;->getActivity()Landroid/app/Activity;

    move-result-object v0

    sget v1, Lcom/foobnix/pdf/info/R$string;->saving_:I

    invoke-virtual {v0, v1}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/foobnix/pdf/info/view/MyProgressDialog;->show(Landroid/content/Context;Ljava/lang/String;)Landroid/app/ProgressDialog;

    move-result-object p1

    .line 747
    invoke-virtual {p1, p2}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 748
    invoke-virtual {p1}, Landroid/app/ProgressDialog;->show()V

    .line 749
    iget-object p2, p0, Lcom/foobnix/sys/VerticalModeController$10;->this$0:Lcom/foobnix/sys/VerticalModeController;

    invoke-static {p2}, Lcom/foobnix/sys/VerticalModeController;->-$$Nest$fgetctr(Lcom/foobnix/sys/VerticalModeController;)Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    move-result-object p2

    invoke-virtual {p2}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDecodeService()Lorg/ebookdroid/core/DecodeService;

    move-result-object p2

    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController$10;->val$path:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/foobnix/sys/VerticalModeController$10$1;

    invoke-direct {v1, p0, p1}, Lcom/foobnix/sys/VerticalModeController$10$1;-><init>(Lcom/foobnix/sys/VerticalModeController$10;Landroid/app/ProgressDialog;)V

    invoke-interface {p2, v0, v1}, Lorg/ebookdroid/core/DecodeService;->saveAnnotations(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method
