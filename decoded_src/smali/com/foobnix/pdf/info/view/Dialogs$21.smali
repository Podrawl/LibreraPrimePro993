.class Lcom/foobnix/pdf/info/view/Dialogs$21;
.super Ljava/lang/Object;
.source "Dialogs.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/Dialogs;->showEditDialog(Landroid/content/Context;ZLjava/lang/String;Ljava/lang/String;Lcom/foobnix/android/utils/ResultResponse;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$input:Landroid/widget/EditText;

.field final synthetic val$onresult:Lcom/foobnix/android/utils/ResultResponse;


# direct methods
.method constructor <init>(Lcom/foobnix/android/utils/ResultResponse;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 773
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/Dialogs$21;->val$onresult:Lcom/foobnix/android/utils/ResultResponse;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/Dialogs$21;->val$input:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 776
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/Dialogs$21;->val$onresult:Lcom/foobnix/android/utils/ResultResponse;

    iget-object p2, p0, Lcom/foobnix/pdf/info/view/Dialogs$21;->val$input:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    return-void
.end method
