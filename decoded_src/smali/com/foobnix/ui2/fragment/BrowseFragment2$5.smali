.class Lcom/foobnix/ui2/fragment/BrowseFragment2$5;
.super Ljava/lang/Object;
.source "BrowseFragment2.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/BrowseFragment2;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/BrowseFragment2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 257
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$5;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 2

    .line 260
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isVisibleSorting:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    iput-boolean v0, p1, Lcom/foobnix/model/AppState;->isVisibleSorting:Z

    .line 261
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$5;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-static {p1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->-$$Nest$fgetsortOrder(Lcom/foobnix/ui2/fragment/BrowseFragment2;)Landroid/widget/ImageView;

    move-result-object p1

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isVisibleSorting:Z

    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->visibleIf(Z)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    return v1
.end method
