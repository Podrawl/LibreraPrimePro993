.class Lcom/foobnix/pdf/info/view/DragingDialogs$39$25;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$39;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$linkColorNight:Lcom/foobnix/pdf/info/view/CustomColorView;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$39;Lcom/foobnix/pdf/info/view/CustomColorView;)V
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

    .line 5045
    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$25;->val$linkColorNight:Lcom/foobnix/pdf/info/view/CustomColorView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 4

    .line 5047
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$39$25;->val$linkColorNight:Lcom/foobnix/pdf/info/view/CustomColorView;

    .line 5049
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/CustomColorView;->getTextString()Ljava/lang/String;

    move-result-object v0

    .line 5050
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/pdf/info/model/BookCSS;->linkColorNigths:Ljava/lang/String;

    new-instance v2, Lcom/foobnix/pdf/info/view/DragingDialogs$39$25$1;

    invoke-direct {v2, p0}, Lcom/foobnix/pdf/info/view/DragingDialogs$39$25$1;-><init>(Lcom/foobnix/pdf/info/view/DragingDialogs$39$25;)V

    const/4 v3, 0x0

    .line 5047
    invoke-static {p1, v3, v0, v1, v2}, Lcom/foobnix/pdf/info/view/Dialogs;->showEditDialog(Landroid/content/Context;ZLjava/lang/String;Ljava/lang/String;Lcom/foobnix/android/utils/ResultResponse;)V

    const/4 p1, 0x1

    return p1
.end method
