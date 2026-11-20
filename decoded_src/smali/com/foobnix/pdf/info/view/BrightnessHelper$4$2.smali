.class Lcom/foobnix/pdf/info/view/BrightnessHelper$4$2;
.super Ljava/lang/Object;
.source "BrightnessHelper.java"

# interfaces
.implements Lcom/foobnix/android/utils/IntegerResponse;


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

.field final synthetic val$blueLightAlpha:Lcom/foobnix/pdf/info/view/CustomSeek;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/BrightnessHelper$4;Lcom/foobnix/pdf/info/view/CustomSeek;)V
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

    .line 230
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper$4$2;->this$0:Lcom/foobnix/pdf/info/view/BrightnessHelper$4;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper$4$2;->val$blueLightAlpha:Lcom/foobnix/pdf/info/view/CustomSeek;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResultRecive(I)Z
    .locals 2

    const/4 v0, 0x1

    .line 234
    invoke-static {v0}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->isEnableBlueFilter(Z)V

    .line 235
    invoke-static {p1}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->blueLightAlpha(I)V

    .line 236
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper$4$2;->val$blueLightAlpha:Lcom/foobnix/pdf/info/view/CustomSeek;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->blueLightAlpha()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "%"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/foobnix/pdf/info/view/CustomSeek;->setValueText(Ljava/lang/String;)V

    .line 237
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper$4$2;->this$0:Lcom/foobnix/pdf/info/view/BrightnessHelper$4;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/BrightnessHelper$4;->val$onRefresh:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 238
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper$4$2;->this$0:Lcom/foobnix/pdf/info/view/BrightnessHelper$4;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/BrightnessHelper$4;->val$onRefresh:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
