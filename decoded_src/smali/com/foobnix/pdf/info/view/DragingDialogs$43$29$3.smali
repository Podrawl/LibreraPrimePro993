.class Lcom/foobnix/pdf/info/view/DragingDialogs$43$29$3;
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

    .line 5722
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29$3;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 5724
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    sget v0, Lcom/foobnix/model/AppState;->COLOR_WHITE:I

    iput v0, p1, Lcom/foobnix/model/AppState;->colorNigthText:I

    .line 5725
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    sget v0, Lcom/foobnix/model/AppState;->COLOR_BLACK:I

    iput v0, p1, Lcom/foobnix/model/AppState;->colorNigthBg:I

    .line 5726
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    sget v0, Lcom/foobnix/model/AppState;->COLOR_NIGHT_FG:I

    iput v0, p1, Lcom/foobnix/model/AppState;->colorNigthForeground:I

    .line 5728
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29$3;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;->val$textNigthColor:Landroid/widget/TextView;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 5729
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29$3;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;->val$textNigthColor:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->getBgImageNightDrawable(Z)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 5730
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/foobnix/model/AppState;->isUseBGImageNight:Z

    .line 5731
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29$3;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$29;->val$onNigthColorImage:Landroid/widget/ImageView;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->colorNigthText:I

    invoke-static {p1, v0}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    return-void
.end method
