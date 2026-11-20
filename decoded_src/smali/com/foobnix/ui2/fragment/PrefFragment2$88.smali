.class Lcom/foobnix/ui2/fragment/PrefFragment2$88;
.super Ljava/lang/Object;
.source "PrefFragment2.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/PrefFragment2;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/PrefFragment2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 2518
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$88;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 2521
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$88;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/PrefFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2522
    sget v0, Lcom/foobnix/pdf/info/R$string;->licenses_for_libraries:I

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 2524
    new-instance v0, Landroid/webkit/WebView;

    iget-object v1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$88;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-virtual {v1}, Lcom/foobnix/ui2/fragment/PrefFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    .line 2525
    const-string v1, "file:///android_asset/licenses.html"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 2526
    new-instance v1, Lcom/foobnix/ui2/fragment/PrefFragment2$88$1;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/PrefFragment2$88$1;-><init>(Lcom/foobnix/ui2/fragment/PrefFragment2$88;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 2533
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 2534
    sget v0, Lcom/foobnix/pdf/info/R$string;->close:I

    new-instance v1, Lcom/foobnix/ui2/fragment/PrefFragment2$88$2;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/PrefFragment2$88$2;-><init>(Lcom/foobnix/ui2/fragment/PrefFragment2$88;)V

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 2539
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 2540
    new-instance v0, Lcom/foobnix/ui2/fragment/PrefFragment2$88$3;

    invoke-direct {v0, p0}, Lcom/foobnix/ui2/fragment/PrefFragment2$88$3;-><init>(Lcom/foobnix/ui2/fragment/PrefFragment2$88;)V

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 2546
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    return-void
.end method
