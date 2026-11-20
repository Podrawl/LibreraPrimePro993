.class Lcom/foobnix/tts/TTSEngine$5;
.super Ljava/util/TimerTask;
.source "TTSEngine.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/tts/TTSEngine;->loadMP3(Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/tts/TTSEngine;


# direct methods
.method constructor <init>(Lcom/foobnix/tts/TTSEngine;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 537
    iput-object p1, p0, Lcom/foobnix/tts/TTSEngine$5;->this$0:Lcom/foobnix/tts/TTSEngine;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 540
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/tts/TTSEngine$5;->this$0:Lcom/foobnix/tts/TTSEngine;

    iget-object v1, v1, Lcom/foobnix/tts/TTSEngine;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v1

    iput v1, v0, Lcom/foobnix/model/AppState;->mp3seek:I

    .line 542
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v1, Lcom/foobnix/tts/TtsStatus;

    invoke-direct {v1}, Lcom/foobnix/tts/TtsStatus;-><init>()V

    .line 543
    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void
.end method
