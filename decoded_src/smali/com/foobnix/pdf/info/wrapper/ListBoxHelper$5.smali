.class Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$5;
.super Ljava/lang/Object;
.source "ListBoxHelper.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/wrapper/ListBoxHelper;->showEditDeleteDialog(Lcom/foobnix/model/AppBookmark;Lcom/foobnix/pdf/info/wrapper/DocumentController;Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;Ljava/util/List;Ljava/util/List;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$allData:Ljava/util/List;

.field final synthetic val$bookmark:Lcom/foobnix/model/AppBookmark;

.field final synthetic val$bookmarksAdapter:Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;

.field final synthetic val$editText:Landroid/widget/EditText;

.field final synthetic val$objects:Ljava/util/List;

.field final synthetic val$onRefresh:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/widget/EditText;Lcom/foobnix/model/AppBookmark;Ljava/util/List;Ljava/util/List;Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 158
    iput-object p1, p0, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$5;->val$editText:Landroid/widget/EditText;

    iput-object p2, p0, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$5;->val$bookmark:Lcom/foobnix/model/AppBookmark;

    iput-object p3, p0, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$5;->val$objects:Ljava/util/List;

    iput-object p4, p0, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$5;->val$allData:Ljava/util/List;

    iput-object p5, p0, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$5;->val$bookmarksAdapter:Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;

    iput-object p6, p0, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$5;->val$onRefresh:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 160
    iget-object p2, p0, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$5;->val$editText:Landroid/widget/EditText;

    invoke-static {p2}, Lcom/foobnix/android/utils/Keyboards;->close(Landroid/view/View;)V

    .line 161
    invoke-static {}, Lcom/foobnix/pdf/info/BookmarksData;->get()Lcom/foobnix/pdf/info/BookmarksData;

    move-result-object p2

    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$5;->val$bookmark:Lcom/foobnix/model/AppBookmark;

    invoke-virtual {p2, v0}, Lcom/foobnix/pdf/info/BookmarksData;->remove(Lcom/foobnix/model/AppBookmark;)V

    .line 162
    iget-object p2, p0, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$5;->val$objects:Ljava/util/List;

    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$5;->val$bookmark:Lcom/foobnix/model/AppBookmark;

    invoke-interface {p2, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 163
    iget-object p2, p0, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$5;->val$allData:Ljava/util/List;

    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$5;->val$bookmark:Lcom/foobnix/model/AppBookmark;

    invoke-interface {p2, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 164
    iget-object p2, p0, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$5;->val$bookmarksAdapter:Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;

    invoke-virtual {p2}, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;->notifyDataSetChanged()V

    .line 166
    iget-object p2, p0, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$5;->val$onRefresh:Ljava/lang/Runnable;

    if-eqz p2, :cond_0

    .line 167
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    .line 170
    :cond_0
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
