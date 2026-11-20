.class Lcom/foobnix/pdf/info/view/DragingDialogs$39$5$1;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$39$5;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$39$5;

.field final synthetic val$code:Ljava/lang/String;

.field final synthetic val$titleLang:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$39$5;Ljava/lang/String;Ljava/lang/String;)V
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

    .line 4765
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$5$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$39$5;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$5$1;->val$code:Ljava/lang/String;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$5$1;->val$titleLang:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 2

    .line 4767
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$5$1;->val$code:Ljava/lang/String;

    iput-object v0, p1, Lcom/foobnix/model/AppSP;->hypenLang:Ljava/lang/String;

    .line 4768
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$5$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$39$5;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$39$5;->val$hypenLang:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$5$1;->val$titleLang:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 4769
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$5$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$39$5;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$39$5;->val$hypenLang:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 4770
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$5$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$39$5;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$5;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$39;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$39;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentBook()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/foobnix/ui2/AppDB;->load(Ljava/lang/String;)Lcom/foobnix/dao2/FileMeta;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 4772
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$5$1;->val$code:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/foobnix/dao2/FileMeta;->setLang(Ljava/lang/String;)V

    .line 4773
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/foobnix/ui2/AppDB;->update(Lcom/foobnix/dao2/FileMeta;)V

    .line 4775
    :cond_0
    invoke-virtual {p1}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lorg/ebookdroid/common/settings/books/SharedBooks;->load(Ljava/lang/String;)Lcom/foobnix/model/AppBook;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 4777
    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$5$1;->val$code:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/foobnix/dao2/FileMeta;->setLang(Ljava/lang/String;)V

    .line 4778
    invoke-static {v0}, Lorg/ebookdroid/common/settings/books/SharedBooks;->save(Lcom/foobnix/model/AppBook;)V

    .line 4780
    :cond_1
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-boolean p1, p1, Lcom/foobnix/model/AppState;->isDefaultHyphenLanguage:Z

    if-eqz p1, :cond_2

    .line 4781
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$5$1;->val$code:Ljava/lang/String;

    iput-object v0, p1, Lcom/foobnix/model/AppState;->defaultHyphenLanguageCode:Ljava/lang/String;

    :cond_2
    const/4 p1, 0x0

    return p1
.end method
