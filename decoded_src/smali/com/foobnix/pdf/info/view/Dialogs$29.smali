.class Lcom/foobnix/pdf/info/view/Dialogs$29;
.super Ljava/lang/Object;
.source "Dialogs.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/Dialogs;->showDeltaPage(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;ILjava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

.field final synthetic val$reloadUI:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 882
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/Dialogs$29;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/Dialogs$29;->val$reloadUI:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 887
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/Dialogs$29;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object p1

    iget-object p2, p0, Lcom/foobnix/pdf/info/view/Dialogs$29;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    sget v0, Lcom/foobnix/pdf/info/R$string;->restore_defaults_full:I

    invoke-virtual {p2, v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Lcom/foobnix/pdf/info/view/Dialogs$29$1;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/info/view/Dialogs$29$1;-><init>(Lcom/foobnix/pdf/info/view/Dialogs$29;)V

    invoke-static {p1, p2, v0}, Lcom/foobnix/pdf/info/view/AlertDialogs;->showOkDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method
