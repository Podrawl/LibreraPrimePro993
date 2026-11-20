.class Lcom/foobnix/pdf/info/view/DragingDialogs$43$6$1;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Lcom/foobnix/android/utils/ResultResponse;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$43$6;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/foobnix/android/utils/ResultResponse<",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$6;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43$6;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 5208
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$6$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$6;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResultRecive(Ljava/lang/Integer;)Z
    .locals 1

    .line 5210
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$6$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$6;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$43$6;->val$bookCut:Landroid/widget/ImageView;

    .line 5211
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppSP;->isCut:Z

    if-nez v0, :cond_0

    .line 5212
    sget v0, Lcom/foobnix/pdf/info/TintUtil;->COLOR_TINT_GRAY:I

    goto :goto_0

    :cond_0
    const v0, -0x333334

    .line 5210
    :goto_0
    invoke-static {p1, v0}, Lcom/foobnix/pdf/info/TintUtil;->setTintImageWithAlpha(Landroid/widget/ImageView;I)Landroid/widget/ImageView;

    .line 5214
    invoke-static {}, Lorg/ebookdroid/common/settings/SettingsManager;->getBookSettings()Lcom/foobnix/model/AppBook;

    move-result-object p1

    invoke-virtual {p1}, Lcom/foobnix/model/AppBook;->updateFromAppState()V

    .line 5215
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance v0, Lcom/foobnix/pdf/search/activity/msg/InvalidateMessage;

    invoke-direct {v0}, Lcom/foobnix/pdf/search/activity/msg/InvalidateMessage;-><init>()V

    invoke-virtual {p1, v0}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    const/4 p1, 0x0

    return p1
.end method

.method public bridge synthetic onResultRecive(Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 5208
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/view/DragingDialogs$43$6$1;->onResultRecive(Ljava/lang/Integer;)Z

    move-result p1

    return p1
.end method
