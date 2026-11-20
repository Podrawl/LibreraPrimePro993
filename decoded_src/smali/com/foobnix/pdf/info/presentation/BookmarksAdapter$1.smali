.class Lcom/foobnix/pdf/info/presentation/BookmarksAdapter$1;
.super Ljava/lang/Object;
.source "BookmarksAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;

.field final synthetic val$bookmark:Lcom/foobnix/model/AppBookmark;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;Lcom/foobnix/model/AppBookmark;)V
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

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 100
    iput-object p1, p0, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter$1;->this$0:Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;

    iput-object p2, p0, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter$1;->val$bookmark:Lcom/foobnix/model/AppBookmark;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 102
    iget-object p1, p0, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter$1;->val$bookmark:Lcom/foobnix/model/AppBookmark;

    iget-boolean p1, p1, Lcom/foobnix/model/AppBookmark;->isF:Z

    if-eqz p1, :cond_0

    .line 103
    iget-object p1, p0, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter$1;->this$0:Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;

    invoke-static {p1}, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;->-$$Nest$fgetcontroller(Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;)Lcom/foobnix/pdf/info/wrapper/DocumentController;

    move-result-object p1

    const/4 v0, 0x0

    iput-object v0, p1, Lcom/foobnix/pdf/info/wrapper/DocumentController;->floatingBookmark:Lcom/foobnix/model/AppBookmark;

    .line 106
    :cond_0
    invoke-static {}, Lcom/foobnix/pdf/info/BookmarksData;->get()Lcom/foobnix/pdf/info/BookmarksData;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter$1;->val$bookmark:Lcom/foobnix/model/AppBookmark;

    invoke-virtual {p1, v0}, Lcom/foobnix/pdf/info/BookmarksData;->remove(Lcom/foobnix/model/AppBookmark;)V

    .line 108
    iget-object p1, p0, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter$1;->this$0:Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;

    invoke-static {p1}, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;->-$$Nest$fgetobjects(Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;)Ljava/util/List;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter$1;->val$bookmark:Lcom/foobnix/model/AppBookmark;

    invoke-interface {p1, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 109
    iget-object p1, p0, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter$1;->this$0:Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;

    invoke-static {p1}, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;->-$$Nest$fgetallData(Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;)Ljava/util/List;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter$1;->val$bookmark:Lcom/foobnix/model/AppBookmark;

    invoke-interface {p1, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 110
    iget-object p1, p0, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter$1;->this$0:Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;->notifyDataSetChanged()V

    .line 112
    iget-object p1, p0, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter$1;->this$0:Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;

    invoke-static {p1}, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;->-$$Nest$fgetonRefresh(Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;)Ljava/lang/Runnable;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 113
    iget-object p1, p0, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter$1;->this$0:Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;

    invoke-static {p1}, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;->-$$Nest$fgetonRefresh(Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;)Ljava/lang/Runnable;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_1
    return-void
.end method
