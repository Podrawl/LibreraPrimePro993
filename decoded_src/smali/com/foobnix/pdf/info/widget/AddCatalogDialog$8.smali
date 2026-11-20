.class Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;
.super Ljava/lang/Object;
.source "AddCatalogDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/AddCatalogDialog;->showDialog(Landroid/app/Activity;Ljava/lang/Runnable;Lcom/foobnix/opds/Entry;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field asyncTask:Landroid/os/AsyncTask;

.field final synthetic val$MyProgressBar:Lcom/foobnix/pdf/info/view/MyProgressBar;

.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$addAsWEb:Landroid/widget/CheckBox;

.field final synthetic val$description:Landroid/widget/EditText;

.field final synthetic val$editAppState:Ljava/lang/String;

.field final synthetic val$image:Landroid/widget/ImageView;

.field final synthetic val$infoDialog:Landroid/app/AlertDialog;

.field final synthetic val$name:Landroid/widget/EditText;

.field final synthetic val$onRefresh:Ljava/lang/Runnable;

.field final synthetic val$url:Landroid/widget/EditText;

.field final synthetic val$validate:Z


# direct methods
.method constructor <init>(Landroid/widget/EditText;Landroid/app/AlertDialog;Landroid/app/Activity;Landroid/widget/CheckBox;ZLandroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/ImageView;Ljava/lang/String;Ljava/lang/Runnable;Lcom/foobnix/pdf/info/view/MyProgressBar;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 202
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;->val$url:Landroid/widget/EditText;

    iput-object p2, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;->val$infoDialog:Landroid/app/AlertDialog;

    iput-object p3, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;->val$a:Landroid/app/Activity;

    iput-object p4, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;->val$addAsWEb:Landroid/widget/CheckBox;

    iput-boolean p5, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;->val$validate:Z

    iput-object p6, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;->val$name:Landroid/widget/EditText;

    iput-object p7, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;->val$description:Landroid/widget/EditText;

    iput-object p8, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;->val$image:Landroid/widget/ImageView;

    iput-object p9, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;->val$editAppState:Ljava/lang/String;

    iput-object p10, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;->val$onRefresh:Ljava/lang/Runnable;

    iput-object p11, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;->val$MyProgressBar:Lcom/foobnix/pdf/info/view/MyProgressBar;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 207
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;->val$url:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 209
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;->val$infoDialog:Landroid/app/AlertDialog;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Button;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;->val$a:Landroid/app/Activity;

    sget v2, Lcom/foobnix/pdf/info/R$string;->ok:I

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 210
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;->val$addAsWEb:Landroid/widget/CheckBox;

    invoke-virtual {v0}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v0

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;->val$validate:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 224
    :cond_0
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;->asyncTask:Landroid/os/AsyncTask;

    invoke-static {v0}, Lcom/foobnix/android/utils/AsyncTasks;->isRunning(Landroid/os/AsyncTask;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 225
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;->val$a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/foobnix/android/utils/AsyncTasks;->toastPleaseWait(Landroid/content/Context;)V

    return-void

    .line 229
    :cond_1
    new-instance v0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8$1;

    invoke-direct {v0, p0, p1}, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8$1;-><init>(Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;Ljava/lang/String;)V

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/Object;

    .line 298
    invoke-virtual {v0, p1}, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8$1;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    move-result-object p1

    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;->asyncTask:Landroid/os/AsyncTask;

    return-void

    .line 211
    :cond_2
    :goto_0
    new-instance v0, Lcom/foobnix/opds/Entry;

    invoke-direct {v0}, Lcom/foobnix/opds/Entry;-><init>()V

    .line 212
    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;->val$name:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;->val$description:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;->val$image:Landroid/widget/ImageView;

    invoke-virtual {v3}, Landroid/widget/ImageView;->getTag()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, p1, v1, v2, v3}, Lcom/foobnix/opds/Entry;->setAppState(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 213
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;->val$editAppState:Ljava/lang/String;

    if-eqz p1, :cond_3

    .line 214
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/model/AppState;->allOPDSLinks:Ljava/lang/String;

    iget-object v2, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;->val$editAppState:Ljava/lang/String;

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/foobnix/model/AppState;->allOPDSLinks:Ljava/lang/String;

    .line 216
    :cond_3
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, v0, Lcom/foobnix/opds/Entry;->appState:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/model/AppState;->allOPDSLinks:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/foobnix/model/AppState;->allOPDSLinks:Ljava/lang/String;

    .line 217
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;->val$onRefresh:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 218
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;->val$infoDialog:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 219
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;->val$a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/foobnix/model/AppProfile;->save(Landroid/content/Context;)V

    return-void
.end method
