.class Lcom/foobnix/pdf/info/widget/FontDialog$6;
.super Ljava/lang/Object;
.source "FontDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/FontDialog;->show(Landroid/content/Context;Ljava/lang/Runnable;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$capitalLetterSize:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 175
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/FontDialog$6;->val$capitalLetterSize:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 180
    new-instance p1, Lcom/foobnix/pdf/info/view/MyPopupMenu;

    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/FontDialog$6;->val$capitalLetterSize:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/FontDialog$6;->val$capitalLetterSize:Landroid/widget/TextView;

    invoke-direct {p1, v0, v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    const/16 v0, 0xa

    :goto_0
    const/16 v1, 0x1e

    if-gt v0, v1, :cond_0

    int-to-float v1, v0

    const/high16 v2, 0x41200000    # 10.0f

    div-float/2addr v1, v2

    .line 183
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%.1f em"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 184
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(Ljava/lang/String;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v2

    new-instance v3, Lcom/foobnix/pdf/info/widget/FontDialog$6$1;

    invoke-direct {v3, p0, v1, v0}, Lcom/foobnix/pdf/info/widget/FontDialog$6$1;-><init>(Lcom/foobnix/pdf/info/widget/FontDialog$6;Ljava/lang/String;I)V

    invoke-virtual {v2, v3}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 195
    :cond_0
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->show()V

    return-void
.end method
