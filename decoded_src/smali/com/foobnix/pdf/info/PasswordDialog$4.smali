.class Lcom/foobnix/pdf/info/PasswordDialog$4;
.super Ljava/lang/Object;
.source "PasswordDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/PasswordDialog;->showDialog(Landroid/app/Activity;ZLjava/lang/Runnable;)Landroid/app/AlertDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$isSetPassord:Z

.field final synthetic val$onDismiss:Ljava/lang/Runnable;

.field final synthetic val$password1:Landroid/widget/EditText;


# direct methods
.method constructor <init>(ZLandroid/app/Activity;Ljava/lang/Runnable;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 161
    iput-boolean p1, p0, Lcom/foobnix/pdf/info/PasswordDialog$4;->val$isSetPassord:Z

    iput-object p2, p0, Lcom/foobnix/pdf/info/PasswordDialog$4;->val$a:Landroid/app/Activity;

    iput-object p3, p0, Lcom/foobnix/pdf/info/PasswordDialog$4;->val$onDismiss:Ljava/lang/Runnable;

    iput-object p4, p0, Lcom/foobnix/pdf/info/PasswordDialog$4;->val$password1:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 165
    iget-boolean p1, p0, Lcom/foobnix/pdf/info/PasswordDialog$4;->val$isSetPassord:Z

    if-nez p1, :cond_0

    .line 166
    iget-object p1, p0, Lcom/foobnix/pdf/info/PasswordDialog$4;->val$a:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    .line 168
    :cond_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/PasswordDialog$4;->val$onDismiss:Ljava/lang/Runnable;

    if-eqz p1, :cond_1

    .line 169
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 171
    :cond_1
    iget-object p1, p0, Lcom/foobnix/pdf/info/PasswordDialog$4;->val$password1:Landroid/widget/EditText;

    invoke-static {p1}, Lcom/foobnix/android/utils/Keyboards;->close(Landroid/view/View;)V

    return-void
.end method
