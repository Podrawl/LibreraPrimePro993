.class Lcom/foobnix/pdf/info/PasswordDialog$7;
.super Ljava/lang/Object;
.source "PasswordDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/PasswordDialog;->showDialog(Landroid/app/Activity;ZLjava/lang/Runnable;)Landroid/app/AlertDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$dialog:Landroid/app/AlertDialog;

.field final synthetic val$password1:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Landroid/app/AlertDialog;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 244
    iput-object p1, p0, Lcom/foobnix/pdf/info/PasswordDialog$7;->val$dialog:Landroid/app/AlertDialog;

    iput-object p2, p0, Lcom/foobnix/pdf/info/PasswordDialog$7;->val$password1:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 248
    iget-object v0, p0, Lcom/foobnix/pdf/info/PasswordDialog$7;->val$dialog:Landroid/app/AlertDialog;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Button;->performClick()Z

    .line 249
    iget-object v0, p0, Lcom/foobnix/pdf/info/PasswordDialog$7;->val$password1:Landroid/widget/EditText;

    invoke-static {v0}, Lcom/foobnix/android/utils/Keyboards;->close(Landroid/view/View;)V

    return-void
.end method
