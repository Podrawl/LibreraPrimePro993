.class Lcom/foobnix/pdf/info/view/DragingDialogs$12$23$1;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Lcom/foobnix/android/utils/ResultResponse2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$12$23;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/foobnix/android/utils/ResultResponse2<",
        "Ljava/lang/String;",
        "Landroid/app/Dialog;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$12$23;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$12$23;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1164
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$23$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$12$23;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onResultRecive(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 1164
    check-cast p1, Ljava/lang/String;

    check-cast p2, Landroid/app/Dialog;

    invoke-virtual {p0, p1, p2}, Lcom/foobnix/pdf/info/view/DragingDialogs$12$23$1;->onResultRecive(Ljava/lang/String;Landroid/app/Dialog;)Z

    move-result p1

    return p1
.end method

.method public onResultRecive(Ljava/lang/String;Landroid/app/Dialog;)Z
    .locals 9

    .line 1167
    const-string v0, "onResultRecive"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 1168
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1169
    const-string v0, "onResultRecive Directory"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 1170
    invoke-static {p1}, Lcom/foobnix/tts/TTSTracks;->getFirstMp3Infoder(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    move-object p1, v0

    .line 1174
    :cond_0
    const-string v0, "onResultRecive firstMp3Infoder"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 1176
    :cond_1
    invoke-static {p1}, Lcom/foobnix/pdf/info/ExtUtils;->isAudioContent(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 1178
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/foobnix/pdf/info/model/BookCSS;->mp3BookPath(Ljava/lang/String;)V

    .line 1179
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput v1, p1, Lcom/foobnix/model/AppState;->mp3seek:I

    .line 1181
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$23$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$12$23;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$12$23;->val$tts:Lcom/foobnix/tts/TTSControlsView;

    invoke-virtual {p1}, Lcom/foobnix/tts/TTSControlsView;->udateButtons()V

    .line 1183
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object p1

    invoke-virtual {p1}, Lcom/foobnix/tts/TTSEngine;->mp3Destroy()V

    .line 1184
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$23$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$12$23;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$12$23;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$12;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$12;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurentPageFirst1()I

    move-result p1

    add-int/lit8 v2, p1, -0x1

    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$23$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$12$23;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$12$23;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$12;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$12;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    .line 1185
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentBook()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$23$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$12$23;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$12$23;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$12;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$12;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    .line 1187
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getBookWidth()I

    move-result v5

    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$23$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$12$23;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$12$23;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$12;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$12;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    .line 1188
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getBookHeight()I

    move-result v6

    .line 1189
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object p1

    iget v7, p1, Lcom/foobnix/pdf/info/model/BookCSS;->fontSizeSp:I

    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$23$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$12$23;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$12$23;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$12;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$12;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    .line 1190
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getTitle()Ljava/lang/String;

    move-result-object v8

    .line 1184
    const-string v4, ""

    invoke-static/range {v2 .. v8}, Lcom/foobnix/tts/TTSService;->playBookPage(ILjava/lang/String;Ljava/lang/String;IIILjava/lang/String;)V

    goto :goto_0

    .line 1192
    :cond_2
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$23$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$12$23;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$12$23;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$12;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$12;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object p1

    sget v0, Lcom/foobnix/pdf/info/R$string;->incorrect_value:I

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    .line 1194
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1196
    :goto_0
    invoke-virtual {p2}, Landroid/app/Dialog;->dismiss()V

    return v1
.end method
