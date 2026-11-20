.class Lcom/foobnix/ui2/fragment/SearchFragment2$13;
.super Ljava/lang/Object;
.source "SearchFragment2.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/SearchFragment2;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/SearchFragment2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 452
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$13;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 456
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$13;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/SearchFragment2;->onRefresh:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->isActivated()Z

    move-result p1

    if-nez p1, :cond_0

    .line 457
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$13;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/SearchFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    sget v0, Lcom/foobnix/pdf/info/R$string;->extracting_information_from_books:I

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    .line 458
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 461
    :cond_0
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$13;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/SearchFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    new-instance v0, Lcom/foobnix/ui2/fragment/SearchFragment2$13$1;

    invoke-direct {v0, p0}, Lcom/foobnix/ui2/fragment/SearchFragment2$13$1;-><init>(Lcom/foobnix/ui2/fragment/SearchFragment2$13;)V

    new-instance v1, Lcom/foobnix/ui2/fragment/SearchFragment2$13$2;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/SearchFragment2$13$2;-><init>(Lcom/foobnix/ui2/fragment/SearchFragment2$13;)V

    invoke-static {p1, v0, v1}, Lcom/foobnix/pdf/info/widget/PrefDialogs;->chooseFolderDialog(Landroidx/fragment/app/FragmentActivity;Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    return-void
.end method
