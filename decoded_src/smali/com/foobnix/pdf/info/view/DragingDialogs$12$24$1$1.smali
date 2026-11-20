.class Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$1$1;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Lcom/foobnix/android/utils/ResultResponse2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$1;->onClick(Landroid/view/View;)V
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
.field final synthetic this$2:Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$1;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$1;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1240
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$1$1;->this$2:Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$1;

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

    .line 1240
    check-cast p1, Ljava/lang/String;

    check-cast p2, Landroid/app/Dialog;

    invoke-virtual {p0, p1, p2}, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$1$1;->onResultRecive(Ljava/lang/String;Landroid/app/Dialog;)Z

    move-result p1

    return p1
.end method

.method public onResultRecive(Ljava/lang/String;Landroid/app/Dialog;)Z
    .locals 2

    .line 1243
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    iput-object p1, v0, Lcom/foobnix/pdf/info/model/BookCSS;->ttsSpeakPath:Ljava/lang/String;

    .line 1244
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$1$1;->this$2:Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$1;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$1;->val$ttsSpeakPath:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "<u>"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1245
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/pdf/info/model/BookCSS;->ttsSpeakPath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/<b>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$1$1;->this$2:Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$1;

    iget-object v1, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$12$24;

    iget-object v1, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$12$24;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$12;

    iget-object v1, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$12;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    .line 1246
    invoke-virtual {v1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentBook()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "</b></u>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 1244
    invoke-static {v0, v1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;I)Landroid/text/Spanned;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1248
    invoke-virtual {p2}, Landroid/app/Dialog;->dismiss()V

    return v1
.end method
