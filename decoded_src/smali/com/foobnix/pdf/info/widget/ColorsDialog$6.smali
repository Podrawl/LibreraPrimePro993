.class Lcom/foobnix/pdf/info/widget/ColorsDialog$6;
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

    .line 226
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$6;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iput-boolean p2, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$6;->val$isDayMode:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 230
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$6;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iget-object p1, p1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->imageTransparency:Lcom/foobnix/pdf/info/view/CustomSeek;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Lcom/foobnix/pdf/info/view/CustomSeek;->setVisibility(I)V

    .line 231
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$6;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iget-object p1, p1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->configBGLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 232
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$6;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iget-object p1, p1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->configBGLayout2:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 233
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$6;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    invoke-static {p1}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->-$$Nest$fgetbgRGB(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->setVisibility(I)V

    .line 234
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$6;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    invoke-static {p1}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->-$$Nest$fgethsvValueSliderBackground(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Lcom/buzzingandroid/ui/HSVValueSlider;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/buzzingandroid/ui/HSVValueSlider;->setVisibility(I)V

    .line 235
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$6;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    invoke-static {p1}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->-$$Nest$fgethsvColorWheelBackground(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Lcom/buzzingandroid/ui/HSVColorWheel;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/buzzingandroid/ui/HSVColorWheel;->setVisibility(I)V

    .line 237
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$6;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    invoke-static {p1}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->-$$Nest$fgettextPreview2(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Landroid/widget/TextView;

    move-result-object p1

    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$6;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iget v1, v1, Lcom/foobnix/pdf/info/widget/ColorsDialog;->colorBgChoose:I

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 239
    iget-boolean p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$6;->val$isDayMode:Z

    if-eqz p1, :cond_0

    .line 240
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput-boolean v0, p1, Lcom/foobnix/model/AppState;->isUseBGImageDay:Z

    goto :goto_0

    .line 242
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput-boolean v0, p1, Lcom/foobnix/model/AppState;->isUseBGImageNight:Z

    .line 245
    :goto_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$6;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    invoke-static {p1}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->-$$Nest$fgettextPreview(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Landroid/widget/TextView;

    move-result-object p1

    iget-boolean v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$6;->val$isDayMode:Z

    if-eqz v0, :cond_1

    sget v0, Lcom/foobnix/pdf/info/R$string;->day:I

    goto :goto_1

    :cond_1
    sget v0, Lcom/foobnix/pdf/info/R$string;->nigth:I

    :goto_1
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    .line 246
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$6;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    invoke-static {p1}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->-$$Nest$fgettextPreview(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Landroid/widget/TextView;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$6;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iget v0, v0, Lcom/foobnix/pdf/info/widget/ColorsDialog;->colorTextChoose:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 247
    iget-object p1, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$6;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    invoke-static {p1}, Lcom/foobnix/pdf/info/widget/ColorsDialog;->-$$Nest$fgettextPreview(Lcom/foobnix/pdf/info/widget/ColorsDialog;)Landroid/widget/TextView;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ColorsDialog$6;->this$0:Lcom/foobnix/pdf/info/widget/ColorsDialog;

    iget v0, v0, Lcom/foobnix/pdf/info/widget/ColorsDialog;->colorBgChoose:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackgroundColor(I)V

    return-void
.end method
