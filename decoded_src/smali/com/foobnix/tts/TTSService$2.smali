.class Lcom/foobnix/tts/TTSService$2;
.super Ljava/lang/Object;
.source "TTSService.java"

# interfaces
.implements Landroid/media/AudioManager$OnAudioFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/tts/TTSService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/tts/TTSService;


# direct methods
.method constructor <init>(Lcom/foobnix/tts/TTSService;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 90
    iput-object p1, p0, Lcom/foobnix/tts/TTSService$2;->this$0:Lcom/foobnix/tts/TTSService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAudioFocusChange(I)V
    .locals 3

    .line 92
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "onAudioFocusChange"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 93
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isEnableAccessibility:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 97
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->stopReadingOnCall:Z

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, -0x3

    if-ne p1, v0, :cond_2

    const/4 p1, 0x0

    .line 101
    new-array p1, p1, [Ljava/lang/Object;

    const-string v0, "Ingore Duck"

    invoke-static {v0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    :cond_2
    if-gez p1, :cond_3

    .line 106
    iget-object p1, p0, Lcom/foobnix/tts/TTSService$2;->this$0:Lcom/foobnix/tts/TTSService;

    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object v0

    .line 107
    invoke-virtual {v0}, Lcom/foobnix/tts/TTSEngine;->isPlaying()Z

    move-result v0

    iput-boolean v0, p1, Lcom/foobnix/tts/TTSService;->isPlaying:Z

    .line 108
    iget-object p1, p0, Lcom/foobnix/tts/TTSService$2;->this$0:Lcom/foobnix/tts/TTSService;

    iget-boolean p1, p1, Lcom/foobnix/tts/TTSService;->isPlaying:Z

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const-string v0, "Is playing"

    filled-new-array {v0, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 109
    iget-object p1, p0, Lcom/foobnix/tts/TTSService$2;->this$0:Lcom/foobnix/tts/TTSService;

    invoke-static {p1}, Lcom/foobnix/tts/TTSService;->-$$Nest$mstopMediaSesstionAndReleaweWakeLock(Lcom/foobnix/tts/TTSService;)V

    .line 110
    invoke-static {}, Lcom/foobnix/tts/TTSNotification;->showLast()V

    return-void

    .line 112
    :cond_3
    iget-object p1, p0, Lcom/foobnix/tts/TTSService$2;->this$0:Lcom/foobnix/tts/TTSService;

    iget-boolean p1, p1, Lcom/foobnix/tts/TTSService;->isPlaying:Z

    if-eqz p1, :cond_4

    .line 113
    iget-object p1, p0, Lcom/foobnix/tts/TTSService$2;->this$0:Lcom/foobnix/tts/TTSService;

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppSP;->lastBookPage:I

    const/4 v1, 0x0

    const-string v2, ""

    invoke-static {p1, v2, v0, v1}, Lcom/foobnix/tts/TTSService;->-$$Nest$mplayPage(Lcom/foobnix/tts/TTSService;Ljava/lang/String;ILjava/lang/String;)V

    :cond_4
    :goto_0
    return-void
.end method
