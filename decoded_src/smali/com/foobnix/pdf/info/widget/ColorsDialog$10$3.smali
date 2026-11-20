.class Lcom/foobnix/pdf/info/widget/ColorsDialog$10$3;
.super Ljava/lang/Object;
.source "ColorsDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/ColorsDialog$10;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/widget/ColorsDialog$10;

.field final synthetic val$dialog:Landroid/app/AlertDialog;

.field final synthetic val$input:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/widget/ColorsDialog$10;Landroid/widget/EditText;Landroid/app/AlertDialog;)V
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

    .line 377
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$10$3;->this$1:Lcom/foobnix/pdf/info/widget/ColorsDialog$10;

    iput-object p2, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$10$3;->val$input:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$10$3;->val$dialog:Landroid/app/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 381
    :try_start_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$10$3;->this$1:Lcom/foobnix/pdf/info/widget/ColorsDialog$10;

    iget-object p1, p1, Lcom/foobnix/pdf/info/widget/ColorsDialog$10;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$10$3;->val$input:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->colorForegroundChoose:I

    .line 383
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$10$3;->this$1:Lcom/foobnix/pdf/info/widget/ColorsDialog$10;

    iget-object p1, p1, Lcom/foobnix/pdf/info/widget/ColorsDialog$10;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$10$3;->this$1:Lcom/foobnix/pdf/info/widget/ColorsDialog$10;

    iget-object v0, v0, Lcom/foobnix/pdf/info/widget/ColorsDialog$10;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iget v0, v0, Lcom/foobnix/pdf/info/widget/ColorsDialog;->colorTextChoose:I

    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$10$3;->this$1:Lcom/foobnix/pdf/info/widget/ColorsDialog$10;

    iget-object v1, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog$10;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iget v1, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->colorBgChoose:I

    iget-object v2, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$10$3;->this$1:Lcom/foobnix/pdf/info/widget/ColorsDialog$10;

    iget-object v2, v2, Lcom/foobnix/pdf/info/widget/ColorsDialog$10;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iget v2, v2, Lcom/foobnix/pdf/info/widget/ColorsDialog;->colorForegroundChoose:I

    invoke-virtual {p1, v0, v1, v2}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->updateAll(III)V

    .line 385
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$10$3;->this$1:Lcom/foobnix/pdf/info/widget/ColorsDialog$10;

    iget-object p1, p1, Lcom/foobnix/pdf/info/widget/ColorsDialog$10;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    invoke-static {p1}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->-$$Nest$fgethsvValueSliderForeground(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Lcom/buzzingandroid/ui/HSVValueSlider;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$10$3;->this$1:Lcom/foobnix/pdf/info/widget/ColorsDialog$10;

    iget-object v0, v0, Lcom/foobnix/pdf/info/widget/ColorsDialog$10;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iget v0, v0, Lcom/foobnix/pdf/info/widget/ColorsDialog;->colorForegroundChoose:I

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lcom/buzzingandroid/ui/HSVValueSlider;->setColor(IZ)V

    .line 386
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$10$3;->this$1:Lcom/foobnix/pdf/info/widget/ColorsDialog$10;

    iget-object p1, p1, Lcom/foobnix/pdf/info/widget/ColorsDialog$10;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    invoke-static {p1}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->-$$Nest$fgetforegroundLayout(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Landroid/widget/RelativeLayout;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$10$3;->this$1:Lcom/foobnix/pdf/info/widget/ColorsDialog$10;

    iget-object v0, v0, Lcom/foobnix/pdf/info/widget/ColorsDialog$10;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iget v0, v0, Lcom/foobnix/pdf/info/widget/ColorsDialog;->colorForegroundChoose:I

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V

    .line 388
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$10$3;->val$dialog:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 390
    :catch_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$10$3;->val$dialog:Landroid/app/AlertDialog;

    sget v0, Lcom/foobnix/pdf/info/R$string;->invalid_color_value:I

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setTitle(I)V

    return-void
.end method
