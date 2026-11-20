.class Lcom/foobnix/pdf/info/view/DragingDialogs$39$8;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$39;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$39;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 4824
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 4826
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 4827
    sget v1, Lcom/foobnix/pdf/info/R$string;->custom_css:I

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 4828
    new-instance v1, Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/16 v2, 0x3e8

    .line 4829
    invoke-static {v2}, Lcom/foobnix/android/utils/Dips;->dpToPx(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setMinWidth(I)V

    const/16 v2, 0x8

    .line 4830
    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setLines(I)V

    const/16 v2, 0x30

    .line 4831
    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setGravity(I)V

    .line 4832
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v2

    iget-object v2, v2, Lcom/foobnix/pdf/info/model/BookCSS;->customCSS2:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 4833
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 4835
    sget v2, Lcom/foobnix/pdf/info/R$string;->save:I

    new-instance v3, Lcom/foobnix/pdf/info/view/DragingDialogs$39$8$1;

    invoke-direct {v3, p0, v1, p1}, Lcom/foobnix/pdf/info/view/DragingDialogs$39$8$1;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$39$8;Landroid/widget/EditText;Landroid/view/View;)V

    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 4841
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method
