.class Lcom/foobnix/pdf/info/view/DragingDialogs$36$23;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$36;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$36;

.field final synthetic val$statusBarColorNight:Lcom/foobnix/pdf/info/view/CustomColorView;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$36;Lcom/foobnix/pdf/info/view/CustomColorView;)V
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

    .line 3770
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$23;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$36;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$23;->val$statusBarColorNight:Lcom/foobnix/pdf/info/view/CustomColorView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 4

    .line 3772
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$36$23;->val$statusBarColorNight:Lcom/foobnix/pdf/info/view/CustomColorView;

    .line 3774
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/CustomColorView;->getTextString()Ljava/lang/String;

    move-result-object v0

    .line 3775
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/model/AppState;->statusBarColorNights:Ljava/lang/String;

    new-instance v2, Lcom/foobnix/pdf/info/view/DragingDialogs$36$23$1;

    invoke-direct {v2, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$36$23$1;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$36$23;)V

    const/4 v3, 0x0

    .line 3772
    invoke-static {p1, v3, v0, v1, v2}, Lcom/foobnix/pdf/info/view/Dialogs;->showEditDialog(Landroid/content/Context;ZLjava/lang/String;Ljava/lang/String;Lcom/foobnix/android/utils/ResultResponse;)V

    const/4 p1, 0x1

    return p1
.end method
