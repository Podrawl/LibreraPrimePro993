.class Lcom/foobnix/pdf/info/view/DragingDialogs$43$25$1;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$43$25;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$25;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$43$25;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 5501
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$25$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$25;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 5503
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$25$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$43$25;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$43$25;->val$selectedDictionaly:Landroid/widget/TextView;

    invoke-static {}, Lcom/foobnix/pdf/info/widget/DialogTranslateFromTo;->getSelectedDictionaryUnderline()Landroid/text/Spanned;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
