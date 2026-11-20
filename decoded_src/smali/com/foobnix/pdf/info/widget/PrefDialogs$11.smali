.class Lcom/foobnix/pdf/info/widget/PrefDialogs$11;
.super Ljava/lang/Object;
.source "PrefDialogs.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/PrefDialogs;->imExDialog(Landroid/app/Activity;ILjava/lang/String;Lcom/foobnix/android/utils/ResultResponse;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$adapter:Lcom/foobnix/pdf/info/presentation/BrowserAdapter;

.field final synthetic val$list:Landroid/widget/ListView;

.field final synthetic val$pathText:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/widget/PrefDialogs;Lcom/foobnix/pdf/info/presentation/BrowserAdapter;Landroid/widget/TextView;Landroid/widget/ListView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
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

    .line 473
    iput-object p2, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$11;->val$adapter:Lcom/foobnix/pdf/info/presentation/BrowserAdapter;

    iput-object p3, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$11;->val$pathText:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$11;->val$list:Landroid/widget/ListView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 477
    new-instance p1, Ljava/io/File;

    iget-object p2, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$11;->val$adapter:Lcom/foobnix/pdf/info/presentation/BrowserAdapter;

    invoke-virtual {p2, p3}, Lcom/foobnix/pdf/info/presentation/BrowserAdapter;->getItem(I)Lcom/foobnix/dao2/FileMeta;

    move-result-object p2

    invoke-virtual {p2}, Lcom/foobnix/dao2/FileMeta;->getPath()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 478
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 479
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/foobnix/pdf/info/widget/PrefDialogs;->-$$Nest$sfputlastPaht(Ljava/lang/String;)V

    .line 480
    iget-object p2, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$11;->val$adapter:Lcom/foobnix/pdf/info/presentation/BrowserAdapter;

    invoke-virtual {p2, p1}, Lcom/foobnix/pdf/info/presentation/BrowserAdapter;->setCurrentDirectory(Ljava/io/File;)V

    .line 481
    iget-object p2, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$11;->val$pathText:Landroid/widget/TextView;

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 482
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$11;->val$list:Landroid/widget/ListView;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/ListView;->setSelection(I)V

    return-void

    .line 484
    :cond_0
    iget-object p2, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$11;->val$pathText:Landroid/widget/TextView;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
