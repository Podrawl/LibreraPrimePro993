.class Lcom/foobnix/pdf/info/widget/AddCatalogDialog$3;
.super Ljava/lang/Object;
.source "AddCatalogDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/AddCatalogDialog;->showDialogLogin(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$infoDialog:Landroid/app/AlertDialog;

.field final synthetic val$login:Landroid/widget/EditText;

.field final synthetic val$onRefresh:Ljava/lang/Runnable;

.field final synthetic val$password:Landroid/widget/EditText;

.field final synthetic val$sp:Landroid/content/SharedPreferences;

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/app/Activity;Landroid/content/SharedPreferences;Ljava/lang/String;Landroid/app/AlertDialog;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 95
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$3;->val$login:Landroid/widget/EditText;

    iput-object p2, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$3;->val$password:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$3;->val$a:Landroid/app/Activity;

    iput-object p4, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$3;->val$sp:Landroid/content/SharedPreferences;

    iput-object p5, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$3;->val$url:Ljava/lang/String;

    iput-object p6, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$3;->val$infoDialog:Landroid/app/AlertDialog;

    iput-object p7, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$3;->val$onRefresh:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 99
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$3;->val$login:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 100
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$3;->val$password:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 101
    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 106
    :cond_0
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v1

    iput-object p1, v1, Lcom/foobnix/sys/TempHolder;->login:Ljava/lang/String;

    .line 107
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v1

    iput-object v0, v1, Lcom/foobnix/sys/TempHolder;->password:Ljava/lang/String;

    .line 108
    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$3;->val$sp:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$3;->val$url:Ljava/lang/String;

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, "ttsPAUSE"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 109
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$3;->val$url:Ljava/lang/String;

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$3;->val$url:Ljava/lang/String;

    filled-new-array {p1, v0}, [Ljava/lang/Object;

    move-result-object p1

    const-string v0, "showDialogLogin SAVE"

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 111
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$3;->val$infoDialog:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 112
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$3;->val$onRefresh:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void

    .line 102
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$3;->val$a:Landroid/app/Activity;

    sget v0, Lcom/foobnix/pdf/info/R$string;->incorrect_value:I

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method
