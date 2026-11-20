.class Lcom/foobnix/pdf/info/view/AlertDialogs$19$1;
.super Ljava/lang/Object;
.source "AlertDialogs.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/AlertDialogs$19;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/AlertDialogs$19;

.field final synthetic val$out:Ljava/io/File;

.field final synthetic val$text:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/AlertDialogs$19;Ljava/io/File;Ljava/lang/String;)V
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

    .line 335
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$19$1;->this$0:Lcom/foobnix/pdf/info/view/AlertDialogs$19;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$19$1;->val$out:Ljava/io/File;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$19$1;->val$text:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 338
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$19$1;->val$out:Ljava/io/File;

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$19$1;->val$text:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/IO;->writeString(Ljava/io/File;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 340
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$19$1;->this$0:Lcom/foobnix/pdf/info/view/AlertDialogs$19;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/AlertDialogs$19;->val$name:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 341
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$19$1;->this$0:Lcom/foobnix/pdf/info/view/AlertDialogs$19;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/AlertDialogs$19;->val$a:Landroid/app/Activity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Can\'t create file: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$19$1;->val$out:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .line 344
    :cond_0
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$19$1;->this$0:Lcom/foobnix/pdf/info/view/AlertDialogs$19;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/AlertDialogs$19;->val$create:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 345
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$19$1;->this$0:Lcom/foobnix/pdf/info/view/AlertDialogs$19;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/AlertDialogs$19;->val$onSave:Lcom/foobnix/StringResponse;

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$19$1;->val$out:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/foobnix/StringResponse;->onResultRecive(Ljava/lang/String;)Z

    return-void
.end method
