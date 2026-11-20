.class Lcom/foobnix/ui2/fragment/PrefFragment2$65;
.super Ljava/lang/Object;
.source "PrefFragment2.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/PrefFragment2;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$widgetForRecent:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/PrefFragment2;Landroid/widget/TextView;)V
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

    .line 1994
    iput-object p2, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$65;->val$widgetForRecent:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1997
    new-instance p1, Landroid/widget/PopupMenu;

    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$65;->val$widgetForRecent:Landroid/widget/TextView;

    .line 1998
    invoke-virtual {v0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$65;->val$widgetForRecent:Landroid/widget/TextView;

    invoke-direct {p1, v0, v1}, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 2001
    invoke-virtual {p1}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v0

    sget v1, Lcom/foobnix/pdf/info/R$string;->recent:I

    .line 2002
    invoke-interface {v0, v1}, Landroid/view/Menu;->add(I)Landroid/view/MenuItem;

    move-result-object v0

    .line 2003
    new-instance v1, Lcom/foobnix/ui2/fragment/PrefFragment2$65$1;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/PrefFragment2$65$1;-><init>(Lcom/foobnix/ui2/fragment/PrefFragment2$65;)V

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    .line 2020
    invoke-virtual {p1}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v0

    sget v1, Lcom/foobnix/pdf/info/R$string;->starred:I

    .line 2021
    invoke-interface {v0, v1}, Landroid/view/Menu;->add(I)Landroid/view/MenuItem;

    move-result-object v0

    .line 2022
    new-instance v1, Lcom/foobnix/ui2/fragment/PrefFragment2$65$2;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/PrefFragment2$65$2;-><init>(Lcom/foobnix/ui2/fragment/PrefFragment2$65;)V

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    .line 2039
    invoke-virtual {p1}, Landroid/widget/PopupMenu;->show()V

    return-void
.end method
