.class Lcom/foobnix/ui2/fragment/PrefFragment2$22;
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

    .line 793
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$22;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 796
    new-instance p1, Lcom/foobnix/pdf/info/view/KeyCodeDialog;

    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$22;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/PrefFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$22;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    iget-object v1, v1, Lcom/foobnix/ui2/fragment/PrefFragment2;->onCloseDialog:Ljava/lang/Runnable;

    invoke-direct {p1, v0, v1}, Lcom/foobnix/pdf/info/view/KeyCodeDialog;-><init>(Landroid/app/Activity;Ljava/lang/Runnable;)V

    return-void
.end method
