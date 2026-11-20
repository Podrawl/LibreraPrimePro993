.class public Lcom/foobnix/pdf/info/WebViewHepler;
.super Ljava/lang/Object;
.source "WebViewHepler.java"


# static fields
.field public static final lock:Ljava/util/concurrent/locks/ReentrantLock;

.field static timeout:J

.field public static webView:Landroid/webkit/WebView;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 21
    new-instance v0, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    sput-object v0, Lcom/foobnix/pdf/info/WebViewHepler;->lock:Ljava/util/concurrent/locks/ReentrantLock;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getBitmap(Ljava/lang/String;Lcom/foobnix/android/utils/ResultResponse;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Landroid/graphics/Bitmap;",
            ">;)V"
        }
    .end annotation

    .line 40
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 41
    sget-object v2, Lcom/foobnix/pdf/info/WebViewHepler;->webView:Landroid/webkit/WebView;

    new-instance v3, Lcom/foobnix/pdf/info/WebViewHepler$1;

    invoke-direct {v3, v0, v1, p1}, Lcom/foobnix/pdf/info/WebViewHepler$1;-><init>(JLcom/foobnix/android/utils/ResultResponse;)V

    invoke-virtual {v2, v3}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 65
    sget-object p1, Lcom/foobnix/pdf/info/WebViewHepler;->webView:Landroid/webkit/WebView;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "file://"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    return-void
.end method

.method public static init(Landroid/content/Context;)V
    .locals 3

    .line 29
    new-instance v0, Landroid/webkit/WebView;

    invoke-direct {v0, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/foobnix/pdf/info/WebViewHepler;->webView:Landroid/webkit/WebView;

    .line 30
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenWidth()I

    move-result p0

    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenHeight()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v2, p0, v1}, Landroid/webkit/WebView;->layout(IIII)V

    .line 32
    sget-object p0, Lcom/foobnix/pdf/info/WebViewHepler;->webView:Landroid/webkit/WebView;

    invoke-virtual {p0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 33
    sget-object p0, Lcom/foobnix/pdf/info/WebViewHepler;->webView:Landroid/webkit/WebView;

    invoke-virtual {p0, v0}, Landroid/webkit/WebView;->setFocusable(Z)V

    .line 34
    sget-object p0, Lcom/foobnix/pdf/info/WebViewHepler;->webView:Landroid/webkit/WebView;

    const-string v0, "file://error.html"

    invoke-virtual {p0, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    return-void
.end method
