.class Lcom/foobnix/pdf/info/widget/PrefDialogs$10$1;
.super Lcom/foobnix/pdf/search/view/AsyncProgressResultToastTask;
.source "PrefDialogs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/PrefDialogs$10;->onResultRecive(Ljava/lang/String;Landroid/app/Dialog;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/widget/PrefDialogs$10;

.field final synthetic val$result2:Landroid/app/Dialog;

.field final synthetic val$toFile:Ljava/io/File;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/widget/PrefDialogs$10;Landroid/content/Context;Ljava/io/File;Landroid/app/Dialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 415
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$10$1;->this$0:Lcom/foobnix/pdf/info/widget/PrefDialogs$10;

    iput-object p3, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$10$1;->val$toFile:Ljava/io/File;

    iput-object p4, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$10$1;->val$result2:Landroid/app/Dialog;

    invoke-direct {p0, p2}, Lcom/foobnix/pdf/search/view/AsyncProgressResultToastTask;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic lambda$doInBackground$0(Landroid/app/Dialog;)V
    .locals 0

    .line 424
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Object;)Ljava/lang/Boolean;
    .locals 3

    .line 419
    :try_start_0
    sget-object p1, Lcom/foobnix/model/AppProfile;->SYNC_FOLDER_ROOT:Ljava/io/File;

    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$10$1;->val$toFile:Ljava/io/File;

    invoke-static {p1, v0}, Lcom/foobnix/pdf/info/ExportConverter;->zipFolder(Ljava/io/File;Ljava/io/File;)V

    const/4 p1, 0x1

    .line 420
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1
    :try_end_0
    .catch Lnet/lingala/zip4j/exception/ZipException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 424
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$10$1;->this$0:Lcom/foobnix/pdf/info/widget/PrefDialogs$10;

    iget-object v0, v0, Lcom/foobnix/pdf/info/widget/PrefDialogs$10;->val$activity:Landroidx/fragment/app/FragmentActivity;

    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$10$1;->val$result2:Landroid/app/Dialog;

    new-instance v2, Lcom/foobnix/pdf/info/widget/PrefDialogs$10$1$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1}, Lcom/foobnix/pdf/info/widget/PrefDialogs$10$1$$ExternalSyntheticLambda0;-><init>(Landroid/app/Dialog;)V

    :goto_0
    invoke-virtual {v0, v2}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-object p1

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    const/4 p1, 0x0

    .line 422
    :try_start_1
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 424
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$10$1;->this$0:Lcom/foobnix/pdf/info/widget/PrefDialogs$10;

    iget-object v0, v0, Lcom/foobnix/pdf/info/widget/PrefDialogs$10;->val$activity:Landroidx/fragment/app/FragmentActivity;

    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$10$1;->val$result2:Landroid/app/Dialog;

    new-instance v2, Lcom/foobnix/pdf/info/widget/PrefDialogs$10$1$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1}, Lcom/foobnix/pdf/info/widget/PrefDialogs$10$1$$ExternalSyntheticLambda0;-><init>(Landroid/app/Dialog;)V

    goto :goto_0

    :goto_1
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$10$1;->this$0:Lcom/foobnix/pdf/info/widget/PrefDialogs$10;

    iget-object v0, v0, Lcom/foobnix/pdf/info/widget/PrefDialogs$10;->val$activity:Landroidx/fragment/app/FragmentActivity;

    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$10$1;->val$result2:Landroid/app/Dialog;

    new-instance v2, Lcom/foobnix/pdf/info/widget/PrefDialogs$10$1$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1}, Lcom/foobnix/pdf/info/widget/PrefDialogs$10$1$$ExternalSyntheticLambda0;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v0, v2}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 425
    throw p1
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

    .line 415
    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/widget/PrefDialogs$10$1;->doInBackground([Ljava/lang/Object;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
