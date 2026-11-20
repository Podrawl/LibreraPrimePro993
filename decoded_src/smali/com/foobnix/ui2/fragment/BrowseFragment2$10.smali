.class Lcom/foobnix/ui2/fragment/BrowseFragment2$10;
.super Ljava/lang/Object;
.source "BrowseFragment2.java"

# interfaces
.implements Lcom/foobnix/android/utils/ResultResponse;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/BrowseFragment2;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/foobnix/android/utils/ResultResponse<",
        "Lcom/foobnix/dao2/FileMeta;",
        ">;"
    }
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

    .line 610
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$10;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResultRecive(Lcom/foobnix/dao2/FileMeta;)Z
    .locals 5

    .line 613
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$10;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v0

    instance-of v0, v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 614
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$10;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/LinearLayoutManager;->findFirstVisibleItemPosition()I

    move-result v0

    .line 615
    iget-object v2, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$10;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    iget-object v2, v2, Lcom/foobnix/ui2/fragment/BrowseFragment2;->rememberPos:Ljava/util/Map;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-object v3, v3, Lcom/foobnix/model/AppState;->displayPath:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 616
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-object v2, v2, Lcom/foobnix/model/AppState;->displayPath:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v2, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v2, "rememberPos LinearLayoutManager"

    invoke-static {v2, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    goto :goto_0

    .line 617
    :cond_0
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$10;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v0

    instance-of v0, v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;

    if-eqz v0, :cond_1

    .line 618
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$10;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 619
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroidx/recyclerview/widget/StaggeredGridLayoutManager;->findFirstVisibleItemPositions([I)[I

    move-result-object v0

    aget v0, v0, v1

    .line 621
    iget-object v2, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$10;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    iget-object v2, v2, Lcom/foobnix/ui2/fragment/BrowseFragment2;->rememberPos:Ljava/util/Map;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-object v3, v3, Lcom/foobnix/model/AppState;->displayPath:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 622
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-object v2, v2, Lcom/foobnix/model/AppState;->displayPath:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v2, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v2, "rememberPos StaggeredGridLayoutManager"

    invoke-static {v2, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 625
    :cond_1
    :goto_0
    invoke-virtual {p1}, Lcom/foobnix/dao2/FileMeta;->getCusType()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Lcom/foobnix/dao2/FileMeta;->getCusType()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v2, 0x3

    if-ne v0, v2, :cond_2

    .line 626
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$10;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-virtual {p1}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->displayAnyPath(Ljava/lang/String;)V

    .line 627
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$10;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-static {p1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->-$$Nest$fgetfragmentType(Lcom/foobnix/ui2/fragment/BrowseFragment2;)I

    move-result p1

    sget v0, Lcom/foobnix/ui2/fragment/BrowseFragment2;->TYPE_SELECT_FOLDER:I

    if-ne p1, v0, :cond_5

    .line 628
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$10;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-static {p1}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->-$$Nest$fgeteditPath(Lcom/foobnix/ui2/fragment/BrowseFragment2;)Landroid/widget/EditText;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$10;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-static {v0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->-$$Nest$fgetfragmentText(Lcom/foobnix/ui2/fragment/BrowseFragment2;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 631
    :cond_2
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$10;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-static {v0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->-$$Nest$fgetfragmentType(Lcom/foobnix/ui2/fragment/BrowseFragment2;)I

    move-result v0

    sget v2, Lcom/foobnix/ui2/fragment/BrowseFragment2;->TYPE_DEFAULT:I

    if-ne v0, v2, :cond_3

    .line 632
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$10;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/ui2/adapter/DefaultListeners;->getOnItemClickListener(Landroid/app/Activity;)Lcom/foobnix/android/utils/ResultResponse;

    move-result-object v0

    .line 633
    invoke-interface {v0, p1}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    goto :goto_1

    .line 634
    :cond_3
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$10;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-static {v0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->-$$Nest$fgetfragmentType(Lcom/foobnix/ui2/fragment/BrowseFragment2;)I

    move-result v0

    sget v2, Lcom/foobnix/ui2/fragment/BrowseFragment2;->TYPE_SELECT_FILE:I

    if-ne v0, v2, :cond_4

    .line 635
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$10;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-static {v0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->-$$Nest$fgeteditPath(Lcom/foobnix/ui2/fragment/BrowseFragment2;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {p1}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/foobnix/pdf/info/ExtUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 636
    :cond_4
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$10;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-static {v0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->-$$Nest$fgetfragmentType(Lcom/foobnix/ui2/fragment/BrowseFragment2;)I

    move-result v0

    sget v2, Lcom/foobnix/ui2/fragment/BrowseFragment2;->TYPE_SELECT_FILE_OR_FOLDER:I

    if-ne v0, v2, :cond_5

    .line 637
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/BrowseFragment2$10;->this$0:Lcom/foobnix/ui2/fragment/BrowseFragment2;

    invoke-static {v0}, Lcom/foobnix/ui2/fragment/BrowseFragment2;->-$$Nest$fgeteditPath(Lcom/foobnix/ui2/fragment/BrowseFragment2;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {p1}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :cond_5
    :goto_1
    return v1
.end method

.method public bridge synthetic onResultRecive(Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 610
    check-cast p1, Lcom/foobnix/dao2/FileMeta;

    invoke-virtual {p0, p1}, Lcom/foobnix/ui2/fragment/BrowseFragment2$10;->onResultRecive(Lcom/foobnix/dao2/FileMeta;)Z

    move-result p1

    return p1
.end method
