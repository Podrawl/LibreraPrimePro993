.class Lcom/foobnix/pdf/info/view/DragingDialogs$19$7;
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

    .line 1872
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$7;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$7;->val$editText:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 7

    .line 1874
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object p1

    invoke-virtual {p1}, Lcom/foobnix/tts/TTSEngine;->stop()V

    .line 1875
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    const/4 v1, 0x0

    iput v1, p1, Lcom/foobnix/model/AppSP;->lastBookParagraph:I

    .line 1876
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$7;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object p1

    invoke-static {p1}, Lcom/foobnix/tts/TTSService;->isTTSGranted(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 1877
    const-class p1, Lcom/foobnix/tts/TTSService;

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$7;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/foobnix/tts/TTSService;->isServiceRunning(Ljava/lang/Class;Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 1878
    new-instance p1, Landroid/content/Intent;

    sget-object v0, Lcom/foobnix/LibreraApp;->context:Landroid/content/Context;

    const-class v2, Lcom/foobnix/tts/TTSService;

    invoke-direct {p1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 1879
    const-string v0, "TTSService.ACTION_INIT"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 1881
    sget-object v0, Lcom/foobnix/LibreraApp;->context:Landroid/content/Context;

    const/high16 v2, 0x4000000

    invoke-static {v0, v1, p1, v2}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    .line 1886
    :try_start_0
    invoke-virtual {p1}, Landroid/app/PendingIntent;->send()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    move-object p1, v0

    .line 1888
    new-array v0, v1, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    goto :goto_0

    .line 1891
    :cond_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$7;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurentPageFirst1()I

    move-result p1

    add-int/lit8 v0, p1, -0x1

    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$7;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    .line 1892
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentBook()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$7;->val$editText:Landroid/widget/EditText;

    .line 1893
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$7;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    .line 1894
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getBookWidth()I

    move-result v3

    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$7;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    .line 1895
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getBookHeight()I

    move-result v4

    .line 1896
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object p1

    iget v5, p1, Lcom/foobnix/pdf/info/model/BookCSS;->fontSizeSp:I

    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$7;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    .line 1897
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getTitle()Ljava/lang/String;

    move-result-object v6

    .line 1891
    invoke-static/range {v0 .. v6}, Lcom/foobnix/tts/TTSService;->playBookPage(ILjava/lang/String;Ljava/lang/String;IIILjava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method
