.class Lcom/foobnix/pdf/info/view/DragingDialogs$31$1$1;
.super Lcom/foobnix/pdf/search/view/ProgressTask;
.source "DragingDialogs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$31$1;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/foobnix/pdf/search/view/ProgressTask<",
        "Ljava/io/File;",
        ">;"
    }
.end annotation


# instance fields
.field dialog:Landroid/app/ProgressDialog;

.field final synthetic this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$31$1;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$31$1;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 2999
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$31$1$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$31$1;

    invoke-direct {p0}, Lcom/foobnix/pdf/search/view/ProgressTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Object;)Ljava/io/File;
    .locals 1

    .line 3012
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$31$1$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$31$1;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$31$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$31;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$31;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentBook()Ljava/io/File;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$31$1$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$31$1;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$31$1;->val$nameFull:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/foobnix/ext/EpubExtractor;->extractAttachment(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2999
    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/view/DragingDialogs$31$1$1;->doInBackground([Ljava/lang/Object;)Ljava/io/File;

    move-result-object p1

    return-object p1
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    .line 3001
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$31$1$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$31$1;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$31$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$31;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$31;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v0

    return-object v0
.end method

.method protected onPostExecute(Ljava/io/File;)V
    .locals 9

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 3018
    :try_start_0
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 3019
    const-string v2, "Try to open path"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 3020
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/foobnix/pdf/info/ExtUtils;->isAudioContent(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 3021
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object v2

    invoke-virtual {v2}, Lcom/foobnix/tts/TTSEngine;->mp3Destroy()V

    .line 3022
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v2

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/foobnix/pdf/info/model/BookCSS;->mp3BookPath(Ljava/lang/String;)V

    .line 3023
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput v1, p1, Lcom/foobnix/model/AppState;->mp3seek:I

    .line 3024
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$31$1$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$31$1;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$31$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$31;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$31;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurentPageFirst1()I

    move-result p1

    add-int/lit8 v2, p1, -0x1

    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$31$1$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$31$1;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$31$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$31;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$31;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    .line 3025
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentBook()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    const-string v4, ""

    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$31$1$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$31$1;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$31$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$31;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$31;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    .line 3027
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getBookWidth()I

    move-result v5

    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$31$1$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$31$1;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$31$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$31;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$31;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    .line 3028
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getBookHeight()I

    move-result v6

    .line 3029
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object p1

    iget v7, p1, Lcom/foobnix/pdf/info/model/BookCSS;->fontSizeSp:I

    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$31$1$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$31$1;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$31$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$31;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$31;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    .line 3030
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getTitle()Ljava/lang/String;

    move-result-object v8

    .line 3024
    invoke-static/range {v2 .. v8}, Lcom/foobnix/tts/TTSService;->playBookPage(ILjava/lang/String;Ljava/lang/String;IIILjava/lang/String;)V

    return-void

    .line 3032
    :cond_0
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$31$1$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$31$1;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$31$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$31;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$31;->val$anchor:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/foobnix/pdf/info/ExtUtils;->openWith(Landroid/content/Context;Ljava/io/File;)V

    return-void

    .line 3035
    :cond_1
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$31$1$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$31$1;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$31$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$31;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$31;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object p1

    sget v2, Lcom/foobnix/pdf/info/R$string;->msg_unexpected_error:I

    invoke-static {p1, v2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    .line 3037
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    move-object p1, v0

    .line 3040
    new-array v0, v1, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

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

    .line 2999
    check-cast p1, Ljava/io/File;

    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/view/DragingDialogs$31$1$1;->onPostExecute(Ljava/io/File;)V

    return-void
.end method

.method protected onPreExecute()V
    .locals 3

    .line 3007
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$31$1$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$31$1;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$31$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$31;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$31;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$31$1$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$31$1;

    iget-object v1, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$31$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$31;

    iget-object v1, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$31;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    sget v2, Lcom/foobnix/pdf/info/R$string;->msg_loading:I

    .line 3008
    invoke-virtual {v1, v2}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 3007
    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/view/MyProgressDialog;->show(Landroid/content/Context;Ljava/lang/String;)Landroid/app/ProgressDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$31$1$1;->dialog:Landroid/app/ProgressDialog;

    return-void
.end method
