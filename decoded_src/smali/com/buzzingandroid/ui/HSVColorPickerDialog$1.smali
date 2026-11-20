.class Lcom/buzzingandroid/ui/HSVColorPickerDialog$1;
.super Ljava/lang/Object;
.source "HSVColorPickerDialog.java"

# interfaces
.implements Lcom/buzzingandroid/ui/HSVColorPickerDialog$OnColorSelectedListener;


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

    .line 59
    iput-object p1, p0, Lcom/buzzingandroid/ui/HSVColorPickerDialog$1;->this$0:Lcom/buzzingandroid/ui/HSVColorPickerDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public colorSelected(Ljava/lang/Integer;)V
    .locals 2

    .line 62
    iget-object v0, p0, Lcom/buzzingandroid/ui/HSVColorPickerDialog$1;->this$0:Lcom/buzzingandroid/ui/HSVColorPickerDialog;

    invoke-static {v0}, Lcom/buzzingandroid/ui/HSVColorPickerDialog;->-$$Nest$fgetvalueSlider(Lcom/buzzingandroid/ui/HSVColorPickerDialog;)Lcom/buzzingandroid/ui/HSVValueSlider;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lcom/buzzingandroid/ui/HSVValueSlider;->setColor(IZ)V

    return-void
.end method
