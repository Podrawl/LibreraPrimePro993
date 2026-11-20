.class Lcom/foobnix/ui2/fragment/SearchFragment2$11;
.super Ljava/lang/Object;
.source "SearchFragment2.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/SearchFragment2;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/SearchFragment2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 432
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$11;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 435
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$11;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/SearchFragment2;->searchEditText:Landroid/widget/AutoCompleteTextView;

    invoke-static {v0}, Lcom/foobnix/android/utils/Keyboards;->close(Landroid/view/View;)V

    .line 436
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$11;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/SearchFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/android/utils/Keyboards;->hideNavigation(Landroid/app/Activity;)V

    return-void
.end method
