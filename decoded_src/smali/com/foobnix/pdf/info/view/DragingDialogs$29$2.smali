.class Lcom/foobnix/pdf/info/view/DragingDialogs$29$2;
.super Lcom/foobnix/pdf/info/view/SmallTextWatcher;
.source "DragingDialogs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$29;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$29;

.field final synthetic val$cleanBookmarkSearch:Landroid/widget/ImageView;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$29;Landroid/widget/ImageView;)V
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

    .line 2820
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29$2;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$29;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29$2;->val$cleanBookmarkSearch:Landroid/widget/ImageView;

    invoke-direct {p0}, Lcom/foobnix/pdf/info/view/SmallTextWatcher;-><init>()V

    return-void
.end method

.method static synthetic lambda$onTextChanged$0(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lcom/foobnix/model/AppBookmark;)V
    .locals 1

    .line 2834
    invoke-virtual {p3}, Lcom/foobnix/model/AppBookmark;->getText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 2835
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 2836
    invoke-interface {p2, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method


# virtual methods
.method public onTextChanged(Ljava/lang/String;)V
    .locals 4

    .line 2823
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    .line 2824
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2825
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29$2;->val$cleanBookmarkSearch:Landroid/widget/ImageView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 2826
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29$2;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$29;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->val$objects:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 2827
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29$2;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$29;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->val$objects:Ljava/util/List;

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29$2;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$29;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->val$allData:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_0

    .line 2829
    :cond_0
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29$2;->val$cleanBookmarkSearch:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 2830
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2831
    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29$2;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$29;

    iget-object v1, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    sget v2, Lcom/foobnix/pdf/info/R$string;->fast_bookmark:I

    invoke-virtual {v1, v2}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    .line 2833
    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29$2;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$29;

    iget-object v2, v2, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->val$allData:Ljava/util/List;

    new-instance v3, Lcom/foobnix/pdf/info/view/DragingDialogs$29$2$$ExternalSyntheticLambda0;

    invoke-direct {v3, v1, p1, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$29$2$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    invoke-interface {v2, v3}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 2839
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29$2;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$29;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->val$objects:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 2840
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29$2;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$29;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->val$objects:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 2843
    :goto_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29$2;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$29;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->val$bookmarksAdapter:Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;->notifyDataSetChanged()V

    return-void
.end method
