.class Lcom/foobnix/pdf/info/widget/ColorsDialog$12;
.super Ljava/lang/Object;
.source "ColorsDialog.java"

# interfaces
.implements Lcom/buzzingandroid/ui/HSVColorPickerDialog$OnColorSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/ColorsDialog;-><init>(Landroidx/fragment/app/FragmentActivity;ZIIIZZLcom/foobnix/pdf/info/widget/ColorsDialog$ColorsDialogResult;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/widget/ColorsDialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 406
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$12;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public colorSelected(Ljava/lang/Integer;)V
    .locals 3

    .line 409
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v0}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->colorToString(I)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "hsvColorWheel2 colorSelected"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 410
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$12;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    invoke-static {v0}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->-$$Nest$fgethsvValueSliderBackground(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Lcom/buzzingandroid/ui/HSVValueSlider;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/buzzingandroid/ui/HSVValueSlider;->setColor(IZ)V

    .line 411
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$12;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    invoke-static {v0}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->-$$Nest$fgetbgRGB(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->updateRGB(Landroid/widget/TextView;Ljava/lang/Integer;)V

    .line 413
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$12;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {p1}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->ligtherColor(I)I

    move-result p1

    iput p1, v0, Lcom/foobnix/pdf/info/widget/ColorsDialog;->colorForegroundChoose:I

    .line 414
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$12;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    invoke-static {p1}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->-$$Nest$fgethsvValueSliderForeground(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Lcom/buzzingandroid/ui/HSVValueSlider;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$12;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iget v0, v0, Lcom/foobnix/pdf/info/widget/ColorsDialog;->colorForegroundChoose:I

    invoke-virtual {p1, v0, v2}, Lcom/buzzingandroid/ui/HSVValueSlider;->setColor(IZ)V

    .line 415
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$12;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    invoke-static {p1}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->-$$Nest$fgetforegroundLayout(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Landroid/widget/RelativeLayout;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$12;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iget v0, v0, Lcom/foobnix/pdf/info/widget/ColorsDialog;->colorForegroundChoose:I

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V

    .line 416
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$12;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    invoke-static {p1}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->-$$Nest$fgetfontRGBForeground(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$12;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iget v1, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->colorForegroundChoose:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->updateRGB(Landroid/widget/TextView;Ljava/lang/Integer;)V

    return-void
.end method
