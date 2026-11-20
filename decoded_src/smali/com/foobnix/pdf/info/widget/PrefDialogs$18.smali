.class Lcom/foobnix/pdf/info/widget/PrefDialogs$18;
.super Ljava/lang/Object;
.source "PrefDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/PrefDialogs;->selectFileDialog(Landroid/content/Context;Ljava/util/List;Ljava/io/File;Lcom/foobnix/android/utils/ResultResponse;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroid/content/Context;

.field final synthetic val$adapter:Lcom/foobnix/pdf/info/presentation/BrowserAdapter;

.field final synthetic val$dialog:Landroid/app/AlertDialog;

.field final synthetic val$onChoose:Lcom/foobnix/android/utils/ResultResponse;

.field final synthetic val$text:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Landroid/widget/EditText;Landroid/content/Context;Lcom/foobnix/pdf/info/presentation/BrowserAdapter;Lcom/foobnix/android/utils/ResultResponse;Landroid/app/AlertDialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 618
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$18;->val$text:Landroid/widget/EditText;

    iput-object p2, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$18;->val$a:Landroid/content/Context;

    iput-object p3, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$18;->val$adapter:Lcom/foobnix/pdf/info/presentation/BrowserAdapter;

    iput-object p4, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$18;->val$onChoose:Lcom/foobnix/android/utils/ResultResponse;

    iput-object p5, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$18;->val$dialog:Landroid/app/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 621
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$18;->val$text:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 622
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 626
    :cond_0
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$18;->val$adapter:Lcom/foobnix/pdf/info/presentation/BrowserAdapter;

    invoke-virtual {v1}, Lcom/foobnix/pdf/info/presentation/BrowserAdapter;->getCurrentDirectory()Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 628
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$18;->val$onChoose:Lcom/foobnix/android/utils/ResultResponse;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    .line 629
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$18;->val$dialog:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    return-void

    .line 623
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$18;->val$a:Landroid/content/Context;

    const-string v0, "Invalid File name"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method
