.class Lcom/foobnix/ui2/fragment/PrefFragment2$58;
.super Ljava/lang/Object;
.source "PrefFragment2.java"

# interfaces
.implements Lcom/foobnix/android/utils/ResultResponse2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/PrefFragment2;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/foobnix/android/utils/ResultResponse2<",
        "Ljava/lang/String;",
        "Landroid/app/Dialog;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

.field final synthetic val$rootFolder:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/PrefFragment2;Landroid/widget/TextView;)V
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

    .line 1776
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$58;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    iput-object p2, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$58;->val$rootFolder:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic onResultRecive(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 1776
    check-cast p1, Ljava/lang/String;

    check-cast p2, Landroid/app/Dialog;

    invoke-virtual {p0, p1, p2}, Lcom/foobnix/ui2/fragment/PrefFragment2$58;->onResultRecive(Ljava/lang/String;Landroid/app/Dialog;)Z

    move-result p1

    return p1
.end method

.method public onResultRecive(Ljava/lang/String;Landroid/app/Dialog;)Z
    .locals 2

    .line 1780
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->canWrite()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1781
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iput-object p1, v0, Lcom/foobnix/model/AppSP;->rootPath1:Ljava/lang/String;

    .line 1782
    new-instance v0, Ljava/io/File;

    const-string v1, "Fonts"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 1783
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$58;->val$rootFolder:Landroid/widget/TextView;

    .line 1784
    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->smallPathFormat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1783
    invoke-static {v0, p1}, Lcom/foobnix/android/utils/TxtUtils;->underline(Landroid/widget/TextView;Ljava/lang/String;)Landroid/widget/TextView;

    .line 1786
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$58;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/PrefFragment2;->onTheme()V

    goto :goto_0

    .line 1788
    :cond_0
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$58;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-virtual {p1}, Lcom/foobnix/ui2/fragment/PrefFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    sget v0, Lcom/foobnix/pdf/info/R$string;->msg_unexpected_error:I

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    .line 1791
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1793
    :goto_0
    invoke-virtual {p2}, Landroid/app/Dialog;->dismiss()V

    const/4 p1, 0x0

    return p1
.end method
