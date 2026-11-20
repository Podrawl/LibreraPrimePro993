.class Lcom/foobnix/ui2/fragment/CloudsFragment2$2;
.super Ljava/lang/Object;
.source "CloudsFragment2.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/CloudsFragment2;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/CloudsFragment2;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/CloudsFragment2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 95
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/CloudsFragment2$2;->this$0:Lcom/foobnix/ui2/fragment/CloudsFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 99
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/CloudsFragment2$2;->this$0:Lcom/foobnix/ui2/fragment/CloudsFragment2;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/CloudsFragment2;->MyProgressBar:Lcom/foobnix/pdf/info/view/MyProgressBar;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/foobnix/pdf/info/view/MyProgressBar;->setVisibility(I)V

    .line 101
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/CloudsFragment2$2;->this$0:Lcom/foobnix/ui2/fragment/CloudsFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/CloudsFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Lcom/foobnix/work/SyncDropboxWorker;->run(Landroid/content/Context;)V

    return-void
.end method
