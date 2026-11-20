.class Lcom/foobnix/pdf/info/widget/FontDialog$3;
.super Ljava/lang/Object;
.source "FontDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/FontDialog;->initSpinner(Landroid/view/View;Landroid/widget/TextView;Ljava/lang/String;III)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$allFonts:Ljava/util/List;

.field final synthetic val$spinner:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/widget/TextView;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 77
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/FontDialog$3;->val$spinner:Landroid/widget/TextView;

    iput-object p2, p0, Lcom/foobnix/pdf/info/widget/FontDialog$3;->val$allFonts:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 81
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/FontDialog$3;->val$spinner:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/foobnix/pdf/info/widget/FontDialog;->getItemPos(Landroid/widget/TextView;)I

    move-result p1

    const/4 v0, 0x1

    if-ge p1, v0, :cond_0

    return-void

    .line 85
    :cond_0
    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/FontDialog$3;->val$allFonts:Ljava/util/List;

    sub-int/2addr p1, v0

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 87
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/FontDialog$3;->val$spinner:Landroid/widget/TextView;

    invoke-static {v0, p1}, Lcom/foobnix/pdf/info/widget/FontDialog;->-$$Nest$smupdateTextTag(Landroid/widget/TextView;Ljava/lang/String;)V

    return-void
.end method
