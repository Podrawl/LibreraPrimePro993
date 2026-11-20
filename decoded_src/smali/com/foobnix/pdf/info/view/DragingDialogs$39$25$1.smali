.class Lcom/foobnix/pdf/info/view/DragingDialogs$39$25$1;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Lcom/foobnix/android/utils/ResultResponse;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$39$25;->onLongClick(Landroid/view/View;)Z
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
.field final synthetic this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$39$25;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$39$25;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 5051
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$25$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$39$25;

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

    .line 5051
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/view/DragingDialogs$39$25$1;->onResultRecive(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public onResultRecive(Ljava/lang/String;)Z
    .locals 1

    .line 5053
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    iput-object p1, v0, Lcom/foobnix/pdf/info/model/BookCSS;->linkColorNigths:Ljava/lang/String;

    .line 5054
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$25$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$39$25;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$39$25;->val$linkColorNight:Lcom/foobnix/pdf/info/view/CustomColorView;

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/pdf/info/model/BookCSS;->linkColorNigths:Ljava/lang/String;

    invoke-static {v0}, Lcom/foobnix/android/utils/StringDB;->converToColor(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/foobnix/pdf/info/view/CustomColorView;->withDefaultColors(Ljava/util/List;)V

    const/4 p1, 0x1

    return p1
.end method
