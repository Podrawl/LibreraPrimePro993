.class Lcom/foobnix/ui2/fragment/OpdsFragment2$4;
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

    .line 214
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$4;->this$0:Lcom/foobnix/ui2/fragment/OpdsFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResultRecive(Lcom/foobnix/opds/Entry;)Z
    .locals 2

    .line 218
    iget-object p1, p1, Lcom/foobnix/opds/Entry;->links:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/foobnix/opds/Link;

    .line 219
    invoke-virtual {v0}, Lcom/foobnix/opds/Link;->isOpdsLink()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 220
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$4;->this$0:Lcom/foobnix/ui2/fragment/OpdsFragment2;

    invoke-virtual {p1, v0}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->onClickLink(Lcom/foobnix/opds/Link;)V

    :cond_1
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

    .line 214
    check-cast p1, Lcom/foobnix/opds/Entry;

    invoke-virtual {p0, p1}, Lcom/foobnix/ui2/fragment/OpdsFragment2$4;->onResultRecive(Lcom/foobnix/opds/Entry;)Z

    move-result p1

    return p1
.end method
