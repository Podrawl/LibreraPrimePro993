.class Lcom/foobnix/pdf/info/view/DragingDialogs$29$1;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

.field final synthetic val$searchBookmark:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$29;Landroid/widget/ImageView;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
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

    .line 2810
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$29;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29$1;->val$cleanBookmarkSearch:Landroid/widget/ImageView;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29$1;->val$searchBookmark:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 2812
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29$1;->val$cleanBookmarkSearch:Landroid/widget/ImageView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 2813
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29$1;->val$searchBookmark:Landroid/widget/EditText;

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2814
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$29;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->val$objects:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 2815
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$29;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->val$objects:Ljava/util/List;

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$29;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->val$allData:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 2816
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$29;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->val$bookmarksAdapter:Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;->notifyDataSetChanged()V

    return-void
.end method
