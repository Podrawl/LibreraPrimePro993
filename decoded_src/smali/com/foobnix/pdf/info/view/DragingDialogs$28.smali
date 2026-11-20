.class Lcom/foobnix/pdf/info/view/DragingDialogs$28;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs;->dialogShowBookmarks(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$allData:Ljava/util/List;

.field final synthetic val$bookmarksAdapter:Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;

.field final synthetic val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

.field final synthetic val$objects:Ljava/util/List;

.field final synthetic val$onRefeshUI:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Ljava/util/List;Lcom/foobnix/pdf/info/wrapper/DocumentController;Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;Ljava/util/List;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2788
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$28;->val$objects:Ljava/util/List;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$28;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$28;->val$bookmarksAdapter:Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;

    iput-object p4, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$28;->val$allData:Ljava/util/List;

    iput-object p5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$28;->val$onRefeshUI:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemLongClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)Z"
        }
    .end annotation

    .line 2794
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$28;->val$objects:Ljava/util/List;

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    move-object v0, p1

    check-cast v0, Lcom/foobnix/model/AppBookmark;

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$28;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$28;->val$bookmarksAdapter:Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;

    iget-object v3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$28;->val$objects:Ljava/util/List;

    iget-object v4, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$28;->val$allData:Ljava/util/List;

    iget-object v5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$28;->val$onRefeshUI:Ljava/lang/Runnable;

    invoke-static/range {v0 .. v5}, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper;->showEditDeleteDialog(Lcom/foobnix/model/AppBookmark;Lcom/foobnix/pdf/info/wrapper/DocumentController;Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;Ljava/util/List;Ljava/util/List;Ljava/lang/Runnable;)V

    const/4 p1, 0x1

    return p1
.end method
