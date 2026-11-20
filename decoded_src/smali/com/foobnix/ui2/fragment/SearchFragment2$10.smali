.class Lcom/foobnix/ui2/fragment/SearchFragment2$10;
.super Ljava/lang/Object;
.source "SearchFragment2.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/SearchFragment2;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/SearchFragment2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 392
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$10;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 5

    .line 394
    sget-boolean p1, Lcom/foobnix/ui2/BooksService;->isRunning:Z

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    .line 395
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$10;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/SearchFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    sget v1, Lcom/foobnix/pdf/info/R$string;->please_wait_books_are_being_processed_:I

    const/4 v2, 0x0

    invoke-static {p1, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    .line 396
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return v0

    .line 399
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-boolean p1, p1, Lcom/foobnix/model/AppState;->isShowTestBooks:Z

    if-eqz p1, :cond_1

    .line 400
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$10;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/SearchFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Run the self-test? "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/foobnix/model/AppData;->getTestFileName()Ljava/io/File;

    move-result-object v2

    .line 401
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/foobnix/ui2/fragment/SearchFragment2$10;->this$0:Lcom/foobnix/ui2/fragment/SearchFragment2;

    sget v3, Lcom/foobnix/pdf/info/R$string;->ok:I

    .line 402
    invoke-virtual {v2, v3}, Lcom/foobnix/ui2/fragment/SearchFragment2;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/foobnix/ui2/fragment/SearchFragment2$10$1;

    invoke-direct {v3, p0}, Lcom/foobnix/ui2/fragment/SearchFragment2$10$1;-><init>(Lcom/foobnix/ui2/fragment/SearchFragment2$10;)V

    const/4 v4, 0x0

    .line 400
    invoke-static {p1, v1, v2, v3, v4}, Lcom/foobnix/pdf/info/view/AlertDialogs;->showDialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    :cond_1
    return v0
.end method
