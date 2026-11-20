.class Lcom/foobnix/pdf/info/view/DragingDialogs$12$13$1;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$12$13;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$12$13;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$12$13;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1056
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$13$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$12$13;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1058
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$13$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$12$13;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$13;->val$seekBarPitch:Lcom/foobnix/pdf/info/view/CustomSeek;

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/view/CustomSeek;->reset(I)V

    .line 1059
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$13$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$12$13;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$13;->val$seekBarSpeed:Lcom/foobnix/pdf/info/view/CustomSeek;

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/view/CustomSeek;->reset(I)V

    .line 1060
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$13$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$12$13;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$13;->val$seekVolume:Lcom/foobnix/pdf/info/view/CustomSeek;

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$13$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$12$13;

    iget-object v1, v1, Lcom/foobnix/pdf/info/view/DragingDialogs$12$13;->val$audioManager:Landroid/media/AudioManager;

    const/4 v2, 0x3

    .line 1061
    invoke-virtual {v1, v2}, Landroid/media/AudioManager;->getStreamMaxVolume(I)I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    .line 1060
    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/view/CustomSeek;->reset(I)V

    .line 1064
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, v0, Lcom/foobnix/model/AppState;->ttsPitch:F

    .line 1065
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iput v1, v0, Lcom/foobnix/model/AppState;->ttsSpeed:F

    .line 1067
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/tts/TTSEngine;->shutdown()V

    .line 1068
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/tts/TTSEngine;->getTTS()Landroid/speech/tts/TextToSpeech;

    .line 1070
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$13$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$12$13;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$13;->val$textEngine:Landroid/widget/TextView;

    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object v1

    .line 1071
    invoke-virtual {v1}, Lcom/foobnix/tts/TTSEngine;->getCurrentEngineName()Ljava/lang/String;

    move-result-object v1

    .line 1070
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1072
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$13$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$12$13;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$13;->val$ttsLang:Landroid/widget/TextView;

    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object v1

    invoke-virtual {v1}, Lcom/foobnix/tts/TTSEngine;->getCurrentLang()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1075
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    const-string v1, ".;:!?"

    iput-object v1, v0, Lcom/foobnix/model/AppState;->ttsSentecesDivs:Ljava/lang/String;

    .line 1077
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$13$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$12$13;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$13;->val$ttsSentecesDivs:Landroid/widget/EditText;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/model/AppState;->ttsSentecesDivs:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
