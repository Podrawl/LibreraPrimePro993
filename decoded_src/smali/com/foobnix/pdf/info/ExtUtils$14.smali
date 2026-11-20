.class Lcom/foobnix/pdf/info/ExtUtils$14;
.super Lcom/foobnix/pdf/search/view/ProgressTask;
.source "ExtUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/ExtUtils;->openPDFInTextReflow(Landroid/app/Activity;Ljava/io/File;ILcom/foobnix/pdf/info/wrapper/DocumentController;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/foobnix/pdf/search/view/ProgressTask<",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# instance fields
.field dialog:Landroid/app/AlertDialog;

.field handler:Landroid/os/Handler;

.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

.field final synthetic val$file:Ljava/io/File;


# direct methods
.method constructor <init>(Ljava/lang/Boolean;Landroid/app/Activity;Ljava/io/File;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
    .locals 0

    .line 1381
    iput-object p2, p0, Lcom/foobnix/pdf/info/ExtUtils$14;->val$a:Landroid/app/Activity;

    iput-object p3, p0, Lcom/foobnix/pdf/info/ExtUtils$14;->val$file:Ljava/io/File;

    iput-object p4, p0, Lcom/foobnix/pdf/info/ExtUtils$14;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-direct {p0, p1}, Lcom/foobnix/pdf/search/view/ProgressTask;-><init>(Ljava/lang/Boolean;)V

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 1424
    :try_start_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/ExtUtils$14;->val$a:Landroid/app/Activity;

    iget-object v0, p0, Lcom/foobnix/pdf/info/ExtUtils$14;->val$file:Ljava/io/File;

    iget-object v1, p0, Lcom/foobnix/pdf/info/ExtUtils$14;->handler:Landroid/os/Handler;

    invoke-static {p1, v0, v1}, Lcom/foobnix/pdf/info/ExtUtils;->openPDFInTextReflowAsync(Landroid/app/Activity;Ljava/io/File;Landroid/os/Handler;)Ljava/io/File;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    const/4 v0, 0x0

    .line 1426
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public getContext()Landroid/content/Context;
    .locals 6

    .line 1386
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    const/4 v0, 0x1

    sput-boolean v0, Lcom/foobnix/sys/TempHolder;->isConverting:Z

    .line 1388
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/foobnix/pdf/info/ExtUtils$14;->val$a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1389
    iget-object v1, p0, Lcom/foobnix/pdf/info/ExtUtils$14;->val$a:Landroid/app/Activity;

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    sget v2, Lcom/foobnix/pdf/info/R$layout;->dialog_loading_book:I

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    .line 1390
    sget v2, Lcom/foobnix/pdf/info/R$id;->text1:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 1392
    new-instance v3, Lcom/foobnix/pdf/info/ExtUtils$14$1;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v5

    invoke-direct {v3, p0, v5, v2}, Lcom/foobnix/pdf/info/ExtUtils$14$1;-><init>(Lcom/foobnix/pdf/info/ExtUtils$14;Landroid/os/Looper;Landroid/widget/TextView;)V

    iput-object v3, p0, Lcom/foobnix/pdf/info/ExtUtils$14;->handler:Landroid/os/Handler;

    .line 1400
    sget v2, Lcom/foobnix/pdf/info/R$id;->onCancel:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    .line 1401
    invoke-static {v2}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;)Landroid/widget/ImageView;

    .line 1402
    new-instance v3, Lcom/foobnix/pdf/info/ExtUtils$14$2;

    invoke-direct {v3, p0}, Lcom/foobnix/pdf/info/ExtUtils$14$2;-><init>(Lcom/foobnix/pdf/info/ExtUtils$14;)V

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1410
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 1411
    invoke-virtual {v0, v4}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 1413
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/pdf/info/ExtUtils$14;->dialog:Landroid/app/AlertDialog;

    .line 1414
    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    .line 1415
    iget-object v0, p0, Lcom/foobnix/pdf/info/ExtUtils$14;->val$a:Landroid/app/Activity;

    return-object v0
.end method

.method protected onPostExecute(Ljava/lang/Object;)V
    .locals 2

    .line 1434
    iget-object v0, p0, Lcom/foobnix/pdf/info/ExtUtils$14;->dialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_0

    .line 1436
    :try_start_0
    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 1438
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 1441
    :cond_0
    :goto_0
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    sget-boolean v0, Lcom/foobnix/sys/TempHolder;->isConverting:Z

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    if-eqz p1, :cond_3

    .line 1445
    new-instance v0, Lcom/foobnix/pdf/info/ExtUtils$14$3;

    invoke-direct {v0, p0, p1}, Lcom/foobnix/pdf/info/ExtUtils$14$3;-><init>(Lcom/foobnix/pdf/info/ExtUtils$14;Ljava/lang/Object;)V

    .line 1458
    iget-object p1, p0, Lcom/foobnix/pdf/info/ExtUtils$14;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    if-eqz p1, :cond_2

    .line 1459
    invoke-virtual {p1, v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->onCloseActivityFinal(Ljava/lang/Runnable;)V

    goto :goto_1

    .line 1461
    :cond_2
    invoke-static {v0}, Lcom/foobnix/android/utils/Safe;->run(Ljava/lang/Runnable;)V

    :cond_3
    :goto_1
    return-void
.end method

.method protected onPreExecute()V
    .locals 0

    .line 1419
    invoke-super {p0}, Lcom/foobnix/pdf/search/view/ProgressTask;->onPreExecute()V

    return-void
.end method
