.class Lcom/foobnix/ui2/fragment/PrefFragment2$78;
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

    .line 2363
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$78;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 2366
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$78;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-static {p1}, Lcom/foobnix/ui2/fragment/PrefFragment2;->-$$Nest$mcloseLeftMenu(Lcom/foobnix/ui2/fragment/PrefFragment2;)V

    .line 2367
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$78;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/PrefFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    new-instance v0, Lcom/foobnix/ui2/fragment/PrefFragment2$78$1;

    invoke-direct {v0, p0}, Lcom/foobnix/ui2/fragment/PrefFragment2$78$1;-><init>(Lcom/foobnix/ui2/fragment/PrefFragment2$78;)V

    invoke-static {p1, v0}, Lcom/foobnix/pdf/info/view/Dialogs;->showLinksColorDialog(Landroid/app/Activity;Ljava/lang/Runnable;)V

    return-void
.end method
