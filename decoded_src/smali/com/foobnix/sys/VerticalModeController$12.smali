.class Lcom/foobnix/sys/VerticalModeController$12;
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

.field final synthetic val$builder:Landroid/app/AlertDialog$Builder;

.field final synthetic val$path:Ljava/lang/StringBuilder;


# direct methods
.method constructor <init>(Lcom/foobnix/sys/VerticalModeController;Ljava/lang/StringBuilder;Landroid/app/AlertDialog$Builder;)V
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

    .line 770
    iput-object p1, p0, Lcom/foobnix/sys/VerticalModeController$12;->this$0:Lcom/foobnix/sys/VerticalModeController;

    iput-object p2, p0, Lcom/foobnix/sys/VerticalModeController$12;->val$path:Ljava/lang/StringBuilder;

    iput-object p3, p0, Lcom/foobnix/sys/VerticalModeController$12;->val$builder:Landroid/app/AlertDialog$Builder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 774
    iget-object p1, p0, Lcom/foobnix/sys/VerticalModeController$12;->this$0:Lcom/foobnix/sys/VerticalModeController;

    invoke-static {p1}, Lcom/foobnix/sys/VerticalModeController;->access$100(Lcom/foobnix/sys/VerticalModeController;)Landroid/app/Activity;

    move-result-object p1

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/String;

    const/4 v0, 0x0

    const-string v1, ".pdf"

    aput-object v1, p2, v0

    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController$12;->this$0:Lcom/foobnix/sys/VerticalModeController;

    invoke-virtual {v0}, Lcom/foobnix/sys/VerticalModeController;->getCurrentBook()Ljava/io/File;

    move-result-object v0

    new-instance v1, Lcom/foobnix/sys/VerticalModeController$12$1;

    invoke-direct {v1, p0}, Lcom/foobnix/sys/VerticalModeController$12$1;-><init>(Lcom/foobnix/sys/VerticalModeController$12;)V

    invoke-static {p1, p2, v0, v1}, Lcom/foobnix/pdf/info/widget/PrefDialogs;->selectFileDialog(Landroid/content/Context;Ljava/util/List;Ljava/io/File;Lcom/foobnix/android/utils/ResultResponse;)V

    return-void
.end method
