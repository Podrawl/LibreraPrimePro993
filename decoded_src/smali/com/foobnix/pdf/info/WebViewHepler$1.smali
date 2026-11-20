.class Lcom/foobnix/pdf/info/WebViewHepler$1;
.super Landroid/webkit/WebViewClient;
.source "WebViewHepler.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/WebViewHepler;->getBitmap(Ljava/lang/String;Lcom/foobnix/android/utils/ResultResponse;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$init:J

.field final synthetic val$res:Lcom/foobnix/android/utils/ResultResponse;


# direct methods
.method constructor <init>(JLcom/foobnix/android/utils/ResultResponse;)V
    .locals 0

    .line 41
    iput-wide p1, p0, Lcom/foobnix/pdf/info/WebViewHepler$1;->val$init:J

    iput-object p3, p0, Lcom/foobnix/pdf/info/WebViewHepler$1;->val$res:Lcom/foobnix/android/utils/ResultResponse;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 4

    .line 47
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/foobnix/pdf/info/WebViewHepler$1;->val$init:J

    sub-long/2addr v0, v2

    sput-wide v0, Lcom/foobnix/pdf/info/WebViewHepler;->timeout:J

    .line 48
    sget-wide v0, Lcom/foobnix/pdf/info/WebViewHepler;->timeout:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    filled-new-array {p2, p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "WebView onPageFinished"

    invoke-static {p2, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 50
    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenWidth()I

    move-result p1

    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenHeight()I

    move-result p2

    div-int/lit8 p2, p2, 0x2

    sget-object v0, Lcom/foobnix/pdf/info/AppsConfig;->CURRENT_BITMAP_ARGB:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p2, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 51
    new-instance p2, Landroid/graphics/Canvas;

    invoke-direct {p2, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 53
    sget-object v0, Lcom/foobnix/pdf/info/WebViewHepler;->webView:Landroid/webkit/WebView;

    invoke-virtual {v0, p2}, Landroid/webkit/WebView;->draw(Landroid/graphics/Canvas;)V

    .line 54
    iget-object p2, p0, Lcom/foobnix/pdf/info/WebViewHepler$1;->val$res:Lcom/foobnix/android/utils/ResultResponse;

    invoke-interface {p2, p1}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    return-void
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 2

    .line 60
    const-string v0, "WebView shouldOverrideUrlLoading"

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 61
    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method
