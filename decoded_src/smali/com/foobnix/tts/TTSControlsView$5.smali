.class Lcom/foobnix/tts/TTSControlsView$5;
.super Ljava/lang/Object;
.source "TTSControlsView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/tts/TTSControlsView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/tts/TTSControlsView;

.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Lcom/foobnix/tts/TTSControlsView;Landroid/content/Context;)V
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

    .line 177
    iput-object p1, p0, Lcom/foobnix/tts/TTSControlsView$5;->this$0:Lcom/foobnix/tts/TTSControlsView;

    iput-object p2, p0, Lcom/foobnix/tts/TTSControlsView$5;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 181
    iget-object p1, p0, Lcom/foobnix/tts/TTSControlsView$5;->val$context:Landroid/content/Context;

    invoke-static {p1}, Lcom/foobnix/tts/TTSService;->isTTSGranted(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 185
    :cond_0
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object p1

    invoke-virtual {p1}, Lcom/foobnix/tts/TTSEngine;->getEngineCount()I

    move-result p1

    if-nez p1, :cond_1

    .line 186
    iget-object p1, p0, Lcom/foobnix/tts/TTSControlsView$5;->this$0:Lcom/foobnix/tts/TTSControlsView;

    invoke-virtual {p1}, Lcom/foobnix/tts/TTSControlsView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/foobnix/pdf/info/Urls;->openTTS(Landroid/content/Context;)V

    return-void

    .line 188
    :cond_1
    iget-object p1, p0, Lcom/foobnix/tts/TTSControlsView$5;->val$context:Landroid/content/Context;

    iget-object v0, p0, Lcom/foobnix/tts/TTSControlsView$5;->this$0:Lcom/foobnix/tts/TTSControlsView;

    invoke-static {v0}, Lcom/foobnix/tts/TTSControlsView;->-$$Nest$fgetcontroller(Lcom/foobnix/tts/TTSControlsView;)Lcom/foobnix/pdf/info/wrapper/DocumentController;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/foobnix/tts/TTSService;->playPause(Landroid/content/Context;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V

    return-void
.end method
