.class Lcom/foobnix/pdf/info/PasswordDialog$6;
.super Ljava/lang/Object;
.source "PasswordDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

.field final synthetic val$dialog:Landroid/app/AlertDialog;

.field final synthetic val$isSetPassord:Z

.field final synthetic val$onDismiss:Ljava/lang/Runnable;

.field final synthetic val$password1:Landroid/widget/EditText;

.field final synthetic val$password2:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Landroid/widget/EditText;ZLandroid/widget/EditText;Landroid/app/AlertDialog;Ljava/lang/Runnable;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 186
    iput-object p1, p0, Lcom/foobnix/pdf/info/PasswordDialog$6;->val$password1:Landroid/widget/EditText;

    iput-boolean p2, p0, Lcom/foobnix/pdf/info/PasswordDialog$6;->val$isSetPassord:Z

    iput-object p3, p0, Lcom/foobnix/pdf/info/PasswordDialog$6;->val$password2:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/foobnix/pdf/info/PasswordDialog$6;->val$dialog:Landroid/app/AlertDialog;

    iput-object p5, p0, Lcom/foobnix/pdf/info/PasswordDialog$6;->val$onDismiss:Ljava/lang/Runnable;

    iput-object p6, p0, Lcom/foobnix/pdf/info/PasswordDialog$6;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 190
    iget-object p1, p0, Lcom/foobnix/pdf/info/PasswordDialog$6;->val$password1:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 191
    iget-boolean v0, p0, Lcom/foobnix/pdf/info/PasswordDialog$6;->val$isSetPassord:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    .line 192
    iget-object v0, p0, Lcom/foobnix/pdf/info/PasswordDialog$6;->val$password2:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 194
    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 195
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/PasswordState;->get()Lcom/foobnix/pdf/info/wrapper/PasswordState;

    move-result-object p1

    const/4 v0, 0x0

    iput-object v0, p1, Lcom/foobnix/pdf/info/wrapper/PasswordState;->appPassword:Ljava/lang/String;

    .line 196
    iget-object p1, p0, Lcom/foobnix/pdf/info/PasswordDialog$6;->val$dialog:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 197
    iget-object p1, p0, Lcom/foobnix/pdf/info/PasswordDialog$6;->val$onDismiss:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 198
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 199
    :cond_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/PasswordDialog$6;->val$password1:Landroid/widget/EditText;

    invoke-static {p1}, Lcom/foobnix/android/utils/Keyboards;->close(Landroid/view/View;)V

    return-void

    .line 203
    :cond_1
    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 204
    iget-object p1, p0, Lcom/foobnix/pdf/info/PasswordDialog$6;->val$password1:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->requestFocus()Z

    .line 205
    iget-object p1, p0, Lcom/foobnix/pdf/info/PasswordDialog$6;->val$a:Landroid/app/Activity;

    sget v0, Lcom/foobnix/pdf/info/R$string;->incorrect_value:I

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 208
    :cond_2
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 209
    iget-object p1, p0, Lcom/foobnix/pdf/info/PasswordDialog$6;->val$password2:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->requestFocus()Z

    .line 210
    iget-object p1, p0, Lcom/foobnix/pdf/info/PasswordDialog$6;->val$a:Landroid/app/Activity;

    sget v0, Lcom/foobnix/pdf/info/R$string;->incorrect_value:I

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 213
    :cond_3
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 214
    iget-object p1, p0, Lcom/foobnix/pdf/info/PasswordDialog$6;->val$a:Landroid/app/Activity;

    sget v0, Lcom/foobnix/pdf/info/R$string;->passwords_do_not_match:I

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 217
    :cond_4
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/PasswordState;->get()Lcom/foobnix/pdf/info/wrapper/PasswordState;

    move-result-object v0

    iput-object p1, v0, Lcom/foobnix/pdf/info/wrapper/PasswordState;->appPassword:Ljava/lang/String;

    .line 218
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/PasswordState;->get()Lcom/foobnix/pdf/info/wrapper/PasswordState;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/PasswordDialog$6;->val$a:Landroid/app/Activity;

    invoke-virtual {p1, v0}, Lcom/foobnix/pdf/info/wrapper/PasswordState;->save(Landroid/content/Context;)V

    .line 220
    iget-object p1, p0, Lcom/foobnix/pdf/info/PasswordDialog$6;->val$a:Landroid/app/Activity;

    sget v0, Lcom/foobnix/pdf/info/R$string;->success:I

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 221
    iget-object p1, p0, Lcom/foobnix/pdf/info/PasswordDialog$6;->val$onDismiss:Ljava/lang/Runnable;

    if-eqz p1, :cond_5

    .line 222
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 224
    :cond_5
    iget-object p1, p0, Lcom/foobnix/pdf/info/PasswordDialog$6;->val$a:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    sget-object v0, Lcom/foobnix/pdf/info/PasswordDialog;->EXTRA_APP_PASSWORD:Ljava/lang/String;

    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/PasswordState;->get()Lcom/foobnix/pdf/info/wrapper/PasswordState;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/pdf/info/wrapper/PasswordState;->appPassword:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 225
    iget-object p1, p0, Lcom/foobnix/pdf/info/PasswordDialog$6;->val$password1:Landroid/widget/EditText;

    invoke-static {p1}, Lcom/foobnix/android/utils/Keyboards;->close(Landroid/view/View;)V

    .line 226
    iget-object p1, p0, Lcom/foobnix/pdf/info/PasswordDialog$6;->val$dialog:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    goto :goto_0

    .line 229
    :cond_6
    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_8

    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/PasswordState;->get()Lcom/foobnix/pdf/info/wrapper/PasswordState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/pdf/info/wrapper/PasswordState;->appPassword:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7

    goto :goto_1

    .line 234
    :cond_7
    iget-object p1, p0, Lcom/foobnix/pdf/info/PasswordDialog$6;->val$a:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    .line 235
    iget-object p1, p0, Lcom/foobnix/pdf/info/PasswordDialog$6;->val$a:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const/high16 v0, 0x4000000

    .line 236
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 237
    sget-object v0, Lcom/foobnix/pdf/info/PasswordDialog;->EXTRA_APP_PASSWORD:Ljava/lang/String;

    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/PasswordState;->get()Lcom/foobnix/pdf/info/wrapper/PasswordState;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/pdf/info/wrapper/PasswordState;->appPassword:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 238
    iget-object v0, p0, Lcom/foobnix/pdf/info/PasswordDialog$6;->val$a:Landroid/app/Activity;

    invoke-virtual {v0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 240
    :goto_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/PasswordDialog$6;->val$password1:Landroid/widget/EditText;

    invoke-static {p1}, Lcom/foobnix/android/utils/Keyboards;->close(Landroid/view/View;)V

    return-void

    .line 230
    :cond_8
    :goto_1
    iget-object p1, p0, Lcom/foobnix/pdf/info/PasswordDialog$6;->val$a:Landroid/app/Activity;

    sget v0, Lcom/foobnix/pdf/info/R$string;->incorrect_password:I

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 231
    iget-object p1, p0, Lcom/foobnix/pdf/info/PasswordDialog$6;->val$password1:Landroid/widget/EditText;

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
