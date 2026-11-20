.class Lcom/foobnix/pdf/info/view/DragingDialogs$23;
.super Lcom/foobnix/pdf/info/view/DragingPopup;
.source "DragingDialogs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs;->dialogEditColors(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;Lcom/foobnix/pdf/info/view/DrawView;ZLjava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$anchor:Landroid/widget/FrameLayout;

.field final synthetic val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

.field final synthetic val$drawView:Lcom/foobnix/pdf/info/view/DrawView;

.field final synthetic val$onClose:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(ILandroid/widget/FrameLayout;IILcom/foobnix/pdf/info/view/DrawView;Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;Landroid/widget/FrameLayout;)V
    .locals 0

    .line 2514
    iput-object p5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$23;->val$drawView:Lcom/foobnix/pdf/info/view/DrawView;

    iput-object p6, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$23;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iput-object p7, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$23;->val$onClose:Ljava/lang/Runnable;

    iput-object p8, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$23;->val$anchor:Landroid/widget/FrameLayout;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/foobnix/pdf/info/view/DragingPopup;-><init>(ILandroid/widget/FrameLayout;II)V

    return-void
.end method


# virtual methods
.method public closeDialog()V
    .locals 4

    .line 2516
    invoke-super {p0}, Lcom/foobnix/pdf/info/view/DragingPopup;->closeDialog()V

    .line 2517
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    sget v1, Lcom/foobnix/model/AppState;->EDIT_NONE:I

    iput v1, v0, Lcom/foobnix/model/AppState;->editWith:I

    .line 2518
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    const-string v1, ""

    iput-object v1, v0, Lcom/foobnix/model/AppState;->annotationDrawColor:Ljava/lang/String;

    .line 2519
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$23;->val$drawView:Lcom/foobnix/pdf/info/view/DrawView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/view/DrawView;->setVisibility(I)V

    .line 2520
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$23;->val$drawView:Lcom/foobnix/pdf/info/view/DrawView;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/DrawView;->clear()V

    .line 2521
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$23;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iget-object v0, v0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$23;->val$onClose:Ljava/lang/Runnable;

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
    .locals 5

    .line 2525
    sget v0, Lcom/foobnix/pdf/info/R$layout;->edit_panel:I

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 2526
    sget v1, Lcom/foobnix/pdf/info/R$id;->gridColors:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/GridView;

    .line 2528
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget v3, v3, Lcom/foobnix/model/AppState;->editWith:I

    sget v4, Lcom/foobnix/model/AppState;->EDIT_DELETE:I

    if-ne v3, v4, :cond_0

    .line 2529
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    sget-object v4, Lcom/foobnix/model/AppState;->COLORS:Ljava/util/List;

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iput-object v2, v3, Lcom/foobnix/model/AppState;->annotationDrawColor:Ljava/lang/String;

    .line 2532
    :cond_0
    new-instance v2, Lcom/foobnix/pdf/info/view/DragingDialogs$23$1;

    sget-object v3, Lcom/foobnix/model/AppState;->COLORS:Ljava/util/List;

    invoke-direct {v2, p0, v3, p1}, Lcom/foobnix/pdf/info/view/DragingDialogs$23$1;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$23;Ljava/util/List;Landroid/view/LayoutInflater;)V

    .line 2622
    invoke-virtual {v1, v2}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 2623
    new-instance p1, Lcom/foobnix/pdf/info/view/DragingDialogs$23$2;

    invoke-direct {p1, p0, v2}, Lcom/foobnix/pdf/info/view/DragingDialogs$23$2;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$23;Lcom/foobnix/android/utils/BaseItemAdapter;)V

    invoke-virtual {v1, p1}, Landroid/widget/GridView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    return-object v0
.end method
