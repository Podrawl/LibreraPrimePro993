.class Lcom/foobnix/pdf/info/view/BrightnessHelper$4$4;
.super Ljava/lang/Object;
.source "BrightnessHelper.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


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

    .line 259
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper$4$4;->this$0:Lcom/foobnix/pdf/info/view/BrightnessHelper$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 0

    .line 263
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper$4$4;->this$0:Lcom/foobnix/pdf/info/view/BrightnessHelper$4;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/BrightnessHelper$4;->val$a:Landroid/app/Activity;

    invoke-static {p1}, Lcom/foobnix/android/utils/Keyboards;->hideNavigation(Landroid/app/Activity;)V

    return-void
.end method
