.class Lcom/foobnix/android/utils/WebViewUtils$1;
.super Ljava/lang/Object;
.source "WebViewUtils.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/android/utils/WebViewUtils;->renterToPng(Ljava/lang/String;Ljava/lang/String;Ljava/io/OutputStream;Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$isMath:Z

.field final synthetic val$lock:Ljava/lang/Object;

.field final synthetic val$os:Ljava/io/OutputStream;


# direct methods
.method constructor <init>(ZLjava/io/OutputStream;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 102
    iput-boolean p1, p0, Lcom/foobnix/android/utils/WebViewUtils$1;->val$isMath:Z

    iput-object p2, p0, Lcom/foobnix/android/utils/WebViewUtils$1;->val$os:Ljava/io/OutputStream;

    iput-object p3, p0, Lcom/foobnix/android/utils/WebViewUtils$1;->val$lock:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 106
    :try_start_0
    const-string/jumbo v0, "web.getContentHeight()"

    sget-object v1, Lcom/foobnix/android/utils/WebViewUtils;->web:Landroid/webkit/WebView;

    invoke-virtual {v1}, Landroid/webkit/WebView;->getContentHeight()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 108
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenMinWH()I

    move-result v0

    sget-object v1, Lcom/foobnix/android/utils/WebViewUtils;->web:Landroid/webkit/WebView;

    invoke-virtual {v1}, Landroid/webkit/WebView;->getContentHeight()I

    move-result v1

    int-to-double v1, v1

    const-wide v3, 0x3ff199999999999aL    # 1.1

    mul-double/2addr v1, v3

    double-to-int v1, v1

    sget-object v2, Lcom/foobnix/pdf/info/AppsConfig;->CURRENT_BITMAP_ARGB:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 109
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    if-lez v1, :cond_1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    if-lez v1, :cond_1

    .line 110
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 111
    sget-object v2, Lcom/foobnix/android/utils/WebViewUtils;->web:Landroid/webkit/WebView;

    invoke-virtual {v2, v1}, Landroid/webkit/WebView;->draw(Landroid/graphics/Canvas;)V

    .line 113
    iget-boolean v1, p0, Lcom/foobnix/android/utils/WebViewUtils$1;->val$isMath:Z

    if-eqz v1, :cond_0

    .line 114
    invoke-static {v0, v0}, Lcom/foobnix/sys/ImageExtractor;->cropBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 116
    :cond_0
    sget-object v1, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    .line 117
    iget-object v2, p0, Lcom/foobnix/android/utils/WebViewUtils$1;->val$os:Ljava/io/OutputStream;

    const/16 v3, 0x64

    invoke-virtual {v0, v1, v3, v2}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 118
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 125
    :cond_1
    iget-object v0, p0, Lcom/foobnix/android/utils/WebViewUtils$1;->val$lock:Ljava/lang/Object;

    monitor-enter v0

    .line 126
    :try_start_1
    iget-object v1, p0, Lcom/foobnix/android/utils/WebViewUtils$1;->val$lock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notify()V

    .line 127
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1

    :catchall_1
    move-exception v0

    goto :goto_0

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 121
    :try_start_2
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 125
    iget-object v0, p0, Lcom/foobnix/android/utils/WebViewUtils$1;->val$lock:Ljava/lang/Object;

    monitor-enter v0

    .line 126
    :try_start_3
    iget-object v1, p0, Lcom/foobnix/android/utils/WebViewUtils$1;->val$lock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notify()V

    .line 127
    monitor-exit v0

    return-void

    :catchall_2
    move-exception v1

    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    throw v1

    .line 125
    :goto_0
    iget-object v1, p0, Lcom/foobnix/android/utils/WebViewUtils$1;->val$lock:Ljava/lang/Object;

    monitor-enter v1

    .line 126
    :try_start_4
    iget-object v2, p0, Lcom/foobnix/android/utils/WebViewUtils$1;->val$lock:Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Object;->notify()V

    .line 127
    monitor-exit v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 128
    throw v0

    :catchall_3
    move-exception v0

    .line 127
    :try_start_5
    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    throw v0
.end method
