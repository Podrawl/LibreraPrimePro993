.class Lcom/buzzingandroid/ui/HSVColorPickerDialog$3$3;
.super Ljava/lang/Object;
.source "HSVColorPickerDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/buzzingandroid/ui/HSVColorPickerDialog$3;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/buzzingandroid/ui/HSVColorPickerDialog$3;

.field final synthetic val$dialog:Landroid/app/AlertDialog;

.field final synthetic val$input:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/buzzingandroid/ui/HSVColorPickerDialog$3;Landroid/widget/EditText;Landroid/app/AlertDialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 135
    iput-object p1, p0, Lcom/buzzingandroid/ui/HSVColorPickerDialog$3$3;->this$1:Lcom/buzzingandroid/ui/HSVColorPickerDialog$3;

    iput-object p2, p0, Lcom/buzzingandroid/ui/HSVColorPickerDialog$3$3;->val$input:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/buzzingandroid/ui/HSVColorPickerDialog$3$3;->val$dialog:Landroid/app/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 139
    :try_start_0
    iget-object p1, p0, Lcom/buzzingandroid/ui/HSVColorPickerDialog$3$3;->val$input:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    .line 140
    iget-object v0, p0, Lcom/buzzingandroid/ui/HSVColorPickerDialog$3$3;->this$1:Lcom/buzzingandroid/ui/HSVColorPickerDialog$3;

    iget-object v0, v0, Lcom/buzzingandroid/ui/HSVColorPickerDialog$3;->this$0:Lcom/buzzingandroid/ui/HSVColorPickerDialog;

    invoke-static {v0}, Lcom/buzzingandroid/ui/HSVColorPickerDialog;->-$$Nest$fgetvalueSlider(Lcom/buzzingandroid/ui/HSVColorPickerDialog;)Lcom/buzzingandroid/ui/HSVValueSlider;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcom/buzzingandroid/ui/HSVValueSlider;->setColor(IZ)V

    .line 141
    iget-object v0, p0, Lcom/buzzingandroid/ui/HSVColorPickerDialog$3$3;->this$1:Lcom/buzzingandroid/ui/HSVColorPickerDialog$3;

    iget-object v0, v0, Lcom/buzzingandroid/ui/HSVColorPickerDialog$3;->this$0:Lcom/buzzingandroid/ui/HSVColorPickerDialog;

    invoke-static {v0}, Lcom/buzzingandroid/ui/HSVColorPickerDialog;->-$$Nest$fgetcolorWheel(Lcom/buzzingandroid/ui/HSVColorPickerDialog;)Lcom/buzzingandroid/ui/HSVColorWheel;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/buzzingandroid/ui/HSVColorWheel;->setColor(I)V

    .line 142
    iget-object p1, p0, Lcom/buzzingandroid/ui/HSVColorPickerDialog$3$3;->val$dialog:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 144
    :catch_0
    iget-object p1, p0, Lcom/buzzingandroid/ui/HSVColorPickerDialog$3$3;->val$dialog:Landroid/app/AlertDialog;

    sget v0, Lcom/foobnix/pdf/info/R$string;->invalid_color_value:I

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setTitle(I)V

    return-void
.end method
