.class Lcom/buzzingandroid/ui/HSVColorPickerDialog$4;
.super Ljava/lang/Object;
.source "HSVColorPickerDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/buzzingandroid/ui/HSVColorPickerDialog;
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

    .line 160
    iput-object p1, p0, Lcom/buzzingandroid/ui/HSVColorPickerDialog$4;->this$0:Lcom/buzzingandroid/ui/HSVColorPickerDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    const/4 v0, -0x3

    const/4 v1, -0x1

    if-eq p2, v0, :cond_2

    const/4 v0, -0x2

    if-eq p2, v0, :cond_1

    if-eq p2, v1, :cond_0

    return-void

    .line 172
    :cond_0
    iget-object p1, p0, Lcom/buzzingandroid/ui/HSVColorPickerDialog$4;->this$0:Lcom/buzzingandroid/ui/HSVColorPickerDialog;

    invoke-static {p1}, Lcom/buzzingandroid/ui/HSVColorPickerDialog;->-$$Nest$fgetlistener(Lcom/buzzingandroid/ui/HSVColorPickerDialog;)Lcom/buzzingandroid/ui/HSVColorPickerDialog$OnColorSelectedListener;

    move-result-object p1

    iget-object p2, p0, Lcom/buzzingandroid/ui/HSVColorPickerDialog$4;->this$0:Lcom/buzzingandroid/ui/HSVColorPickerDialog;

    invoke-static {p2}, Lcom/buzzingandroid/ui/HSVColorPickerDialog;->-$$Nest$fgetselectedColor(Lcom/buzzingandroid/ui/HSVColorPickerDialog;)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/buzzingandroid/ui/HSVColorPickerDialog$OnColorSelectedListener;->colorSelected(Ljava/lang/Integer;)V

    return-void

    .line 165
    :cond_1
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void

    .line 168
    :cond_2
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 169
    iget-object p1, p0, Lcom/buzzingandroid/ui/HSVColorPickerDialog$4;->this$0:Lcom/buzzingandroid/ui/HSVColorPickerDialog;

    invoke-static {p1}, Lcom/buzzingandroid/ui/HSVColorPickerDialog;->-$$Nest$fgetlistener(Lcom/buzzingandroid/ui/HSVColorPickerDialog;)Lcom/buzzingandroid/ui/HSVColorPickerDialog$OnColorSelectedListener;

    move-result-object p1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/buzzingandroid/ui/HSVColorPickerDialog$OnColorSelectedListener;->colorSelected(Ljava/lang/Integer;)V

    return-void
.end method
