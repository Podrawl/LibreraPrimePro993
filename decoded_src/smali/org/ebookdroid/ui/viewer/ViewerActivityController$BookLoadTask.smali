.class final Lorg/ebookdroid/ui/viewer/ViewerActivityController$BookLoadTask;
.super Lorg/emdev/ui/tasks/BaseAsyncTask;
.source "ViewerActivityController.java"

# interfaces
.implements Lorg/emdev/ui/progress/IProgressIndicator;
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/ebookdroid/ui/viewer/ViewerActivityController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "BookLoadTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lorg/emdev/ui/tasks/BaseAsyncTask<",
        "Ljava/lang/String;",
        "Ljava/lang/Throwable;",
        ">;",
        "Lorg/emdev/ui/progress/IProgressIndicator;",
        "Ljava/lang/Runnable;"
    }
.end annotation


# instance fields
.field private m_fileName:Ljava/lang/String;

.field private final m_password:Ljava/lang/String;

.field private final onBookLoaded:Ljava/lang/Runnable;

.field final synthetic this$0:Lorg/ebookdroid/ui/viewer/ViewerActivityController;


# direct methods
.method public constructor <init>(Lorg/ebookdroid/ui/viewer/ViewerActivityController;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x10,
            0x10,
            0x0
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 555
    iput-object p1, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$BookLoadTask;->this$0:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    .line 556
    invoke-virtual {p1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getManagedComponent()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/Context;

    invoke-direct {p0, p1}, Lorg/emdev/ui/tasks/BaseAsyncTask;-><init>(Landroid/content/Context;)V

    .line 557
    iput-object p2, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$BookLoadTask;->m_fileName:Ljava/lang/String;

    .line 558
    iput-object p3, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$BookLoadTask;->m_password:Ljava/lang/String;

    .line 559
    iput-object p4, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$BookLoadTask;->onBookLoaded:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 549
    check-cast p1, [Ljava/lang/String;

    invoke-virtual {p0, p1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController$BookLoadTask;->doInBackground([Ljava/lang/String;)Ljava/lang/Throwable;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/String;)Ljava/lang/Throwable;
    .locals 3

    const/4 p1, 0x0

    .line 575
    :try_start_0
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$BookLoadTask;->this$0:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/android/utils/Apps;->getBookPathFromActivity(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$BookLoadTask;->m_fileName:Ljava/lang/String;

    .line 577
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$BookLoadTask;->this$0:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-static {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->-$$Nest$fgetdocumentModel(Lorg/ebookdroid/ui/viewer/ViewerActivityController;)Lorg/ebookdroid/core/models/DocumentModel;

    move-result-object v0

    iget-object v1, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$BookLoadTask;->m_fileName:Ljava/lang/String;

    iget-object v2, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$BookLoadTask;->m_password:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/ebookdroid/core/models/DocumentModel;->open(Ljava/lang/String;Ljava/lang/String;)V

    .line 578
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$BookLoadTask;->this$0:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object v0

    invoke-interface {v0, p0}, Lorg/ebookdroid/ui/viewer/IViewController;->init(Lorg/emdev/ui/progress/IProgressIndicator;)V
    :try_end_0
    .catch Lorg/ebookdroid/droids/mupdf/codec/exceptions/MuPdfPasswordException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p1, 0x0

    return-object p1

    :catchall_0
    move-exception v0

    .line 587
    new-array p1, p1, [Ljava/lang/Object;

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-object v0

    :catch_0
    move-exception v0

    .line 583
    invoke-static {}, Lcom/foobnix/ext/CacheZipUtils;->createAllCacheDirs()V

    .line 584
    new-array p1, p1, [Ljava/lang/Object;

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-object v0

    :catch_1
    move-exception p1

    return-object p1
.end method

.method public onBookCancel()V
    .locals 2

    .line 567
    invoke-super {p0}, Lorg/emdev/ui/tasks/BaseAsyncTask;->onBookCancel()V

    const/4 v0, 0x0

    .line 568
    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "onBookCancel"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 569
    iget-object v0, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$BookLoadTask;->this$0:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->closeActivity(Lorg/emdev/ui/actions/ActionEx;)V

    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 549
    check-cast p1, Ljava/lang/Throwable;

    invoke-virtual {p0, p1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController$BookLoadTask;->onPostExecute(Ljava/lang/Throwable;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Throwable;)V
    .locals 4

    const/4 v0, 0x0

    .line 594
    :try_start_0
    const-string v1, "onPostExecute"

    new-array v2, v0, [Ljava/lang/Object;

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 595
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/sys/TempHolder;->loadingCancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 596
    invoke-super {p0, p1}, Lorg/emdev/ui/tasks/BaseAsyncTask;->onPostExecute(Ljava/lang/Object;)V

    .line 597
    iget-object p1, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$BookLoadTask;->this$0:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->closeActivity(Lorg/emdev/ui/actions/ActionEx;)V

    return-void

    .line 601
    :cond_0
    iget-object v1, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$BookLoadTask;->this$0:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-static {v1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->-$$Nest$fgetwrapperControlls(Lorg/ebookdroid/ui/viewer/ViewerActivityController;)Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    move-result-object v1

    invoke-virtual {v1}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->onLoadBookFinish()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez p1, :cond_1

    .line 604
    :try_start_1
    iget-object v1, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$BookLoadTask;->this$0:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentController()Lorg/ebookdroid/ui/viewer/IViewController;

    move-result-object v1

    invoke-interface {v1}, Lorg/ebookdroid/ui/viewer/IViewController;->show()V

    .line 606
    iget-object v1, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$BookLoadTask;->this$0:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getDocumentModel()Lorg/ebookdroid/core/models/DocumentModel;

    move-result-object v1

    .line 607
    iget-object v2, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$BookLoadTask;->this$0:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v1}, Lorg/ebookdroid/core/models/DocumentModel;->getCurrentIndex()Lorg/ebookdroid/core/PageIndex;

    move-result-object v1

    iget v1, v1, Lorg/ebookdroid/core/PageIndex;->docIndex:I

    const/4 v3, -0x1

    invoke-virtual {v2, v1, v3}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->currentPageChanged(II)V

    .line 608
    iget-object v1, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$BookLoadTask;->onBookLoaded:Ljava/lang/Runnable;

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 615
    :cond_1
    :goto_0
    :try_start_2
    invoke-super {p0, p1}, Lorg/emdev/ui/tasks/BaseAsyncTask;->onPostExecute(Ljava/lang/Object;)V

    .line 616
    instance-of v1, p1, Lorg/ebookdroid/droids/mupdf/codec/exceptions/MuPdfPasswordException;

    if-eqz v1, :cond_3

    .line 617
    check-cast p1, Lorg/ebookdroid/droids/mupdf/codec/exceptions/MuPdfPasswordException;

    .line 619
    invoke-virtual {p1}, Lorg/ebookdroid/droids/mupdf/codec/exceptions/MuPdfPasswordException;->isWrongPasswordEntered()Z

    move-result p1

    if-eqz p1, :cond_2

    sget p1, Lcom/foobnix/pdf/info/R$string;->msg_wrong_password:I

    goto :goto_1

    :cond_2
    sget p1, Lcom/foobnix/pdf/info/R$string;->msg_password_required:I

    .line 621
    :goto_1
    iget-object v1, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$BookLoadTask;->this$0:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    iget-object v2, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$BookLoadTask;->m_fileName:Ljava/lang/String;

    invoke-virtual {v1, v2, p1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->askPassword(Ljava/lang/String;I)V

    goto :goto_2

    :cond_3
    if-eqz p1, :cond_4

    .line 624
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    .line 625
    iget-object v1, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$BookLoadTask;->this$0:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    sget v2, Lcom/foobnix/pdf/info/R$string;->msg_unexpected_error:I

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v1, v2, p1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->showErrorDlg(I[Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    .line 628
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :cond_4
    :goto_2
    return-void
.end method

.method public run()V
    .locals 1

    const/4 v0, 0x0

    .line 563
    new-array v0, v0, [Ljava/lang/String;

    invoke-virtual {p0, v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController$BookLoadTask;->execute([Ljava/lang/Object;)Lcom/foobnix/pdf/CopyAsyncTask;

    return-void
.end method

.method public varargs setProgressDialogMessage(I[Ljava/lang/Object;)V
    .locals 2

    const/4 v0, 0x1

    .line 634
    new-array v0, v0, [Ljava/lang/String;

    iget-object v1, p0, Lorg/ebookdroid/ui/viewer/ViewerActivityController$BookLoadTask;->this$0:Lorg/ebookdroid/ui/viewer/ViewerActivityController;

    invoke-virtual {v1}, Lorg/ebookdroid/ui/viewer/ViewerActivityController;->getManagedComponent()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;

    invoke-virtual {v1, p1, p2}, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    aput-object p1, v0, p2

    invoke-virtual {p0, v0}, Lorg/ebookdroid/ui/viewer/ViewerActivityController$BookLoadTask;->publishProgress([Ljava/lang/Object;)V

    return-void
.end method
