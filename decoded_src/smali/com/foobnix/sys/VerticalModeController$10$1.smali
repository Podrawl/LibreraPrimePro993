.class Lcom/foobnix/sys/VerticalModeController$10$1;
.super Ljava/lang/Object;
.source "VerticalModeController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/sys/VerticalModeController$10;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/sys/VerticalModeController$10;

.field final synthetic val$progress:Landroid/app/ProgressDialog;


# direct methods
.method constructor <init>(Lcom/foobnix/sys/VerticalModeController$10;Landroid/app/ProgressDialog;)V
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

    .line 749
    iput-object p1, p0, Lcom/foobnix/sys/VerticalModeController$10$1;->this$1:Lcom/foobnix/sys/VerticalModeController$10;

    iput-object p2, p0, Lcom/foobnix/sys/VerticalModeController$10$1;->val$progress:Landroid/app/ProgressDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    const/4 v0, 0x0

    .line 753
    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "saveAnnotations return 1"

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 754
    iget-object v1, p0, Lcom/foobnix/sys/VerticalModeController$10$1;->val$progress:Landroid/app/ProgressDialog;

    invoke-virtual {v1}, Landroid/app/ProgressDialog;->dismiss()V

    .line 755
    const-string v1, "saveAnnotations return 2"

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 756
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController$10$1;->this$1:Lcom/foobnix/sys/VerticalModeController$10;

    iget-object v0, v0, Lcom/foobnix/sys/VerticalModeController$10;->this$0:Lcom/foobnix/sys/VerticalModeController;

    invoke-static {v0}, Lcom/foobnix/sys/VerticalModeController;->-$$Nest$fgetctr(Lcom/foobnix/sys/VerticalModeController;)Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->closeActivity(Lorg/emdev/ui/actions/ActionEx;)V

    return-void
.end method
