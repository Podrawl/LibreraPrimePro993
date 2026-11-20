.class Lcom/foobnix/pdf/info/widget/ColorsDialog$3;
.super Ljava/lang/Object;
.source "ColorsDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 160
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$3;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iput-boolean p2, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$3;->val$isDayMode:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 164
    iget-boolean p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$3;->val$isDayMode:Z

    const-string v0, "bg/bg2.jpg"

    if-eqz p1, :cond_0

    .line 165
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput-object v0, p1, Lcom/foobnix/model/AppState;->bgImageDayPath:Ljava/lang/String;

    goto :goto_0

    .line 167
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput-object v0, p1, Lcom/foobnix/model/AppState;->bgImageNightPath:Ljava/lang/String;

    .line 170
    :goto_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$3;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    invoke-static {p1}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->-$$Nest$fgettextPreview2(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Landroid/widget/TextView;

    move-result-object p1

    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$3;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iget-object v1, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->imageTransparency:Lcom/foobnix/pdf/info/view/CustomSeek;

    invoke-virtual {v1}, Lcom/foobnix/pdf/info/view/CustomSeek;->getCurrentValue()I

    move-result v1

    invoke-static {p1, v1, v0}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->updateTextViewBG(Landroid/widget/TextView;ILjava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 171
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$3;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    invoke-static {v0}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->-$$Nest$fgettextPreview(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Landroid/widget/TextView;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 172
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$3;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    invoke-static {v0}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->-$$Nest$fgettextPreview(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Landroid/widget/TextView;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/Views;->setBackground(Landroid/view/View;Landroid/graphics/Bitmap;)V

    return-void
.end method
