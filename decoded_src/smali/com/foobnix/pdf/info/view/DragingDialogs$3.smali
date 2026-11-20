.class Lcom/foobnix/pdf/info/view/DragingDialogs$3;
.super Lcom/foobnix/pdf/info/view/DragingPopup;
.source "DragingDialogs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs;->dialogWebView(Landroid/widget/FrameLayout;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$anchor:Landroid/widget/FrameLayout;

.field final synthetic val$url:Ljava/lang/String;

.field final synthetic val$wv:Landroid/webkit/WebView;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/widget/FrameLayout;IILandroid/widget/FrameLayout;Ljava/lang/String;Landroid/webkit/WebView;)V
    .locals 0

    .line 216
    iput-object p5, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$3;->val$anchor:Landroid/widget/FrameLayout;

    iput-object p6, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$3;->val$url:Ljava/lang/String;

    iput-object p7, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$3;->val$wv:Landroid/webkit/WebView;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/foobnix/pdf/info/view/DragingPopup;-><init>(Ljava/lang/String;Landroid/widget/FrameLayout;II)V

    return-void
.end method

.method static synthetic lambda$beforeCreate$0(Landroid/widget/FrameLayout;Ljava/lang/String;Landroid/view/MenuItem;)Z
    .locals 0

    .line 226
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/foobnix/pdf/info/Urls;->open(Landroid/content/Context;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public beforeCreate()V
    .locals 4

    .line 219
    sget v0, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_498_more_vertical:I

    invoke-virtual {p0, v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$3;->setTitlePopupIcon(I)V

    .line 220
    new-instance v0, Lcom/foobnix/pdf/info/view/MyPopupMenu;

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$3;->val$anchor:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$3;->val$anchor:Landroid/widget/FrameLayout;

    invoke-direct {v0, v1, v2}, Lcom/foobnix/pdf/info/view/MyPopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    iput-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$3;->titlePopupMenu:Lcom/foobnix/pdf/info/view/MyPopupMenu;

    .line 222
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$3;->titlePopupMenu:Lcom/foobnix/pdf/info/view/MyPopupMenu;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/MyPopupMenu;->getMenu()Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$3;->val$anchor:Landroid/widget/FrameLayout;

    .line 223
    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/foobnix/pdf/info/R$string;->open_in_browser:I

    .line 224
    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 223
    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->add(Ljava/lang/String;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$3;->val$anchor:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$3;->val$url:Ljava/lang/String;

    new-instance v3, Lcom/foobnix/pdf/info/view/DragingDialogs$3$$ExternalSyntheticLambda0;

    invoke-direct {v3, v1, v2}, Lcom/foobnix/pdf/info/view/DragingDialogs$3$$ExternalSyntheticLambda0;-><init>(Landroid/widget/FrameLayout;Ljava/lang/String;)V

    .line 225
    invoke-virtual {v0, v3}, Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;->setOnMenuItemClickListener(Landroid/view/MenuItem$OnMenuItemClickListener;)Lcom/foobnix/pdf/info/view/MyPopupMenu$Menu;

    return-void
.end method

.method public getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
    .locals 2

    .line 232
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$3;->val$wv:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    sget-object v0, Lcom/foobnix/opds/OPDS;->USER_AGENT:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setUserAgentString(Ljava/lang/String;)V

    .line 233
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$3;->val$wv:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 234
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$3;->val$wv:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/webkit/WebSettings;->setCacheMode(I)V

    .line 236
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$3;->val$wv:Landroid/webkit/WebView;

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$3;->val$url:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 238
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$3;->val$wv:Landroid/webkit/WebView;

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setFocusable(Z)V

    .line 239
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$3;->val$wv:Landroid/webkit/WebView;

    new-instance v0, Lcom/foobnix/pdf/info/view/DragingDialogs$3$1;

    invoke-direct {v0, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$3$1;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$3;)V

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 246
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$3;->val$wv:Landroid/webkit/WebView;

    return-object p1
.end method
