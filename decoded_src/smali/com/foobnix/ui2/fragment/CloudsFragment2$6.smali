.class Lcom/foobnix/ui2/fragment/CloudsFragment2$6;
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

    .line 187
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/CloudsFragment2$6;->this$0:Lcom/foobnix/ui2/fragment/CloudsFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 191
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object p1

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/Clouds;->isOneDrive()Z

    move-result p1

    .line 193
    invoke-static {}, Lcom/foobnix/pdf/info/Clouds;->get()Lcom/foobnix/pdf/info/Clouds;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/CloudsFragment2$6;->this$0:Lcom/foobnix/ui2/fragment/CloudsFragment2;

    invoke-virtual {v1}, Lcom/foobnix/ui2/fragment/CloudsFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    new-instance v2, Lcom/foobnix/ui2/fragment/CloudsFragment2$6$1;

    invoke-direct {v2, p0, p1}, Lcom/foobnix/ui2/fragment/CloudsFragment2$6$1;-><init>(Lcom/foobnix/ui2/fragment/CloudsFragment2$6;Z)V

    invoke-virtual {v0, v1, v2}, Lcom/foobnix/pdf/info/Clouds;->loginToOneDrive(Landroid/app/Activity;Ljava/lang/Runnable;)V

    return-void
.end method
