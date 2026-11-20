.class Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$3;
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
.field final synthetic val$c:Landroidx/fragment/app/FragmentActivity;

.field final synthetic val$editPath:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Landroidx/fragment/app/FragmentActivity;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 145
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$3;->val$c:Landroidx/fragment/app/FragmentActivity;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$3;->val$editPath:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 149
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$3;->val$c:Landroidx/fragment/app/FragmentActivity;

    invoke-static {}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->get()Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->path:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->chooseFolder(Landroidx/fragment/app/FragmentActivity;Ljava/lang/String;)Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;

    move-result-object p1

    new-instance v0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$3$1;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$3$1;-><init>(Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$3;)V

    invoke-virtual {p1, v0}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->setOnSelectListener(Lcom/foobnix/android/utils/ResultResponse2;)V

    return-void
.end method
