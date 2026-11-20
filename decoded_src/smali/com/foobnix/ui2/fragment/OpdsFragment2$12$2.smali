.class Lcom/foobnix/ui2/fragment/OpdsFragment2$12$2;
.super Ljava/lang/Object;
.source "OpdsFragment2.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/OpdsFragment2$12;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$proxyType:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/OpdsFragment2$12;Landroid/widget/TextView;)V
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

    .line 396
    iput-object p2, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$12$2;->val$proxyType:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 400
    new-instance v0, Landroid/widget/PopupMenu;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 401
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object p1

    const-string v1, "HTTP"

    invoke-interface {p1, v1}, Landroid/view/Menu;->add(Ljava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object p1

    new-instance v1, Lcom/foobnix/ui2/fragment/OpdsFragment2$12$2$1;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2$12$2$1;-><init>(Lcom/foobnix/ui2/fragment/OpdsFragment2$12$2;)V

    invoke-interface {p1, v1}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    .line 410
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object p1

    const-string v1, "SOCKS"

    invoke-interface {p1, v1}, Landroid/view/Menu;->add(Ljava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object p1

    new-instance v1, Lcom/foobnix/ui2/fragment/OpdsFragment2$12$2$2;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2$12$2$2;-><init>(Lcom/foobnix/ui2/fragment/OpdsFragment2$12$2;)V

    invoke-interface {p1, v1}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    .line 419
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->show()V

    return-void
.end method
