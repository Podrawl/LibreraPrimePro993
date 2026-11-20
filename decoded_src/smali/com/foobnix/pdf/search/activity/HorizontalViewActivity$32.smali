.class Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;
.super Lcom/foobnix/pdf/CopyAsyncTask;
.source "HorizontalViewActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field dialog:Landroid/app/AlertDialog;

.field private isCancelled:Z

.field start:J

.field final synthetic this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;


# direct methods
.method public static synthetic $r8$lambda$SEO76Wu2NvPxcVsDWnzhBRNbQOw(Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->lambda$onPostExecute$0(Landroid/content/DialogInterface;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fputisCancelled(Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->isCancelled:Z

    return-void
.end method

.method constructor <init>(Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 938
    iput-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-direct {p0}, Lcom/foobnix/pdf/CopyAsyncTask;-><init>()V

    const-wide/16 v0, 0x0

    .line 940
    iput-wide v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->start:J

    const/4 p1, 0x0

    .line 941
    iput-boolean p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->isCancelled:Z

    return-void
.end method

.method private synthetic lambda$onPostExecute$0(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1054
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 1055
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    if-eqz p1, :cond_0

    .line 1056
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->onCloseActivityFinal(Ljava/lang/Runnable;)V

    return-void

    .line 1058
    :cond_0
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->finish()V

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    const/4 p1, 0x0

    .line 962
    :try_start_0
    const-string v0, "doRotation(this)"

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->orientation:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-virtual {v2}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->getRequestedOrientation()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_0
    .catch Lorg/ebookdroid/droids/mupdf/codec/exceptions/MuPdfPasswordException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1

    .line 966
    :goto_0
    :try_start_1
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->viewPager:Lcom/foobnix/pdf/search/view/VerticalViewPager;

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/view/VerticalViewPager;->getHeight()I

    move-result v0

    const-wide/16 v1, 0xfa

    if-nez v0, :cond_0

    .line 967
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V

    goto :goto_0

    .line 970
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->orientation:I

    const/16 v3, 0x14

    if-eqz v0, :cond_3

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->orientation:I

    const/4 v4, 0x6

    if-ne v0, v4, :cond_1

    goto :goto_2

    .line 975
    :cond_1
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->orientation:I

    const/4 v4, 0x1

    if-eq v0, v4, :cond_2

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->orientation:I

    const/4 v4, 0x7

    if-ne v0, v4, :cond_4

    :cond_2
    move v0, p1

    .line 976
    :goto_1
    iget-object v4, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v4, v4, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->viewPager:Lcom/foobnix/pdf/search/view/VerticalViewPager;

    invoke-virtual {v4}, Lcom/foobnix/pdf/search/view/VerticalViewPager;->getWidth()I

    move-result v4

    iget-object v5, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v5, v5, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->viewPager:Lcom/foobnix/pdf/search/view/VerticalViewPager;

    invoke-virtual {v5}, Lcom/foobnix/pdf/search/view/VerticalViewPager;->getHeight()I

    move-result v5

    if-le v4, v5, :cond_4

    if-ge v0, v3, :cond_4

    .line 977
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_3
    :goto_2
    move v0, p1

    .line 971
    :goto_3
    iget-object v4, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v4, v4, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->viewPager:Lcom/foobnix/pdf/search/view/VerticalViewPager;

    invoke-virtual {v4}, Lcom/foobnix/pdf/search/view/VerticalViewPager;->getHeight()I

    move-result v4

    iget-object v5, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v5, v5, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->viewPager:Lcom/foobnix/pdf/search/view/VerticalViewPager;

    invoke-virtual {v5}, Lcom/foobnix/pdf/search/view/VerticalViewPager;->getWidth()I

    move-result v5

    if-le v4, v5, :cond_4

    if-ge v0, v3, :cond_4

    .line 972
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 982
    :cond_4
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    new-instance v1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32$2;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32$2;-><init>(Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;)V

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Lorg/ebookdroid/droids/mupdf/codec/exceptions/MuPdfPasswordException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1

    .line 992
    :catch_0
    :try_start_2
    const-string v0, "viewPager"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v2, v2, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->viewPager:Lcom/foobnix/pdf/search/view/VerticalViewPager;

    invoke-virtual {v2}, Lcom/foobnix/pdf/search/view/VerticalViewPager;->getHeight()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v2, "x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v2, v2, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->viewPager:Lcom/foobnix/pdf/search/view/VerticalViewPager;

    invoke-virtual {v2}, Lcom/foobnix/pdf/search/view/VerticalViewPager;->getWidth()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 993
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v1, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->viewPager:Lcom/foobnix/pdf/search/view/VerticalViewPager;

    invoke-virtual {v1}, Lcom/foobnix/pdf/search/view/VerticalViewPager;->getWidth()I

    move-result v1

    iget-object v2, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v2, v2, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->viewPager:Lcom/foobnix/pdf/search/view/VerticalViewPager;

    invoke-virtual {v2}, Lcom/foobnix/pdf/search/view/VerticalViewPager;->getHeight()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->initAsync(II)V
    :try_end_2
    .catch Lorg/ebookdroid/droids/mupdf/codec/exceptions/MuPdfPasswordException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_1

    .line 1000
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :catch_1
    move-exception v0

    .line 997
    new-array p1, p1, [Ljava/lang/Object;

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    const/4 p1, -0x2

    .line 998
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :catch_2
    const/4 p1, -0x1

    .line 995
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method protected onCancelled()V
    .locals 1

    .line 1006
    :try_start_0
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->dialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_0

    .line 1007
    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    const/4 v0, 0x1

    .line 1011
    iput-boolean v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->isCancelled:Z

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Object;)V
    .locals 6

    .line 1018
    sget-boolean v0, Lcom/foobnix/pdf/info/AppsConfig;->IS_LOG:Z

    if-eqz v0, :cond_0

    .line 1019
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 1025
    :cond_0
    :try_start_0
    const-string v0, "RESULT"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 1026
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->dialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_1

    .line 1027
    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1031
    :catch_0
    :cond_1
    iget-boolean v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->isCancelled:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 1032
    const-string p1, "Cancelled"

    new-array v0, v1, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 1033
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->finish()V

    return-void

    .line 1036
    :cond_2
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v2, -0x2

    const/4 v3, 0x1

    if-ne v0, v2, :cond_3

    .line 1037
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    sget v0, Lcom/foobnix/pdf/info/R$string;->msg_unexpected_error:I

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    .line 1038
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1039
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput-boolean v3, p1, Lcom/foobnix/model/AppState;->isEditMode:Z

    .line 1040
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->hideShow()V

    .line 1041
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->onClose:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    return-void

    .line 1044
    :cond_3
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_4

    .line 1045
    new-instance p1, Landroid/widget/EditText;

    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-direct {p1, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1046
    invoke-virtual {p1, v3}, Landroid/widget/EditText;->setSingleLine(Z)V

    const/16 v0, 0x81

    .line 1047
    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setInputType(I)V

    .line 1049
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-direct {v0, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1050
    sget v2, Lcom/foobnix/pdf/info/R$string;->enter_password:I

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 1051
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 1052
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 1053
    sget v1, Lcom/foobnix/pdf/info/R$string;->cancel:I

    new-instance v2, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32$$ExternalSyntheticLambda0;-><init>(Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 1061
    sget v1, Lcom/foobnix/pdf/info/R$string;->open_file:I

    new-instance v2, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32$3;

    invoke-direct {v2, p0, p1}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32$3;-><init>(Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;Landroid/widget/EditText;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 1089
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto/16 :goto_3

    .line 1093
    :cond_4
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->currentSeek:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1094
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->maxSeek:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1095
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->seekBar:Landroid/widget/SeekBar;

    invoke-virtual {p1, v1}, Landroid/widget/SeekBar;->setVisibility(I)V

    .line 1096
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->bottomIndicators:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1097
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->onModeChange:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1099
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object p1

    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/pdf/search/activity/PageImageState;->needAutoFit:Z

    iput-boolean v0, p1, Lcom/foobnix/pdf/search/activity/PageImageState;->isAutoFit:Z

    .line 1101
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-static {p1}, Lcom/foobnix/pdf/info/ExtUtils;->isTextFomat(Landroid/content/Intent;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 1102
    invoke-static {}, Lcom/foobnix/pdf/search/activity/PageImageState;->get()Lcom/foobnix/pdf/search/activity/PageImageState;

    move-result-object p1

    iput-boolean v3, p1, Lcom/foobnix/pdf/search/activity/PageImageState;->isAutoFit:Z

    goto :goto_0

    .line 1104
    :cond_5
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-boolean p1, p1, Lcom/foobnix/model/AppState;->isLockPDF:Z

    if-eqz p1, :cond_6

    .line 1106
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    iput-boolean v3, p1, Lcom/foobnix/model/AppSP;->isLocked:Z

    .line 1109
    :cond_6
    :goto_0
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->getCurrentBook()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/foobnix/pdf/info/ExtUtils;->isNoTextLayerForamt(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 1110
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->textToSpeach:Landroid/widget/ImageView;

    const v0, -0x333334

    invoke-static {p1, v0}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 1112
    :cond_7
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->isTextFormat()Z

    .line 1116
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->loadUI()V

    .line 1119
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-boolean p1, p1, Lcom/foobnix/model/AppState;->isEnableAccessibility:Z

    if-eqz p1, :cond_8

    .line 1120
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput-boolean v3, p1, Lcom/foobnix/model/AppState;->isEditMode:Z

    .line 1122
    :cond_8
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->getCurentPage()I

    move-result p1

    .line 1123
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-virtual {v0, p1}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->updateUI(I)V

    .line 1124
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->hideShow()V

    .line 1126
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/String;

    sget v4, Lcom/foobnix/pdf/info/R$string;->book_is_open:I

    invoke-virtual {v0, v4}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v1

    iget-object v4, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    sget v5, Lcom/foobnix/pdf/info/R$string;->m_current_page:I

    invoke-virtual {v4, v5}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, " "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v5, v5, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-virtual {v5}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->getCurentPageFirst1()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x2

    aput-object v4, v2, v5

    invoke-static {v0, v2}, Lcom/foobnix/android/utils/Apps;->accessibilityText(Landroid/content/Context;[Ljava/lang/String;)V

    .line 1128
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v2, Lcom/foobnix/pdf/search/activity/msg/MessageAutoFit;

    invoke-direct {v2, p1}, Lcom/foobnix/pdf/search/activity/msg/MessageAutoFit;-><init>(I)V

    invoke-virtual {v0, v2}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 1129
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->seekBar:Landroid/widget/SeekBar;

    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->onSeek:Landroid/widget/SeekBar$OnSeekBarChangeListener;

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 1130
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->showHideInfoToolBar()V

    .line 1132
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenHeight()I

    move-result v0

    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenWidth()I

    move-result v2

    if-le v0, v2, :cond_9

    goto :goto_1

    :cond_9
    move v3, v1

    :goto_1
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->isInitPosistion:Ljava/lang/Boolean;

    .line 1133
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->orientation:I

    iput v0, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->isInitOrientation:I

    .line 1135
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->updateIconMode()V

    .line 1137
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->onCrop:Lcom/foobnix/pdf/info/view/UnderlineImageView;

    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->isTextFormat()Z

    move-result v0

    const/16 v2, 0x8

    if-eqz v0, :cond_a

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppSP;->isCrop:Z

    if-nez v0, :cond_a

    move v0, v2

    goto :goto_2

    :cond_a
    move v0, v1

    :goto_2
    invoke-virtual {p1, v0}, Lcom/foobnix/pdf/info/view/UnderlineImageView;->setVisibility(I)V

    .line 1138
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-boolean p1, p1, Lcom/foobnix/model/AppState;->isExperimental:Z

    if-eqz p1, :cond_b

    .line 1139
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->onCrop:Lcom/foobnix/pdf/info/view/UnderlineImageView;

    invoke-virtual {p1, v1}, Lcom/foobnix/pdf/info/view/UnderlineImageView;->setVisibility(I)V

    .line 1141
    :cond_b
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->onMove:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    invoke-static {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->isEinkOrMode(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->isTextFormat()Z

    move-result v0

    if-nez v0, :cond_c

    move v2, v1

    :cond_c
    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1143
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->onCrop:Lcom/foobnix/pdf/info/view/UnderlineImageView;

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppSP;->isCrop:Z

    invoke-virtual {p1, v0}, Lcom/foobnix/pdf/info/view/UnderlineImageView;->underline(Z)V

    .line 1144
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->onCrop:Lcom/foobnix/pdf/info/view/UnderlineImageView;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/view/UnderlineImageView;->invalidate()V

    .line 1146
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->ttsActive:Lcom/foobnix/tts/TTSControlsView;

    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-virtual {p1, v0}, Lcom/foobnix/tts/TTSControlsView;->setDC(Lcom/foobnix/pdf/info/wrapper/DocumentController;)V

    .line 1147
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->ttsActive:Lcom/foobnix/tts/TTSControlsView;

    new-instance v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32$4;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32$4;-><init>(Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;)V

    invoke-virtual {p1, v0}, Lcom/foobnix/tts/TTSControlsView;->addOnDialogRunnable(Ljava/lang/Runnable;)V

    .line 1157
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v0, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-static {p1, v0}, Lcom/foobnix/pdf/info/view/DialogsPlaylist;->dispalyPlaylist(Landroid/app/Activity;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V

    .line 1160
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/search/activity/HorizontalModeController;->getPageCount()I

    move-result p1

    if-nez p1, :cond_d

    .line 1161
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->onClose:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1164
    :cond_d
    iget-object p1, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object p1, p1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->parentParent:Landroid/view/View;

    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    iget-object v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;->dc:Lcom/foobnix/pdf/search/activity/HorizontalModeController;

    invoke-static {p1, v0}, Lcom/foobnix/pdf/info/view/HypenPanelHelper;->init(Landroid/view/View;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V

    :goto_3
    return-void
.end method

.method protected onPreExecute()V
    .locals 2

    .line 946
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->start:J

    .line 948
    iget-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->this$0:Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    new-instance v1, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32$1;

    invoke-direct {v1, p0}, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32$1;-><init>(Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;)V

    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/view/Dialogs;->loadingBook(Landroid/content/Context;Ljava/lang/Runnable;)Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity$32;->dialog:Landroid/app/AlertDialog;

    return-void
.end method
