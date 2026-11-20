.class Lcom/foobnix/sys/LibreraAppGlideModule$1$1;
.super Ljava/lang/Object;
.source "LibreraAppGlideModule.java"

# interfaces
.implements Lcom/bumptech/glide/load/data/DataFetcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/sys/LibreraAppGlideModule$1;->buildLoadData(Ljava/lang/String;IILcom/bumptech/glide/load/Options;)Lcom/bumptech/glide/load/model/ModelLoader$LoadData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/bumptech/glide/load/data/DataFetcher<",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation


# instance fields
.field volatile isCanced:Z

.field final synthetic val$s:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/foobnix/sys/LibreraAppGlideModule$1;Ljava/lang/String;)V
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

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 62
    iput-object p2, p0, Lcom/foobnix/sys/LibreraAppGlideModule$1$1;->val$s:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 63
    iput-boolean p1, p0, Lcom/foobnix/sys/LibreraAppGlideModule$1$1;->isCanced:Z

    return-void
.end method


# virtual methods
.method public cancel()V
    .locals 2

    const/4 v0, 0x1

    .line 127
    iput-boolean v0, p0, Lcom/foobnix/sys/LibreraAppGlideModule$1$1;->isCanced:Z

    .line 128
    iget-object v0, p0, Lcom/foobnix/sys/LibreraAppGlideModule$1$1;->val$s:Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "LibreraAppGlideModule cancel"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method

.method public cleanup()V
    .locals 2

    const/4 v0, 0x1

    .line 119
    iput-boolean v0, p0, Lcom/foobnix/sys/LibreraAppGlideModule$1$1;->isCanced:Z

    .line 120
    iget-object v0, p0, Lcom/foobnix/sys/LibreraAppGlideModule$1$1;->val$s:Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "LibreraAppGlideModule cleanup"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method

.method public getDataClass()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation

    .line 135
    const-class v0, Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public getDataSource()Lcom/bumptech/glide/load/DataSource;
    .locals 1

    .line 141
    sget-object v0, Lcom/bumptech/glide/load/DataSource;->LOCAL:Lcom/bumptech/glide/load/DataSource;

    return-object v0
.end method

.method public loadData(Lcom/bumptech/glide/Priority;Lcom/bumptech/glide/load/data/DataFetcher$DataCallback;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/bumptech/glide/Priority;",
            "Lcom/bumptech/glide/load/data/DataFetcher$DataCallback<",
            "-",
            "Landroid/graphics/Bitmap;",
            ">;)V"
        }
    .end annotation

    .line 69
    const-string p1, ""

    :try_start_0
    iget-boolean v0, p0, Lcom/foobnix/sys/LibreraAppGlideModule$1$1;->isCanced:Z

    if-eqz v0, :cond_0

    return-void

    .line 72
    :cond_0
    iget-object v0, p0, Lcom/foobnix/sys/LibreraAppGlideModule$1$1;->val$s:Ljava/lang/String;

    sget-object v1, Lcom/foobnix/sys/LibreraAppGlideModule;->path:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 73
    sget-object v0, Lcom/foobnix/sys/LibreraAppGlideModule;->cache:Landroid/graphics/Bitmap;

    invoke-interface {p2, v0}, Lcom/bumptech/glide/load/data/DataFetcher$DataCallback;->onDataReady(Ljava/lang/Object;)V

    return-void

    .line 76
    :cond_1
    const-string v0, "LibreraAppGlideModule loadData"

    iget-object v1, p0, Lcom/foobnix/sys/LibreraAppGlideModule$1$1;->val$s:Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 77
    sget-object v0, Lcom/foobnix/LibreraApp;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/foobnix/sys/ImageExtractor;->getInstance(Landroid/content/Context;)Lcom/foobnix/sys/ImageExtractor;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/sys/LibreraAppGlideModule$1$1;->val$s:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/foobnix/sys/ImageExtractor;->getStream(Ljava/lang/String;Ljava/lang/Object;)Ljava/io/InputStream;

    move-result-object v0

    .line 78
    instance-of v1, v0, Lcom/foobnix/sys/InputStreamBitmap;

    if-eqz v1, :cond_4

    .line 79
    move-object v1, v0

    check-cast v1, Lcom/foobnix/sys/InputStreamBitmap;

    invoke-virtual {v1}, Lcom/foobnix/sys/InputStreamBitmap;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 80
    const-string v2, "Bitmap-test-1-cancel"

    if-nez v1, :cond_2

    .line 82
    :try_start_1
    sget-object v1, Lcom/foobnix/LibreraApp;->context:Landroid/content/Context;

    invoke-static {v1}, Lcom/foobnix/sys/ImageExtractor;->getInstance(Landroid/content/Context;)Lcom/foobnix/sys/ImageExtractor;

    move-result-object v1

    iget-object v3, p0, Lcom/foobnix/sys/LibreraAppGlideModule$1$1;->val$s:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lcom/foobnix/sys/ImageExtractor;->proccessOtherPage(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    if-nez v1, :cond_2

    .line 84
    iget-object v3, p0, Lcom/foobnix/sys/LibreraAppGlideModule$1$1;->val$s:Ljava/lang/String;

    filled-new-array {v1, v3}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 85
    const-string v1, "#error null"

    invoke-static {v1, p1}, Lcom/foobnix/sys/ImageExtractor;->messageFileBitmap(Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-interface {p2, v1}, Lcom/bumptech/glide/load/data/DataFetcher$DataCallback;->onDataReady(Ljava/lang/Object;)V

    .line 86
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-void

    .line 91
    :cond_2
    iget-boolean v3, p0, Lcom/foobnix/sys/LibreraAppGlideModule$1$1;->isCanced:Z

    if-eqz v3, :cond_3

    .line 92
    iget-object v3, p0, Lcom/foobnix/sys/LibreraAppGlideModule$1$1;->val$s:Ljava/lang/String;

    filled-new-array {v1, v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 93
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 94
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-void

    .line 98
    :cond_3
    const-string v2, "Bitmap-test-1"

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v5

    filled-new-array {v1, v3, v4, v5}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 99
    invoke-interface {p2, v1}, Lcom/bumptech/glide/load/data/DataFetcher$DataCallback;->onDataReady(Ljava/lang/Object;)V

    .line 101
    iget-object v2, p0, Lcom/foobnix/sys/LibreraAppGlideModule$1$1;->val$s:Ljava/lang/String;

    sput-object v2, Lcom/foobnix/sys/LibreraAppGlideModule;->path:Ljava/lang/String;

    .line 102
    sput-object v1, Lcom/foobnix/sys/LibreraAppGlideModule;->cache:Landroid/graphics/Bitmap;

    goto :goto_0

    .line 104
    :cond_4
    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-interface {p2, v1}, Lcom/bumptech/glide/load/data/DataFetcher$DataCallback;->onDataReady(Ljava/lang/Object;)V

    .line 105
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 107
    :goto_0
    const-string v1, "LibreraAppGlideModule onDataReady"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 110
    const-string v1, "#error"

    invoke-static {v1, p1}, Lcom/foobnix/sys/ImageExtractor;->messageFileBitmap(Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-interface {p2, p1}, Lcom/bumptech/glide/load/data/DataFetcher$DataCallback;->onDataReady(Ljava/lang/Object;)V

    const/4 p1, 0x0

    .line 112
    new-array p1, p1, [Ljava/lang/Object;

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method
