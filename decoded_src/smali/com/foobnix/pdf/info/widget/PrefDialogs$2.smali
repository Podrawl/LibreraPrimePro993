.class Lcom/foobnix/pdf/info/widget/PrefDialogs$2;
.super Ljava/lang/Object;
.source "PrefDialogs.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/PrefDialogs;->chooseFolderDialog(Landroidx/fragment/app/FragmentActivity;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$a:Landroidx/fragment/app/FragmentActivity;

.field final synthetic val$onChanges:Ljava/lang/Runnable;

.field final synthetic val$onScan:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroidx/fragment/app/FragmentActivity;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 109
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$2;->val$a:Landroidx/fragment/app/FragmentActivity;

    iput-object p2, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$2;->val$onChanges:Ljava/lang/Runnable;

    iput-object p3, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$2;->val$onScan:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 112
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$2;->val$a:Landroidx/fragment/app/FragmentActivity;

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object p2

    iget-object p2, p2, Lcom/foobnix/pdf/info/model/BookCSS;->dirLastPath:Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->chooseFolder(Landroidx/fragment/app/FragmentActivity;Ljava/lang/String;)Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;

    move-result-object p1

    new-instance p2, Lcom/foobnix/pdf/info/widget/PrefDialogs$2$1;

    invoke-direct {p2, p0}, Lcom/foobnix/pdf/info/widget/PrefDialogs$2$1;-><init>(Lcom/foobnix/pdf/info/widget/PrefDialogs$2;)V

    invoke-virtual {p1, p2}, Lcom/foobnix/pdf/info/widget/ChooserDialogFragment;->setOnSelectListener(Lcom/foobnix/android/utils/ResultResponse2;)V

    return-void
.end method
