.class Lcom/foobnix/pdf/info/widget/ColorsDialog$11;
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

    .line 397
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$11;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public colorSelected(Ljava/lang/Integer;)V
    .locals 3

    .line 400
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v0}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->colorToString(I)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "hsvColorWheel1 colorSelected"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 401
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$11;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    invoke-static {v0}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->-$$Nest$fgethsvValueSliderFont(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Lcom/buzzingandroid/ui/HSVValueSlider;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/buzzingandroid/ui/HSVValueSlider;->setColor(IZ)V

    .line 402
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$11;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    invoke-static {v0}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->-$$Nest$fgetfontRGB(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->updateRGB(Landroid/widget/TextView;Ljava/lang/Integer;)V

    return-void
.end method
