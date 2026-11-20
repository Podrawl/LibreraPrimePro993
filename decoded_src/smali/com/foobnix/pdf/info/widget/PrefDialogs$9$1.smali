.class Lcom/foobnix/pdf/info/widget/PrefDialogs$9$1;
.super Lcom/foobnix/pdf/search/view/AsyncProgressTask;
.source "PrefDialogs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/PrefDialogs$9;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/foobnix/pdf/search/view/AsyncProgressTask<",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/widget/PrefDialogs$9;

.field final synthetic val$fromPath:Ljava/lang/String;

.field final synthetic val$toPath:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/widget/PrefDialogs$9;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 315
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$9$1;->this$0:Lcom/foobnix/pdf/info/widget/PrefDialogs$9;

    iput-object p2, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$9$1;->val$fromPath:Ljava/lang/String;

    iput-object p3, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$9$1;->val$toPath:Ljava/lang/String;

    invoke-direct {p0}, Lcom/foobnix/pdf/search/view/AsyncProgressTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Object;)Ljava/lang/Boolean;
    .locals 9

    const/4 p1, 0x0

    .line 336
    :try_start_0
    const-string v0, "app-Recent.json"

    invoke-static {v0}, Lcom/foobnix/model/AppProfile;->getAllFiles(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 337
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    .line 338
    new-instance v3, Lorg/librera/JSONArray;

    invoke-static {v1}, Lcom/foobnix/android/utils/IO;->readString(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lorg/librera/JSONArray;-><init>(Ljava/lang/String;)V

    move v4, p1

    move v5, v4

    .line 340
    :goto_1
    invoke-virtual {v3}, Lorg/librera/JSONArray;->length()I

    move-result v6

    if-ge v4, v6, :cond_2

    .line 341
    invoke-virtual {v3, v4}, Lorg/librera/JSONArray;->getJSONObject(I)Lorg/librera/LinkedJSONObject;

    move-result-object v6

    .line 342
    sget-object v7, Lcom/foobnix/model/SimpleMeta;->JSON_PATH:Ljava/lang/String;

    invoke-virtual {v6, v7}, Lorg/librera/LinkedJSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 343
    iget-object v8, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$9$1;->val$fromPath:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-eqz v8, :cond_1

    .line 344
    const-string v5, "Migration-recent path-1"

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v8

    invoke-static {v5, v8}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 345
    iget-object v5, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$9$1;->val$fromPath:Ljava/lang/String;

    iget-object v8, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$9$1;->val$toPath:Ljava/lang/String;

    invoke-virtual {v7, v5, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    .line 346
    sget-object v7, Lcom/foobnix/model/SimpleMeta;->JSON_PATH:Ljava/lang/String;

    invoke-virtual {v6, v7, v5}, Lorg/librera/LinkedJSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/librera/LinkedJSONObject;

    .line 348
    const-string v6, "Migration-recent path-2"

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v6, v5}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    move v5, v2

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_2
    if-eqz v5, :cond_0

    .line 353
    invoke-virtual {v3}, Lorg/librera/JSONArray;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/IO;->writeString(Ljava/io/File;Ljava/lang/String;)Z

    .line 354
    const-string v2, "Migration-recent write"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_0

    .line 362
    :cond_3
    :try_start_1
    const-string v0, "app-Bookmarks.json"

    invoke-static {v0}, Lcom/foobnix/model/AppProfile;->getAllFiles(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 363
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_4
    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    .line 364
    invoke-static {v1}, Lcom/foobnix/android/utils/IO;->readJsonObject(Ljava/io/File;)Lorg/librera/LinkedJSONObject;

    move-result-object v3

    .line 365
    invoke-virtual {v3}, Lorg/librera/LinkedJSONObject;->keys()Ljava/util/Iterator;

    move-result-object v4

    move v5, p1

    .line 367
    :cond_5
    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_6

    .line 368
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 369
    invoke-virtual {v3, v6}, Lorg/librera/LinkedJSONObject;->getJSONObject(Ljava/lang/String;)Lorg/librera/LinkedJSONObject;

    move-result-object v6

    .line 371
    sget-object v7, Lcom/foobnix/model/SimpleMeta;->JSON_PATH:Ljava/lang/String;

    invoke-virtual {v6, v7}, Lorg/librera/LinkedJSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 372
    iget-object v8, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$9$1;->val$fromPath:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_5

    .line 373
    const-string v5, "Migration-BOOKMARK path-1"

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v8

    invoke-static {v5, v8}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 374
    iget-object v5, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$9$1;->val$fromPath:Ljava/lang/String;

    iget-object v8, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$9$1;->val$toPath:Ljava/lang/String;

    invoke-virtual {v7, v5, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    .line 375
    sget-object v7, Lcom/foobnix/model/SimpleMeta;->JSON_PATH:Ljava/lang/String;

    invoke-virtual {v6, v7, v5}, Lorg/librera/LinkedJSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/librera/LinkedJSONObject;

    .line 377
    const-string v6, "Migration-BOOKMARK path-2"

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v6, v5}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    move v5, v2

    goto :goto_3

    :cond_6
    if-eqz v5, :cond_4

    .line 381
    invoke-virtual {v3}, Lorg/librera/LinkedJSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lcom/foobnix/android/utils/IO;->writeString(Ljava/io/File;Ljava/lang/String;)Z

    .line 382
    const-string v3, "Migration-BOOKMARK write "

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    .line 391
    :cond_7
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    .line 387
    :catch_0
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    .line 358
    :catch_1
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

    .line 315
    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/widget/PrefDialogs$9$1;->doInBackground([Ljava/lang/Object;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    .line 318
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$9$1;->this$0:Lcom/foobnix/pdf/info/widget/PrefDialogs$9;

    iget-object v0, v0, Lcom/foobnix/pdf/info/widget/PrefDialogs$9;->val$a:Landroidx/fragment/app/FragmentActivity;

    return-object v0
.end method

.method protected onPostExecute(Ljava/lang/Boolean;)V
    .locals 3

    .line 323
    invoke-super {p0, p1}, Lcom/foobnix/pdf/search/view/AsyncProgressTask;->onPostExecute(Ljava/lang/Object;)V

    .line 324
    sget v0, Lcom/foobnix/sys/TempHolder;->listHash:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    sput v0, Lcom/foobnix/sys/TempHolder;->listHash:I

    .line 325
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v2, Lcom/foobnix/pdf/search/activity/msg/UpdateAllFragments;

    invoke-direct {v2}, Lcom/foobnix/pdf/search/activity/msg/UpdateAllFragments;-><init>()V

    invoke-virtual {v0, v2}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 326
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 327
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$9$1;->this$0:Lcom/foobnix/pdf/info/widget/PrefDialogs$9;

    iget-object p1, p1, Lcom/foobnix/pdf/info/widget/PrefDialogs$9;->val$a:Landroidx/fragment/app/FragmentActivity;

    sget v0, Lcom/foobnix/pdf/info/R$string;->success:I

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 329
    :cond_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$9$1;->this$0:Lcom/foobnix/pdf/info/widget/PrefDialogs$9;

    iget-object p1, p1, Lcom/foobnix/pdf/info/widget/PrefDialogs$9;->val$a:Landroidx/fragment/app/FragmentActivity;

    sget v0, Lcom/foobnix/pdf/info/R$string;->fail:I

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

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

    .line 315
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/widget/PrefDialogs$9$1;->onPostExecute(Ljava/lang/Boolean;)V

    return-void
.end method
