.class Lcom/foobnix/pdf/info/view/DragingDialogs$43$29$2;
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


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 5693
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29$2;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 5695
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    sget v0, Lcom/foobnix/model/AppState;->COLOR_BLACK:I

    iput v0, p1, Lcom/foobnix/model/AppState;->colorDayText:I

    .line 5696
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    sget v0, Lcom/foobnix/model/AppState;->COLOR_WHITE:I

    iput v0, p1, Lcom/foobnix/model/AppState;->colorDayBg:I

    .line 5698
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    sget v0, Lcom/foobnix/model/AppState;->COLOR_DAY_FG:I

    iput v0, p1, Lcom/foobnix/model/AppState;->colorDayForeground:I

    .line 5700
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29$2;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;->val$textDayColor:Landroid/widget/TextView;

    const/high16 v0, -0x1000000

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 5701
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29$2;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;->val$textDayColor:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->getBgImageDayDrawable(Z)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 5702
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/foobnix/model/AppState;->isUseBGImageDay:Z

    .line 5704
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29$2;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;->val$onDayColorImage:Landroid/widget/ImageView;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->colorDayText:I

    invoke-static {p1, v0}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    return-void
.end method
