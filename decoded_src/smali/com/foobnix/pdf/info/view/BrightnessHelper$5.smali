.class Lcom/foobnix/pdf/info/view/BrightnessHelper$5;
.super Ljava/lang/Object;
.source "BrightnessHelper.java"

# interfaces
.implements Lcom/foobnix/android/utils/IntegerResponse;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/BrightnessHelper;->showBlueLigthDialogAndBrightness(Landroid/app/Activity;Landroid/view/View;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$customBrightness:Lcom/foobnix/pdf/info/view/CustomSeek;

.field final synthetic val$isEnableBlueFilter:Landroid/widget/CheckBox;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/CustomSeek;Landroid/widget/CheckBox;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 287
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper$5;->val$customBrightness:Lcom/foobnix/pdf/info/view/CustomSeek;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper$5;->val$isEnableBlueFilter:Landroid/widget/CheckBox;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResultRecive(I)Z
    .locals 3

    .line 291
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper$5;->val$customBrightness:Lcom/foobnix/pdf/info/view/CustomSeek;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/view/CustomSeek;->setValueText(Ljava/lang/String;)V

    .line 292
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/search/activity/msg/MessegeBrightness;

    invoke-direct {v1, p1}, Lcom/foobnix/pdf/search/activity/msg/MessegeBrightness;-><init>(I)V

    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 294
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper$5;->val$isEnableBlueFilter:Landroid/widget/CheckBox;

    invoke-static {}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->isEnableBlueFilter()Z

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    const/4 p1, 0x0

    return p1
.end method
