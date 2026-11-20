.class Lcom/foobnix/pdf/info/view/BrightnessHelper$2;
.super Ljava/lang/Object;
.source "BrightnessHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/BrightnessHelper;->onMessegeBrightness(Landroid/os/Handler;Lcom/foobnix/pdf/search/activity/msg/MessegeBrightness;Landroid/widget/TextView;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$h:Landroid/os/Handler;

.field final synthetic val$overlay:Landroid/view/View;

.field final synthetic val$textView:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/os/Handler;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 114
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper$2;->val$h:Landroid/os/Handler;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper$2;->val$textView:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper$2;->val$overlay:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 118
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper$2;->val$h:Landroid/os/Handler;

    new-instance v0, Lcom/foobnix/pdf/search/activity/msg/MessegeBrightness;

    const/16 v1, -0x3e8

    invoke-direct {v0, v1}, Lcom/foobnix/pdf/search/activity/msg/MessegeBrightness;-><init>(I)V

    iget-object v2, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper$2;->val$textView:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper$2;->val$overlay:Landroid/view/View;

    invoke-static {p1, v0, v2, v3}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->onMessegeBrightness(Landroid/os/Handler;Lcom/foobnix/pdf/search/activity/msg/MessegeBrightness;Landroid/widget/TextView;Landroid/view/View;)V

    .line 119
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance v0, Lcom/foobnix/pdf/search/activity/msg/MessegeBrightness;

    invoke-direct {v0, v1}, Lcom/foobnix/pdf/search/activity/msg/MessegeBrightness;-><init>(I)V

    invoke-virtual {p1, v0}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 121
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper$2;->val$textView:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Landroid/app/Activity;

    .line 122
    sget v0, Lcom/foobnix/pdf/info/R$id;->autoSettings:I

    invoke-virtual {p1, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 124
    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 126
    :cond_0
    sget v0, Lcom/foobnix/pdf/info/R$id;->customBrightness:I

    invoke-virtual {p1, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_1

    const/4 v0, 0x0

    .line 128
    invoke-virtual {p1, v0}, Landroid/view/View;->setEnabled(Z)V

    :cond_1
    return-void
.end method
