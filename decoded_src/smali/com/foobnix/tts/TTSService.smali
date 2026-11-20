.class public Lcom/foobnix/tts/TTSService;
.super Landroid/app/Service;
.source "TTSService.java"


# static fields
.field public static ACTION_PLAY_CURRENT_PAGE:Ljava/lang/String; = "ACTION_PLAY_CURRENT_PAGE"

.field public static final EXTRA_ANCHOR:Ljava/lang/String; = "EXTRA_ANCHOR"

.field public static final EXTRA_INT:Ljava/lang/String; = "INT"

.field public static final EXTRA_PATH:Ljava/lang/String; = "EXTRA_PATH"

.field private static final TAG:Ljava/lang/String; = "TTSService"

.field private static final WAKE_LOCK_TIMEOUT:J = 0x1d4c0L


# instance fields
.field audioFocusRequest:Ljava/lang/Object;

.field private final blueToothReceiver:Landroid/content/BroadcastReceiver;

.field cache:Lorg/ebookdroid/core/codec/CodecDocument;

.field emptyPageCount:I

.field height:I

.field isActivated:Z

.field isPlaying:Z

.field volatile isStartForeground:Z

.field final listener:Landroid/media/AudioManager$OnAudioFocusChangeListener;

.field lock:Ljava/lang/Object;

.field mAudioManager:Landroid/media/AudioManager;

.field mMediaSessionCompat:Landroid/support/v4/media/session/MediaSessionCompat;

.field path:Ljava/lang/String;

.field private wakeLock:Landroid/os/PowerManager$WakeLock;

.field wh:I

.field width:I


# direct methods
.method public static synthetic $r8$lambda$Kht3jouCVLrulUoZmNDI72O0QqY(Lcom/foobnix/tts/TTSService;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/foobnix/tts/TTSService;->lambda$playPage$0(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mplayPage(Lcom/foobnix/tts/TTSService;Ljava/lang/String;ILjava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/foobnix/tts/TTSService;->playPage(Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstopMediaSesstionAndReleaweWakeLock(Lcom/foobnix/tts/TTSService;)V
    .locals 0

    invoke-direct {p0}, Lcom/foobnix/tts/TTSService;->stopMediaSesstionAndReleaweWakeLock()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 6

    .line 138
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 71
    new-instance v0, Lcom/foobnix/tts/TTSService$1;

    invoke-direct {v0, p0}, Lcom/foobnix/tts/TTSService$1;-><init>(Lcom/foobnix/tts/TTSService;)V

    iput-object v0, p0, Lcom/foobnix/tts/TTSService;->blueToothReceiver:Landroid/content/BroadcastReceiver;

    const/4 v0, 0x0

    .line 85
    iput-boolean v0, p0, Lcom/foobnix/tts/TTSService;->isStartForeground:Z

    .line 89
    iput v0, p0, Lcom/foobnix/tts/TTSService;->emptyPageCount:I

    .line 90
    new-instance v1, Lcom/foobnix/tts/TTSService$2;

    invoke-direct {v1, p0}, Lcom/foobnix/tts/TTSService$2;-><init>(Lcom/foobnix/tts/TTSService;)V

    iput-object v1, p0, Lcom/foobnix/tts/TTSService;->listener:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    .line 122
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1a

    if-lt v2, v3, :cond_0

    .line 123
    new-instance v2, Landroid/media/AudioFocusRequest$Builder;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Landroid/media/AudioFocusRequest$Builder;-><init>(I)V

    new-instance v4, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v4}, Landroid/media/AudioAttributes$Builder;-><init>()V

    .line 124
    invoke-virtual {v4, v3}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v4

    .line 125
    invoke-virtual {v4, v3}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v4

    const/4 v5, 0x3

    .line 126
    invoke-virtual {v4, v5}, Landroid/media/AudioAttributes$Builder;->setLegacyStreamType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v4

    .line 127
    invoke-virtual {v4}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v4

    .line 123
    invoke-virtual {v2, v4}, Landroid/media/AudioFocusRequest$Builder;->setAudioAttributes(Landroid/media/AudioAttributes;)Landroid/media/AudioFocusRequest$Builder;

    move-result-object v2

    .line 128
    invoke-virtual {v2, v3}, Landroid/media/AudioFocusRequest$Builder;->setAcceptsDelayedFocusGain(Z)Landroid/media/AudioFocusRequest$Builder;

    move-result-object v2

    .line 130
    invoke-virtual {v2, v0}, Landroid/media/AudioFocusRequest$Builder;->setWillPauseWhenDucked(Z)Landroid/media/AudioFocusRequest$Builder;

    move-result-object v0

    .line 132
    invoke-virtual {v0, v1}, Landroid/media/AudioFocusRequest$Builder;->setOnAudioFocusChangeListener(Landroid/media/AudioManager$OnAudioFocusChangeListener;)Landroid/media/AudioFocusRequest$Builder;

    move-result-object v0

    .line 134
    invoke-virtual {v0}, Landroid/media/AudioFocusRequest$Builder;->build()Landroid/media/AudioFocusRequest;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/tts/TTSService;->audioFocusRequest:Ljava/lang/Object;

    .line 848
    :cond_0
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/foobnix/tts/TTSService;->lock:Ljava/lang/Object;

    .line 139
    const-string v0, "Create constructor"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "TTSService"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method

.method private acquireWakeLock()V
    .locals 3

    .line 853
    :try_start_0
    iget-object v0, p0, Lcom/foobnix/tts/TTSService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_0

    .line 855
    iget-object v0, p0, Lcom/foobnix/tts/TTSService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    const-wide/32 v1, 0x1d4c0

    invoke-virtual {v0, v1, v2}, Landroid/os/PowerManager$WakeLock;->acquire(J)V

    .line 859
    const-string v0, "TTSService"

    const-string v1, "WakeLock acquired"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 863
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public static isServiceRunning(Ljava/lang/Class;Landroid/content/Context;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;",
            "Landroid/content/Context;",
            ")Z"
        }
    .end annotation

    .line 426
    const-string v0, "activity"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/ActivityManager;

    const v0, 0x7fffffff

    .line 427
    invoke-virtual {p1, v0}, Landroid/app/ActivityManager;->getRunningServices(I)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager$RunningServiceInfo;

    .line 428
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    iget-object v0, v0, Landroid/app/ActivityManager$RunningServiceInfo;->service:Landroid/content/ComponentName;

    .line 429
    invoke-virtual {v0}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static isTTSGranted(Landroid/content/Context;)Z
    .locals 5

    .line 165
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-lt v0, v1, :cond_1

    const-string v0, "android.permission.POST_NOTIFICATIONS"

    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_1

    .line 168
    move-object v1, p0

    check-cast v1, Landroid/app/Activity;

    invoke-static {v1, v0}, Landroidx/core/app/ActivityCompat;->shouldShowRequestPermissionRationale(Landroid/app/Activity;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 172
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 173
    const-string v1, "android.settings.APP_NOTIFICATION_SETTINGS"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 174
    const-string v1, "android.provider.extra.APP_PACKAGE"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 175
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 177
    new-array v0, v3, [Ljava/lang/Object;

    invoke-static {p0, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    goto :goto_0

    .line 180
    :cond_0
    new-array p0, v2, [Ljava/lang/String;

    aput-object v0, p0, v3

    const/16 v0, 0xb

    invoke-static {v1, p0, v0}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    :goto_0
    return v3

    .line 185
    :cond_1
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object v0

    .line 186
    invoke-virtual {v0}, Lcom/foobnix/tts/TTSEngine;->isInit()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object v0

    .line 187
    invoke-virtual {v0}, Lcom/foobnix/tts/TTSEngine;->getCurrentLang()Ljava/lang/String;

    move-result-object v0

    const-string v1, "---"

    .line 188
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 189
    invoke-static {p0}, Lcom/foobnix/tts/TTSService;->openSettingsIntent(Landroid/content/Context;)V

    return v3

    :cond_2
    return v2
.end method

.method private synthetic lambda$playPage$0(I)V
    .locals 2

    const-wide/16 v0, 0x1f4

    .line 800
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 803
    :catch_0
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppSP;->lastBookPath:Ljava/lang/String;

    invoke-static {v0}, Lorg/ebookdroid/common/settings/books/SharedBooks;->load(Ljava/lang/String;)Lcom/foobnix/model/AppBook;

    move-result-object v0

    add-int/lit8 p1, p1, 0x1

    .line 804
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppSP;->lastBookPageCount:I

    invoke-virtual {v0, p1, v1}, Lcom/foobnix/model/AppBook;->currentPageChanged(II)V

    .line 806
    invoke-static {v0}, Lorg/ebookdroid/common/settings/books/SharedBooks;->saveAsync(Lcom/foobnix/model/AppBook;)V

    .line 807
    invoke-static {p0}, Lcom/foobnix/model/AppProfile;->save(Landroid/content/Context;)V

    return-void
.end method

.method public static openSettingsIntent(Landroid/content/Context;)V
    .locals 2

    .line 153
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object v0

    .line 154
    invoke-virtual {v0}, Lcom/foobnix/tts/TTSEngine;->stop()V

    .line 155
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object v0

    .line 156
    invoke-virtual {v0}, Lcom/foobnix/tts/TTSEngine;->stopDestroy()V

    .line 158
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const/high16 v1, 0x10000000

    .line 159
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 160
    const-string v1, "com.android.settings.TTS_SETTINGS"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 161
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private static playBookIntent(ILjava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    .locals 3

    .line 252
    new-instance v0, Landroid/content/Intent;

    sget-object v1, Lcom/foobnix/LibreraApp;->context:Landroid/content/Context;

    const-class v2, Lcom/foobnix/tts/TTSService;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 253
    sget-object v1, Lcom/foobnix/tts/TTSService;->ACTION_PLAY_CURRENT_PAGE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 254
    const-string v1, "INT"

    invoke-virtual {v0, v1, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 255
    const-string p0, "EXTRA_PATH"

    invoke-virtual {v0, p0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 256
    const-string p0, "EXTRA_ANCHOR"

    invoke-virtual {v0, p0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    return-object v0
.end method

.method public static playBookPage(ILjava/lang/String;Ljava/lang/String;IIILjava/lang/String;)V
    .locals 4

    .line 224
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "playBookPage1"

    filled-new-array {v3, v0, p1, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "TTSService"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 226
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object v0

    const/4 v1, 0x0

    .line 227
    invoke-virtual {v0, v1}, Lcom/foobnix/tts/TTSEngine;->stop(Landroid/support/v4/media/session/MediaSessionCompat;)V

    .line 229
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iput p3, v0, Lcom/foobnix/model/AppSP;->lastBookWidth:I

    .line 230
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p3

    iput p4, p3, Lcom/foobnix/model/AppSP;->lastBookHeight:I

    .line 231
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p3

    iput p5, p3, Lcom/foobnix/model/AppSP;->lastFontSize:I

    .line 232
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p3

    iput-object p6, p3, Lcom/foobnix/model/AppSP;->lastBookTitle:Ljava/lang/String;

    .line 233
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p3

    iput p0, p3, Lcom/foobnix/model/AppSP;->lastBookPage:I

    .line 235
    invoke-static {p0, p1, p2}, Lcom/foobnix/tts/TTSService;->playBookIntent(ILjava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    .line 244
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x1a

    if-lt p1, p2, :cond_0

    .line 245
    sget-object p1, Lcom/foobnix/LibreraApp;->context:Landroid/content/Context;

    invoke-virtual {p1, p0}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    return-void

    .line 247
    :cond_0
    sget-object p1, Lcom/foobnix/LibreraApp;->context:Landroid/content/Context;

    invoke-virtual {p1, p0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    return-void
.end method

.method public static playLastBook()V
    .locals 8

    .line 143
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget v1, v0, Lcom/foobnix/model/AppSP;->lastBookPage:I

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-object v2, v0, Lcom/foobnix/model/AppSP;->lastBookPath:Ljava/lang/String;

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget v4, v0, Lcom/foobnix/model/AppSP;->lastBookWidth:I

    .line 144
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget v5, v0, Lcom/foobnix/model/AppSP;->lastBookHeight:I

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget v6, v0, Lcom/foobnix/model/AppSP;->lastFontSize:I

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget-object v7, v0, Lcom/foobnix/model/AppSP;->lastBookTitle:Ljava/lang/String;

    .line 143
    const-string v3, ""

    invoke-static/range {v1 .. v7}, Lcom/foobnix/tts/TTSService;->playBookPage(ILjava/lang/String;Ljava/lang/String;IIILjava/lang/String;)V

    return-void
.end method

.method private playPage(Ljava/lang/String;ILjava/lang/String;)V
    .locals 7

    .line 606
    invoke-direct {p0}, Lcom/foobnix/tts/TTSService;->acquireWakeLock()V

    .line 607
    iget-object v0, p0, Lcom/foobnix/tts/TTSService;->mMediaSessionCompat:Landroid/support/v4/media/session/MediaSessionCompat;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/support/v4/media/session/MediaSessionCompat;->setActive(Z)V

    .line 609
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->allowOtherMusic:Z

    const/4 v2, 0x3

    if-nez v0, :cond_1

    .line 610
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1a

    if-lt v0, v3, :cond_0

    .line 611
    iget-object v0, p0, Lcom/foobnix/tts/TTSService;->mAudioManager:Landroid/media/AudioManager;

    iget-object v3, p0, Lcom/foobnix/tts/TTSService;->audioFocusRequest:Ljava/lang/Object;

    check-cast v3, Landroid/media/AudioFocusRequest;

    invoke-virtual {v0, v3}, Landroid/media/AudioManager;->requestAudioFocus(Landroid/media/AudioFocusRequest;)I

    goto :goto_0

    .line 613
    :cond_0
    iget-object v0, p0, Lcom/foobnix/tts/TTSService;->mAudioManager:Landroid/media/AudioManager;

    iget-object v3, p0, Lcom/foobnix/tts/TTSService;->listener:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    invoke-virtual {v0, v3, v2, v1}, Landroid/media/AudioManager;->requestAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;II)I

    .line 617
    :cond_1
    :goto_0
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {p1, v0, p3}, [Ljava/lang/Object;

    move-result-object v0

    const-string v3, "playPage"

    invoke-static {v3, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    const/4 v0, -0x1

    if-eq p2, v0, :cond_d

    .line 619
    iput-boolean v1, p0, Lcom/foobnix/tts/TTSService;->isActivated:Z

    .line 620
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v3, Lcom/foobnix/tts/MessagePageNumber;

    invoke-direct {v3, p2}, Lcom/foobnix/tts/MessagePageNumber;-><init>(I)V

    .line 621
    invoke-virtual {v0, v3}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 622
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iput p2, v0, Lcom/foobnix/model/AppSP;->lastBookPage:I

    .line 623
    invoke-virtual {p0}, Lcom/foobnix/tts/TTSService;->getDC()Lorg/ebookdroid/core/codec/CodecDocument;

    move-result-object v0

    .line 624
    const-string v3, "TTSService"

    if-nez v0, :cond_2

    .line 625
    const-string p1, "CodecDocument"

    const-string p2, "is NULL"

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v3, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 626
    invoke-static {}, Lcom/foobnix/tts/TTSNotification;->hideNotification()V

    .line 627
    invoke-direct {p0}, Lcom/foobnix/tts/TTSService;->stopMediaSesstionAndReleaweWakeLock()V

    return-void

    .line 631
    :cond_2
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v4

    invoke-interface {v0}, Lorg/ebookdroid/core/codec/CodecDocument;->getPageCount()I

    move-result v5

    iput v5, v4, Lcom/foobnix/model/AppSP;->lastBookPageCount:I

    .line 632
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v5

    iget v5, v5, Lcom/foobnix/model/AppSP;->lastBookPageCount:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const-string v6, "CodecDocument PageCount"

    filled-new-array {v6, v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 633
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v4

    iget v4, v4, Lcom/foobnix/model/AppSP;->lastBookPageCount:I

    if-lt p2, v4, :cond_3

    .line 634
    invoke-static {}, Lcom/foobnix/android/utils/Vibro;->vibrateFinish()V

    .line 635
    const-string p1, "CodecDocument Book is Finished"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v3, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 636
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance p2, Lcom/foobnix/tts/TtsStatus;

    invoke-direct {p2}, Lcom/foobnix/tts/TtsStatus;-><init>()V

    .line 637
    invoke-virtual {p1, p2}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 639
    invoke-direct {p0}, Lcom/foobnix/tts/TTSService;->stopMediaSesstionAndReleaweWakeLock()V

    .line 640
    invoke-virtual {p0}, Lcom/foobnix/tts/TTSService;->stopSelf()V

    return-void

    .line 644
    :cond_3
    invoke-interface {v0, p2}, Lorg/ebookdroid/core/codec/CodecDocument;->getPage(I)Lorg/ebookdroid/core/codec/CodecPage;

    move-result-object v4

    if-nez v4, :cond_4

    .line 646
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance p2, Lcom/foobnix/tts/TtsStatus;

    invoke-direct {p2}, Lcom/foobnix/tts/TtsStatus;-><init>()V

    .line 647
    invoke-virtual {p1, p2}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 649
    invoke-direct {p0}, Lcom/foobnix/tts/TTSService;->stopMediaSesstionAndReleaweWakeLock()V

    .line 650
    invoke-virtual {p0}, Lcom/foobnix/tts/TTSService;->stopSelf()V

    return-void

    .line 653
    :cond_4
    invoke-interface {v4}, Lorg/ebookdroid/core/codec/CodecPage;->getPageHTML()Ljava/lang/String;

    move-result-object v5

    .line 654
    invoke-interface {v4}, Lorg/ebookdroid/core/codec/CodecPage;->recycle()V

    .line 655
    invoke-static {v5}, Lcom/foobnix/android/utils/TxtUtils;->replaceHTMLforTTS(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 657
    invoke-static {p3}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 658
    invoke-virtual {v4, p3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p3

    if-lez p3, :cond_5

    .line 660
    invoke-virtual {v4, p3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    .line 661
    const-string p3, "find anchor new text"

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {p3, v5}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 665
    :cond_5
    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object p3

    invoke-static {v3, p3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 667
    invoke-static {v4}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result p3

    const-string v3, ""

    if-eqz p3, :cond_6

    .line 668
    iget p1, p0, Lcom/foobnix/tts/TTSService;->emptyPageCount:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string p2, "empty page play next one"

    invoke-static {p2, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 669
    iget p1, p0, Lcom/foobnix/tts/TTSService;->emptyPageCount:I

    add-int/2addr p1, v1

    iput p1, p0, Lcom/foobnix/tts/TTSService;->emptyPageCount:I

    if-ge p1, v2, :cond_d

    .line 671
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    iget p1, p1, Lcom/foobnix/model/AppSP;->lastBookPage:I

    add-int/2addr p1, v1

    const/4 p2, 0x0

    invoke-direct {p0, v3, p1, p2}, Lcom/foobnix/tts/TTSService;->playPage(Ljava/lang/String;ILjava/lang/String;)V

    return-void

    :cond_6
    const/4 p3, 0x0

    .line 675
    iput p3, p0, Lcom/foobnix/tts/TTSService;->emptyPageCount:I

    .line 677
    invoke-static {v4}, Lcom/foobnix/android/utils/TxtUtils;->getParts(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    add-int/lit8 v5, p2, 0x1

    .line 679
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v6

    iget v6, v6, Lcom/foobnix/model/AppSP;->lastBookPageCount:I

    if-ge v5, v6, :cond_8

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v6

    iget-boolean v6, v6, Lcom/foobnix/model/AppState;->ttsTunnOnLastWord:Z

    if-eqz v6, :cond_7

    goto :goto_1

    .line 680
    :cond_7
    aget-object v4, v2, p3

    .line 682
    :cond_8
    :goto_1
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v6

    iget v6, v6, Lcom/foobnix/model/AppSP;->lastBookPageCount:I

    if-ge v5, v6, :cond_a

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v6

    iget-boolean v6, v6, Lcom/foobnix/model/AppState;->ttsTunnOnLastWord:Z

    if-eqz v6, :cond_9

    goto :goto_2

    :cond_9
    aget-object v2, v2, v1

    goto :goto_3

    :cond_a
    :goto_2
    move-object v2, v3

    .line 684
    :goto_3
    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_c

    .line 685
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v6

    sub-int/2addr v6, v1

    invoke-virtual {p1, v6}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v6, 0x2d

    if-ne v1, v6, :cond_b

    .line 687
    const-string v1, "-"

    invoke-static {p1, v1, v3}, Lcom/foobnix/android/utils/TxtUtils;->replaceLast(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 688
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_4

    .line 690
    :cond_b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 696
    :cond_c
    :goto_4
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object v1

    .line 697
    invoke-virtual {v1}, Lcom/foobnix/tts/TTSEngine;->getTTS()Landroid/speech/tts/TextToSpeech;

    move-result-object v1

    new-instance v3, Lcom/foobnix/tts/TTSService$5;

    invoke-direct {v3, p0, p1, v2}, Lcom/foobnix/tts/TTSService$5;-><init>(Lcom/foobnix/tts/TTSService;Ljava/lang/String;Ljava/lang/String;)V

    .line 698
    invoke-virtual {v1, v3}, Landroid/speech/tts/TextToSpeech;->setOnUtteranceProgressListener(Landroid/speech/tts/UtteranceProgressListener;)I

    .line 788
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object p1

    .line 789
    invoke-virtual {p1, v4}, Lcom/foobnix/tts/TTSEngine;->speek(Ljava/lang/String;)V

    .line 791
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    iget-object p1, p1, Lcom/foobnix/model/AppSP;->lastBookPath:Ljava/lang/String;

    invoke-interface {v0}, Lorg/ebookdroid/core/codec/CodecDocument;->getPageCount()I

    move-result v0

    invoke-static {p1, v5, v0}, Lcom/foobnix/tts/TTSNotification;->show(Ljava/lang/String;II)V

    .line 792
    const-string p1, "TtsStatus send"

    new-array p3, p3, [Ljava/lang/Object;

    invoke-static {p1, p3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 793
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance p3, Lcom/foobnix/tts/TtsStatus;

    invoke-direct {p3}, Lcom/foobnix/tts/TtsStatus;-><init>()V

    .line 794
    invoke-virtual {p1, p3}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 796
    invoke-static {}, Lcom/foobnix/tts/TTSNotification;->showLast()V

    .line 798
    new-instance p1, Ljava/lang/Thread;

    new-instance p3, Lcom/foobnix/tts/TTSService$$ExternalSyntheticLambda0;

    invoke-direct {p3, p0, p2}, Lcom/foobnix/tts/TTSService$$ExternalSyntheticLambda0;-><init>(Lcom/foobnix/tts/TTSService;I)V

    const-string p2, "@T TTS Save"

    invoke-direct {p1, p3, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 808
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    :cond_d
    return-void
.end method

.method public static playPause(Landroid/content/Context;Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
    .locals 7

    .line 197
    invoke-static {p0}, Lcom/foobnix/tts/TTSService;->isTTSGranted(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 201
    :cond_0
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object v0

    .line 202
    invoke-virtual {v0}, Lcom/foobnix/tts/TTSEngine;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 203
    new-instance p1, Landroid/content/Intent;

    const/4 v0, 0x0

    const-class v1, Lcom/foobnix/tts/TTSService;

    const-string v2, "TTS_PAUSE"

    invoke-direct {p1, v2, v0, p0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v0, 0x4000000

    const/4 v1, 0x0

    invoke-static {p0, v1, p1, v0}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    .line 207
    :try_start_0
    invoke-virtual {p0}, Landroid/app/PendingIntent;->send()V
    :try_end_0
    .catch Landroid/app/PendingIntent$CanceledException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    move-object p0, v0

    .line 209
    new-array p1, v1, [Ljava/lang/Object;

    invoke-static {p0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    if-eqz p1, :cond_2

    .line 213
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurentPageFirst1()I

    move-result p0

    add-int/lit8 v0, p0, -0x1

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentBook()Ljava/io/File;

    move-result-object p0

    .line 214
    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    .line 215
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getBookWidth()I

    move-result v3

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getBookHeight()I

    move-result v4

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object p0

    iget v5, p0, Lcom/foobnix/pdf/info/model/BookCSS;->fontSizeSp:I

    .line 216
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getTitle()Ljava/lang/String;

    move-result-object v6

    .line 213
    const-string v2, ""

    invoke-static/range {v0 .. v6}, Lcom/foobnix/tts/TTSService;->playBookPage(ILjava/lang/String;Ljava/lang/String;IIILjava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method private releaseWakeLock()V
    .locals 2

    .line 869
    :try_start_0
    iget-object v0, p0, Lcom/foobnix/tts/TTSService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_0

    .line 870
    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 871
    const-string v0, "TTSService"

    const-string v1, "WakeLock released"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 874
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method private startServiceWithNotification()V
    .locals 5

    .line 394
    new-instance v0, Landroid/content/Intent;

    const/4 v1, 0x0

    const-class v2, Lcom/foobnix/tts/TTSService;

    const-string v3, "TTS_STOP_DESTROY"

    invoke-direct {v0, v3, v1, p0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x4000000

    const/4 v2, 0x0

    invoke-static {p0, v2, v0, v1}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 397
    new-instance v1, Landroidx/core/app/NotificationCompat$Builder;

    const-string v3, "default"

    invoke-direct {v1, p0, v3}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    sget v3, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_smileys_100_headphones:I

    .line 398
    invoke-virtual {v1, v3}, Landroidx/core/app/NotificationCompat$Builder;->setSmallIcon(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    .line 401
    invoke-static {p0}, Lcom/foobnix/android/utils/Apps;->getApplicationName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    .line 400
    invoke-virtual {v1, v3}, Landroidx/core/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    sget v3, Lcom/foobnix/pdf/info/R$string;->please_wait:I

    .line 404
    invoke-virtual {p0, v3}, Lcom/foobnix/tts/TTSService;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 403
    invoke-virtual {v1, v3}, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    sget v3, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_599_menu_close:I

    sget v4, Lcom/foobnix/pdf/info/R$string;->stop:I

    .line 408
    invoke-virtual {p0, v4}, Lcom/foobnix/tts/TTSService;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 406
    invoke-virtual {v1, v3, v4, v0}, Landroidx/core/app/NotificationCompat$Builder;->addAction(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    .line 411
    invoke-virtual {v0, v2}, Landroidx/core/app/NotificationCompat$Builder;->setPriority(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    .line 413
    invoke-virtual {v0}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    const/16 v1, 0xa

    const/4 v2, 0x2

    .line 421
    invoke-static {p0, v1, v0, v2}, Landroidx/core/app/ServiceCompat;->startForeground(Landroid/app/Service;ILandroid/app/Notification;I)V

    return-void
.end method

.method private stopMediaSesstionAndReleaweWakeLock()V
    .locals 2

    .line 566
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object v0

    iget-object v1, p0, Lcom/foobnix/tts/TTSService;->mMediaSessionCompat:Landroid/support/v4/media/session/MediaSessionCompat;

    .line 567
    invoke-virtual {v0, v1}, Lcom/foobnix/tts/TTSEngine;->stop(Landroid/support/v4/media/session/MediaSessionCompat;)V

    .line 568
    invoke-direct {p0}, Lcom/foobnix/tts/TTSService;->releaseWakeLock()V

    .line 569
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v1, Lcom/foobnix/tts/TtsStatus;

    invoke-direct {v1}, Lcom/foobnix/tts/TtsStatus;-><init>()V

    .line 570
    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void
.end method

.method public static updateTimer()V
    .locals 5

    .line 148
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget v3, v3, Lcom/foobnix/model/AppState;->ttsTimer:I

    const v4, 0xea60

    mul-int/2addr v3, v4

    int-to-long v3, v3

    add-long/2addr v1, v3

    iput-wide v1, v0, Lcom/foobnix/sys/TempHolder;->timerFinishTime:J

    .line 149
    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v0

    iget-wide v0, v0, Lcom/foobnix/sys/TempHolder;->timerFinishTime:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->ttsTimer:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Update-timer"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public getDC()Lorg/ebookdroid/core/codec/CodecDocument;
    .locals 6

    const/4 v0, 0x0

    .line 576
    :try_start_0
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/model/AppSP;->lastBookPath:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v2, "TTSService"

    if-eqz v1, :cond_0

    :try_start_1
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/model/AppSP;->lastBookPath:Ljava/lang/String;

    iget-object v3, p0, Lcom/foobnix/tts/TTSService;->path:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/foobnix/tts/TTSService;->cache:Lorg/ebookdroid/core/codec/CodecDocument;

    if-eqz v1, :cond_0

    iget v1, p0, Lcom/foobnix/tts/TTSService;->wh:I

    .line 577
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v3

    iget v3, v3, Lcom/foobnix/model/AppSP;->lastBookWidth:I

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v4

    iget v4, v4, Lcom/foobnix/model/AppSP;->lastBookHeight:I

    add-int/2addr v3, v4

    if-ne v1, v3, :cond_0

    .line 578
    const-string v1, "CodecDocument from cache"

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v3

    iget-object v3, v3, Lcom/foobnix/model/AppSP;->lastBookPath:Ljava/lang/String;

    filled-new-array {v1, v3}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 579
    iget-object v0, p0, Lcom/foobnix/tts/TTSService;->cache:Lorg/ebookdroid/core/codec/CodecDocument;

    return-object v0

    .line 581
    :cond_0
    iget-object v1, p0, Lcom/foobnix/tts/TTSService;->cache:Lorg/ebookdroid/core/codec/CodecDocument;

    if-eqz v1, :cond_1

    .line 582
    invoke-interface {v1}, Lorg/ebookdroid/core/codec/CodecDocument;->recycle()V

    .line 583
    iput-object v0, p0, Lcom/foobnix/tts/TTSService;->cache:Lorg/ebookdroid/core/codec/CodecDocument;

    .line 585
    :cond_1
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/model/AppSP;->lastBookPath:Ljava/lang/String;

    iput-object v1, p0, Lcom/foobnix/tts/TTSService;->path:Ljava/lang/String;

    .line 586
    const-string v1, "CodecDocument"

    const-string v3, "loadingCancelled"

    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object v4

    iget-object v4, v4, Lcom/foobnix/sys/TempHolder;->loadingCancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    filled-new-array {v1, v3, v4}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 587
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/model/AppSP;->lastBookPath:Ljava/lang/String;

    const-string v3, ""

    invoke-static {v1, v3}, Lcom/foobnix/sys/ImageExtractor;->singleCodecContext(Ljava/lang/String;Ljava/lang/String;)Lorg/ebookdroid/core/codec/CodecDocument;

    move-result-object v1

    iput-object v1, p0, Lcom/foobnix/tts/TTSService;->cache:Lorg/ebookdroid/core/codec/CodecDocument;

    if-nez v1, :cond_2

    .line 589
    invoke-static {}, Lcom/foobnix/tts/TTSNotification;->hideNotification()V

    return-object v0

    .line 592
    :cond_2
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v3

    iget v3, v3, Lcom/foobnix/model/AppSP;->lastBookWidth:I

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v4

    iget v4, v4, Lcom/foobnix/model/AppSP;->lastBookHeight:I

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v5

    iget v5, v5, Lcom/foobnix/pdf/info/model/BookCSS;->fontSizeSp:I

    invoke-interface {v1, v3, v4, v5}, Lorg/ebookdroid/core/codec/CodecDocument;->getPageCount(III)I

    .line 593
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppSP;->lastBookWidth:I

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v3

    iget v3, v3, Lcom/foobnix/model/AppSP;->lastBookHeight:I

    add-int/2addr v1, v3

    iput v1, p0, Lcom/foobnix/tts/TTSService;->wh:I

    .line 594
    const-string v1, "CodecDocument new"

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v3

    iget-object v3, v3, Lcom/foobnix/model/AppSP;->lastBookPath:Ljava/lang/String;

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v4

    iget v4, v4, Lcom/foobnix/model/AppSP;->lastBookWidth:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    .line 595
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v5

    iget v5, v5, Lcom/foobnix/model/AppSP;->lastBookHeight:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v1, v3, v4, v5}, [Ljava/lang/Object;

    move-result-object v1

    .line 594
    invoke-static {v2, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 596
    iget-object v0, p0, Lcom/foobnix/tts/TTSService;->cache:Lorg/ebookdroid/core/codec/CodecDocument;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-object v0

    :catch_0
    move-exception v1

    const/4 v2, 0x0

    .line 598
    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-object v0
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public onCreate()V
    .locals 9

    .line 261
    const-string v0, "onCreate:TTS playBookPage1"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "TTSService"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 266
    const-string v0, "power"

    invoke-virtual {p0, v0}, Lcom/foobnix/tts/TTSService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    const/4 v1, 0x1

    .line 267
    const-string v2, "Librera:TTSServiceLock"

    invoke-virtual {v0, v1, v2}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/tts/TTSService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    const/4 v1, 0x0

    .line 268
    invoke-virtual {v0, v1}, Landroid/os/PowerManager$WakeLock;->setReferenceCounted(Z)V

    .line 270
    invoke-virtual {p0}, Lcom/foobnix/tts/TTSService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/foobnix/model/AppProfile;->init(Landroid/content/Context;)V

    .line 272
    const-string v0, "audio"

    invoke-virtual {p0, v0}, Lcom/foobnix/tts/TTSService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    iput-object v0, p0, Lcom/foobnix/tts/TTSService;->mAudioManager:Landroid/media/AudioManager;

    .line 276
    new-instance v0, Landroid/content/Intent;

    const-string v2, "android.intent.action.MEDIA_BUTTON"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 278
    invoke-virtual {p0}, Lcom/foobnix/tts/TTSService;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    const/high16 v4, 0x4000000

    invoke-static {v3, v1, v0, v4}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v3

    .line 280
    new-instance v5, Landroid/support/v4/media/session/MediaSessionCompat;

    invoke-virtual {p0}, Lcom/foobnix/tts/TTSService;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    const-string v7, "Tag"

    const/4 v8, 0x0

    invoke-direct {v5, v6, v7, v8, v3}, Landroid/support/v4/media/session/MediaSessionCompat;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/content/ComponentName;Landroid/app/PendingIntent;)V

    iput-object v5, p0, Lcom/foobnix/tts/TTSService;->mMediaSessionCompat:Landroid/support/v4/media/session/MediaSessionCompat;

    const/4 v3, 0x3

    .line 281
    invoke-virtual {v5, v3}, Landroid/support/v4/media/session/MediaSessionCompat;->setFlags(I)V

    .line 283
    iget-object v3, p0, Lcom/foobnix/tts/TTSService;->mMediaSessionCompat:Landroid/support/v4/media/session/MediaSessionCompat;

    new-instance v5, Lcom/foobnix/tts/TTSService$3;

    invoke-direct {v5, p0}, Lcom/foobnix/tts/TTSService$3;-><init>(Lcom/foobnix/tts/TTSService;)V

    invoke-virtual {v3, v5}, Landroid/support/v4/media/session/MediaSessionCompat;->setCallback(Landroid/support/v4/media/session/MediaSessionCompat$Callback;)V

    .line 332
    new-instance v3, Landroid/content/Intent;

    invoke-direct {v3, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 333
    const-class v2, Landroidx/media/session/MediaButtonReceiver;

    invoke-virtual {v0, p0, v2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 334
    invoke-static {p0, v1, v3, v4}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 336
    :try_start_0
    iget-object v2, p0, Lcom/foobnix/tts/TTSService;->mMediaSessionCompat:Landroid/support/v4/media/session/MediaSessionCompat;

    invoke-virtual {v2, v0}, Landroid/support/v4/media/session/MediaSessionCompat;->setMediaButtonReceiver(Landroid/app/PendingIntent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 338
    new-array v2, v1, [Ljava/lang/Object;

    invoke-static {v0, v2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 347
    :goto_0
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object v0

    .line 348
    invoke-virtual {v0}, Lcom/foobnix/tts/TTSEngine;->getTTS()Landroid/speech/tts/TextToSpeech;

    .line 351
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    .line 353
    :try_start_1
    invoke-virtual {p0}, Lcom/foobnix/tts/TTSService;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    const-string v3, "silence.mp3"

    invoke-virtual {v2, v3}, Landroid/content/res/AssetManager;->openFd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    move-result-object v2

    .line 354
    invoke-virtual {v0, v2}, Landroid/media/MediaPlayer;->setDataSource(Landroid/content/res/AssetFileDescriptor;)V

    .line 355
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->prepareAsync()V

    .line 356
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    .line 357
    new-instance v3, Lcom/foobnix/tts/TTSService$4;

    invoke-direct {v3, p0, v2}, Lcom/foobnix/tts/TTSService$4;-><init>(Lcom/foobnix/tts/TTSService;Landroid/content/res/AssetFileDescriptor;)V

    invoke-virtual {v0, v3}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 367
    const-string v0, "silence"

    new-array v2, v1, [Ljava/lang/Object;

    invoke-static {v0, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception v0

    .line 369
    const-string v2, "silence error"

    new-array v3, v1, [Ljava/lang/Object;

    invoke-static {v2, v3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 370
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 374
    :goto_1
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 375
    const-string v1, "android.bluetooth.device.action.ACL_CONNECTED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 376
    const-string v1, "android.bluetooth.device.action.ACL_DISCONNECT_REQUESTED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 377
    const-string v1, "android.bluetooth.device.action.ACL_DISCONNECTED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 378
    iget-object v1, p0, Lcom/foobnix/tts/TTSService;->blueToothReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Lcom/foobnix/tts/TTSService;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method public onDestroy()V
    .locals 3

    .line 813
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    const/4 v0, 0x0

    .line 815
    iput-boolean v0, p0, Lcom/foobnix/tts/TTSService;->isStartForeground:Z

    .line 817
    :try_start_0
    iget-object v1, p0, Lcom/foobnix/tts/TTSService;->blueToothReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1}, Lcom/foobnix/tts/TTSService;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 819
    new-array v2, v0, [Ljava/lang/Object;

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 822
    :goto_0
    invoke-direct {p0}, Lcom/foobnix/tts/TTSService;->stopMediaSesstionAndReleaweWakeLock()V

    .line 823
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object v1

    .line 824
    invoke-virtual {v1}, Lcom/foobnix/tts/TTSEngine;->shutdown()V

    .line 826
    invoke-static {}, Lcom/foobnix/tts/TTSNotification;->hideNotification()V

    .line 828
    iput-boolean v0, p0, Lcom/foobnix/tts/TTSService;->isActivated:Z

    .line 832
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    .line 833
    iget-object v0, p0, Lcom/foobnix/tts/TTSService;->mAudioManager:Landroid/media/AudioManager;

    iget-object v1, p0, Lcom/foobnix/tts/TTSService;->audioFocusRequest:Ljava/lang/Object;

    check-cast v1, Landroid/media/AudioFocusRequest;

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->abandonAudioFocusRequest(Landroid/media/AudioFocusRequest;)I

    goto :goto_1

    .line 835
    :cond_0
    iget-object v0, p0, Lcom/foobnix/tts/TTSService;->mAudioManager:Landroid/media/AudioManager;

    iget-object v1, p0, Lcom/foobnix/tts/TTSService;->listener:Landroid/media/AudioManager$OnAudioFocusChangeListener;

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->abandonAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;)I

    .line 839
    :goto_1
    iget-object v0, p0, Lcom/foobnix/tts/TTSService;->mMediaSessionCompat:Landroid/support/v4/media/session/MediaSessionCompat;

    invoke-virtual {v0}, Landroid/support/v4/media/session/MediaSessionCompat;->release()V

    .line 841
    iget-object v0, p0, Lcom/foobnix/tts/TTSService;->cache:Lorg/ebookdroid/core/codec/CodecDocument;

    if-eqz v0, :cond_1

    .line 842
    invoke-interface {v0}, Lorg/ebookdroid/core/codec/CodecDocument;->recycle()V

    :cond_1
    const/4 v0, 0x0

    .line 844
    iput-object v0, p0, Lcom/foobnix/tts/TTSService;->path:Ljava/lang/String;

    .line 845
    const-string v0, "onDestroy:TTS playBookPage1"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "TTSService"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 4

    .line 439
    invoke-virtual {p0}, Lcom/foobnix/tts/TTSService;->startMyForeground()Z

    .line 441
    const-string p2, "onStartCommand"

    filled-new-array {p2, p1}, [Ljava/lang/Object;

    move-result-object p3

    const-string v0, "TTSService"

    invoke-static {v0, p3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    const/4 p3, 0x1

    if-nez p1, :cond_0

    return p3

    .line 446
    :cond_0
    invoke-static {}, Lcom/foobnix/tts/TTSService;->updateTimer()V

    .line 447
    iget-object v1, p0, Lcom/foobnix/tts/TTSService;->mMediaSessionCompat:Landroid/support/v4/media/session/MediaSessionCompat;

    invoke-static {v1, p1}, Landroidx/media/session/MediaButtonReceiver;->handleIntent(Landroid/support/v4/media/session/MediaSessionCompat;Landroid/content/Intent;)Landroid/view/KeyEvent;

    .line 449
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    filled-new-array {p2, v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 450
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 451
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v2

    filled-new-array {p2, v1, v2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {v0, p2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 452
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p2

    .line 453
    invoke-virtual {p2}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object p2

    .line 452
    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 454
    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v2

    .line 455
    invoke-virtual {v2, v1}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    const-string v3, "=>"

    filled-new-array {v1, v3, v2}, [Ljava/lang/Object;

    move-result-object v1

    .line 454
    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    goto :goto_0

    .line 459
    :cond_1
    const-string p2, "TTS_STOP_DESTROY"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const/4 v0, 0x0

    const/4 v1, 0x0

    if-eqz p2, :cond_2

    .line 460
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object p1

    .line 461
    invoke-virtual {p1}, Lcom/foobnix/tts/TTSEngine;->mp3Destroy()V

    .line 462
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object p1

    .line 463
    invoke-virtual {p1, v1}, Lcom/foobnix/pdf/info/model/BookCSS;->mp3BookPath(Ljava/lang/String;)V

    .line 464
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iput v0, p1, Lcom/foobnix/model/AppState;->mp3seek:I

    .line 465
    invoke-direct {p0}, Lcom/foobnix/tts/TTSService;->stopMediaSesstionAndReleaweWakeLock()V

    .line 467
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object p1

    .line 468
    invoke-virtual {p1}, Lcom/foobnix/tts/TTSEngine;->stopDestroy()V

    .line 470
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance p2, Lcom/foobnix/tts/TtsStatus;

    invoke-direct {p2}, Lcom/foobnix/tts/TtsStatus;-><init>()V

    .line 471
    invoke-virtual {p1, p2}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 473
    invoke-static {}, Lcom/foobnix/tts/TTSNotification;->hideNotification()V

    .line 474
    invoke-virtual {p0, p3}, Lcom/foobnix/tts/TTSService;->stopForeground(Z)V

    .line 475
    invoke-virtual {p0}, Lcom/foobnix/tts/TTSService;->stopSelf()V

    return p3

    .line 480
    :cond_2
    const-string p2, "TTS_PLAY_PAUSE"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const-string v2, ""

    if-eqz p2, :cond_5

    .line 482
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object p2

    .line 483
    invoke-virtual {p2}, Lcom/foobnix/tts/TTSEngine;->isMp3PlayPause()Z

    move-result p2

    if-eqz p2, :cond_3

    return p3

    .line 487
    :cond_3
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object p2

    .line 488
    invoke-virtual {p2}, Lcom/foobnix/tts/TTSEngine;->isPlaying()Z

    move-result p2

    if-eqz p2, :cond_4

    .line 489
    invoke-direct {p0}, Lcom/foobnix/tts/TTSService;->stopMediaSesstionAndReleaweWakeLock()V

    goto :goto_1

    .line 491
    :cond_4
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p2

    iget p2, p2, Lcom/foobnix/model/AppSP;->lastBookPage:I

    invoke-direct {p0, v2, p2, v1}, Lcom/foobnix/tts/TTSService;->playPage(Ljava/lang/String;ILjava/lang/String;)V

    .line 493
    :goto_1
    invoke-static {}, Lcom/foobnix/tts/TTSNotification;->showLast()V

    .line 495
    :cond_5
    const-string p2, "TTS_PAUSE"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_7

    .line 497
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object p2

    .line 498
    invoke-virtual {p2}, Lcom/foobnix/tts/TTSEngine;->isMp3PlayPause()Z

    move-result p2

    if-eqz p2, :cond_6

    return p3

    .line 502
    :cond_6
    invoke-direct {p0}, Lcom/foobnix/tts/TTSService;->stopMediaSesstionAndReleaweWakeLock()V

    .line 503
    invoke-static {}, Lcom/foobnix/tts/TTSNotification;->showLast()V

    .line 506
    :cond_7
    const-string p2, "TTS_PLAY"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_9

    .line 508
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object p2

    .line 509
    invoke-virtual {p2}, Lcom/foobnix/tts/TTSEngine;->isMp3PlayPause()Z

    move-result p2

    if-eqz p2, :cond_8

    return p3

    .line 514
    :cond_8
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p2

    iget p2, p2, Lcom/foobnix/model/AppSP;->lastBookPage:I

    invoke-direct {p0, v2, p2, v1}, Lcom/foobnix/tts/TTSService;->playPage(Ljava/lang/String;ILjava/lang/String;)V

    .line 515
    invoke-static {}, Lcom/foobnix/tts/TTSNotification;->showLast()V

    .line 517
    :cond_9
    const-string p2, "TTS_NEXT"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_b

    .line 519
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object p2

    .line 520
    invoke-virtual {p2}, Lcom/foobnix/tts/TTSEngine;->isMp3()Z

    move-result p2

    if-eqz p2, :cond_a

    .line 521
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object p1

    .line 522
    invoke-virtual {p1}, Lcom/foobnix/tts/TTSEngine;->mp3Next()V

    return p3

    .line 526
    :cond_a
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p2

    iput v0, p2, Lcom/foobnix/model/AppSP;->lastBookParagraph:I

    .line 527
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p2

    iget p2, p2, Lcom/foobnix/model/AppSP;->lastBookPage:I

    add-int/2addr p2, p3

    invoke-direct {p0, v2, p2, v1}, Lcom/foobnix/tts/TTSService;->playPage(Ljava/lang/String;ILjava/lang/String;)V

    .line 529
    :cond_b
    const-string p2, "TTS_PREV"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_d

    .line 531
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object p2

    .line 532
    invoke-virtual {p2}, Lcom/foobnix/tts/TTSEngine;->isMp3()Z

    move-result p2

    if-eqz p2, :cond_c

    .line 533
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object p1

    .line 534
    invoke-virtual {p1}, Lcom/foobnix/tts/TTSEngine;->mp3Prev()V

    return p3

    .line 538
    :cond_c
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p2

    iput v0, p2, Lcom/foobnix/model/AppSP;->lastBookParagraph:I

    .line 540
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p2

    iget p2, p2, Lcom/foobnix/model/AppSP;->lastBookPage:I

    sub-int/2addr p2, p3

    invoke-direct {p0, v2, p2, v1}, Lcom/foobnix/tts/TTSService;->playPage(Ljava/lang/String;ILjava/lang/String;)V

    .line 543
    :cond_d
    sget-object p2, Lcom/foobnix/tts/TTSService;->ACTION_PLAY_CURRENT_PAGE:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_f

    .line 544
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object p2

    .line 545
    invoke-virtual {p2}, Lcom/foobnix/tts/TTSEngine;->isMp3PlayPause()Z

    move-result p2

    const/4 v0, -0x1

    if-eqz p2, :cond_e

    .line 546
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    iget-object p1, p1, Lcom/foobnix/model/AppSP;->lastBookPath:Ljava/lang/String;

    invoke-static {p1, v0, v0}, Lcom/foobnix/tts/TTSNotification;->show(Ljava/lang/String;II)V

    return p3

    .line 550
    :cond_e
    const-string p2, "INT"

    invoke-virtual {p1, p2, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    .line 551
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    const-string v3, "EXTRA_PATH"

    invoke-virtual {p1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v1, Lcom/foobnix/model/AppSP;->lastBookPath:Ljava/lang/String;

    .line 552
    const-string v1, "EXTRA_ANCHOR"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eq p2, v0, :cond_f

    .line 555
    invoke-direct {p0, v2, p2, p1}, Lcom/foobnix/tts/TTSService;->playPage(Ljava/lang/String;ILjava/lang/String;)V

    .line 559
    :cond_f
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance p2, Lcom/foobnix/tts/TtsStatus;

    invoke-direct {p2}, Lcom/foobnix/tts/TtsStatus;-><init>()V

    .line 560
    invoke-virtual {p1, p2}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return p3
.end method

.method public startMyForeground()Z
    .locals 1

    .line 386
    iget-boolean v0, p0, Lcom/foobnix/tts/TTSService;->isStartForeground:Z

    if-nez v0, :cond_0

    .line 387
    invoke-direct {p0}, Lcom/foobnix/tts/TTSService;->startServiceWithNotification()V

    const/4 v0, 0x1

    .line 388
    iput-boolean v0, p0, Lcom/foobnix/tts/TTSService;->isStartForeground:Z

    .line 390
    :cond_0
    iget-boolean v0, p0, Lcom/foobnix/tts/TTSService;->isStartForeground:Z

    return v0
.end method
