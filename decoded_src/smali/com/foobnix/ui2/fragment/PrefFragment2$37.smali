.class Lcom/foobnix/ui2/fragment/PrefFragment2$37;
.super Ljava/lang/Object;
.source "PrefFragment2.java"

# interfaces
.implements Ljava/lang/Runnable;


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

    .line 1311
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$37;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    const/4 v0, 0x0

    .line 1314
    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "timer ask"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 1315
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$37;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/PrefFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 1319
    :cond_0
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$37;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/PrefFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$37;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-virtual {v1}, Lcom/foobnix/ui2/fragment/PrefFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    sget v2, Lcom/foobnix/pdf/info/R$string;->you_need_to_update_the_library:I

    invoke-virtual {v1, v2}, Landroidx/fragment/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$37;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    sget v3, Lcom/foobnix/pdf/info/R$string;->ok:I

    .line 1320
    invoke-virtual {v2, v3}, Lcom/foobnix/ui2/fragment/PrefFragment2;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/foobnix/ui2/fragment/PrefFragment2$37$1;

    invoke-direct {v3, p0}, Lcom/foobnix/ui2/fragment/PrefFragment2$37$1;-><init>(Lcom/foobnix/ui2/fragment/PrefFragment2$37;)V

    const/4 v4, 0x0

    .line 1319
    invoke-static {v0, v1, v2, v3, v4}, Lcom/foobnix/pdf/info/view/AlertDialogs;->showDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    return-void
.end method
