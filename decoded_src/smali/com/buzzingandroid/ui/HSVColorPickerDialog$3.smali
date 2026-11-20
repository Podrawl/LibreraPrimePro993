.class Lcom/buzzingandroid/ui/HSVColorPickerDialog$3;
.super Ljava/lang/Object;
.source "HSVColorPickerDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/buzzingandroid/ui/HSVColorPickerDialog;-><init>(Landroid/content/Context;ILcom/buzzingandroid/ui/HSVColorPickerDialog$OnColorSelectedListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/buzzingandroid/ui/HSVColorPickerDialog;


# direct methods
.method constructor <init>(Lcom/buzzingandroid/ui/HSVColorPickerDialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 112
    iput-object p1, p0, Lcom/buzzingandroid/ui/HSVColorPickerDialog$3;->this$0:Lcom/buzzingandroid/ui/HSVColorPickerDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 116
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 117
    sget v1, Lcom/foobnix/pdf/info/R$string;->dialog_color_picker:I

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 118
    new-instance v1, Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {v1, p1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 119
    invoke-virtual {v1}, Landroid/widget/EditText;->setSingleLine()V

    .line 120
    iget-object p1, p0, Lcom/buzzingandroid/ui/HSVColorPickerDialog$3;->this$0:Lcom/buzzingandroid/ui/HSVColorPickerDialog;

    invoke-static {p1}, Lcom/buzzingandroid/ui/HSVColorPickerDialog;->-$$Nest$fgetselectedColorView(Lcom/buzzingandroid/ui/HSVColorPickerDialog;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 121
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 122
    sget p1, Lcom/foobnix/pdf/info/R$string;->apply:I

    new-instance v2, Lcom/buzzingandroid/ui/HSVColorPickerDialog$3$1;

    invoke-direct {v2, p0}, Lcom/buzzingandroid/ui/HSVColorPickerDialog$3$1;-><init>(Lcom/buzzingandroid/ui/HSVColorPickerDialog$3;)V

    invoke-virtual {v0, p1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 128
    sget p1, Lcom/foobnix/pdf/info/R$string;->cancel:I

    new-instance v2, Lcom/buzzingandroid/ui/HSVColorPickerDialog$3$2;

    invoke-direct {v2, p0}, Lcom/buzzingandroid/ui/HSVColorPickerDialog$3$2;-><init>(Lcom/buzzingandroid/ui/HSVColorPickerDialog$3;)V

    invoke-virtual {v0, p1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 134
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p1

    const/4 v0, -0x1

    .line 135
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    new-instance v2, Lcom/buzzingandroid/ui/HSVColorPickerDialog$3$3;

    invoke-direct {v2, p0, v1, p1}, Lcom/buzzingandroid/ui/HSVColorPickerDialog$3$3;-><init>(Lcom/buzzingandroid/ui/HSVColorPickerDialog$3;Landroid/widget/EditText;Landroid/app/AlertDialog;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
