.class Lcom/foobnix/pdf/info/view/Dialogs$28;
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

.field final synthetic val$edit:Landroid/widget/EditText;

.field final synthetic val$reloadUI:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/widget/EditText;Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 870
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/Dialogs$28;->val$edit:Landroid/widget/EditText;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/Dialogs$28;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/Dialogs$28;->val$reloadUI:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 875
    :try_start_0
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object p1

    iget-object p2, p0, Lcom/foobnix/pdf/info/view/Dialogs$28;->val$edit:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/Dialogs$28;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurentPageFirst1()I

    move-result v0

    sub-int/2addr p2, v0

    iput p2, p1, Lcom/foobnix/sys/TempHolder;->pageDelta:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 877
    :catch_0
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object p1

    const/4 p2, 0x0

    iput p2, p1, Lcom/foobnix/sys/TempHolder;->pageDelta:I

    .line 879
    :goto_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/Dialogs$28;->val$reloadUI:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method
