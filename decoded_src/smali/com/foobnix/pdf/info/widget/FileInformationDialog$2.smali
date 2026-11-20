.class Lcom/foobnix/pdf/info/widget/FileInformationDialog$2;
.super Lcom/foobnix/pdf/search/view/AsyncProgressResultToastTask;
.source "FileInformationDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/FileInformationDialog;->showFileInfoDialog(Landroid/app/Activity;Ljava/io/File;Ljava/lang/Runnable;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$fileMeta:Lcom/foobnix/dao2/FileMeta;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/foobnix/android/utils/ResultResponse;Lcom/foobnix/dao2/FileMeta;)V
    .locals 0

    .line 114
    iput-object p3, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$2;->val$fileMeta:Lcom/foobnix/dao2/FileMeta;

    invoke-direct {p0, p1, p2}, Lcom/foobnix/pdf/search/view/AsyncProgressResultToastTask;-><init>(Landroid/content/Context;Lcom/foobnix/android/utils/ResultResponse;)V

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Object;)Ljava/lang/Boolean;
    .locals 0

    .line 116
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/FileInformationDialog$2;->val$fileMeta:Lcom/foobnix/dao2/FileMeta;

    invoke-static {p1}, Lcom/foobnix/ui2/FileMetaCore;->reUpdateIfNeed(Lcom/foobnix/dao2/FileMeta;)V

    const/4 p1, 0x1

    .line 117
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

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

    .line 114
    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/widget/FileInformationDialog$2;->doInBackground([Ljava/lang/Object;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
