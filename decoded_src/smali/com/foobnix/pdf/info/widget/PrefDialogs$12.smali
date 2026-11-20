.class Lcom/foobnix/pdf/info/widget/PrefDialogs$12;
.super Ljava/lang/Object;
.source "PrefDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 497
    iput-object p2, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$12;->val$adapter:Lcom/foobnix/pdf/info/presentation/BrowserAdapter;

    iput-object p3, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$12;->val$pathText:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$12;->val$list:Landroid/widget/ListView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 501
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object p1

    .line 502
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 503
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/pdf/info/widget/PrefDialogs;->-$$Nest$sfputlastPaht(Ljava/lang/String;)V

    .line 504
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$12;->val$adapter:Lcom/foobnix/pdf/info/presentation/BrowserAdapter;

    invoke-virtual {v0, p1}, Lcom/foobnix/pdf/info/presentation/BrowserAdapter;->setCurrentDirectory(Ljava/io/File;)V

    .line 505
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$12;->val$pathText:Landroid/widget/TextView;

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 506
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$12;->val$list:Landroid/widget/ListView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setSelection(I)V

    return-void

    .line 508
    :cond_0
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$12;->val$pathText:Landroid/widget/TextView;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
