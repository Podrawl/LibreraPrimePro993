.class Lcom/foobnix/ui2/fragment/PrefFragment2$12;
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

.field final synthetic val$columsCount:Landroid/widget/TextView;

.field final synthetic val$coverBigSize:Lcom/foobnix/pdf/info/view/CustomSeek;

.field final synthetic val$max:I


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/PrefFragment2;Landroid/widget/TextView;Lcom/foobnix/pdf/info/view/CustomSeek;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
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

    .line 516
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$12;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$12;->val$columsCount:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$12;->val$coverBigSize:Lcom/foobnix/pdf/info/view/CustomSeek;

    iput p4, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$12;->val$max:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 519
    new-instance p1, Landroid/widget/PopupMenu;

    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$12;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/PrefFragment2;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$12;->val$columsCount:Landroid/widget/TextView;

    invoke-direct {p1, v0, v1}, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    const/4 v0, 0x1

    :goto_0
    const/16 v1, 0x8

    if-gt v0, v1, :cond_0

    .line 522
    invoke-virtual {p1}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, ""

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 523
    invoke-interface {v1, v2}, Landroid/view/Menu;->add(Ljava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object v1

    new-instance v2, Lcom/foobnix/ui2/fragment/PrefFragment2$12$1;

    invoke-direct {v2, p0, v0}, Lcom/foobnix/ui2/fragment/PrefFragment2$12$1;-><init>(Lcom/foobnix/ui2/fragment/PrefFragment2$12;I)V

    .line 524
    invoke-interface {v1, v2}, Landroid/view/MenuItem;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Landroid/view/MenuItem;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 542
    :cond_0
    invoke-virtual {p1}, Landroid/widget/PopupMenu;->show()V

    return-void
.end method
