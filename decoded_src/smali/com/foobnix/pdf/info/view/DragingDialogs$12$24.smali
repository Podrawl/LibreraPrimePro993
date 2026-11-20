.class Lcom/foobnix/pdf/info/view/DragingDialogs$12$24;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$12;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$12;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$12;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1204
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$12;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$onClick$0(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 1221
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p0

    iput-boolean p1, p0, Lcom/foobnix/model/AppState;->isConvertToMp3:Z

    return-void
.end method

.method static synthetic lambda$onClick$1(Ljava/io/File;)Z
    .locals 2

    .line 1264
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, ".wav"

    .line 1265
    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1267
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, ".mp3"

    .line 1268
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$onClick$2(Lcom/foobnix/pdf/info/wrapper/DocumentController;Landroid/view/View;)V
    .locals 3

    .line 1256
    sget-boolean p1, Lcom/foobnix/sys/TempHolder;->isRecordTTS:Z

    if-eqz p1, :cond_0

    .line 1257
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object p0

    sget p1, Lcom/foobnix/pdf/info/R$string;->please_wait:I

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    .line 1258
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 1262
    :cond_0
    new-instance p1, Ljava/io/File;

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/pdf/info/model/BookCSS;->ttsSpeakPath:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "TTS_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1263
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentBook()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 1264
    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p1, v0}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;

    move-result-object p1

    invoke-static {p1}, Lcom/foobnix/ext/CacheZipUtils;->removeFiles([Ljava/io/File;)Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_1

    .line 1271
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object p0

    sget p1, Lcom/foobnix/pdf/info/R$string;->success:I

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 1273
    :cond_1
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object p0

    sget p1, Lcom/foobnix/pdf/info/R$string;->fail:I

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 13

    .line 1206
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$12;

    iget-object v1, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$12;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1207
    sget v1, Lcom/foobnix/pdf/info/R$string;->speak_into_file_wav:I

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 1209
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v1, Lcom/foobnix/pdf/info/R$layout;->dialog_tts_wav:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {p1, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 1212
    sget v1, Lcom/foobnix/pdf/info/R$id;->ttsSpeakPath:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 1213
    sget v2, Lcom/foobnix/pdf/info/R$id;->progressText:I

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 1214
    sget v4, Lcom/foobnix/pdf/info/R$id;->MyProgressBarTTS:I

    invoke-virtual {p1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    move-object v9, v4

    check-cast v9, Lcom/foobnix/pdf/info/view/MyProgressBar;

    .line 1215
    sget v4, Lcom/foobnix/pdf/info/R$id;->start:I

    invoke-virtual {p1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Button;

    .line 1216
    sget v5, Lcom/foobnix/pdf/info/R$id;->stop:I

    invoke-virtual {p1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/Button;

    .line 1217
    sget v6, Lcom/foobnix/pdf/info/R$id;->delete:I

    invoke-virtual {p1, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/Button;

    .line 1218
    sget v7, Lcom/foobnix/pdf/info/R$id;->isConvertToMp3:I

    invoke-virtual {p1, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/CheckBox;

    .line 1219
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v8

    iget-boolean v8, v8, Lcom/foobnix/model/AppState;->isConvertToMp3:Z

    invoke-virtual {v7, v8}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 1220
    new-instance v8, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$$ExternalSyntheticLambda1;

    invoke-direct {v8}, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {v7, v8}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 1223
    sget v7, Lcom/foobnix/pdf/info/R$id;->from:I

    invoke-virtual {p1, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/EditText;

    .line 1224
    sget v8, Lcom/foobnix/pdf/info/R$id;->to:I

    invoke-virtual {p1, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/EditText;

    .line 1226
    const-string v10, "1"

    invoke-virtual {v7, v10}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1227
    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, ""

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v12, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$12;

    iget-object v12, v12, Lcom/foobnix/pdf/info/view/DragingDialogs$12;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v12}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getPageCount()I

    move-result v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const/16 v10, 0x8

    .line 1229
    invoke-virtual {v9, v10}, Lcom/foobnix/pdf/info/view/MyProgressBar;->setVisibility(I)V

    .line 1230
    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1232
    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "<u>"

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1233
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v11

    iget-object v11, v11, Lcom/foobnix/pdf/info/model/BookCSS;->ttsSpeakPath:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "/<b>"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    iget-object v11, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$12;

    iget-object v11, v11, Lcom/foobnix/pdf/info/view/DragingDialogs$12;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v11}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentBook()Ljava/io/File;

    move-result-object v11

    invoke-virtual {v11}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "</b></u>"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 1232
    invoke-static {v10, v3}, Landroid/text/Html;->fromHtml(Ljava/lang/String;I)Landroid/text/Spanned;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1235
    new-instance v3, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$1;

    invoke-direct {v3, p0, v1}, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$1;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$12$24;Landroid/widget/TextView;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1255
    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$12;

    iget-object v1, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$12;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    new-instance v3, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$$ExternalSyntheticLambda2;

    invoke-direct {v3, v1}, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$$ExternalSyntheticLambda2;-><init>(Lcom/foobnix/pdf/info/wrapper/DocumentController;)V

    invoke-virtual {v6, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1277
    new-instance v10, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$2;

    invoke-direct {v10, p0, v2, v9}, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$2;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$12$24;Landroid/widget/TextView;Lcom/foobnix/pdf/info/view/MyProgressBar;)V

    .line 1291
    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$3;

    invoke-direct {v1, p0, v9}, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$3;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$12$24;Lcom/foobnix/pdf/info/view/MyProgressBar;)V

    invoke-virtual {v5, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1298
    new-instance v5, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$4;

    move-object v6, p0

    invoke-direct/range {v5 .. v10}, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$4;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$12$24;Landroid/widget/EditText;Landroid/widget/EditText;Lcom/foobnix/pdf/info/view/MyProgressBar;Lcom/foobnix/android/utils/ResultResponse;)V

    invoke-virtual {v4, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1346
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 1348
    sget p1, Lcom/foobnix/pdf/info/R$string;->close:I

    new-instance v1, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$5;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$5;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$12$24;)V

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 1353
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 1354
    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$6;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$6;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$12$24;)V

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 1360
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    return-void
.end method
