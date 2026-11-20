.class Lcom/foobnix/pdf/info/widget/ColorsDialog$17;
.super Ljava/lang/Object;
.source "ColorsDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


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

.field final synthetic val$colorsDialogResult:Lcom/foobnix/pdf/info/widget/ColorsDialog$ColorsDialogResult;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/widget/ColorsDialog;Lcom/foobnix/pdf/info/widget/ColorsDialog$ColorsDialogResult;Landroidx/fragment/app/FragmentActivity;)V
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

    .line 469
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$17;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iput-object p2, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$17;->val$colorsDialogResult:Lcom/foobnix/pdf/info/widget/ColorsDialog$ColorsDialogResult;

    iput-object p3, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$17;->val$c:Landroidx/fragment/app/FragmentActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 473
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$17;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iget p2, p1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->colorTextChoose:I

    invoke-virtual {p1, p2}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->magicBlackColor(I)I

    move-result p2

    iput p2, p1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->colorTextChoose:I

    .line 474
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$17;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iget p2, p1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->colorBgChoose:I

    invoke-virtual {p1, p2}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->magicBlackColor(I)I

    move-result p2

    iput p2, p1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->colorBgChoose:I

    .line 476
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$17;->val$colorsDialogResult:Lcom/foobnix/pdf/info/widget/ColorsDialog$ColorsDialogResult;

    iget-object p2, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$17;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iget p2, p2, Lcom/foobnix/pdf/info/widget/ColorsDialog;->colorTextChoose:I

    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$17;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iget v0, v0, Lcom/foobnix/pdf/info/widget/ColorsDialog;->colorBgChoose:I

    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$17;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iget v1, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->colorForegroundChoose:I

    invoke-interface {p1, p2, v0, v1}, Lcom/foobnix/pdf/info/widget/ColorsDialog$ColorsDialogResult;->onChooseColor(III)V

    .line 478
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$17;->val$c:Landroidx/fragment/app/FragmentActivity;

    invoke-static {p1}, Lcom/foobnix/model/AppProfile;->save(Landroid/content/Context;)V

    return-void
.end method
