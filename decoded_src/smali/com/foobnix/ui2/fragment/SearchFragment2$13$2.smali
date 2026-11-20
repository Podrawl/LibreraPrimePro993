.class Lcom/foobnix/ui2/fragment/SearchFragment2$13$2;
.super Ljava/lang/Object;
.source "SearchFragment2.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/SearchFragment2$13;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/SearchFragment2$13;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/SearchFragment2$13;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 466
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$13$2;->this$1:Lcom/foobnix/ui2/fragment/SearchFragment2$13;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 469
    invoke-static {}, Lcom/foobnix/pdf/info/Prefs;->get()Lcom/foobnix/pdf/info/Prefs;

    move-result-object v0

    .line 470
    invoke-static {}, Lcom/foobnix/model/AppProfile;->getCurrent()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/foobnix/pdf/info/Prefs;->remove(Ljava/lang/String;I)V

    .line 471
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$13$2;->this$1:Lcom/foobnix/ui2/fragment/SearchFragment2$13;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/SearchFragment2$13;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/SearchFragment2;->layoutError:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 472
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$13$2;->this$1:Lcom/foobnix/ui2/fragment/SearchFragment2$13;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/SearchFragment2$13;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/SearchFragment2;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    .line 473
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$13$2;->this$1:Lcom/foobnix/ui2/fragment/SearchFragment2$13;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/SearchFragment2$13;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    invoke-static {v0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->-$$Nest$mseachAll(Lcom/foobnix/ui2/fragment/SearchFragment2;)V

    .line 474
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$13$2;->this$1:Lcom/foobnix/ui2/fragment/SearchFragment2$13;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/SearchFragment2$13;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Lcom/foobnix/ui2/AdsFragmentActivity;

    invoke-virtual {v0}, Lcom/foobnix/ui2/AdsFragmentActivity;->showInterstitialNoFinish()V

    return-void
.end method
