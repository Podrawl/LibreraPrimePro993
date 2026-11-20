.class Lcom/foobnix/pdf/info/widget/FontDialog$1;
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
.method constructor <init>(Ljava/util/List;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 40
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/FontDialog$1;->val$allFonts:Ljava/util/List;

    iput-object p2, p0, Lcom/foobnix/pdf/info/widget/FontDialog$1;->val$spinner:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 44
    new-instance v0, Lcom/foobnix/pdf/info/view/MyPopupMenu;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lcom/foobnix/pdf/info/view/MyPopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 45
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/FontDialog$1;->val$allFonts:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 46
    invoke-static {v1}, Lcom/foobnix/pdf/info/ExtUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 47
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v3

    invoke-virtual {v3, v2, v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(Ljava/lang/String;Ljava/lang/String;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v2

    new-instance v3, Lcom/foobnix/pdf/info/widget/FontDialog$1$1;

    invoke-direct {v3, p0, v1}, Lcom/foobnix/pdf/info/widget/FontDialog$1$1;-><init>(Lcom/foobnix/pdf/info/widget/FontDialog$1;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    goto :goto_0

    .line 56
    :cond_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/FontDialog$1;->val$spinner:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/foobnix/pdf/info/widget/FontDialog;->getItemPos(Landroid/widget/TextView;)I

    move-result p1

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->show(IZ)V

    return-void
.end method
