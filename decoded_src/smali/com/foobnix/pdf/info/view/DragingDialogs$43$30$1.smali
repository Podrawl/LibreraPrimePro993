.class Lcom/foobnix/pdf/info/view/DragingDialogs$43$30$1;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$43$30;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$30;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43$30;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 5746
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$30$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$30;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 5748
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    const-string v1, "1,#ffffff,#000000,0;2,#f2f0e9,#383226,0;3,#f9f5e8,#333333,0;A,#3a3a3a,#c8c8c8,1;B,#000000,#8cffb5,1;C,#000000,#ffffff,1;"

    iput-object v1, v0, Lcom/foobnix/model/AppState;->readColors:Ljava/lang/String;

    .line 5750
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/foobnix/model/AppState;->isUseBGImageDay:Z

    .line 5751
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iput-boolean v1, v0, Lcom/foobnix/model/AppState;->isUseBGImageNight:Z

    .line 5753
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    const/16 v2, 0xc8

    iput v2, v0, Lcom/foobnix/model/AppState;->bgImageDayTransparency:I

    .line 5755
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    const-string v2, "bg/bg1.jpg"

    iput-object v2, v0, Lcom/foobnix/model/AppState;->bgImageDayPath:Ljava/lang/String;

    .line 5758
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    const/16 v3, 0xa0

    iput v3, v0, Lcom/foobnix/model/AppState;->bgImageNightTransparency:I

    .line 5760
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iput-object v2, v0, Lcom/foobnix/model/AppState;->bgImageNightPath:Ljava/lang/String;

    .line 5763
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iput-boolean v1, v0, Lcom/foobnix/model/AppState;->isCustomizeBgAndColors:Z

    .line 5765
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    sget v1, Lcom/foobnix/model/AppState;->COLOR_BLACK:I

    iput v1, v0, Lcom/foobnix/model/AppState;->colorDayText:I

    .line 5766
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    sget v1, Lcom/foobnix/model/AppState;->COLOR_WHITE:I

    iput v1, v0, Lcom/foobnix/model/AppState;->colorDayBg:I

    .line 5768
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    sget v1, Lcom/foobnix/model/AppState;->COLOR_DAY_FG:I

    iput v1, v0, Lcom/foobnix/model/AppState;->colorDayForeground:I

    .line 5770
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    sget v1, Lcom/foobnix/model/AppState;->COLOR_NIGHT_FG:I

    iput v1, v0, Lcom/foobnix/model/AppState;->colorNigthForeground:I

    .line 5773
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$30$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$30;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$30;->val$textDayColor:Landroid/widget/TextView;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->colorDayText:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 5774
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$30$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$30;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$30;->val$textDayColor:Landroid/widget/TextView;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->colorDayBg:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 5776
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    sget v1, Lcom/foobnix/model/AppState;->COLOR_WHITE_2:I

    iput v1, v0, Lcom/foobnix/model/AppState;->colorNigthText:I

    .line 5778
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    sget v1, Lcom/foobnix/model/AppState;->COLOR_BLACK_2:I

    iput v1, v0, Lcom/foobnix/model/AppState;->colorNigthBg:I

    .line 5780
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$30$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$30;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$30;->val$textNigthColor:Landroid/widget/TextView;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->colorNigthText:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 5781
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$30$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$30;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$30;->val$textNigthColor:Landroid/widget/TextView;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->colorNigthBg:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 5783
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$30$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$30;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$30;->val$onDayColorImage:Landroid/widget/ImageView;

    .line 5784
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->colorDayText:I

    .line 5783
    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 5785
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$30$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$30;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$30;->val$onNigthColorImage:Landroid/widget/ImageView;

    .line 5786
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->colorNigthText:I

    .line 5785
    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 5788
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    const-string v1, "#888888"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    iput v2, v0, Lcom/foobnix/model/AppState;->statusBarColorDay:I

    .line 5790
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    iput v1, v0, Lcom/foobnix/model/AppState;->statusBarColorNight:I

    .line 5793
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$30$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$30;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$30;->val$colorsLine:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void
.end method
