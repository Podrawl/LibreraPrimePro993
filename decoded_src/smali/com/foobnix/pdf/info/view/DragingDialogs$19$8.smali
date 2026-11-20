.class Lcom/foobnix/pdf/info/view/DragingDialogs$19$8;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$19;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

.field final synthetic val$editText:Landroid/widget/EditText;


# direct methods
.method public static synthetic $r8$lambda$SJ0fXPneieG0ZtuDtAsymHGluW0(Lcom/foobnix/pdf/info/view/DragingDialogs$19$8;Ljava/lang/String;Lcom/foobnix/dao2/FileMeta;Ljava/lang/String;Landroid/content/Intent;Lcom/foobnix/pdf/info/wrapper/DocumentController;Landroid/view/MenuItem;)Z
    .locals 0

    invoke-direct/range {p0 .. p6}, Lcom/foobnix/pdf/info/view/DragingDialogs$19$8;->lambda$onClick$0(Ljava/lang/String;Lcom/foobnix/dao2/FileMeta;Ljava/lang/String;Landroid/content/Intent;Lcom/foobnix/pdf/info/wrapper/DocumentController;Landroid/view/MenuItem;)Z

    move-result p0

    return p0
.end method

.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$19;Landroid/widget/EditText;)V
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

    .line 1906
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$8;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$8;->val$editText:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private synthetic lambda$onClick$0(Ljava/lang/String;Lcom/foobnix/dao2/FileMeta;Ljava/lang/String;Landroid/content/Intent;Lcom/foobnix/pdf/info/wrapper/DocumentController;Landroid/view/MenuItem;)Z
    .locals 1

    .line 1922
    const-string p6, "Format: "

    const-string v0, ""

    invoke-virtual {p1, p6, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 1923
    const-string p6, "Author"

    .line 1924
    invoke-virtual {p2}, Lcom/foobnix/dao2/FileMeta;->getAuthor()Ljava/lang/String;

    move-result-object v0

    .line 1923
    invoke-virtual {p1, p6, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 1925
    const-string p6, "Title"

    invoke-virtual {p2}, Lcom/foobnix/dao2/FileMeta;->getTitle()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p6, p2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 1926
    const-string p2, "Quote"

    invoke-virtual {p1, p2, p3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 1927
    const-string p2, "android.intent.extra.TEXT"

    invoke-virtual {p4, p2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1929
    invoke-virtual {p5}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object p1

    sget p2, Lcom/foobnix/pdf/info/R$string;->share:I

    .line 1932
    invoke-virtual {p5, p2}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object p2

    .line 1930
    invoke-static {p4, p2}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 1933
    invoke-virtual {p5}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->clearSelectedText()V

    .line 1934
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$8;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->closeDialog()V

    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 9

    .line 1909
    new-instance v5, Landroid/content/Intent;

    const-string v0, "android.intent.action.SEND"

    invoke-direct {v5, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1910
    const-string v0, "text/plain"

    invoke-virtual {v5, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 1911
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$8;->val$editText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 1912
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$8;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getBookFileMeta()Lcom/foobnix/dao2/FileMeta;

    move-result-object v3

    const/4 v0, 0x3

    .line 1914
    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "Format: Quote"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "Format: \"Quote\"\n-- Author"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "Format: \"Quote\"\n-- Author\nTitle"

    aput-object v2, v0, v1

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 1918
    new-instance v7, Lcom/foobnix/pdf/info/view/MyPopupMenu;

    invoke-direct {v7, p1}, Lcom/foobnix/pdf/info/view/MyPopupMenu;-><init>(Landroid/view/View;)V

    .line 1919
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Ljava/lang/String;

    .line 1920
    invoke-virtual {v7}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(Ljava/lang/String;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v8

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$8;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    iget-object v6, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$8$$ExternalSyntheticLambda0;

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/foobnix/pdf/info/view/DragingDialogs$19$8$$ExternalSyntheticLambda0;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$19$8;Ljava/lang/String;Lcom/foobnix/dao2/FileMeta;Ljava/lang/String;Landroid/content/Intent;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V

    invoke-virtual {v8, v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    goto :goto_0

    .line 1938
    :cond_0
    invoke-virtual {v7}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->show()V

    return-void
.end method
