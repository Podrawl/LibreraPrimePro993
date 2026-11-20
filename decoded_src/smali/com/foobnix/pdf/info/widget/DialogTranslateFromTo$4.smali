.class Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$4;
.super Ljava/lang/Object;
.source "DialogTranslateFromTo.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->show(Landroid/app/Activity;ZLjava/lang/Runnable;Z)Landroid/app/AlertDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$spinnerFrom:Landroid/widget/Spinner;

.field final synthetic val$spinnerTo:Landroid/widget/Spinner;


# direct methods
.method constructor <init>(Landroid/widget/Spinner;Landroid/widget/Spinner;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 246
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$4;->val$spinnerFrom:Landroid/widget/Spinner;

    iput-object p2, p0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$4;->val$spinnerTo:Landroid/widget/Spinner;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 250
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$4;->val$spinnerFrom:Landroid/widget/Spinner;

    invoke-virtual {p1}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result p1

    .line 251
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$4;->val$spinnerTo:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    .line 252
    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$4;->val$spinnerTo:Landroid/widget/Spinner;

    invoke-virtual {v1, p1}, Landroid/widget/Spinner;->setSelection(I)V

    .line 253
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo$4;->val$spinnerFrom:Landroid/widget/Spinner;

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setSelection(I)V

    return-void
.end method
