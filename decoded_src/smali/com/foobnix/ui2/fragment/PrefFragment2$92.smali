.class Lcom/foobnix/ui2/fragment/PrefFragment2$92;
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

.field final synthetic val$profile:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/PrefFragment2;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2657
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$92;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$92;->val$profile:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 2660
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$92;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/PrefFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$92;->val$profile:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/foobnix/model/AppProfile;->saveCurrent(Landroid/content/Context;Ljava/lang/String;)V

    .line 2661
    invoke-static {}, Lcom/foobnix/pdf/info/widget/RecentUpates;->updateAll()V

    .line 2662
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$92;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/PrefFragment2;->onTheme()V

    return-void
.end method
