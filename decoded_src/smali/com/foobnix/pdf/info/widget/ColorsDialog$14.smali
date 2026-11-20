.class Lcom/foobnix/pdf/info/widget/ColorsDialog$14;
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

.field final synthetic val$colorBg:I


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/widget/ColorsDialog;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 431
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$14;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iput p2, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$14;->val$colorBg:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public colorSelected(Ljava/lang/Integer;)V
    .locals 2

    .line 434
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$14;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    invoke-static {v0}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->-$$Nest$fgettextPreview(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 435
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$14;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    invoke-static {v0}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->-$$Nest$fgettextPreview2(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 437
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$14;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, v0, Lcom/foobnix/pdf/info/widget/ColorsDialog;->colorBgChoose:I

    .line 438
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$14;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    invoke-static {v0}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->-$$Nest$fgetbgRGB(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->updateRGB(Landroid/widget/TextView;Ljava/lang/Integer;)V

    .line 440
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$14;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iget v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$14;->val$colorBg:I

    invoke-static {v0}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->ligtherColor(I)I

    move-result v0

    iput v0, p1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->colorForegroundChoose:I

    .line 441
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$14;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    invoke-static {p1}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->-$$Nest$fgethsvValueSliderForeground(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Lcom/buzzingandroid/ui/HSVValueSlider;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$14;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iget v0, v0, Lcom/foobnix/pdf/info/widget/ColorsDialog;->colorForegroundChoose:I

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lcom/buzzingandroid/ui/HSVValueSlider;->setColor(IZ)V

    .line 442
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$14;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    invoke-static {p1}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->-$$Nest$fgetforegroundLayout(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Landroid/widget/RelativeLayout;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$14;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iget v0, v0, Lcom/foobnix/pdf/info/widget/ColorsDialog;->colorForegroundChoose:I

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V

    .line 443
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$14;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    invoke-static {p1}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->-$$Nest$fgetfontRGBForeground(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$14;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iget v1, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->colorForegroundChoose:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->updateRGB(Landroid/widget/TextView;Ljava/lang/Integer;)V

    return-void
.end method
