.class Lcom/foobnix/pdf/info/view/DragingDialogs$39$8$1;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$39$8;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$edit:Landroid/widget/EditText;

.field final synthetic val$v:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$39$8;Landroid/widget/EditText;Landroid/view/View;)V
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

    .line 4835
    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$8$1;->val$edit:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$8$1;->val$v:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 4837
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object p1

    iget-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$8$1;->val$edit:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lcom/foobnix/pdf/info/model/BookCSS;->customCSS2:Ljava/lang/String;

    .line 4838
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$8$1;->val$v:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/foobnix/model/AppProfile;->save(Landroid/content/Context;)V

    return-void
.end method
