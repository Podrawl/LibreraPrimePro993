.class Lcom/foobnix/pdf/info/view/DragingDialogs$25;
.super Lcom/foobnix/pdf/info/view/DragingPopup;
.source "DragingDialogs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs;->recentBooksOld(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;


# direct methods
.method constructor <init>(ILandroid/widget/FrameLayout;IILcom/foobnix/pdf/info/wrapper/DocumentController;)V
    .locals 0

    .line 2709
    iput-object p5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$25;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/foobnix/pdf/info/view/DragingPopup;-><init>(ILandroid/widget/FrameLayout;II)V

    return-void
.end method


# virtual methods
.method public getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
    .locals 5

    .line 2711
    new-instance p1, Landroidx/recyclerview/widget/RecyclerView;

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$25;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-direct {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;-><init>(Landroid/content/Context;)V

    .line 2712
    new-instance v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter;

    invoke-direct {v0}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;-><init>()V

    .line 2713
    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;

    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$25;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v2}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v2

    invoke-direct {v1, v2}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    .line 2714
    invoke-virtual {p1, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    const/4 v1, 0x0

    .line 2715
    invoke-virtual {v0, v1}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->setAdapterType(I)V

    .line 2716
    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    const/4 v2, 0x1

    .line 2717
    iput v2, v0, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->tempValue2:I

    .line 2719
    invoke-static {}, Lcom/foobnix/model/AppData;->get()Lcom/foobnix/model/AppData;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/foobnix/model/AppData;->getAllRecent(Z)Ljava/util/List;

    move-result-object v2

    .line 2720
    new-instance v3, Lcom/foobnix/dao2/FileMeta;

    invoke-direct {v3}, Lcom/foobnix/dao2/FileMeta;-><init>()V

    const/4 v4, 0x4

    .line 2721
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/foobnix/dao2/FileMeta;->setCusType(Ljava/lang/Integer;)V

    .line 2722
    invoke-interface {v2, v1, v3}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 2724
    invoke-virtual {v0}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->getItemsList()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 2725
    invoke-virtual {v0}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->getItemsList()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 2726
    invoke-virtual {v0}, Lcom/foobnix/ui2/adapter/FileMetaAdapter;->notifyDataSetChanged()V

    .line 2728
    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$25;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v1

    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$25;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    new-instance v3, Lcom/foobnix/pdf/info/view/DragingDialogs$25$1;

    invoke-direct {v3, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$25$1;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$25;)V

    invoke-static {v1, v0, v2, v3}, Lcom/foobnix/ui2/adapter/DefaultListeners;->bindAdapter(Landroid/app/Activity;Lcom/foobnix/ui2/adapter/FileMetaAdapter;Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;)V

    return-object p1
.end method
