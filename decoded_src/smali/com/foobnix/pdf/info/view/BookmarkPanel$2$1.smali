.class Lcom/foobnix/pdf/info/view/BookmarkPanel$2$1;
.super Ljava/lang/Object;
.source "BookmarkPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/BookmarkPanel$2;->onLongClick(Landroid/view/View;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/BookmarkPanel$2;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/BookmarkPanel$2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 113
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/BookmarkPanel$2$1;->this$0:Lcom/foobnix/pdf/info/view/BookmarkPanel$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 117
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/BookmarkPanel$2$1;->this$0:Lcom/foobnix/pdf/info/view/BookmarkPanel$2;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/BookmarkPanel$2;->val$appBookmark:Lcom/foobnix/model/AppBookmark;

    iget-boolean v0, v0, Lcom/foobnix/model/AppBookmark;->isF:Z

    if-eqz v0, :cond_0

    .line 118
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/BookmarkPanel$2$1;->this$0:Lcom/foobnix/pdf/info/view/BookmarkPanel$2;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/BookmarkPanel$2;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->floatingBookmark:Lcom/foobnix/model/AppBookmark;

    .line 119
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/BookmarkPanel$2$1;->this$0:Lcom/foobnix/pdf/info/view/BookmarkPanel$2;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/BookmarkPanel$2;->val$onRefresh:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 121
    :cond_0
    invoke-static {}, Lcom/foobnix/pdf/info/BookmarksData;->get()Lcom/foobnix/pdf/info/BookmarksData;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/BookmarkPanel$2$1;->this$0:Lcom/foobnix/pdf/info/view/BookmarkPanel$2;

    iget-object v1, v1, Lcom/foobnix/pdf/info/view/BookmarkPanel$2;->val$appBookmark:Lcom/foobnix/model/AppBookmark;

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/BookmarksData;->remove(Lcom/foobnix/model/AppBookmark;)V

    .line 122
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/BookmarkPanel$2$1;->this$0:Lcom/foobnix/pdf/info/view/BookmarkPanel$2;

    iget-object v1, v0, Lcom/foobnix/pdf/info/view/BookmarkPanel$2;->val$pageshelper:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/BookmarkPanel$2$1;->this$0:Lcom/foobnix/pdf/info/view/BookmarkPanel$2;

    iget-object v2, v0, Lcom/foobnix/pdf/info/view/BookmarkPanel$2;->val$musicButtonPanel:Landroid/view/View;

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/BookmarkPanel$2$1;->this$0:Lcom/foobnix/pdf/info/view/BookmarkPanel$2;

    iget-object v3, v0, Lcom/foobnix/pdf/info/view/BookmarkPanel$2;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/BookmarkPanel$2$1;->this$0:Lcom/foobnix/pdf/info/view/BookmarkPanel$2;

    iget-object v4, v0, Lcom/foobnix/pdf/info/view/BookmarkPanel$2;->val$pagesBookmark:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/BookmarkPanel$2$1;->this$0:Lcom/foobnix/pdf/info/view/BookmarkPanel$2;

    iget-object v5, v0, Lcom/foobnix/pdf/info/view/BookmarkPanel$2;->val$quickBookmark:Ljava/lang/String;

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/BookmarkPanel$2$1;->this$0:Lcom/foobnix/pdf/info/view/BookmarkPanel$2;

    iget-object v6, v0, Lcom/foobnix/pdf/info/view/BookmarkPanel$2;->val$onRefresh:Ljava/lang/Runnable;

    invoke-static/range {v1 .. v6}, Lcom/foobnix/pdf/info/view/BookmarkPanel;->showPagesHelper(Landroid/widget/LinearLayout;Landroid/view/View;Lcom/foobnix/pdf/info/wrapper/DocumentController;Landroid/widget/ImageView;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method
