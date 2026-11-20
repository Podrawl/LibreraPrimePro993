.class Lcom/foobnix/pdf/info/view/DragingDialogs$12$6;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/speech/tts/TextToSpeech$OnInitListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$12;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$textEngine:Landroid/widget/TextView;

.field final synthetic val$ttsLang:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$12;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 961
    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$6;->val$textEngine:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$6;->val$ttsLang:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onInit(I)V
    .locals 1

    .line 963
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$6;->val$textEngine:Landroid/widget/TextView;

    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/tts/TTSEngine;->getCurrentEngineName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 964
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$6;->val$ttsLang:Landroid/widget/TextView;

    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/tts/TTSEngine;->getCurrentLang()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 965
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$12$6;->val$ttsLang:Landroid/widget/TextView;

    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->bold(Landroid/widget/TextView;)V

    return-void
.end method
