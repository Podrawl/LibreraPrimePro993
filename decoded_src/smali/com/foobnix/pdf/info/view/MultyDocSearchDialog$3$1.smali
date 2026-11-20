.class Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$3$1;
.super Ljava/lang/Object;
.source "MultyDocSearchDialog.java"

# interfaces
.implements Lcom/foobnix/android/utils/ResultResponse2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$3;->onClick(Landroid/view/View;)V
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
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$3;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$3;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 149
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$3$1;->this$0:Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$3;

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

    .line 149
    check-cast p1, Ljava/lang/String;

    check-cast p2, Landroid/app/Dialog;

    invoke-virtual {p0, p1, p2}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$3$1;->onResultRecive(Ljava/lang/String;Landroid/app/Dialog;)Z

    move-result p1

    return p1
.end method

.method public onResultRecive(Ljava/lang/String;Landroid/app/Dialog;)Z
    .locals 1

    .line 152
    invoke-static {}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->get()Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;

    move-result-object v0

    iput-object p1, v0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->path:Ljava/lang/String;

    .line 153
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    iput-object p1, v0, Lcom/foobnix/pdf/info/model/BookCSS;->dirLastPath:Ljava/lang/String;

    .line 154
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$3$1;->this$0:Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$3;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$3;->val$editPath:Landroid/widget/EditText;

    invoke-static {}, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->get()Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/MultyDocSearchDialog$Model;->path:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 155
    invoke-virtual {p2}, Landroid/app/Dialog;->dismiss()V

    const/4 p1, 0x0

    return p1
.end method
