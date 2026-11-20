.class Lcom/foobnix/pdf/info/widget/AddCatalogDialog$7;
.super Ljava/lang/Object;
.source "AddCatalogDialog.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/AddCatalogDialog;->showDialog(Landroid/app/Activity;Ljava/lang/Runnable;Lcom/foobnix/opds/Entry;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$infoDialog:Landroid/app/AlertDialog;


# direct methods
.method constructor <init>(Landroid/app/AlertDialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 184
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$7;->val$infoDialog:Landroid/app/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 188
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$7;->val$infoDialog:Landroid/app/AlertDialog;

    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p1

    sget p2, Lcom/foobnix/pdf/info/R$string;->add:I

    invoke-virtual {p1, p2}, Landroid/widget/Button;->setText(I)V

    return-void
.end method
