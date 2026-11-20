.class Lcom/foobnix/pdf/info/view/DragingDialogs$31$2$1;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$31$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$contentList:Landroid/widget/ListView;

.field final synthetic val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

.field final synthetic val$onClickContent:Lcom/foobnix/pdf/info/view/ItemClickListenerWithReference;

.field final synthetic val$outline:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$31$2;Ljava/util/List;Landroid/widget/ListView;Lcom/foobnix/pdf/info/wrapper/DocumentController;Lcom/foobnix/pdf/info/view/ItemClickListenerWithReference;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3058
    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$31$2$1;->val$outline:Ljava/util/List;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$31$2$1;->val$contentList:Landroid/widget/ListView;

    iput-object p4, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$31$2$1;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iput-object p5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$31$2$1;->val$onClickContent:Lcom/foobnix/pdf/info/view/ItemClickListenerWithReference;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 3060
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$31$2$1;->val$outline:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 3061
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$31$2$1;->val$contentList:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->clearChoices()V

    .line 3062
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$31$2$1;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-static {v0}, Lcom/foobnix/pdf/info/OutlineHelper;->getCurrentChapter(Lcom/foobnix/pdf/info/wrapper/DocumentController;)Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;

    move-result-object v0

    .line 3064
    new-instance v1, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;

    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$31$2$1;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v2}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v2

    iget-object v3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$31$2$1;->val$outline:Ljava/util/List;

    iget-object v4, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$31$2$1;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    .line 3067
    invoke-virtual {v4}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getPageCount()I

    move-result v4

    invoke-direct {v1, v2, v3, v0, v4}, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;-><init>(Landroid/content/Context;Ljava/util/List;Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;I)V

    .line 3068
    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$31$2$1;->val$contentList:Landroid/widget/ListView;

    invoke-virtual {v2, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 3069
    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$31$2$1;->val$contentList:Landroid/widget/ListView;

    iget-object v3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$31$2$1;->val$onClickContent:Lcom/foobnix/pdf/info/view/ItemClickListenerWithReference;

    invoke-virtual {v2, v3}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 3070
    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$31$2$1;->val$contentList:Landroid/widget/ListView;

    invoke-virtual {v1, v0}, Lcom/foobnix/pdf/info/presentation/OutlineAdapter;->getItemPosition(Lcom/foobnix/pdf/info/model/OutlineLinkWrapper;)I

    move-result v0

    add-int/lit8 v0, v0, -0x3

    invoke-virtual {v2, v0}, Landroid/widget/ListView;->setSelection(I)V

    :cond_0
    return-void
.end method
