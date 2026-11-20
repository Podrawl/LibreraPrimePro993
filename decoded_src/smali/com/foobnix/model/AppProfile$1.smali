.class Lcom/foobnix/model/AppProfile$1;
.super Lcom/foobnix/pdf/search/view/AsyncProgressResultToastTask;
.source "AppProfile.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/model/AppProfile;->deleteProfiles(Landroid/app/Activity;Ljava/lang/String;Lcom/foobnix/android/utils/ResultResponse;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$name:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/foobnix/android/utils/ResultResponse;Ljava/lang/String;)V
    .locals 0

    .line 272
    iput-object p3, p0, Lcom/foobnix/model/AppProfile$1;->val$name:Ljava/lang/String;

    invoke-direct {p0, p1, p2}, Lcom/foobnix/pdf/search/view/AsyncProgressResultToastTask;-><init>(Landroid/content/Context;Lcom/foobnix/android/utils/ResultResponse;)V

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Object;)Ljava/lang/Boolean;
    .locals 3

    const-string p1, "profile."

    .line 276
    :try_start_0
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/foobnix/model/AppProfile;->SYNC_FOLDER_ROOT:Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/foobnix/model/AppProfile$1;->val$name:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 277
    invoke-static {v0}, Lcom/foobnix/drive/GFile;->deleteRemoteFile(Ljava/io/File;)Z

    .line 278
    invoke-static {v0}, Lcom/foobnix/pdf/info/ExtUtils;->deleteRecursive(Ljava/io/File;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    .line 284
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :catch_0
    move-exception p1

    const/4 v0, 0x0

    .line 281
    new-array v1, v0, [Ljava/lang/Object;

    invoke-static {p1, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 282
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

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

    .line 272
    invoke-virtual {p0, p1}, Lcom/foobnix/model/AppProfile$1;->doInBackground([Ljava/lang/Object;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
