.class Lcom/foobnix/pdf/info/widget/ColorsDialog$9$3;
.super Ljava/lang/Object;
.source "ColorsDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/ColorsDialog$9;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/widget/ColorsDialog$9;

.field final synthetic val$dialog:Landroid/app/AlertDialog;

.field final synthetic val$input:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/widget/ColorsDialog$9;Landroid/widget/EditText;Landroid/app/AlertDialog;)V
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

    .line 339
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$9$3;->this$1:Lcom/foobnix/pdf/info/widget/ColorsDialog$9;

    iput-object p2, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$9$3;->val$input:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$9$3;->val$dialog:Landroid/app/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 343
    :try_start_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$9$3;->this$1:Lcom/foobnix/pdf/info/widget/ColorsDialog$9;

    iget-object p1, p1, Lcom/foobnix/pdf/info/widget/ColorsDialog$9;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$9$3;->val$input:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->colorBgChoose:I

    .line 344
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$9$3;->this$1:Lcom/foobnix/pdf/info/widget/ColorsDialog$9;

    iget-object p1, p1, Lcom/foobnix/pdf/info/widget/ColorsDialog$9;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$9$3;->this$1:Lcom/foobnix/pdf/info/widget/ColorsDialog$9;

    iget-object v0, v0, Lcom/foobnix/pdf/info/widget/ColorsDialog$9;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iget v0, v0, Lcom/foobnix/pdf/info/widget/ColorsDialog;->colorTextChoose:I

    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$9$3;->this$1:Lcom/foobnix/pdf/info/widget/ColorsDialog$9;

    iget-object v1, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog$9;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iget v1, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->colorBgChoose:I

    iget-object v2, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$9$3;->this$1:Lcom/foobnix/pdf/info/widget/ColorsDialog$9;

    iget-object v2, v2, Lcom/foobnix/pdf/info/widget/ColorsDialog$9;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iget v2, v2, Lcom/foobnix/pdf/info/widget/ColorsDialog;->colorForegroundChoose:I

    invoke-virtual {p1, v0, v1, v2}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->updateAll(III)V

    .line 345
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$9$3;->val$dialog:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 347
    :catch_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$9$3;->val$dialog:Landroid/app/AlertDialog;

    sget v0, Lcom/foobnix/pdf/info/R$string;->invalid_color_value:I

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setTitle(I)V

    return-void
.end method
