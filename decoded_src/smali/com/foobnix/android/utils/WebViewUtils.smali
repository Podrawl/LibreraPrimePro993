.class public Lcom/foobnix/android/utils/WebViewUtils;
.super Ljava/lang/Object;
.source "WebViewUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/foobnix/android/utils/WebViewUtils$WebAppInterface;
    }
.end annotation


# static fields
.field public static handler:Landroid/os/Handler;

.field public static web:Landroid/webkit/WebView;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 36
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/foobnix/android/utils/WebViewUtils;->handler:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static init(Landroid/content/Context;)V
    .locals 3

    if-nez p0, :cond_0

    goto :goto_0

    .line 42
    :cond_0
    sget-object v0, Lcom/foobnix/android/utils/WebViewUtils;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_1

    :goto_0
    return-void

    :cond_1
    const/4 v0, 0x0

    .line 48
    :try_start_0
    new-instance v1, Landroid/webkit/WebView;

    invoke-direct {v1, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/foobnix/android/utils/WebViewUtils;->web:Landroid/webkit/WebView;

    .line 50
    invoke-virtual {v1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p0

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 51
    sget-object p0, Lcom/foobnix/android/utils/WebViewUtils;->web:Landroid/webkit/WebView;

    invoke-virtual {p0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/webkit/WebSettings;->setSupportZoom(Z)V

    .line 52
    sget-object p0, Lcom/foobnix/android/utils/WebViewUtils;->web:Landroid/webkit/WebView;

    invoke-virtual {p0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    .line 53
    sget-object p0, Lcom/foobnix/android/utils/WebViewUtils;->web:Landroid/webkit/WebView;

    invoke-virtual {p0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    .line 56
    invoke-static {}, Landroid/webkit/WebView;->enableSlowWholeDocumentDraw()V

    .line 58
    sget-object p0, Lcom/foobnix/android/utils/WebViewUtils;->web:Landroid/webkit/WebView;

    invoke-virtual {p0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p0

    const/4 v1, -0x1

    invoke-virtual {p0, v1}, Landroid/webkit/WebSettings;->setCacheMode(I)V

    .line 65
    sget-object p0, Lcom/foobnix/android/utils/WebViewUtils;->web:Landroid/webkit/WebView;

    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenMinWH()I

    move-result v1

    invoke-static {}, Lcom/foobnix/android/utils/Dips;->screenMinWH()I

    move-result v2

    invoke-virtual {p0, v0, v0, v1, v2}, Landroid/webkit/WebView;->layout(IIII)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 67
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$renterToPng$0(Ljava/lang/Runnable;)V
    .locals 3

    .line 136
    sget-object v0, Lcom/foobnix/android/utils/WebViewUtils;->handler:Landroid/os/Handler;

    const-wide/16 v1, 0x28

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method static synthetic lambda$renterToPng$1(Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 3

    .line 134
    const-string v0, "loadData-content"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 135
    sget-object v0, Lcom/foobnix/android/utils/WebViewUtils;->web:Landroid/webkit/WebView;

    const-string v1, "text/html"

    const-string v2, "utf-8"

    invoke-virtual {v0, p0, v1, v2}, Landroid/webkit/WebView;->loadData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 136
    sget-object p0, Lcom/foobnix/android/utils/WebViewUtils;->web:Landroid/webkit/WebView;

    new-instance v0, Lcom/foobnix/android/utils/WebViewUtils$WebAppInterface;

    new-instance v1, Lcom/foobnix/android/utils/WebViewUtils$$ExternalSyntheticLambda1;

    invoke-direct {v1, p1}, Lcom/foobnix/android/utils/WebViewUtils$$ExternalSyntheticLambda1;-><init>(Ljava/lang/Runnable;)V

    invoke-direct {v0, v1}, Lcom/foobnix/android/utils/WebViewUtils$WebAppInterface;-><init>(Ljava/lang/Runnable;)V

    const-string p1, "android"

    invoke-virtual {p0, v0, p1}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public static renterToPng(Ljava/lang/String;Ljava/lang/String;Ljava/io/OutputStream;Ljava/lang/Object;)V
    .locals 4

    .line 73
    sget-object p0, Lcom/foobnix/android/utils/WebViewUtils;->web:Landroid/webkit/WebView;

    if-nez p0, :cond_0

    .line 74
    monitor-enter p3

    .line 75
    :try_start_0
    invoke-virtual {p3}, Ljava/lang/Object;->notify()V

    .line 76
    monitor-exit p3

    return-void

    :catchall_0
    move-exception p0

    monitor-exit p3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 82
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v0, "<math"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    .line 83
    const-string p0, "<html><head>   <script type=\"text/javascript\" id=\"MathJax-script\" \n            src=\"https://cdn.jsdelivr.net/npm/mathjax@3/es5/mml-chtml.js\">\n    </script></head><body onload=\"android.finish()\">"

    .line 90
    const-string v0, "</body></html>"

    const/4 v1, 0x1

    goto :goto_0

    .line 93
    :cond_1
    const-string p0, "<html><head>\n</head><body onload=\"android.finish()\">"

    .line 95
    const-string v0, "</body></html>"

    const/4 v1, 0x0

    .line 99
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, "m:"

    const-string v3, ""

    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 102
    new-instance p1, Lcom/foobnix/android/utils/WebViewUtils$1;

    invoke-direct {p1, v1, p2, p3}, Lcom/foobnix/android/utils/WebViewUtils$1;-><init>(ZLjava/io/OutputStream;Ljava/lang/Object;)V

    .line 133
    sget-object p2, Lcom/foobnix/android/utils/WebViewUtils;->handler:Landroid/os/Handler;

    new-instance p3, Lcom/foobnix/android/utils/WebViewUtils$$ExternalSyntheticLambda0;

    invoke-direct {p3, p0, p1}, Lcom/foobnix/android/utils/WebViewUtils$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;Ljava/lang/Runnable;)V

    invoke-virtual {p2, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
