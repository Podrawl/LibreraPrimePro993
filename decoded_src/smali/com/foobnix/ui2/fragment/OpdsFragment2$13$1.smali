.class Lcom/foobnix/ui2/fragment/OpdsFragment2$13$1;
.super Lcom/foobnix/pdf/search/view/ProgressTask;
.source "OpdsFragment2.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/OpdsFragment2$13;->run()V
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
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/OpdsFragment2$13;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/OpdsFragment2$13;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 569
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$13$1;->this$1:Lcom/foobnix/ui2/fragment/OpdsFragment2$13;

    invoke-direct {p0}, Lcom/foobnix/pdf/search/view/ProgressTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    .line 580
    const-string p1, "."

    const/4 v0, 0x0

    .line 581
    :try_start_0
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$13$1;->this$1:Lcom/foobnix/ui2/fragment/OpdsFragment2$13;

    iget-object v1, v1, Lcom/foobnix/ui2/fragment/OpdsFragment2$13;->val$link:Lcom/foobnix/opds/Link;

    invoke-virtual {v1}, Lcom/foobnix/opds/Link;->getDownloadName()Ljava/lang/String;

    move-result-object v1

    .line 582
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v2

    iget-object v2, v2, Lcom/foobnix/pdf/info/model/BookCSS;->downlodsPath:Ljava/lang/String;

    invoke-static {v2}, Lcom/foobnix/pdf/info/ExtUtils;->isExteralSD(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 583
    invoke-static {v1}, Lcom/foobnix/pdf/info/ExtUtils;->getMimeType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 585
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v2

    iget-object v2, v2, Lcom/foobnix/pdf/info/model/BookCSS;->downlodsPath:Ljava/lang/String;

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 586
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2$13$1;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v2}, Lcom/foobnix/pdf/info/ExtUtils;->getChildUri(Landroid/content/Context;Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object v2

    .line 587
    iget-object v3, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$13$1;->this$1:Lcom/foobnix/ui2/fragment/OpdsFragment2$13;

    iget-object v3, v3, Lcom/foobnix/ui2/fragment/OpdsFragment2$13;->this$0:Lcom/foobnix/ui2/fragment/OpdsFragment2;

    invoke-virtual {v3}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    invoke-virtual {v3}, Landroidx/fragment/app/FragmentActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-static {v3, v2, p1, v1}, Landroid/provider/DocumentsContract;->createDocument(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 589
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$13$1;->this$1:Lcom/foobnix/ui2/fragment/OpdsFragment2$13;

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/foobnix/ui2/fragment/OpdsFragment2$13;->bookPath:Ljava/lang/String;

    .line 590
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$13$1;->this$1:Lcom/foobnix/ui2/fragment/OpdsFragment2$13;

    iget-object v1, v1, Lcom/foobnix/ui2/fragment/OpdsFragment2$13;->this$0:Lcom/foobnix/ui2/fragment/OpdsFragment2;

    invoke-virtual {v1}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/fragment/app/FragmentActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object p1

    goto/16 :goto_3

    .line 593
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget-boolean v2, v2, Lcom/foobnix/model/AppState;->createBookNameFolder:Z

    if-eqz v2, :cond_1

    .line 594
    new-instance v2, Ljava/io/File;

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v3

    iget-object v3, v3, Lcom/foobnix/pdf/info/model/BookCSS;->downlodsPath:Ljava/lang/String;

    invoke-direct {v2, v3, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 596
    :cond_1
    iget-object v2, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$13$1;->this$1:Lcom/foobnix/ui2/fragment/OpdsFragment2$13;

    iget-object v2, v2, Lcom/foobnix/ui2/fragment/OpdsFragment2$13;->val$link:Lcom/foobnix/opds/Link;

    iget-object v2, v2, Lcom/foobnix/opds/Link;->author:Ljava/lang/String;

    invoke-static {v2}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 597
    new-instance v2, Ljava/io/File;

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v3

    iget-object v3, v3, Lcom/foobnix/pdf/info/model/BookCSS;->downlodsPath:Ljava/lang/String;

    iget-object v4, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$13$1;->this$1:Lcom/foobnix/ui2/fragment/OpdsFragment2$13;

    iget-object v4, v4, Lcom/foobnix/ui2/fragment/OpdsFragment2$13;->val$link:Lcom/foobnix/opds/Link;

    iget-object v4, v4, Lcom/foobnix/opds/Link;->author:Ljava/lang/String;

    invoke-static {v4}, Lcom/foobnix/android/utils/TxtUtils;->fixFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 599
    :cond_2
    new-instance v2, Ljava/io/File;

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v3

    iget-object v3, v3, Lcom/foobnix/pdf/info/model/BookCSS;->downlodsPath:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 603
    :goto_0
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_3

    .line 604
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    .line 609
    :cond_3
    :try_start_1
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 610
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 611
    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    :goto_1
    move-object p1, v4

    goto :goto_2

    .line 614
    :catch_0
    :try_start_2
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v5, 0x32

    invoke-static {v1, v5}, Lcom/foobnix/android/utils/TxtUtils;->substringSmart(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v1}, Lcom/foobnix/pdf/info/ExtUtils;->getFileExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 615
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 616
    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_2
    .catch Ljava/io/FileNotFoundException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_1

    .line 618
    :catch_1
    :try_start_3
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {v1}, Lcom/foobnix/pdf/info/ExtUtils;->getFileExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v3, v2, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 619
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 620
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 626
    :goto_2
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$13$1;->this$1:Lcom/foobnix/ui2/fragment/OpdsFragment2$13;

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/foobnix/ui2/fragment/OpdsFragment2$13;->bookPath:Ljava/lang/String;

    .line 629
    :goto_3
    iget-object v1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$13$1;->this$1:Lcom/foobnix/ui2/fragment/OpdsFragment2$13;

    iget-object v1, v1, Lcom/foobnix/ui2/fragment/OpdsFragment2$13;->val$link:Lcom/foobnix/opds/Link;

    iget-object v1, v1, Lcom/foobnix/opds/Link;->href:Ljava/lang/String;

    .line 632
    new-instance v2, Lokhttp3/Request$Builder;

    invoke-direct {v2}, Lokhttp3/Request$Builder;-><init>()V

    const-string v3, "User-Agent"

    sget-object v4, Lcom/foobnix/opds/OPDS;->USER_AGENT:Ljava/lang/String;

    .line 633
    invoke-virtual {v2, v3, v4}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v2

    const-string v3, "Accept-Language"

    .line 634
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v4

    invoke-virtual {v4}, Lcom/foobnix/model/AppState;->getAppLang()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v2

    new-instance v3, Lokhttp3/CacheControl$Builder;

    invoke-direct {v3}, Lokhttp3/CacheControl$Builder;-><init>()V

    .line 635
    invoke-virtual {v3}, Lokhttp3/CacheControl$Builder;->noCache()Lokhttp3/CacheControl$Builder;

    move-result-object v3

    invoke-virtual {v3}, Lokhttp3/CacheControl$Builder;->build()Lokhttp3/CacheControl;

    move-result-object v3

    invoke-virtual {v2, v3}, Lokhttp3/Request$Builder;->cacheControl(Lokhttp3/CacheControl;)Lokhttp3/Request$Builder;

    move-result-object v2

    invoke-virtual {v2, v1}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v1

    .line 636
    invoke-virtual {v1}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v1

    .line 638
    sget-object v2, Lcom/foobnix/opds/OPDS;->client:Lokhttp3/OkHttpClient;

    .line 639
    invoke-virtual {v2, v1}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v1

    .line 640
    invoke-interface {v1}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v1

    .line 642
    invoke-static {p1}, Lokio/Okio;->sink(Ljava/io/OutputStream;)Lokio/Sink;

    move-result-object v2

    invoke-static {v2}, Lokio/Okio;->buffer(Lokio/Sink;)Lokio/BufferedSink;

    move-result-object v2

    .line 643
    invoke-virtual {v1}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v1

    invoke-virtual {v1}, Lokhttp3/ResponseBody;->source()Lokio/BufferedSource;

    move-result-object v1

    invoke-interface {v2, v1}, Lokio/BufferedSink;->writeAll(Lokio/Source;)J

    .line 644
    invoke-interface {v2}, Lokio/BufferedSink;->close()V

    .line 646
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    .line 648
    const-string p1, "Download finish"

    new-array v1, v0, [Ljava/lang/Object;

    invoke-static {p1, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    const/4 p1, 0x1

    .line 654
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :catch_2
    move-exception p1

    .line 651
    new-array v1, v0, [Ljava/lang/Object;

    invoke-static {p1, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 652
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    .line 572
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$13$1;->this$1:Lcom/foobnix/ui2/fragment/OpdsFragment2$13;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/OpdsFragment2$13;->this$0:Lcom/foobnix/ui2/fragment/OpdsFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->getContext()Landroid/content/Context;

    move-result-object v0

    return-object v0
.end method

.method protected onPostExecute(Ljava/lang/Object;)V
    .locals 2

    .line 667
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$13$1;->this$1:Lcom/foobnix/ui2/fragment/OpdsFragment2$13;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/OpdsFragment2$13;->this$0:Lcom/foobnix/ui2/fragment/OpdsFragment2;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->MyProgressBar:Lcom/foobnix/pdf/info/view/MyProgressBar;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/view/MyProgressBar;->setVisibility(I)V

    .line 668
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    const/4 v0, 0x1

    if-nez p1, :cond_0

    .line 669
    invoke-virtual {p0}, Lcom/foobnix/ui2/fragment/OpdsFragment2$13$1;->getContext()Landroid/content/Context;

    move-result-object p1

    sget v1, Lcom/foobnix/pdf/info/R$string;->loading_error:I

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 672
    :cond_0
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$13$1;->this$1:Lcom/foobnix/ui2/fragment/OpdsFragment2$13;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/OpdsFragment2$13;->val$link:Lcom/foobnix/opds/Link;

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$13$1;->this$1:Lcom/foobnix/ui2/fragment/OpdsFragment2$13;

    iget-object v1, v1, Lcom/foobnix/ui2/fragment/OpdsFragment2$13;->bookPath:Ljava/lang/String;

    iput-object v1, p1, Lcom/foobnix/opds/Link;->filePath:Ljava/lang/String;

    .line 674
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$13$1;->this$1:Lcom/foobnix/ui2/fragment/OpdsFragment2$13;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/OpdsFragment2$13;->bookPath:Ljava/lang/String;

    invoke-static {p1}, Lcom/foobnix/pdf/info/ExtUtils;->isExteralSD(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 675
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object p1

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$13$1;->this$1:Lcom/foobnix/ui2/fragment/OpdsFragment2$13;

    iget-object v1, v1, Lcom/foobnix/ui2/fragment/OpdsFragment2$13;->bookPath:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/foobnix/ui2/AppDB;->getOrCreate(Ljava/lang/String;)Lcom/foobnix/dao2/FileMeta;

    move-result-object p1

    .line 676
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/foobnix/dao2/FileMeta;->setIsSearchBook(Ljava/lang/Boolean;)V

    .line 677
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/foobnix/ui2/AppDB;->save(Lcom/foobnix/dao2/FileMeta;)V

    .line 680
    :cond_1
    sget p1, Lcom/foobnix/sys/TempHolder;->listHash:I

    add-int/2addr p1, v0

    sput p1, Lcom/foobnix/sys/TempHolder;->listHash:I

    .line 683
    :goto_0
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$13$1;->this$1:Lcom/foobnix/ui2/fragment/OpdsFragment2$13;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/OpdsFragment2$13;->this$0:Lcom/foobnix/ui2/fragment/OpdsFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/OpdsFragment2;->clearEmpty()V

    return-void
.end method

.method protected onPreExecute()V
    .locals 2

    .line 660
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/OpdsFragment2$13$1;->this$1:Lcom/foobnix/ui2/fragment/OpdsFragment2$13;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/OpdsFragment2$13;->this$0:Lcom/foobnix/ui2/fragment/OpdsFragment2;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/OpdsFragment2;->MyProgressBar:Lcom/foobnix/pdf/info/view/MyProgressBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/view/MyProgressBar;->setVisibility(I)V

    return-void
.end method
