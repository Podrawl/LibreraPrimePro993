.class Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$2;
.super Ljava/lang/Object;
.source "ListBoxHelper.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/wrapper/ListBoxHelper;->showAddDialog(Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/util/List;Ljava/util/List;Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;Ljava/lang/String;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

.field final synthetic val$editText:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Landroid/widget/EditText;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 82
    iput-object p1, p0, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$2;->val$editText:Landroid/widget/EditText;

    iput-object p2, p0, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$2;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 84
    iget-object p2, p0, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$2;->val$editText:Landroid/widget/EditText;

    invoke-static {p2}, Lcom/foobnix/android/utils/Keyboards;->close(Landroid/view/View;)V

    .line 85
    iget-object p2, p0, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$2;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p2}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object p2

    invoke-static {p2}, Lcom/foobnix/android/utils/Keyboards;->hideNavigation(Landroid/app/Activity;)V

    .line 87
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
