.class Lcom/foobnix/ui2/fragment/PrefFragment2$23;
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
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/PrefFragment2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 819
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$23;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 823
    new-instance p1, Landroid/widget/PopupMenu;

    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$23;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/PrefFragment2;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$23;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-static {v1}, Lcom/foobnix/ui2/fragment/PrefFragment2;->-$$Nest$fgetthemeColor(Lcom/foobnix/ui2/fragment/PrefFragment2;)Landroid/widget/TextView;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 824
    invoke-virtual {p1}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v0

    sget v1, Lcom/foobnix/pdf/info/R$string;->system:I

    .line 825
    invoke-interface {v0, v1}, Landroid/view/Menu;->add(I)Landroid/view/MenuItem;

    move-result-object v0

    new-instance v1, Lcom/foobnix/ui2/fragment/PrefFragment2$23$1;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/PrefFragment2$23$1;-><init>(Lcom/foobnix/ui2/fragment/PrefFragment2$23;)V

    .line 826
    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    .line 846
    invoke-virtual {p1}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v0

    sget v1, Lcom/foobnix/pdf/info/R$string;->light:I

    .line 847
    invoke-interface {v0, v1}, Landroid/view/Menu;->add(I)Landroid/view/MenuItem;

    move-result-object v0

    new-instance v1, Lcom/foobnix/ui2/fragment/PrefFragment2$23$2;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/PrefFragment2$23$2;-><init>(Lcom/foobnix/ui2/fragment/PrefFragment2$23;)V

    .line 848
    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    .line 866
    invoke-virtual {p1}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v0

    sget v1, Lcom/foobnix/pdf/info/R$string;->black:I

    .line 867
    invoke-interface {v0, v1}, Landroid/view/Menu;->add(I)Landroid/view/MenuItem;

    move-result-object v0

    new-instance v1, Lcom/foobnix/ui2/fragment/PrefFragment2$23$3;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/PrefFragment2$23$3;-><init>(Lcom/foobnix/ui2/fragment/PrefFragment2$23;)V

    .line 868
    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    .line 886
    invoke-virtual {p1}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v0

    sget v1, Lcom/foobnix/pdf/info/R$string;->dark_oled:I

    .line 887
    invoke-interface {v0, v1}, Landroid/view/Menu;->add(I)Landroid/view/MenuItem;

    move-result-object v0

    new-instance v1, Lcom/foobnix/ui2/fragment/PrefFragment2$23$4;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/PrefFragment2$23$4;-><init>(Lcom/foobnix/ui2/fragment/PrefFragment2$23;)V

    .line 888
    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    .line 908
    invoke-virtual {p1}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v0

    const-string v1, "Ink"

    .line 909
    invoke-interface {v0, v1}, Landroid/view/Menu;->add(Ljava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object v0

    new-instance v1, Lcom/foobnix/ui2/fragment/PrefFragment2$23$5;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/PrefFragment2$23$5;-><init>(Lcom/foobnix/ui2/fragment/PrefFragment2$23;)V

    .line 910
    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    .line 921
    invoke-virtual {p1}, Landroid/widget/PopupMenu;->show()V

    return-void
.end method
