.class Lcom/foobnix/pdf/info/view/DragingDialogs$26;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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
.method constructor <init>(Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/util/List;Ljava/util/List;Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2761
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$26;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$26;->val$objects:Ljava/util/List;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$26;->val$allData:Ljava/util/List;

    iput-object p4, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$26;->val$bookmarksAdapter:Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;

    iput-object p5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$26;->val$onRefeshUI:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6

    .line 2763
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$26;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$26;->val$objects:Ljava/util/List;

    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$26;->val$allData:Ljava/util/List;

    iget-object v3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$26;->val$bookmarksAdapter:Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;

    const-string v4, ""

    iget-object v5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$26;->val$onRefeshUI:Ljava/lang/Runnable;

    invoke-static/range {v0 .. v5}, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper;->showAddDialog(Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/util/List;Ljava/util/List;Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method
