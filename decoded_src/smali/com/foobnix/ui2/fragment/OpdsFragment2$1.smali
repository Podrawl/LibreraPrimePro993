.class Lcom/foobnix/ui2/fragment/OpdsFragment2$1;
.super Ljava/lang/Object;
.source "OpdsFragment2.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/OpdsFragment2;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/OpdsFragment2;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/OpdsFragment2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 169
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$1;->this$0:Lcom/foobnix/ui2/fragment/OpdsFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 173
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$1;->this$0:Lcom/foobnix/ui2/fragment/OpdsFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    new-instance v0, Lcom/foobnix/ui2/fragment/OpdsFragment2$1$1;

    invoke-direct {v0, p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2$1$1;-><init>(Lcom/foobnix/ui2/fragment/OpdsFragment2$1;)V

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {p1, v0, v1, v2}, Lcom/foobnix/pdf/info/widget/AddCatalogDialog;->showDialog(Landroid/app/Activity;Ljava/lang/Runnable;Lcom/foobnix/opds/Entry;Z)V

    return-void
.end method
