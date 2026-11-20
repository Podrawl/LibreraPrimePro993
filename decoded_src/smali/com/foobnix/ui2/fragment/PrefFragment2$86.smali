.class Lcom/foobnix/ui2/fragment/PrefFragment2$86;
.super Ljava/lang/Object;
.source "PrefFragment2.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/PrefFragment2;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/PrefFragment2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 2463
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$86;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 2466
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$86;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/PrefFragment2;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2468
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$86;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    sget v2, Lcom/foobnix/pdf/info/R$string;->clear_all_recent:I

    invoke-virtual {v1, v2}, Lcom/foobnix/ui2/fragment/PrefFragment2;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "?"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 2469
    sget v0, Lcom/foobnix/pdf/info/R$string;->yes:I

    new-instance v1, Lcom/foobnix/ui2/fragment/PrefFragment2$86$1;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/PrefFragment2$86$1;-><init>(Lcom/foobnix/ui2/fragment/PrefFragment2$86;)V

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 2475
    sget v0, Lcom/foobnix/pdf/info/R$string;->cancel:I

    new-instance v1, Lcom/foobnix/ui2/fragment/PrefFragment2$86$2;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/PrefFragment2$86$2;-><init>(Lcom/foobnix/ui2/fragment/PrefFragment2$86;)V

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 2482
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method
