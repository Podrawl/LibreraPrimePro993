.class Lcom/foobnix/ui2/fragment/PrefFragment2$25;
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

    .line 1035
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$25;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 1038
    new-instance v0, Landroid/widget/PopupMenu;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    const p1, 0x3f333333    # 0.7f

    :goto_0
    const v1, 0x40066666    # 2.1f

    cmpg-float v1, p1, v1

    if-gez v1, :cond_0

    .line 1041
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v1

    iget-object v2, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$25;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    .line 1042
    invoke-virtual {v2, p1}, Lcom/foobnix/ui2/fragment/PrefFragment2;->getFontName(F)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Landroid/view/Menu;->add(Ljava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object v1

    new-instance v2, Lcom/foobnix/ui2/fragment/PrefFragment2$25$1;

    invoke-direct {v2, p0, p1}, Lcom/foobnix/ui2/fragment/PrefFragment2$25$1;-><init>(Lcom/foobnix/ui2/fragment/PrefFragment2$25;F)V

    .line 1043
    invoke-interface {v1, v2}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    float-to-double v1, p1

    const-wide v3, 0x3fb999999999999aL    # 0.1

    add-double/2addr v1, v3

    double-to-float p1, v1

    goto :goto_0

    .line 1056
    :cond_0
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->show()V

    return-void
.end method
