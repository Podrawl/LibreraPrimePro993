.class Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8$1;
.super Landroid/os/AsyncTask;
.source "AddCatalogDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;

.field final synthetic val$feedUrl:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;Ljava/lang/String;)V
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

    .line 229
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8$1;->this$0:Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;

    iput-object p2, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8$1;->val$feedUrl:Ljava/lang/String;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method

.method static synthetic lambda$doInBackground$0(Landroid/widget/EditText;Ljava/lang/String;)V
    .locals 0

    .line 239
    invoke-virtual {p0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    const/4 p1, 0x5

    .line 232
    new-array p1, p1, [Ljava/lang/String;

    const/4 v0, 0x0

    const-string v1, ""

    aput-object v1, p1, v0

    const/4 v0, 0x1

    const-string v2, "/opds"

    aput-object v2, p1, v0

    const/4 v0, 0x2

    const-string v2, ":8080"

    aput-object v2, p1, v0

    const/4 v0, 0x3

    const-string v2, ":8080/opds"

    aput-object v2, p1, v0

    const/4 v0, 0x4

    const-string v2, "/opds/v1.2/catalog"

    aput-object v2, p1, v0

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    .line 233
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 234
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8$1;->val$feedUrl:Ljava/lang/String;

    const-string v4, "/"

    invoke-static {v3, v4, v1}, Lcom/foobnix/android/utils/TxtUtils;->replaceLast(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 235
    const-string v2, "OPDS-uri"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 236
    iget-object v2, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8$1;->this$0:Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;

    iget-object v2, v2, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;->val$a:Landroid/app/Activity;

    invoke-static {v0, v2}, Lcom/foobnix/opds/OPDS;->getFeed(Ljava/lang/String;Landroid/content/Context;)Lcom/foobnix/opds/Feed;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 237
    iget-object v3, v2, Lcom/foobnix/opds/Feed;->entries:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    .line 238
    const-string p1, "OPDS-uri-success"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 239
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8$1;->this$0:Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;

    iget-object p1, p1, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8$1;->this$0:Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;

    iget-object v1, v1, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;->val$url:Landroid/widget/EditText;

    new-instance v3, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8$1$$ExternalSyntheticLambda0;

    invoke-direct {v3, v1, v0}, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8$1$$ExternalSyntheticLambda0;-><init>(Landroid/widget/EditText;Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-object v2

    .line 243
    :cond_1
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8$1;->val$feedUrl:Ljava/lang/String;

    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8$1;->this$0:Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;

    iget-object v0, v0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;->val$a:Landroid/app/Activity;

    invoke-static {p1, v0}, Lcom/foobnix/opds/OPDS;->getFeed(Ljava/lang/String;Landroid/content/Context;)Lcom/foobnix/opds/Feed;

    move-result-object p1

    return-object p1
.end method

.method protected onPostExecute(Ljava/lang/Object;)V
    .locals 6

    const/4 v0, 0x0

    .line 256
    :try_start_0
    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8$1;->this$0:Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;

    iget-object v1, v1, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;->val$MyProgressBar:Lcom/foobnix/pdf/info/view/MyProgressBar;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Lcom/foobnix/pdf/info/view/MyProgressBar;->setVisibility(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v1, -0x1

    .line 257
    const-string v2, "assets://opds/web.png"

    if-eqz p1, :cond_3

    :try_start_1
    move-object v3, p1

    check-cast v3, Lcom/foobnix/opds/Feed;

    iget-object v3, v3, Lcom/foobnix/opds/Feed;->entries:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_1

    .line 276
    :cond_0
    check-cast p1, Lcom/foobnix/opds/Feed;

    .line 277
    iget-object v3, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8$1;->this$0:Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;

    iget-object v3, v3, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;->val$name:Landroid/widget/EditText;

    iget-object v4, p1, Lcom/foobnix/opds/Feed;->title:Ljava/lang/String;

    invoke-static {v4}, Lcom/foobnix/android/utils/TxtUtils;->nullToEmpty(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 278
    iget-object v3, p1, Lcom/foobnix/opds/Feed;->subtitle:Ljava/lang/String;

    invoke-static {v3}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 279
    iget-object v3, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8$1;->this$0:Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;

    iget-object v3, v3, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;->val$description:Landroid/widget/EditText;

    iget-object v4, p1, Lcom/foobnix/opds/Feed;->subtitle:Ljava/lang/String;

    invoke-static {v4}, Lcom/foobnix/android/utils/TxtUtils;->nullToEmpty(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 282
    :cond_1
    iget-object v3, p1, Lcom/foobnix/opds/Feed;->icon:Ljava/lang/String;

    if-eqz v3, :cond_2

    .line 283
    iget-object v2, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8$1;->this$0:Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;

    iget-object v2, v2, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;->val$image:Landroid/widget/ImageView;

    invoke-virtual {v2, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 284
    iget-object v2, p1, Lcom/foobnix/opds/Feed;->icon:Ljava/lang/String;

    iget-object v3, p1, Lcom/foobnix/opds/Feed;->homeUrl:Ljava/lang/String;

    invoke-static {v2, v3}, Lcom/foobnix/opds/Hrefs;->fixHref(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p1, Lcom/foobnix/opds/Feed;->icon:Ljava/lang/String;

    .line 285
    iget-object v2, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8$1;->this$0:Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;

    iget-object v2, v2, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;->val$image:Landroid/widget/ImageView;

    iget-object v3, p1, Lcom/foobnix/opds/Feed;->icon:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 286
    const-string v2, "feed.icon"

    iget-object v3, p1, Lcom/foobnix/opds/Feed;->icon:Ljava/lang/String;

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 287
    iget-object v2, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8$1;->this$0:Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;

    iget-object v2, v2, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;->val$a:Landroid/app/Activity;

    invoke-static {v2}, Lcom/foobnix/pdf/info/IMG;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v2

    iget-object p1, p1, Lcom/foobnix/opds/Feed;->icon:Ljava/lang/String;

    invoke-virtual {v2, p1}, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object p1

    iget-object v2, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8$1;->this$0:Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;

    iget-object v2, v2, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;->val$image:Landroid/widget/ImageView;

    invoke-virtual {p1, v2}, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;

    goto :goto_0

    .line 289
    :cond_2
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8$1;->this$0:Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;

    iget-object p1, p1, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;->val$image:Landroid/widget/ImageView;

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 292
    :goto_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8$1;->this$0:Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;

    iget-object p1, p1, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;->val$infoDialog:Landroid/app/AlertDialog;

    invoke-virtual {p1, v1}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p1

    sget v1, Lcom/foobnix/pdf/info/R$string;->ok:I

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setText(I)V

    return-void

    :cond_3
    :goto_1
    if-eqz p1, :cond_4

    .line 258
    check-cast p1, Lcom/foobnix/opds/Feed;

    iget-boolean p1, p1, Lcom/foobnix/opds/Feed;->isNeedLoginPassword:Z

    if-eqz p1, :cond_4

    .line 259
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8$1;->this$0:Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;

    iget-object p1, p1, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8$1;->val$feedUrl:Ljava/lang/String;

    new-instance v2, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8$1$1;

    invoke-direct {v2, p0}, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8$1$1;-><init>(Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8$1;)V

    invoke-static {p1, v1, v2}, Lcom/foobnix/pdf/info/widget/AddCatalogDialog;->showDialogLogin(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void

    .line 268
    :cond_4
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8$1;->this$0:Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;

    iget-object p1, p1, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;->val$a:Landroid/app/Activity;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8$1;->this$0:Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;

    iget-object v4, v4, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;->val$a:Landroid/app/Activity;

    sget v5, Lcom/foobnix/pdf/info/R$string;->incorrect_value:I

    invoke-virtual {v4, v5}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " OPDS "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8$1;->val$feedUrl:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    invoke-static {p1, v3, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 269
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8$1;->this$0:Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;

    iget-object p1, p1, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;->val$infoDialog:Landroid/app/AlertDialog;

    invoke-virtual {p1, v1}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p1

    sget v1, Lcom/foobnix/pdf/info/R$string;->add:I

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setText(I)V

    .line 270
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8$1;->this$0:Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;

    iget-object p1, p1, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;->val$addAsWEb:Landroid/widget/CheckBox;

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 271
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8$1;->this$0:Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;

    iget-object p1, p1, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;->val$name:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8$1;->val$feedUrl:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 272
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8$1;->this$0:Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;

    iget-object p1, p1, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;->val$image:Landroid/widget/ImageView;

    invoke-virtual {p1, v2}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 294
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method protected onPreExecute()V
    .locals 2

    .line 248
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8$1;->this$0:Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;

    iget-object v0, v0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;->val$MyProgressBar:Lcom/foobnix/pdf/info/view/MyProgressBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/view/MyProgressBar;->setVisibility(I)V

    .line 249
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8$1;->this$0:Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;

    iget-object v0, v0, Lcom/foobnix/pdf/info/widget/AddCatalogDialog$8;->val$image:Landroid/widget/ImageView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method
