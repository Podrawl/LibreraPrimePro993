.class Lcom/foobnix/pdf/info/widget/ColorsDialog$7;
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

    .line 251
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$7;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iput-boolean p2, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$7;->val$isDayMode:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 255
    iget-boolean p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$7;->val$isDayMode:Z

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    .line 256
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput-boolean v0, p1, Lcom/foobnix/model/AppState;->isUseBGImageDay:Z

    .line 257
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$7;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    sget v0, Lcom/foobnix/model/AppState;->COLOR_WHITE:I

    iput v0, p1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->colorBgChoose:I

    .line 258
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$7;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    invoke-static {p1}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->-$$Nest$fgettextPreview2(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Landroid/widget/TextView;

    move-result-object p1

    sget v0, Lcom/foobnix/model/AppState;->COLOR_WHITE:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackgroundColor(I)V

    goto :goto_0

    .line 260
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput-boolean v0, p1, Lcom/foobnix/model/AppState;->isUseBGImageNight:Z

    .line 261
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$7;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    sget v0, Lcom/foobnix/model/AppState;->COLOR_BLACK:I

    iput v0, p1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->colorBgChoose:I

    .line 262
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$7;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    invoke-static {p1}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->-$$Nest$fgettextPreview2(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Landroid/widget/TextView;

    move-result-object p1

    sget v0, Lcom/foobnix/model/AppState;->COLOR_BLACK:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 265
    :goto_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$7;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iget-object p1, p1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->imageTransparency:Lcom/foobnix/pdf/info/view/CustomSeek;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/foobnix/pdf/info/view/CustomSeek;->setVisibility(I)V

    .line 266
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$7;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iget-object p1, p1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->configBGLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 267
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$7;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iget-object p1, p1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->configBGLayout2:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 268
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$7;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    invoke-static {p1}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->-$$Nest$fgetbgRGB(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 269
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$7;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    invoke-static {p1}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->-$$Nest$fgethsvValueSliderBackground(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Lcom/buzzingandroid/ui/HSVValueSlider;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/buzzingandroid/ui/HSVValueSlider;->setVisibility(I)V

    .line 270
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$7;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    invoke-static {p1}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->-$$Nest$fgethsvColorWheelBackground(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Lcom/buzzingandroid/ui/HSVColorWheel;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/buzzingandroid/ui/HSVColorWheel;->setVisibility(I)V

    .line 272
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$7;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    invoke-static {p1}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->-$$Nest$fgettextPreview2(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Landroid/widget/TextView;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$7;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iget-object v0, v0, Lcom/foobnix/pdf/info/widget/ColorsDialog;->imageTransparency:Lcom/foobnix/pdf/info/view/CustomSeek;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/CustomSeek;->getCurrentValue()I

    move-result v0

    iget-boolean v1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$7;->val$isDayMode:Z

    invoke-static {v1}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->getImagePath(Z)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->updateTextViewBG(Landroid/widget/TextView;ILjava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 273
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$7;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    invoke-static {v0}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->-$$Nest$fgettextPreview(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Landroid/widget/TextView;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 274
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$7;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    invoke-static {v0}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->-$$Nest$fgettextPreview(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Landroid/widget/TextView;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/Views;->setBackground(Landroid/view/View;Landroid/graphics/Bitmap;)V

    return-void
.end method
