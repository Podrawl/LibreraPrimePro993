.class Lcom/foobnix/pdf/info/widget/ColorsDialog$1;
.super Ljava/lang/Object;
.source "ColorsDialog.java"

# interfaces
.implements Lcom/foobnix/android/utils/IntegerResponse;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/ColorsDialog;-><init>(Landroidx/fragment/app/FragmentActivity;ZIIIZZLcom/foobnix/pdf/info/widget/ColorsDialog$ColorsDialogResult;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

.field final synthetic val$isDayMode:Z


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/widget/ColorsDialog;Z)V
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

    .line 103
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$1;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iput-boolean p2, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$1;->val$isDayMode:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResultRecive(I)Z
    .locals 2

    .line 107
    iget-boolean v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$1;->val$isDayMode:Z

    if-eqz v0, :cond_0

    .line 108
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iput p1, v0, Lcom/foobnix/model/AppState;->bgImageDayTransparency:I

    goto :goto_0

    .line 110
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iput p1, v0, Lcom/foobnix/model/AppState;->bgImageNightTransparency:I

    .line 112
    :goto_0
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$1;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    invoke-static {v0}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->-$$Nest$fgettextPreview2(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Landroid/widget/TextView;

    move-result-object v0

    iget-boolean v1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$1;->val$isDayMode:Z

    invoke-static {v1}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->getImagePath(Z)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, p1, v1}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->updateTextViewBG(Landroid/widget/TextView;ILjava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 113
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$1;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    invoke-static {v0}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->-$$Nest$fgettextPreview(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Landroid/widget/TextView;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 114
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$1;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    invoke-static {v0}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->-$$Nest$fgettextPreview(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Landroid/widget/TextView;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/Views;->setBackground(Landroid/view/View;Landroid/graphics/Bitmap;)V

    const/4 p1, 0x0

    return p1
.end method
