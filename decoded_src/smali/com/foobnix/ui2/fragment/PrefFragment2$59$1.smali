.class Lcom/foobnix/ui2/fragment/PrefFragment2$59$1;
.super Ljava/lang/Object;
.source "PrefFragment2.java"

# interfaces
.implements Lcom/foobnix/android/utils/ResultResponse2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/PrefFragment2$59;->onClick(Landroid/view/View;)V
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
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$59;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/PrefFragment2$59;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1808
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$59$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$59;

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

    .line 1808
    check-cast p1, Ljava/lang/String;

    check-cast p2, Landroid/app/Dialog;

    invoke-virtual {p0, p1, p2}, Lcom/foobnix/ui2/fragment/PrefFragment2$59$1;->onResultRecive(Ljava/lang/String;Landroid/app/Dialog;)Z

    move-result p1

    return p1
.end method

.method public onResultRecive(Ljava/lang/String;Landroid/app/Dialog;)Z
    .locals 1

    .line 1813
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    iput-object p1, v0, Lcom/foobnix/pdf/info/model/BookCSS;->fontFolder:Ljava/lang/String;

    .line 1815
    iget-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$59$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$59;

    iget-object p1, p1, Lcom/foobnix/ui2/fragment/PrefFragment2$59;->val$fontFolder:Landroid/widget/TextView;

    .line 1818
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/pdf/info/model/BookCSS;->fontFolder:Ljava/lang/String;

    .line 1817
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->smallPathFormat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1815
    invoke-static {p1, v0}, Lcom/foobnix/android/utils/TxtUtils;->underline(Landroid/widget/TextView;Ljava/lang/String;)Landroid/widget/TextView;

    .line 1819
    invoke-virtual {p2}, Landroid/app/Dialog;->dismiss()V

    const/4 p1, 0x0

    return p1
.end method
