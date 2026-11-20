.class Lcom/foobnix/pdf/info/widget/ColorsDialog$5$1;
.super Ljava/lang/Object;
.source "ColorsDialog.java"

# interfaces
.implements Lcom/foobnix/android/utils/ResultResponse2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/ColorsDialog$5;->onClick(Landroid/view/View;)V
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
.field final synthetic this$1:Lcom/foobnix/pdf/info/widget/ColorsDialog$5;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/widget/ColorsDialog$5;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 199
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$5$1;->this$1:Lcom/foobnix/pdf/info/widget/ColorsDialog$5;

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

    .line 199
    check-cast p1, Ljava/lang/String;

    check-cast p2, Landroid/app/Dialog;

    invoke-virtual {p0, p1, p2}, Lcom/foobnix/pdf/info/widget/ColorsDialog$5$1;->onResultRecive(Ljava/lang/String;Landroid/app/Dialog;)Z

    move-result p1

    return p1
.end method

.method public onResultRecive(Ljava/lang/String;Landroid/app/Dialog;)Z
    .locals 3

    .line 202
    invoke-static {p1}, Lcom/foobnix/pdf/info/ExtUtils;->isImagePath(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 203
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$5$1;->this$1:Lcom/foobnix/pdf/info/widget/ColorsDialog$5;

    iget-object p1, p1, Lcom/foobnix/pdf/info/widget/ColorsDialog$5;->val$c:Landroidx/fragment/app/FragmentActivity;

    sget p2, Lcom/foobnix/pdf/info/R$string;->incorrect_value:I

    invoke-static {p1, p2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return v1

    .line 206
    :cond_0
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$5$1;->this$1:Lcom/foobnix/pdf/info/widget/ColorsDialog$5;

    iget-boolean v0, v0, Lcom/foobnix/pdf/info/widget/ColorsDialog$5;->val$isDayMode:Z

    if-eqz v0, :cond_1

    .line 207
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iput-object p1, v0, Lcom/foobnix/model/AppState;->bgImageDayPath:Ljava/lang/String;

    goto :goto_0

    .line 209
    :cond_1
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iput-object p1, v0, Lcom/foobnix/model/AppState;->bgImageNightPath:Ljava/lang/String;

    .line 211
    :goto_0
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$5$1;->this$1:Lcom/foobnix/pdf/info/widget/ColorsDialog$5;

    iget-object v0, v0, Lcom/foobnix/pdf/info/widget/ColorsDialog$5;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iget-object v0, v0, Lcom/foobnix/pdf/info/widget/ColorsDialog;->bg4:Landroid/widget/ImageView;

    invoke-static {p1}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->loadBitmap(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 213
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$5$1;->this$1:Lcom/foobnix/pdf/info/widget/ColorsDialog$5;

    iget-object v0, v0, Lcom/foobnix/pdf/info/widget/ColorsDialog$5;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    invoke-static {v0}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->-$$Nest$fgettextPreview2(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v2, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$5$1;->this$1:Lcom/foobnix/pdf/info/widget/ColorsDialog$5;

    iget-object v2, v2, Lcom/foobnix/pdf/info/widget/ColorsDialog$5;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iget-object v2, v2, Lcom/foobnix/pdf/info/widget/ColorsDialog;->imageTransparency:Lcom/foobnix/pdf/info/view/CustomSeek;

    invoke-virtual {v2}, Lcom/foobnix/pdf/info/view/CustomSeek;->getCurrentValue()I

    move-result v2

    invoke-static {v0, v2, p1}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->updateTextViewBG(Landroid/widget/TextView;ILjava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 214
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$5$1;->this$1:Lcom/foobnix/pdf/info/widget/ColorsDialog$5;

    iget-object v0, v0, Lcom/foobnix/pdf/info/widget/ColorsDialog$5;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    invoke-static {v0}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->-$$Nest$fgettextPreview(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Landroid/widget/TextView;

    move-result-object v0

    const-string v2, ""

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 215
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$5$1;->this$1:Lcom/foobnix/pdf/info/widget/ColorsDialog$5;

    iget-object v0, v0, Lcom/foobnix/pdf/info/widget/ColorsDialog$5;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    invoke-static {v0}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->-$$Nest$fgettextPreview(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Landroid/widget/TextView;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/Views;->setBackground(Landroid/view/View;Landroid/graphics/Bitmap;)V

    .line 218
    invoke-virtual {p2}, Landroid/app/Dialog;->dismiss()V

    return v1
.end method
