.class Lcom/foobnix/pdf/info/view/BrightnessHelper$4$3;
.super Ljava/lang/Object;
.source "BrightnessHelper.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/BrightnessHelper$4;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/BrightnessHelper$4;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/BrightnessHelper$4;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 247
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper$4$3;->this$0:Lcom/foobnix/pdf/info/view/BrightnessHelper$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 251
    iget-object p2, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper$4$3;->this$0:Lcom/foobnix/pdf/info/view/BrightnessHelper$4;

    iget-object p2, p2, Lcom/foobnix/pdf/info/view/BrightnessHelper$4;->val$isEnableBlueFilter:Landroid/widget/CheckBox;

    invoke-static {}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->isEnableBlueFilter()Z

    move-result v0

    invoke-virtual {p2, v0}, Landroid/widget/CheckBox;->setChecked(Z)V

    if-eqz p1, :cond_0

    .line 253
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    :cond_0
    return-void
.end method
