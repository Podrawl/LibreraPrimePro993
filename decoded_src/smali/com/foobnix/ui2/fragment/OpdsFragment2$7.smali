.class Lcom/foobnix/ui2/fragment/OpdsFragment2$7;
.super Ljava/lang/Object;
.source "OpdsFragment2.java"

# interfaces
.implements Lcom/foobnix/android/utils/ResultResponse;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/OpdsFragment2;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/foobnix/android/utils/ResultResponse<",
        "Lcom/foobnix/opds/Entry;",
        ">;"
    }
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

    .line 256
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$7;->this$0:Lcom/foobnix/ui2/fragment/OpdsFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResultRecive(Lcom/foobnix/opds/Entry;)Z
    .locals 3

    .line 259
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$7;->this$0:Lcom/foobnix/ui2/fragment/OpdsFragment2;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->url:Ljava/lang/String;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 260
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$7;->this$0:Lcom/foobnix/ui2/fragment/OpdsFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    new-instance v1, Lcom/foobnix/ui2/fragment/OpdsFragment2$7$1;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2$7$1;-><init>(Lcom/foobnix/ui2/fragment/OpdsFragment2$7;)V

    .line 266
    iget-object v2, p1, Lcom/foobnix/opds/Entry;->homeUrl:Ljava/lang/String;

    invoke-static {v2}, Lcom/foobnix/opds/SamlibOPDS;->isSamlibUrl(Ljava/lang/String;)Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    .line 260
    invoke-static {v0, v1, p1, v2}, Lcom/foobnix/pdf/info/widget/AddCatalogDialog;->showDialog(Landroid/app/Activity;Ljava/lang/Runnable;Lcom/foobnix/opds/Entry;Z)V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public bridge synthetic onResultRecive(Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 256
    check-cast p1, Lcom/foobnix/opds/Entry;

    invoke-virtual {p0, p1}, Lcom/foobnix/ui2/fragment/OpdsFragment2$7;->onResultRecive(Lcom/foobnix/opds/Entry;)Z

    move-result p1

    return p1
.end method
