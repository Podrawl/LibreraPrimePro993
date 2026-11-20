.class Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$6;
.super Ljava/lang/Object;
.source "MultyDocSearchDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/MultyDocSearchDialog;->getDialogView(Landroidx/fragment/app/FragmentActivity;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$adapter:Lcom/foobnix/android/utils/BaseItemLayoutAdapter;

.field final synthetic val$c:Landroidx/fragment/app/FragmentActivity;

.field final synthetic val$editSearchText:Landroid/widget/EditText;

.field final synthetic val$searchInLibreryResult:Landroid/widget/CheckBox;

.field final synthetic val$searchInTheSubfolders:Landroid/widget/CheckBox;

.field final synthetic val$updater1:Landroid/os/Handler;

.field final synthetic val$updater2:Landroid/os/Handler;


# direct methods
.method constructor <init>(Landroid/widget/EditText;Landroidx/fragment/app/FragmentActivity;Landroid/os/Handler;Landroid/os/Handler;Landroid/widget/CheckBox;Landroid/widget/CheckBox;Lcom/foobnix/android/utils/BaseItemLayoutAdapter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 181
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$6;->val$editSearchText:Landroid/widget/EditText;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$6;->val$c:Landroidx/fragment/app/FragmentActivity;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$6;->val$updater1:Landroid/os/Handler;

    iput-object p4, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$6;->val$updater2:Landroid/os/Handler;

    iput-object p5, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$6;->val$searchInTheSubfolders:Landroid/widget/CheckBox;

    iput-object p6, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$6;->val$searchInLibreryResult:Landroid/widget/CheckBox;

    iput-object p7, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$6;->val$adapter:Lcom/foobnix/android/utils/BaseItemLayoutAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 8

    .line 185
    invoke-static {}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->get()Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$6;->val$editSearchText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->text:Ljava/lang/String;

    .line 186
    invoke-static {}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->get()Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;

    move-result-object p1

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->text:Ljava/lang/String;

    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 187
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$6;->val$c:Landroidx/fragment/app/FragmentActivity;

    sget v1, Lcom/foobnix/pdf/info/R$string;->incorrect_value:I

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 195
    :cond_0
    invoke-static {}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->get()Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;

    move-result-object p1

    iget-boolean p1, p1, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->isSearcingRun:Z

    if-eqz p1, :cond_1

    .line 196
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$6;->val$c:Landroidx/fragment/app/FragmentActivity;

    sget v1, Lcom/foobnix/pdf/info/R$string;->searching_please_wait_:I

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 199
    :cond_1
    invoke-static {}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->get()Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;

    move-result-object p1

    const/4 v1, 0x1

    iput-boolean v1, p1, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->isSearcingRun:Z

    .line 200
    new-instance v2, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$MyTask;

    iget-object v3, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$6;->val$updater1:Landroid/os/Handler;

    iget-object v4, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$6;->val$updater2:Landroid/os/Handler;

    iget-object v5, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$6;->val$c:Landroidx/fragment/app/FragmentActivity;

    iget-object p1, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$6;->val$searchInTheSubfolders:Landroid/widget/CheckBox;

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v6

    iget-object p1, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$6;->val$searchInLibreryResult:Landroid/widget/CheckBox;

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v7

    invoke-direct/range {v2 .. v7}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$MyTask;-><init>(Landroid/os/Handler;Landroid/os/Handler;Landroidx/fragment/app/FragmentActivity;ZZ)V

    new-array p1, v0, [Ljava/lang/Object;

    invoke-virtual {v2, p1}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$MyTask;->execute([Ljava/lang/Object;)V

    .line 202
    invoke-static {}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog;->-$$Nest$sfgetinfoView1()Landroid/widget/TextView;

    move-result-object p1

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 204
    invoke-static {}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->get()Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;

    move-result-object p1

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->res:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 205
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$6;->val$adapter:Lcom/foobnix/android/utils/BaseItemLayoutAdapter;

    invoke-virtual {p1}, Lcom/foobnix/android/utils/BaseItemLayoutAdapter;->notifyDataSetChanged()V

    .line 207
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$6;->val$editSearchText:Landroid/widget/EditText;

    invoke-static {p1}, Lcom/foobnix/android/utils/Keyboards;->close(Landroid/view/View;)V

    return-void
.end method
