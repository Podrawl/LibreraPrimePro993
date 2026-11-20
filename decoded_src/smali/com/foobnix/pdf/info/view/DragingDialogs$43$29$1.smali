.class Lcom/foobnix/pdf/info/view/DragingDialogs$43$29$1;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;

.field final synthetic val$bg:I

.field final synthetic val$isDay:Z

.field final synthetic val$text:I


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;ZII)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 5650
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;

    iput-boolean p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29$1;->val$isDay:Z

    iput p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29$1;->val$text:I

    iput p4, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29$1;->val$bg:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 5652
    iget-boolean p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29$1;->val$isDay:Z

    const/4 v0, 0x0

    if-eqz p1, :cond_2

    .line 5653
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->isTextFormat()Z

    move-result p1

    if-nez p1, :cond_0

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-boolean p1, p1, Lcom/foobnix/model/AppState;->isCustomizeBgAndColors:Z

    if-eqz p1, :cond_1

    .line 5654
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29$1;->val$text:I

    iput v1, p1, Lcom/foobnix/model/AppState;->colorDayText:I

    .line 5655
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;->val$textDayColor:Landroid/widget/TextView;

    iget v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29$1;->val$text:I

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 5658
    :cond_1
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29$1;->val$bg:I

    iput v1, p1, Lcom/foobnix/model/AppState;->colorDayBg:I

    .line 5659
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;->val$textDayColor:Landroid/widget/TextView;

    iget v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29$1;->val$bg:I

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 5660
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    sget v1, Lcom/foobnix/model/AppState;->COLOR_DAY_FG:I

    iput v1, p1, Lcom/foobnix/model/AppState;->colorDayForeground:I

    .line 5662
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput-boolean v0, p1, Lcom/foobnix/model/AppState;->isUseBGImageDay:Z

    goto :goto_0

    .line 5664
    :cond_2
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$43;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$43;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->isTextFormat()Z

    move-result p1

    if-nez p1, :cond_3

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-boolean p1, p1, Lcom/foobnix/model/AppState;->isCustomizeBgAndColors:Z

    if-eqz p1, :cond_4

    .line 5665
    :cond_3
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29$1;->val$text:I

    iput v1, p1, Lcom/foobnix/model/AppState;->colorNigthText:I

    .line 5666
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;->val$textNigthColor:Landroid/widget/TextView;

    iget v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29$1;->val$text:I

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 5669
    :cond_4
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29$1;->val$bg:I

    iput v1, p1, Lcom/foobnix/model/AppState;->colorNigthBg:I

    .line 5670
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;->val$textNigthColor:Landroid/widget/TextView;

    iget v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29$1;->val$bg:I

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 5671
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    sget v1, Lcom/foobnix/model/AppState;->COLOR_NIGHT_FG:I

    iput v1, p1, Lcom/foobnix/model/AppState;->colorNigthForeground:I

    .line 5672
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput-boolean v0, p1, Lcom/foobnix/model/AppState;->isUseBGImageNight:Z

    .line 5675
    :goto_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;->val$onDayColorImage:Landroid/widget/ImageView;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->colorDayText:I

    invoke-static {p1, v0}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 5676
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;->val$onNigthColorImage:Landroid/widget/ImageView;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->colorNigthText:I

    invoke-static {p1, v0}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    return-void
.end method
