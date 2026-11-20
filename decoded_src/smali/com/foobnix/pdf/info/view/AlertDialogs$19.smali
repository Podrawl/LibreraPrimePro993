.class Lcom/foobnix/pdf/info/view/AlertDialogs$19;
.super Ljava/lang/Object;
.source "AlertDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/AlertDialogs;->editFileTxt(Landroid/app/Activity;Ljava/io/File;Ljava/io/File;Lcom/foobnix/StringResponse;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$create:Landroid/app/AlertDialog;

.field final synthetic val$edit:Landroid/widget/EditText;

.field final synthetic val$name:Landroid/widget/EditText;

.field final synthetic val$onSave:Lcom/foobnix/StringResponse;

.field final synthetic val$outDir:Ljava/io/File;


# direct methods
.method constructor <init>(Landroid/widget/EditText;Landroid/widget/EditText;Ljava/io/File;Landroid/app/Activity;Landroid/app/AlertDialog;Lcom/foobnix/StringResponse;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 321
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$19;->val$edit:Landroid/widget/EditText;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$19;->val$name:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$19;->val$outDir:Ljava/io/File;

    iput-object p4, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$19;->val$a:Landroid/app/Activity;

    iput-object p5, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$19;->val$create:Landroid/app/AlertDialog;

    iput-object p6, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$19;->val$onSave:Lcom/foobnix/StringResponse;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 325
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$19;->val$edit:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 326
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$19;->val$name:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 327
    const-string v1, ".txt"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 328
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 331
    :cond_0
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$19;->val$outDir:Ljava/io/File;

    invoke-direct {v1, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 332
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v2, "create file exists"

    invoke-static {v2, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 333
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v2, "create file isFile"

    invoke-static {v2, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 334
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 335
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$19;->val$a:Landroid/app/Activity;

    new-instance v2, Lcom/foobnix/pdf/info/view/AlertDialogs$19$1;

    invoke-direct {v2, p0, v1, p1}, Lcom/foobnix/pdf/info/view/AlertDialogs$19$1;-><init>(Lcom/foobnix/pdf/info/view/AlertDialogs$19;Ljava/io/File;Ljava/lang/String;)V

    const-string p1, "File with the same name is already present, overwrite?"

    invoke-static {v0, p1, v2}, Lcom/foobnix/pdf/info/view/AlertDialogs;->showOkDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void

    .line 351
    :cond_1
    invoke-static {v1, p1}, Lcom/foobnix/android/utils/IO;->writeString(Ljava/io/File;Ljava/lang/String;)Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_2

    .line 353
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$19;->val$name:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->requestFocus()Z

    .line 354
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$19;->val$a:Landroid/app/Activity;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Can\'t create file: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 359
    :cond_2
    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x1

    invoke-static {p1, v2}, Lcom/foobnix/ui2/FileMetaCore;->createMetaIfNeed(Ljava/lang/String;Z)Lcom/foobnix/dao2/FileMeta;

    .line 362
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$19;->val$create:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 363
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$19;->val$edit:Landroid/widget/EditText;

    invoke-static {p1}, Lcom/foobnix/android/utils/Keyboards;->close(Landroid/view/View;)V

    .line 364
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$19;->val$a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/foobnix/android/utils/Keyboards;->hideNavigation(Landroid/app/Activity;)V

    .line 366
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$19;->val$a:Landroid/app/Activity;

    sget v2, Lcom/foobnix/pdf/info/R$string;->success:I

    invoke-static {p1, v2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 368
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$19;->val$onSave:Lcom/foobnix/StringResponse;

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/foobnix/StringResponse;->onResultRecive(Ljava/lang/String;)Z

    return-void
.end method
