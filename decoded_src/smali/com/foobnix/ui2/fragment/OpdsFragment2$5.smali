.class Lcom/foobnix/ui2/fragment/OpdsFragment2$5;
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

    .line 229
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$5;->this$0:Lcom/foobnix/ui2/fragment/OpdsFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResultRecive(Lcom/foobnix/opds/Entry;)Z
    .locals 4

    .line 233
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$5;->this$0:Lcom/foobnix/ui2/fragment/OpdsFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$5;->this$0:Lcom/foobnix/ui2/fragment/OpdsFragment2;

    invoke-virtual {v2}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    sget v3, Lcom/foobnix/pdf/info/R$string;->do_you_want_to_delete_:I

    invoke-virtual {v2, v3}, Landroidx/fragment/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p1, Lcom/foobnix/opds/Entry;->title:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$5;->this$0:Lcom/foobnix/ui2/fragment/OpdsFragment2;

    sget v3, Lcom/foobnix/pdf/info/R$string;->delete:I

    invoke-virtual {v2, v3}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/foobnix/ui2/fragment/OpdsFragment2$5$1;

    invoke-direct {v3, p0, p1}, Lcom/foobnix/ui2/fragment/OpdsFragment2$5$1;-><init>(Lcom/foobnix/ui2/fragment/OpdsFragment2$5;Lcom/foobnix/opds/Entry;)V

    invoke-static {v0, v1, v2, v3}, Lcom/foobnix/pdf/info/view/AlertDialogs;->showDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    const/4 p1, 0x0

    return p1
.end method

.method public bridge synthetic onResultRecive(Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 229
    check-cast p1, Lcom/foobnix/opds/Entry;

    invoke-virtual {p0, p1}, Lcom/foobnix/ui2/fragment/OpdsFragment2$5;->onResultRecive(Lcom/foobnix/opds/Entry;)Z

    move-result p1

    return p1
.end method
