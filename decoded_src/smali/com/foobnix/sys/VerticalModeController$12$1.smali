.class Lcom/foobnix/sys/VerticalModeController$12$1;
.super Ljava/lang/Object;
.source "VerticalModeController.java"

# interfaces
.implements Lcom/foobnix/android/utils/ResultResponse;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/sys/VerticalModeController$12;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/foobnix/android/utils/ResultResponse<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/sys/VerticalModeController$12;


# direct methods
.method constructor <init>(Lcom/foobnix/sys/VerticalModeController$12;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 774
    iput-object p1, p0, Lcom/foobnix/sys/VerticalModeController$12$1;->this$1:Lcom/foobnix/sys/VerticalModeController$12;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onResultRecive(Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 774
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/foobnix/sys/VerticalModeController$12$1;->onResultRecive(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public onResultRecive(Ljava/lang/String;)Z
    .locals 2

    .line 779
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController$12$1;->this$1:Lcom/foobnix/sys/VerticalModeController$12;

    iget-object v0, v0, Lcom/foobnix/sys/VerticalModeController$12;->val$path:Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 780
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController$12$1;->this$1:Lcom/foobnix/sys/VerticalModeController$12;

    iget-object v0, v0, Lcom/foobnix/sys/VerticalModeController$12;->val$path:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 782
    iget-object v0, p0, Lcom/foobnix/sys/VerticalModeController$12$1;->this$1:Lcom/foobnix/sys/VerticalModeController$12;

    iget-object v0, v0, Lcom/foobnix/sys/VerticalModeController$12;->val$builder:Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 783
    iget-object p1, p0, Lcom/foobnix/sys/VerticalModeController$12$1;->this$1:Lcom/foobnix/sys/VerticalModeController$12;

    iget-object p1, p1, Lcom/foobnix/sys/VerticalModeController$12;->val$builder:Landroid/app/AlertDialog$Builder;

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return v1
.end method
