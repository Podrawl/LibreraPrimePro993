.class Lcom/foobnix/pdf/info/view/DragingDialogs$12$3$1;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$12$3;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$12$3;

.field final synthetic val$j:I


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$12$3;I)V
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

    .line 877
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$3$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$12$3;

    iput p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$3$1;->val$j:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 2

    .line 879
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object p1

    invoke-virtual {p1}, Lcom/foobnix/tts/TTSEngine;->stop()V

    .line 880
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$3$1;->val$j:I

    iput v0, p1, Lcom/foobnix/model/AppState;->ttsPauseDuration:I

    .line 881
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$3$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$12$3;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$12$3;->val$ttsPauseDuration:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->ttsPauseDuration:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ms"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 882
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$3$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$12$3;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$12$3;->val$ttsPauseDuration:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    const/4 p1, 0x0

    return p1
.end method
