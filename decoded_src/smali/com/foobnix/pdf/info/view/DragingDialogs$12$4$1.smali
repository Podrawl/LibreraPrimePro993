.class Lcom/foobnix/pdf/info/view/DragingDialogs$12$4$1;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$12$4;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$12$4;

.field final synthetic val$i:I


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$12$4;I)V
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

    .line 916
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$4$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$12$4;

    iput p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$4$1;->val$i:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 3

    .line 918
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$4$1;->val$i:I

    iput v0, p1, Lcom/foobnix/model/AppState;->ttsTimer:I

    .line 919
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$4$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$12$4;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$12$4;->val$timerTime:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->ttsTimer:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$4$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$12$4;

    iget-object v1, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$12$4;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$12;

    iget-object v1, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$12;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    sget v2, Lcom/foobnix/pdf/info/R$string;->minutes:I

    .line 920
    invoke-virtual {v1, v2}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 919
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 921
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$4$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$12$4;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$12$4;->val$timerTime:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->underlineTextView(Landroid/view/View;)Landroid/widget/TextView;

    .line 922
    invoke-static {}, Lcom/foobnix/tts/TTSService;->updateTimer()V

    const/4 p1, 0x0

    return p1
.end method
