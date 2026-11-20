.class Lcom/foobnix/pdf/info/widget/ColorsDialog$15;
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

    .line 448
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$15;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public colorSelected(Ljava/lang/Integer;)V
    .locals 2

    .line 453
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$15;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    invoke-static {v0}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->-$$Nest$fgetforegroundLayout(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Landroid/widget/RelativeLayout;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V

    .line 454
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$15;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, v0, Lcom/foobnix/pdf/info/widget/ColorsDialog;->colorForegroundChoose:I

    .line 455
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$15;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    invoke-static {v0}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->-$$Nest$fgetfontRGBForeground(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->updateRGB(Landroid/widget/TextView;Ljava/lang/Integer;)V

    return-void
.end method
