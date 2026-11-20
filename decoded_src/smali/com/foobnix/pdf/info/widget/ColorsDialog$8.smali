.class Lcom/foobnix/pdf/info/widget/ColorsDialog$8;
.super Ljava/lang/Object;
.source "ColorsDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

.field final synthetic val$c:Landroidx/fragment/app/FragmentActivity;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/widget/ColorsDialog;Landroidx/fragment/app/FragmentActivity;)V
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

    .line 279
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$8;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iput-object p2, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$8;->val$c:Landroidx/fragment/app/FragmentActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 283
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$8;->val$c:Landroidx/fragment/app/FragmentActivity;

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 284
    sget v0, Lcom/foobnix/pdf/info/R$string;->dialog_color_picker:I

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 285
    new-instance v0, Landroid/widget/EditText;

    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$8;->val$c:Landroidx/fragment/app/FragmentActivity;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 286
    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$8;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    invoke-static {v1}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->-$$Nest$fgetfontRGB(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 287
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 288
    sget v1, Lcom/foobnix/pdf/info/R$string;->apply:I

    new-instance v2, Lcom/foobnix/pdf/info/widget/ColorsDialog$8$1;

    invoke-direct {v2, p0}, Lcom/foobnix/pdf/info/widget/ColorsDialog$8$1;-><init>(Lcom/foobnix/pdf/info/widget/ColorsDialog$8;)V

    invoke-virtual {p1, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 294
    sget v1, Lcom/foobnix/pdf/info/R$string;->cancel:I

    new-instance v2, Lcom/foobnix/pdf/info/widget/ColorsDialog$8$2;

    invoke-direct {v2, p0}, Lcom/foobnix/pdf/info/widget/ColorsDialog$8$2;-><init>(Lcom/foobnix/pdf/info/widget/ColorsDialog$8;)V

    invoke-virtual {p1, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 300
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object p1

    const/4 v1, -0x1

    .line 301
    invoke-virtual {p1, v1}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v1

    new-instance v2, Lcom/foobnix/pdf/info/widget/ColorsDialog$8$3;

    invoke-direct {v2, p0, v0, p1}, Lcom/foobnix/pdf/info/widget/ColorsDialog$8$3;-><init>(Lcom/foobnix/pdf/info/widget/ColorsDialog$8;Landroid/widget/EditText;Landroid/app/AlertDialog;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
