.class Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$3;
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
.field final synthetic val$bookmark:Lcom/foobnix/model/AppBookmark;

.field final synthetic val$bookmarksAdapter:Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;

.field final synthetic val$editText:Landroid/widget/EditText;

.field final synthetic val$isFloat:Landroid/widget/CheckBox;

.field final synthetic val$onRefresh:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/widget/EditText;Lcom/foobnix/model/AppBookmark;Landroid/widget/CheckBox;Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 130
    iput-object p1, p0, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$3;->val$editText:Landroid/widget/EditText;

    iput-object p2, p0, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$3;->val$bookmark:Lcom/foobnix/model/AppBookmark;

    iput-object p3, p0, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$3;->val$isFloat:Landroid/widget/CheckBox;

    iput-object p4, p0, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$3;->val$bookmarksAdapter:Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;

    iput-object p5, p0, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$3;->val$onRefresh:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 133
    :try_start_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$3;->val$editText:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 134
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    const-string v0, ""

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_0

    .line 135
    iget-object p2, p0, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$3;->val$bookmark:Lcom/foobnix/model/AppBookmark;

    iput-object p1, p2, Lcom/foobnix/model/AppBookmark;->text:Ljava/lang/String;

    .line 137
    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$3;->val$bookmark:Lcom/foobnix/model/AppBookmark;

    iget-object p2, p0, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$3;->val$isFloat:Landroid/widget/CheckBox;

    invoke-virtual {p2}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p2

    iput-boolean p2, p1, Lcom/foobnix/model/AppBookmark;->isF:Z

    .line 138
    invoke-static {}, Lcom/foobnix/pdf/info/BookmarksData;->get()Lcom/foobnix/pdf/info/BookmarksData;

    move-result-object p1

    iget-object p2, p0, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$3;->val$bookmark:Lcom/foobnix/model/AppBookmark;

    invoke-virtual {p1, p2}, Lcom/foobnix/pdf/info/BookmarksData;->add(Lcom/foobnix/model/AppBookmark;)V

    .line 140
    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$3;->val$bookmarksAdapter:Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/presentation/BookmarksAdapter;->notifyDataSetChanged()V

    .line 141
    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$3;->val$editText:Landroid/widget/EditText;

    invoke-static {p1}, Lcom/foobnix/android/utils/Keyboards;->close(Landroid/view/View;)V

    .line 143
    iget-object p1, p0, Lcom/foobnix/pdf/info/wrapper/ListBoxHelper$3;->val$onRefresh:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 144
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method
