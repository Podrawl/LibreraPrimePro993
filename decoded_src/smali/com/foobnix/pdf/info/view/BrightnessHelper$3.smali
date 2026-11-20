.class Lcom/foobnix/pdf/info/view/BrightnessHelper$3;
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
.field final synthetic val$onRefresh:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 187
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper$3;->val$onRefresh:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 191
    invoke-static {p2}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->isEnableBlueFilter(Z)V

    .line 192
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper$3;->val$onRefresh:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 193
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method
