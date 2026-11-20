.class Lcom/foobnix/pdf/info/view/Dialogs$24;
.super Ljava/lang/Object;
.source "Dialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/Dialogs;->showEditDialog(Landroid/content/Context;ZLjava/lang/String;Ljava/lang/String;Lcom/foobnix/android/utils/ResultResponse;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$c:Landroid/content/Context;

.field final synthetic val$input:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 797
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/Dialogs$24;->val$c:Landroid/content/Context;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/Dialogs$24;->val$input:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 802
    new-instance p1, Lcom/buzzingandroid/ui/HSVColorPickerDialog;

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/Dialogs$24;->val$c:Landroid/content/Context;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->uiTextColorUser:I

    new-instance v2, Lcom/foobnix/pdf/info/view/Dialogs$24$1;

    invoke-direct {v2, p0}, Lcom/foobnix/pdf/info/view/Dialogs$24$1;-><init>(Lcom/foobnix/pdf/info/view/Dialogs$24;)V

    invoke-direct {p1, v0, v1, v2}, Lcom/buzzingandroid/ui/HSVColorPickerDialog;-><init>(Landroid/content/Context;ILcom/buzzingandroid/ui/HSVColorPickerDialog$OnColorSelectedListener;)V

    .line 809
    invoke-virtual {p1}, Lcom/buzzingandroid/ui/HSVColorPickerDialog;->show()V

    return-void
.end method
