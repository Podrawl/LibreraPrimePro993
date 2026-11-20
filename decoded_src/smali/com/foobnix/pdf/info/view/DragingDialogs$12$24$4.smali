.class Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$4;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$12$24;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$12$24;

.field final synthetic val$MyProgressBar1:Lcom/foobnix/pdf/info/view/MyProgressBar;

.field final synthetic val$from:Landroid/widget/EditText;

.field final synthetic val$info:Lcom/foobnix/android/utils/ResultResponse;

.field final synthetic val$to:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$12$24;Landroid/widget/EditText;Landroid/widget/EditText;Lcom/foobnix/pdf/info/view/MyProgressBar;Lcom/foobnix/android/utils/ResultResponse;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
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

    .line 1298
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$4;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$12$24;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$4;->val$from:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$4;->val$to:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$4;->val$MyProgressBar1:Lcom/foobnix/pdf/info/view/MyProgressBar;

    iput-object p5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$4;->val$info:Lcom/foobnix/android/utils/ResultResponse;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    const/4 p1, 0x1

    const/4 v0, 0x0

    .line 1303
    :try_start_0
    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$4;->val$from:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    sput v1, Lcom/foobnix/sys/TempHolder;->isRecordFrom:I

    .line 1304
    sget v1, Lcom/foobnix/sys/TempHolder;->isRecordFrom:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-gtz v1, :cond_0

    goto :goto_0

    :cond_0
    move v1, v0

    goto :goto_1

    .line 1309
    :catch_0
    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$4;->val$from:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->requestFocus()Z

    :goto_0
    move v1, p1

    .line 1313
    :goto_1
    :try_start_1
    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$4;->val$to:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    sput v2, Lcom/foobnix/sys/TempHolder;->isRecordTo:I

    .line 1315
    sget v2, Lcom/foobnix/sys/TempHolder;->isRecordTo:I

    iget-object v3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$4;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$12$24;

    iget-object v3, v3, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$12;

    iget-object v3, v3, Lcom/foobnix/pdf/info/view/DragingDialogs$12;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v3}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getPageCount()I

    move-result v3

    if-le v2, v3, :cond_1

    .line 1317
    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$4;->val$to:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->requestFocus()Z

    move v1, p1

    .line 1320
    :cond_1
    sget v2, Lcom/foobnix/sys/TempHolder;->isRecordFrom:I

    sget v3, Lcom/foobnix/sys/TempHolder;->isRecordTo:I

    if-le v2, v3, :cond_2

    .line 1322
    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$4;->val$from:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->requestFocus()Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    .line 1326
    :catch_1
    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$4;->val$to:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->requestFocus()Z

    :goto_2
    move v1, p1

    :cond_2
    if-eqz v1, :cond_3

    .line 1330
    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$4;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$12$24;

    iget-object v2, v2, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$12;

    iget-object v2, v2, Lcom/foobnix/pdf/info/view/DragingDialogs$12;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v2}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v2

    sget v3, Lcom/foobnix/pdf/info/R$string;->incorrect_value:I

    invoke-static {v2, v3, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v2

    .line 1332
    invoke-virtual {v2}, Landroid/widget/Toast;->show()V

    :cond_3
    if-nez v1, :cond_4

    .line 1335
    sget-boolean v1, Lcom/foobnix/sys/TempHolder;->isRecordTTS:Z

    if-nez v1, :cond_4

    .line 1336
    sput-boolean p1, Lcom/foobnix/sys/TempHolder;->isRecordTTS:Z

    .line 1337
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$4;->val$MyProgressBar1:Lcom/foobnix/pdf/info/view/MyProgressBar;

    invoke-virtual {p1, v0}, Lcom/foobnix/pdf/info/view/MyProgressBar;->setVisibility(I)V

    .line 1338
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$4;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$12$24;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$12;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$12;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$4;->val$info:Lcom/foobnix/android/utils/ResultResponse;

    sget v2, Lcom/foobnix/sys/TempHolder;->isRecordFrom:I

    sget v3, Lcom/foobnix/sys/TempHolder;->isRecordTo:I

    invoke-virtual {p1, v0, v1, v2, v3}, Lcom/foobnix/tts/TTSEngine;->speakToFile(Lcom/foobnix/pdf/info/wrapper/DocumentController;Lcom/foobnix/android/utils/ResultResponse;II)V

    :cond_4
    return-void
.end method
