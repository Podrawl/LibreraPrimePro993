.class Lcom/foobnix/tts/TTSService$3;
.super Landroid/support/v4/media/session/MediaSessionCompat$Callback;
.source "TTSService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/tts/TTSService;->onCreate()V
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

    .line 283
    iput-object p1, p0, Lcom/foobnix/tts/TTSService$3;->this$0:Lcom/foobnix/tts/TTSService;

    invoke-direct {p0}, Landroid/support/v4/media/session/MediaSessionCompat$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public onMediaButtonEvent(Landroid/content/Intent;)Z
    .locals 9

    .line 285
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "android.intent.extra.KEY_EVENT"

    .line 286
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    move-object v6, p1

    check-cast v6, Landroid/view/KeyEvent;

    .line 288
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object p1

    .line 289
    invoke-virtual {p1}, Lcom/foobnix/tts/TTSEngine;->isPlaying()Z

    move-result p1

    .line 291
    iget-object v0, p0, Lcom/foobnix/tts/TTSService$3;->this$0:Lcom/foobnix/tts/TTSService;

    iget-boolean v0, v0, Lcom/foobnix/tts/TTSService;->isActivated:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    const-string v5, "event"

    const-string v0, "onMediaButtonEvent"

    const-string v1, "isActivated"

    const-string v3, "isPlaying"

    filled-new-array/range {v0 .. v6}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "TTSService"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    const/4 v0, 0x5

    .line 293
    new-array v0, v0, [Ljava/lang/Integer;

    const/16 v2, 0x4f

    .line 294
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v0, v3

    const/16 v2, 0x55

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v0, v3

    const/16 v2, 0x56

    .line 295
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v4, 0x2

    aput-object v2, v0, v4

    const/16 v2, 0x7e

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v4, 0x3

    aput-object v2, v0, v4

    const/16 v2, 0x7f

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v4, 0x4

    aput-object v2, v0, v4

    .line 294
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 297
    invoke-virtual {v6}, Landroid/view/KeyEvent;->getAction()I

    move-result v2

    if-nez v2, :cond_5

    .line 298
    invoke-virtual {v6}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x0

    const-string v4, ""

    if-eqz v0, :cond_3

    .line 299
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 300
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v5

    iget-boolean v5, v5, Lcom/foobnix/model/AppState;->isFastBookmarkByTTS:Z

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    const-string v6, "onMediaButtonEvent"

    const-string v7, "isPlaying"

    const-string v8, "isFastBookmarkByTTS"

    filled-new-array {v6, v7, v0, v8, v5}, [Ljava/lang/Object;

    move-result-object v0

    .line 299
    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 302
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isFastBookmarkByTTS:Z

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    .line 304
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    iget-object p1, p0, Lcom/foobnix/tts/TTSService$3;->this$0:Lcom/foobnix/tts/TTSService;

    .line 305
    invoke-virtual {p1}, Lcom/foobnix/tts/TTSService;->getBaseContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppSP;->lastBookPath:Ljava/lang/String;

    .line 306
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppSP;->lastBookPage:I

    add-int/2addr v1, v3

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v2

    iget v2, v2, Lcom/foobnix/model/AppSP;->lastBookPageCount:I

    .line 305
    invoke-static {p1, v0, v1, v2}, Lcom/foobnix/tts/TTSEngine;->fastTTSBookmakr(Landroid/content/Context;Ljava/lang/String;II)Lcom/foobnix/model/AppBookmark;

    goto :goto_0

    .line 308
    :cond_0
    iget-object p1, p0, Lcom/foobnix/tts/TTSService$3;->this$0:Lcom/foobnix/tts/TTSService;

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppSP;->lastBookPage:I

    invoke-static {p1, v4, v0, v2}, Lcom/foobnix/tts/TTSService;->-$$Nest$mplayPage(Lcom/foobnix/tts/TTSService;Ljava/lang/String;ILjava/lang/String;)V

    goto :goto_0

    :cond_1
    if-eqz p1, :cond_2

    .line 312
    iget-object p1, p0, Lcom/foobnix/tts/TTSService$3;->this$0:Lcom/foobnix/tts/TTSService;

    invoke-static {p1}, Lcom/foobnix/tts/TTSService;->-$$Nest$mstopMediaSesstionAndReleaweWakeLock(Lcom/foobnix/tts/TTSService;)V

    goto :goto_0

    .line 314
    :cond_2
    iget-object p1, p0, Lcom/foobnix/tts/TTSService$3;->this$0:Lcom/foobnix/tts/TTSService;

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppSP;->lastBookPage:I

    invoke-static {p1, v4, v0, v2}, Lcom/foobnix/tts/TTSService;->-$$Nest$mplayPage(Lcom/foobnix/tts/TTSService;Ljava/lang/String;ILjava/lang/String;)V

    goto :goto_0

    :cond_3
    const/16 p1, 0x57

    .line 317
    invoke-virtual {v6}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    if-ne p1, v0, :cond_4

    .line 318
    iget-object p1, p0, Lcom/foobnix/tts/TTSService$3;->this$0:Lcom/foobnix/tts/TTSService;

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppSP;->lastBookPage:I

    add-int/2addr v0, v3

    invoke-static {p1, v4, v0, v2}, Lcom/foobnix/tts/TTSService;->-$$Nest$mplayPage(Lcom/foobnix/tts/TTSService;Ljava/lang/String;ILjava/lang/String;)V

    goto :goto_0

    :cond_4
    const/16 p1, 0x58

    .line 319
    invoke-virtual {v6}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    if-ne p1, v0, :cond_5

    .line 320
    iget-object p1, p0, Lcom/foobnix/tts/TTSService$3;->this$0:Lcom/foobnix/tts/TTSService;

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppSP;->lastBookPage:I

    sub-int/2addr v0, v3

    invoke-static {p1, v4, v0, v2}, Lcom/foobnix/tts/TTSService;->-$$Nest$mplayPage(Lcom/foobnix/tts/TTSService;Ljava/lang/String;ILjava/lang/String;)V

    .line 324
    :cond_5
    :goto_0
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance v0, Lcom/foobnix/tts/TtsStatus;

    invoke-direct {v0}, Lcom/foobnix/tts/TtsStatus;-><init>()V

    .line 325
    invoke-virtual {p1, v0}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 326
    invoke-static {}, Lcom/foobnix/tts/TTSNotification;->showLast()V

    return v3
.end method
