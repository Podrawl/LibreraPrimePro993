.class Lcom/foobnix/pdf/info/view/AlertDialogs$15;
.super Ljava/lang/Object;
.source "AlertDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/AlertDialogs;->showEditDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lcom/foobnix/StringResponse;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$create:Landroid/app/AlertDialog;

.field final synthetic val$edit:Landroid/widget/EditText;

.field final synthetic val$onAdd:Lcom/foobnix/StringResponse;


# direct methods
.method constructor <init>(Landroid/widget/EditText;Lcom/foobnix/StringResponse;Landroid/app/AlertDialog;Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 249
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$15;->val$edit:Landroid/widget/EditText;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$15;->val$onAdd:Lcom/foobnix/StringResponse;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$15;->val$create:Landroid/app/AlertDialog;

    iput-object p4, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$15;->val$a:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 253
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$15;->val$edit:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 254
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$15;->val$onAdd:Lcom/foobnix/StringResponse;

    invoke-interface {v0, p1}, Lcom/foobnix/StringResponse;->onResultRecive(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 255
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$15;->val$create:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 256
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$15;->val$edit:Landroid/widget/EditText;

    invoke-static {p1}, Lcom/foobnix/android/utils/Keyboards;->close(Landroid/view/View;)V

    .line 257
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/AlertDialogs$15;->val$a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/foobnix/android/utils/Keyboards;->hideNavigation(Landroid/app/Activity;)V

    :cond_0
    return-void
.end method
