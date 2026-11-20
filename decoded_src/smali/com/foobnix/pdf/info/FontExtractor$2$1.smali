.class Lcom/foobnix/pdf/info/FontExtractor$2$1;
.super Lcom/foobnix/pdf/search/view/ProgressTask;
.source "FontExtractor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/FontExtractor$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/foobnix/pdf/search/view/ProgressTask<",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# instance fields
.field progressDialog:Landroid/app/ProgressDialog;

.field final synthetic this$0:Lcom/foobnix/pdf/info/FontExtractor$2;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/FontExtractor$2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 178
    iput-object p1, p0, Lcom/foobnix/pdf/info/FontExtractor$2$1;->this$0:Lcom/foobnix/pdf/info/FontExtractor$2;

    invoke-direct {p0}, Lcom/foobnix/pdf/search/view/ProgressTask;-><init>()V

    return-void
.end method

.method private downloadFontFile(Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .line 218
    const-string v0, "Download from"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 219
    sget-object v0, Lcom/foobnix/model/AppProfile;->FONT_LOCAL_ZIP:Ljava/io/File;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Download to  "

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 220
    sget-object v0, Lcom/foobnix/model/AppProfile;->FONT_LOCAL_ZIP:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 222
    new-instance v0, Lokhttp3/Request$Builder;

    invoke-direct {v0}, Lokhttp3/Request$Builder;-><init>()V

    new-instance v1, Lokhttp3/CacheControl$Builder;

    invoke-direct {v1}, Lokhttp3/CacheControl$Builder;-><init>()V

    .line 223
    invoke-virtual {v1}, Lokhttp3/CacheControl$Builder;->noCache()Lokhttp3/CacheControl$Builder;

    move-result-object v1

    invoke-virtual {v1}, Lokhttp3/CacheControl$Builder;->build()Lokhttp3/CacheControl;

    move-result-object v1

    invoke-virtual {v0, v1}, Lokhttp3/Request$Builder;->cacheControl(Lokhttp3/CacheControl;)Lokhttp3/Request$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p1

    .line 224
    invoke-virtual {p1}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p1

    .line 226
    sget-object v0, Lcom/foobnix/opds/OPDS;->client:Lokhttp3/OkHttpClient;

    .line 227
    invoke-virtual {v0, p1}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object p1

    .line 228
    invoke-interface {p1}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object p1

    .line 230
    invoke-virtual {p1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->source()Lokio/BufferedSource;

    .line 231
    new-instance v0, Ljava/io/FileOutputStream;

    sget-object v1, Lcom/foobnix/model/AppProfile;->FONT_LOCAL_ZIP:Ljava/io/File;

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 232
    invoke-static {v0}, Lokio/Okio;->sink(Ljava/io/OutputStream;)Lokio/Sink;

    move-result-object v1

    invoke-static {v1}, Lokio/Okio;->buffer(Lokio/Sink;)Lokio/BufferedSink;

    move-result-object v1

    .line 233
    invoke-virtual {p1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/ResponseBody;->source()Lokio/BufferedSource;

    move-result-object p1

    invoke-interface {v1, p1}, Lokio/BufferedSink;->writeAll(Lokio/Source;)J

    .line 234
    invoke-interface {v1}, Lokio/BufferedSink;->close()V

    .line 235
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    const/4 p1, 0x0

    .line 197
    :try_start_0
    sget-object v0, Lcom/foobnix/pdf/info/FontExtractor;->FONT_HTTP_ZIP1:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/foobnix/pdf/info/FontExtractor$2$1;->downloadFontFile(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 199
    new-array v1, p1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 202
    :goto_0
    invoke-static {}, Lcom/foobnix/pdf/info/FontExtractor;->hasZipFonts()Z

    move-result v0

    if-nez v0, :cond_0

    .line 204
    :try_start_1
    sget-object v0, Lcom/foobnix/pdf/info/FontExtractor;->FONT_HTTP_ZIP2:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/foobnix/pdf/info/FontExtractor$2$1;->downloadFontFile(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    .line 206
    new-array p1, p1, [Ljava/lang/Object;

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 209
    :cond_0
    :goto_1
    invoke-static {}, Lcom/foobnix/pdf/info/FontExtractor;->hasZipFonts()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 210
    sget-object p1, Lcom/foobnix/model/AppProfile;->FONT_LOCAL_ZIP:Ljava/io/File;

    invoke-static {p1}, Lcom/foobnix/pdf/info/FontExtractor;->copyFontsFromZip(Ljava/io/File;)V

    const/4 p1, 0x1

    .line 211
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    .line 182
    iget-object v0, p0, Lcom/foobnix/pdf/info/FontExtractor$2$1;->this$0:Lcom/foobnix/pdf/info/FontExtractor$2;

    iget-object v0, v0, Lcom/foobnix/pdf/info/FontExtractor$2;->val$a:Landroid/app/Activity;

    return-object v0
.end method

.method protected onPostExecute(Ljava/lang/Object;)V
    .locals 3

    .line 240
    iget-object v0, p0, Lcom/foobnix/pdf/info/FontExtractor$2$1;->progressDialog:Landroid/app/ProgressDialog;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 242
    :try_start_0
    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 244
    new-array v2, v1, [Ljava/lang/Object;

    invoke-static {v0, v2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :cond_0
    :goto_0
    if-nez p1, :cond_1

    .line 248
    iget-object p1, p0, Lcom/foobnix/pdf/info/FontExtractor$2$1;->this$0:Lcom/foobnix/pdf/info/FontExtractor$2;

    iget-object p1, p1, Lcom/foobnix/pdf/info/FontExtractor$2;->val$a:Landroid/app/Activity;

    sget v0, Lcom/foobnix/pdf/info/R$string;->msg_unexpected_error:I

    const/4 v2, 0x1

    invoke-static {p1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 250
    :cond_1
    iget-object p1, p0, Lcom/foobnix/pdf/info/FontExtractor$2$1;->this$0:Lcom/foobnix/pdf/info/FontExtractor$2;

    iget-object p1, p1, Lcom/foobnix/pdf/info/FontExtractor$2;->val$label1:Landroid/view/View;

    invoke-static {}, Lcom/foobnix/pdf/info/FontExtractor;->hasZipFonts()Z

    move-result v0

    if-eqz v0, :cond_2

    const/16 v1, 0x8

    :cond_2
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 251
    invoke-static {}, Lcom/foobnix/pdf/info/FontExtractor;->hasZipFonts()Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/foobnix/pdf/info/FontExtractor$2$1;->this$0:Lcom/foobnix/pdf/info/FontExtractor$2;

    iget-object p1, p1, Lcom/foobnix/pdf/info/FontExtractor$2;->val$label2:Landroid/view/View;

    if-eqz p1, :cond_3

    .line 252
    iget-object p1, p0, Lcom/foobnix/pdf/info/FontExtractor$2$1;->this$0:Lcom/foobnix/pdf/info/FontExtractor$2;

    iget-object p1, p1, Lcom/foobnix/pdf/info/FontExtractor$2;->val$label2:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->performClick()Z

    :cond_3
    return-void
.end method

.method protected onPreExecute()V
    .locals 3

    .line 189
    iget-object v0, p0, Lcom/foobnix/pdf/info/FontExtractor$2$1;->this$0:Lcom/foobnix/pdf/info/FontExtractor$2;

    iget-object v0, v0, Lcom/foobnix/pdf/info/FontExtractor$2;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/foobnix/pdf/info/FontExtractor$2$1;->this$0:Lcom/foobnix/pdf/info/FontExtractor$2;

    iget-object v1, v1, Lcom/foobnix/pdf/info/FontExtractor$2;->val$a:Landroid/app/Activity;

    sget v2, Lcom/foobnix/pdf/info/R$string;->please_wait:I

    invoke-virtual {v1, v2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/view/MyProgressDialog;->show(Landroid/content/Context;Ljava/lang/String;)Landroid/app/ProgressDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/pdf/info/FontExtractor$2$1;->progressDialog:Landroid/app/ProgressDialog;

    return-void
.end method
