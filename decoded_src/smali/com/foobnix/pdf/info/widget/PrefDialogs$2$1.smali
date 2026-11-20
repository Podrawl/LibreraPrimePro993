.class Lcom/foobnix/pdf/info/widget/PrefDialogs$2$1;
.super Ljava/lang/Object;
.source "PrefDialogs.java"

# interfaces
.implements Lcom/foobnix/android/utils/ResultResponse2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/PrefDialogs$2;->onClick(Landroid/content/DialogInterface;I)V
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
.field final synthetic this$0:Lcom/foobnix/pdf/info/widget/PrefDialogs$2;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/widget/PrefDialogs$2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 112
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$2$1;->this$0:Lcom/foobnix/pdf/info/widget/PrefDialogs$2;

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

    .line 112
    check-cast p1, Ljava/lang/String;

    check-cast p2, Landroid/app/Dialog;

    invoke-virtual {p0, p1, p2}, Lcom/foobnix/pdf/info/widget/PrefDialogs$2$1;->onResultRecive(Ljava/lang/String;Landroid/app/Dialog;)Z

    move-result p1

    return p1
.end method

.method public onResultRecive(Ljava/lang/String;Landroid/app/Dialog;)Z
    .locals 6

    .line 116
    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 117
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$2$1;->this$0:Lcom/foobnix/pdf/info/widget/PrefDialogs$2;

    iget-object p1, p1, Lcom/foobnix/pdf/info/widget/PrefDialogs$2;->val$a:Landroidx/fragment/app/FragmentActivity;

    iget-object p2, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$2$1;->this$0:Lcom/foobnix/pdf/info/widget/PrefDialogs$2;

    iget-object p2, p2, Lcom/foobnix/pdf/info/widget/PrefDialogs$2;->val$a:Landroidx/fragment/app/FragmentActivity;

    sget v0, Lcom/foobnix/pdf/info/R$string;->incorrect_value:I

    invoke-virtual {p2, v0}, Landroidx/fragment/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    const-string v0, "[ / ] %s"

    invoke-static {v0, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return v2

    .line 122
    :cond_0
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/pdf/info/model/BookCSS;->searchPathsJson:Ljava/lang/String;

    invoke-static {v0}, Lcom/foobnix/android/utils/JsonDB;->get(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_1

    .line 123
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    move v0, v1

    goto :goto_0

    .line 122
    :cond_2
    const-string v3, ""

    move v0, v2

    .line 129
    :goto_0
    invoke-static {p1}, Lcom/foobnix/pdf/info/ExtUtils;->isExteralSD(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 130
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$2$1;->this$0:Lcom/foobnix/pdf/info/widget/PrefDialogs$2;

    iget-object p1, p1, Lcom/foobnix/pdf/info/widget/PrefDialogs$2;->val$a:Landroidx/fragment/app/FragmentActivity;

    sget v0, Lcom/foobnix/pdf/info/R$string;->incorrect_value:I

    invoke-static {p1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_1

    :cond_3
    if-eqz v0, :cond_4

    .line 132
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$2$1;->this$0:Lcom/foobnix/pdf/info/widget/PrefDialogs$2;

    iget-object v0, v0, Lcom/foobnix/pdf/info/widget/PrefDialogs$2;->val$a:Landroidx/fragment/app/FragmentActivity;

    iget-object v4, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$2$1;->this$0:Lcom/foobnix/pdf/info/widget/PrefDialogs$2;

    iget-object v4, v4, Lcom/foobnix/pdf/info/widget/PrefDialogs$2;->val$a:Landroidx/fragment/app/FragmentActivity;

    sget v5, Lcom/foobnix/pdf/info/R$string;->this_directory_is_already_in_the_list:I

    invoke-virtual {v4, v5}, Landroidx/fragment/app/FragmentActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    filled-new-array {p1, v3, v4}, [Ljava/lang/Object;

    move-result-object p1

    const-string v3, "[ %s == %s ] %s"

    invoke-static {v3, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_1

    .line 134
    :cond_4
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/pdf/info/model/BookCSS;->searchPathsJson:Ljava/lang/String;

    invoke-static {v1, p1}, Lcom/foobnix/android/utils/JsonDB;->add(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lcom/foobnix/pdf/info/model/BookCSS;->searchPathsJson:Ljava/lang/String;

    .line 136
    :goto_1
    invoke-virtual {p2}, Landroid/app/Dialog;->dismiss()V

    .line 137
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$2$1;->this$0:Lcom/foobnix/pdf/info/widget/PrefDialogs$2;

    iget-object p1, p1, Lcom/foobnix/pdf/info/widget/PrefDialogs$2;->val$onChanges:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 138
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$2$1;->this$0:Lcom/foobnix/pdf/info/widget/PrefDialogs$2;

    iget-object p1, p1, Lcom/foobnix/pdf/info/widget/PrefDialogs$2;->val$a:Landroidx/fragment/app/FragmentActivity;

    iget-object p2, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$2$1;->this$0:Lcom/foobnix/pdf/info/widget/PrefDialogs$2;

    iget-object p2, p2, Lcom/foobnix/pdf/info/widget/PrefDialogs$2;->val$onChanges:Ljava/lang/Runnable;

    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/PrefDialogs$2$1;->this$0:Lcom/foobnix/pdf/info/widget/PrefDialogs$2;

    iget-object v0, v0, Lcom/foobnix/pdf/info/widget/PrefDialogs$2;->val$onScan:Ljava/lang/Runnable;

    invoke-static {p1, p2, v0}, Lcom/foobnix/pdf/info/widget/PrefDialogs;->chooseFolderDialog(Landroidx/fragment/app/FragmentActivity;Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    return v2
.end method
