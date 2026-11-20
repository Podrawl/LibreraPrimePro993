.class Lcom/foobnix/pdf/info/view/DragingDialogs$36$23$1;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Lcom/foobnix/android/utils/ResultResponse;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$36$23;->onLongClick(Landroid/view/View;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/foobnix/android/utils/ResultResponse<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$36$23;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$36$23;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 3776
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$23$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$36$23;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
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

    .line 3776
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/view/DragingDialogs$36$23$1;->onResultRecive(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public onResultRecive(Ljava/lang/String;)Z
    .locals 2

    .line 3778
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iput-object p1, v0, Lcom/foobnix/model/AppState;->statusBarColorNights:Ljava/lang/String;

    .line 3779
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$23$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$36$23;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$36$23;->val$statusBarColorNight:Lcom/foobnix/pdf/info/view/CustomColorView;

    .line 3780
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->statusBarColorNights:Ljava/lang/String;

    .line 3781
    invoke-static {}, Lcom/foobnix/pdf/info/wrapper/MagicHelper;->getTextOrIconColor()I

    move-result v1

    .line 3779
    invoke-static {v0, v1}, Lcom/foobnix/android/utils/StringDB;->converToColor(Ljava/lang/String;I)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/foobnix/pdf/info/view/CustomColorView;->withDefaultColors(Ljava/util/List;)V

    .line 3783
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$23$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$36$23;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$36$23;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$36;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$36;->val$onRefresh:Ljava/lang/Runnable;

    if-eqz p1, :cond_0

    .line 3784
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$23$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$36$23;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$36$23;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$36;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$36;->val$onRefresh:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method
