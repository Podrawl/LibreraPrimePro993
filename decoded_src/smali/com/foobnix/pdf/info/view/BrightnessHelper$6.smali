.class Lcom/foobnix/pdf/info/view/BrightnessHelper$6;
.super Ljava/lang/Object;
.source "BrightnessHelper.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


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

.field final synthetic val$systemBrigtnessInt:I


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/CustomSeek;ILandroid/widget/CheckBox;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 299
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper$6;->val$customBrightness:Lcom/foobnix/pdf/info/view/CustomSeek;

    iput p2, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper$6;->val$systemBrigtnessInt:I

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper$6;->val$isEnableBlueFilter:Landroid/widget/CheckBox;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 303
    invoke-virtual {p1}, Landroid/widget/CompoundButton;->isPressed()Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    if-eqz p2, :cond_1

    .line 307
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper$6;->val$customBrightness:Lcom/foobnix/pdf/info/view/CustomSeek;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/foobnix/pdf/info/view/CustomSeek;->setEnabled(Z)V

    .line 308
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper$6;->val$customBrightness:Lcom/foobnix/pdf/info/view/CustomSeek;

    iget p2, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper$6;->val$systemBrigtnessInt:I

    invoke-virtual {p1, p2}, Lcom/foobnix/pdf/info/view/CustomSeek;->reset(I)V

    .line 309
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance p2, Lcom/foobnix/pdf/search/activity/msg/MessegeBrightness;

    const/16 v0, -0x3e8

    invoke-direct {p2, v0}, Lcom/foobnix/pdf/search/activity/msg/MessegeBrightness;-><init>(I)V

    invoke-virtual {p1, p2}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    goto :goto_0

    .line 311
    :cond_1
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper$6;->val$customBrightness:Lcom/foobnix/pdf/info/view/CustomSeek;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/foobnix/pdf/info/view/CustomSeek;->setEnabled(Z)V

    .line 312
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance p2, Lcom/foobnix/pdf/search/activity/msg/MessegeBrightness;

    iget v0, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper$6;->val$systemBrigtnessInt:I

    invoke-direct {p2, v0}, Lcom/foobnix/pdf/search/activity/msg/MessegeBrightness;-><init>(I)V

    invoke-virtual {p1, p2}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 315
    :goto_0
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper$6;->val$isEnableBlueFilter:Landroid/widget/CheckBox;

    invoke-static {}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->isEnableBlueFilter()Z

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/CheckBox;->setChecked(Z)V

    return-void
.end method
