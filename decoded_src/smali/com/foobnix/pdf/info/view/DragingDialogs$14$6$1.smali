.class Lcom/foobnix/pdf/info/view/DragingDialogs$14$6$1;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Lcom/foobnix/android/utils/ResultResponse;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$14$6;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/foobnix/android/utils/ResultResponse<",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$14$6;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$14$6;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1547
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$6$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$14$6;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResultRecive(Ljava/lang/Integer;)Z
    .locals 1

    .line 1549
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$6$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$14$6;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$14$6;->val$hMessage:Landroid/os/Handler;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    const/4 p1, 0x0

    return p1
.end method

.method public bridge synthetic onResultRecive(Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 1547
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p0, p1}, Lcom/foobnix/pdf/info/view/DragingDialogs$14$6$1;->onResultRecive(Ljava/lang/Integer;)Z

    move-result p1

    return p1
.end method
