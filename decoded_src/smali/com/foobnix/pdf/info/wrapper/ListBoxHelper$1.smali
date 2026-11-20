.class Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$1;
.super Ljava/lang/Object;
.source "ListBoxHelper.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/wrapper/ListBoxHelper;->showAddDialog(Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/util/List;Ljava/util/List;Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;Ljava/lang/String;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$allData:Ljava/util/List;

.field final synthetic val$bookmarksAdapter:Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;

.field final synthetic val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

.field final synthetic val$editText:Landroid/widget/EditText;

.field final synthetic val$isFloat:Landroid/widget/CheckBox;

.field final synthetic val$objects:Ljava/util/List;

.field final synthetic val$onRefresh:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/widget/EditText;Lcom/foobnix/pdf/info/wrapper/DocumentController;Landroid/widget/CheckBox;Ljava/util/List;Ljava/util/List;Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 52
    iput-object p1, p0, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$1;->val$editText:Landroid/widget/EditText;

    iput-object p2, p0, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$1;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iput-object p3, p0, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$1;->val$isFloat:Landroid/widget/CheckBox;

    iput-object p4, p0, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$1;->val$objects:Ljava/util/List;

    iput-object p5, p0, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$1;->val$allData:Ljava/util/List;

    iput-object p6, p0, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$1;->val$bookmarksAdapter:Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;

    iput-object p7, p0, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$1;->val$onRefresh:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 55
    :try_start_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$1;->val$editText:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 56
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    const-string v0, ""

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    .line 57
    new-instance p2, Lcom/foobnix/model/AppBookmark;

    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$1;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentBook()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$1;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    .line 59
    invoke-virtual {v1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getPercentage()F

    move-result v1

    invoke-direct {p2, v0, p1, v1}, Lcom/foobnix/model/AppBookmark;-><init>(Ljava/lang/String;Ljava/lang/String;F)V

    .line 60
    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$1;->val$isFloat:Landroid/widget/CheckBox;

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    iput-boolean p1, p2, Lcom/foobnix/model/AppBookmark;->isF:Z

    .line 61
    invoke-static {}, Lcom/foobnix/pdf/info/BookmarksData;->get()Lcom/foobnix/pdf/info/BookmarksData;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/foobnix/pdf/info/BookmarksData;->add(Lcom/foobnix/model/AppBookmark;)V

    .line 62
    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$1;->val$objects:Ljava/util/List;

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    .line 63
    invoke-interface {p1, v0, p2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 64
    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$1;->val$allData:Ljava/util/List;

    invoke-interface {p1, v0, p2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 67
    :cond_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$1;->val$bookmarksAdapter:Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;->notifyDataSetChanged()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 73
    :catch_0
    :cond_1
    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$1;->val$editText:Landroid/widget/EditText;

    invoke-static {p1}, Lcom/foobnix/android/utils/Keyboards;->close(Landroid/view/View;)V

    .line 74
    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$1;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object p1

    invoke-static {p1}, Lcom/foobnix/android/utils/Keyboards;->hideNavigation(Landroid/app/Activity;)V

    .line 76
    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$1;->val$onRefresh:Ljava/lang/Runnable;

    if-eqz p1, :cond_2

    .line 77
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_2
    return-void
.end method
