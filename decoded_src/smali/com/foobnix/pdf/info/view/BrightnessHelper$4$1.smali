.class Lcom/foobnix/pdf/info/view/BrightnessHelper$4$1;
.super Ljava/lang/Object;
.source "BrightnessHelper.java"

# interfaces
.implements Lcom/foobnix/StringResponse;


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

    .line 214
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper$4$1;->this$0:Lcom/foobnix/pdf/info/view/BrightnessHelper$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResultRecive(Ljava/lang/String;)Z
    .locals 1

    const/4 v0, 0x1

    .line 218
    invoke-static {v0}, Lcom/foobnix/pdf/info/view/BrightnessHelper;->isEnableBlueFilter(Z)V

    .line 219
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    iput p1, v0, Lcom/foobnix/model/AppState;->blueLightColor:I

    .line 220
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper$4$1;->this$0:Lcom/foobnix/pdf/info/view/BrightnessHelper$4;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/BrightnessHelper$4;->val$onRefresh:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 221
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/BrightnessHelper$4$1;->this$0:Lcom/foobnix/pdf/info/view/BrightnessHelper$4;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/BrightnessHelper$4;->val$onRefresh:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
