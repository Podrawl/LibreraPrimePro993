.class Lcom/foobnix/pdf/info/view/DragingDialogs$10$1;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$10;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$10;

.field final synthetic val$onCrop:Landroid/widget/ImageView;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$10;Landroid/widget/ImageView;)V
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

    .line 696
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$10$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$10;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$10$1;->val$onCrop:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 698
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppSP;->isCrop:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p1, Lcom/foobnix/model/AppSP;->isCrop:Z

    .line 699
    invoke-static {}, Lorg/ebookdroid/common/settings/SettingsManager;->getBookSettings()Lcom/foobnix/model/AppBook;

    move-result-object p1

    invoke-virtual {p1}, Lcom/foobnix/model/AppBook;->updateFromAppState()V

    .line 700
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$10$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$10;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$10;->val$updateUIRefresh:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 702
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    iget-boolean p1, p1, Lcom/foobnix/model/AppSP;->isCrop:Z

    if-eqz p1, :cond_0

    .line 703
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$10$1;->val$onCrop:Landroid/widget/ImageView;

    sget v0, Lcom/foobnix/pdf/info/TintUtil;->COLOR_ORANGE:I

    invoke-static {p1, v0}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    return-void

    .line 705
    :cond_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$10$1;->val$onCrop:Landroid/widget/ImageView;

    .line 706
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isDayNotInvert:Z

    if-eqz v0, :cond_1

    .line 707
    sget v0, Lcom/foobnix/pdf/info/TintUtil;->color:I

    goto :goto_0

    :cond_1
    const/4 v0, -0x1

    .line 705
    :goto_0
    invoke-static {p1, v0}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    return-void
.end method
