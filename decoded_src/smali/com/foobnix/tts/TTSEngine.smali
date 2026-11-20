.class public Lcom/foobnix/tts/TTSEngine;
.super Ljava/lang/Object;
.source "TTSEngine.java"


# static fields
.field public static final FINISHED_SIGNAL:Ljava/lang/String; = "Finished"

.field private static INSTANCE:Lcom/foobnix/tts/TTSEngine; = null

.field public static final MP3:Ljava/lang/String; = ".mp3"

.field public static final STOP_SIGNAL:Ljava/lang/String; = "Stoped"

.field private static final TAG:Ljava/lang/String; = "TTSEngine"

.field public static final UTTERANCE_ID_DONE:Ljava/lang/String; = "LirbiReader"

.field public static final WAV:Ljava/lang/String; = ".wav"


# instance fields
.field helpObject:Ljava/lang/Object;

.field listener:Landroid/speech/tts/TextToSpeech$OnInitListener;

.field mTimer:Ljava/util/Timer;

.field map:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field mapTemp:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field volatile mp:Landroid/media/MediaPlayer;

.field private text:Ljava/lang/String;

.field volatile ttsEngine:Landroid/speech/tts/TextToSpeech;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 59
    new-instance v0, Lcom/foobnix/tts/TTSEngine;

    invoke-direct {v0}, Lcom/foobnix/tts/TTSEngine;-><init>()V

    sput-object v0, Lcom/foobnix/tts/TTSEngine;->INSTANCE:Lcom/foobnix/tts/TTSEngine;

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/foobnix/tts/TTSEngine;->helpObject:Ljava/lang/Object;

    .line 64
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/foobnix/tts/TTSEngine;->map:Ljava/util/HashMap;

    .line 65
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/foobnix/tts/TTSEngine;->mapTemp:Ljava/util/HashMap;

    .line 71
    new-instance v0, Lcom/foobnix/tts/TTSEngine$1;

    invoke-direct {v0, p0}, Lcom/foobnix/tts/TTSEngine$1;-><init>(Lcom/foobnix/tts/TTSEngine;)V

    iput-object v0, p0, Lcom/foobnix/tts/TTSEngine;->listener:Landroid/speech/tts/TextToSpeech$OnInitListener;

    .line 82
    const-string v0, ""

    iput-object v0, p0, Lcom/foobnix/tts/TTSEngine;->text:Ljava/lang/String;

    .line 85
    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->map:Ljava/util/HashMap;

    const-string v1, "LirbiReader"

    const-string v2, "utteranceId"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 89
    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->mapTemp:Ljava/util/HashMap;

    const-string v1, "Temp"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static engineToString(Landroid/speech/tts/TextToSpeech$EngineInfo;)Ljava/lang/String;
    .locals 0

    .line 130
    iget-object p0, p0, Landroid/speech/tts/TextToSpeech$EngineInfo;->label:Ljava/lang/String;

    return-object p0
.end method

.method public static fastTTSBookmakr(Landroid/content/Context;Ljava/lang/String;II)Lcom/foobnix/model/AppBookmark;
    .locals 3

    .line 103
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "fastTTSBookmakr"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    const/4 v0, 0x0

    const/4 v1, 0x0

    if-nez p3, :cond_0

    .line 106
    const-string p0, "fastTTSBookmakr skip"

    new-array p1, v1, [Ljava/lang/Object;

    invoke-static {p0, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-object v0

    .line 109
    :cond_0
    invoke-static {}, Lcom/foobnix/pdf/info/BookmarksData;->get()Lcom/foobnix/pdf/info/BookmarksData;

    move-result-object v2

    .line 110
    invoke-virtual {v2, p1, p2, p3}, Lcom/foobnix/pdf/info/BookmarksData;->hasBookmark(Ljava/lang/String;II)Z

    move-result v2

    if-nez v2, :cond_1

    .line 113
    new-instance v0, Lcom/foobnix/model/AppBookmark;

    sget v2, Lcom/foobnix/pdf/info/R$string;->fast_bookmark:I

    .line 114
    invoke-virtual {p0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {p2, p3}, Lcom/foobnix/android/utils/MyMath;->percent(II)F

    move-result p3

    invoke-direct {v0, p1, v2, p3}, Lcom/foobnix/model/AppBookmark;-><init>(Ljava/lang/String;Ljava/lang/String;F)V

    .line 115
    invoke-static {}, Lcom/foobnix/pdf/info/BookmarksData;->get()Lcom/foobnix/pdf/info/BookmarksData;

    move-result-object p1

    .line 116
    invoke-virtual {p1, v0}, Lcom/foobnix/pdf/info/BookmarksData;->add(Lcom/foobnix/model/AppBookmark;)V

    .line 118
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    sget p3, Lcom/foobnix/pdf/info/R$string;->fast_bookmark:I

    invoke-virtual {p0, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget-object v2, Lcom/foobnix/android/utils/TxtUtils;->LONG_DASH1:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget v2, Lcom/foobnix/pdf/info/R$string;->page:I

    invoke-virtual {p0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ""

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 120
    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    .line 121
    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-object v0

    .line 124
    :cond_1
    invoke-static {}, Lcom/foobnix/android/utils/Vibro;->vibrate()V

    return-object v0
.end method

.method public static fastTTSBookmakr(Lcom/foobnix/pdf/info/wrapper/DocumentController;)Lcom/foobnix/model/AppBookmark;
    .locals 3

    .line 97
    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentBook()Ljava/io/File;

    move-result-object v1

    .line 98
    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurentPageFirst1()I

    move-result v2

    invoke-virtual {p0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getPageCount()I

    move-result p0

    .line 97
    invoke-static {v0, v1, v2, p0}, Lcom/foobnix/tts/TTSEngine;->fastTTSBookmakr(Landroid/content/Context;Ljava/lang/String;II)Lcom/foobnix/model/AppBookmark;

    move-result-object p0

    return-object p0
.end method

.method public static get()Lcom/foobnix/tts/TTSEngine;
    .locals 1

    .line 93
    sget-object v0, Lcom/foobnix/tts/TTSEngine;->INSTANCE:Lcom/foobnix/tts/TTSEngine;

    return-object v0
.end method


# virtual methods
.method public getCurrentEngineName()Ljava/lang/String;
    .locals 4

    .line 495
    :try_start_0
    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->ttsEngine:Landroid/speech/tts/TextToSpeech;

    if-eqz v0, :cond_1

    .line 496
    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->ttsEngine:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v0}, Landroid/speech/tts/TextToSpeech;->getDefaultEngine()Ljava/lang/String;

    move-result-object v0

    .line 497
    iget-object v1, p0, Lcom/foobnix/tts/TTSEngine;->ttsEngine:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v1}, Landroid/speech/tts/TextToSpeech;->getEngines()Ljava/util/List;

    move-result-object v1

    .line 498
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/speech/tts/TextToSpeech$EngineInfo;

    .line 499
    iget-object v3, v2, Landroid/speech/tts/TextToSpeech$EngineInfo;->name:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 500
    invoke-static {v2}, Lcom/foobnix/tts/TTSEngine;->engineToString(Landroid/speech/tts/TextToSpeech$EngineInfo;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 505
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 507
    :cond_1
    const-string v0, "---"

    return-object v0
.end method

.method public getCurrentLang()Ljava/lang/String;
    .locals 2

    .line 467
    :try_start_0
    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->ttsEngine:Landroid/speech/tts/TextToSpeech;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->ttsEngine:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v0}, Landroid/speech/tts/TextToSpeech;->getDefaultVoice()Landroid/speech/tts/Voice;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->ttsEngine:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v0}, Landroid/speech/tts/TextToSpeech;->getDefaultVoice()Landroid/speech/tts/Voice;

    move-result-object v0

    .line 468
    invoke-virtual {v0}, Landroid/speech/tts/Voice;->getLocale()Ljava/util/Locale;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 469
    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->ttsEngine:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v0}, Landroid/speech/tts/TextToSpeech;->getDefaultVoice()Landroid/speech/tts/Voice;

    move-result-object v0

    .line 470
    invoke-virtual {v0}, Landroid/speech/tts/Voice;->getLocale()Ljava/util/Locale;

    move-result-object v0

    .line 471
    invoke-virtual {v0}, Ljava/util/Locale;->getDisplayLanguage()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 474
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 476
    :cond_0
    const-string v0, "---"

    return-object v0
.end method

.method public getEngineCount()I
    .locals 3

    .line 481
    :try_start_0
    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->ttsEngine:Landroid/speech/tts/TextToSpeech;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->ttsEngine:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v0}, Landroid/speech/tts/TextToSpeech;->getEngines()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 485
    :cond_0
    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->ttsEngine:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v0}, Landroid/speech/tts/TextToSpeech;->getEngines()Ljava/util/List;

    move-result-object v0

    .line 486
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :cond_1
    :goto_0
    const/4 v0, -0x1

    return v0

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 488
    new-array v2, v1, [Ljava/lang/Object;

    invoke-static {v0, v2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return v1
.end method

.method public getMP()Landroid/media/MediaPlayer;
    .locals 1

    .line 555
    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->mp:Landroid/media/MediaPlayer;

    return-object v0
.end method

.method public getTTS()Landroid/speech/tts/TextToSpeech;
    .locals 1

    const/4 v0, 0x0

    .line 147
    invoke-virtual {p0, v0}, Lcom/foobnix/tts/TTSEngine;->getTTS(Landroid/speech/tts/TextToSpeech$OnInitListener;)Landroid/speech/tts/TextToSpeech;

    move-result-object v0

    return-object v0
.end method

.method public getTTS(Landroid/speech/tts/TextToSpeech$OnInitListener;)Landroid/speech/tts/TextToSpeech;
    .locals 3

    .line 151
    sget-object v0, Lcom/foobnix/LibreraApp;->context:Landroid/content/Context;

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 155
    :cond_0
    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->helpObject:Ljava/lang/Object;

    monitor-enter v0

    .line 157
    :try_start_0
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object v1

    .line 158
    invoke-virtual {v1}, Lcom/foobnix/tts/TTSEngine;->isMp3()Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/foobnix/tts/TTSEngine;->mp:Landroid/media/MediaPlayer;

    if-nez v1, :cond_1

    .line 159
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object v1

    .line 160
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v2

    .line 161
    invoke-virtual {v2}, Lcom/foobnix/pdf/info/model/BookCSS;->mp3BookPathGet()Ljava/lang/String;

    move-result-object v2

    .line 160
    invoke-virtual {v1, v2}, Lcom/foobnix/tts/TTSEngine;->loadMP3(Ljava/lang/String;)V

    .line 164
    :cond_1
    iget-object v1, p0, Lcom/foobnix/tts/TTSEngine;->ttsEngine:Landroid/speech/tts/TextToSpeech;

    if-eqz v1, :cond_2

    .line 165
    iget-object p1, p0, Lcom/foobnix/tts/TTSEngine;->ttsEngine:Landroid/speech/tts/TextToSpeech;

    monitor-exit v0

    return-object p1

    :cond_2
    if-nez p1, :cond_3

    .line 168
    iget-object p1, p0, Lcom/foobnix/tts/TTSEngine;->listener:Landroid/speech/tts/TextToSpeech$OnInitListener;

    .line 170
    :cond_3
    new-instance v1, Landroid/speech/tts/TextToSpeech;

    sget-object v2, Lcom/foobnix/LibreraApp;->context:Landroid/content/Context;

    invoke-direct {v1, v2, p1}, Landroid/speech/tts/TextToSpeech;-><init>(Landroid/content/Context;Landroid/speech/tts/TextToSpeech$OnInitListener;)V

    iput-object v1, p0, Lcom/foobnix/tts/TTSEngine;->ttsEngine:Landroid/speech/tts/TextToSpeech;

    .line 171
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 173
    iget-object p1, p0, Lcom/foobnix/tts/TTSEngine;->ttsEngine:Landroid/speech/tts/TextToSpeech;

    return-object p1

    :catchall_0
    move-exception p1

    .line 171
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public hasNoEngines()Z
    .locals 2

    const/4 v0, 0x1

    .line 458
    :try_start_0
    iget-object v1, p0, Lcom/foobnix/tts/TTSEngine;->ttsEngine:Landroid/speech/tts/TextToSpeech;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/foobnix/tts/TTSEngine;->ttsEngine:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v1}, Landroid/speech/tts/TextToSpeech;->getEngines()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/foobnix/tts/TTSEngine;->ttsEngine:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v1}, Landroid/speech/tts/TextToSpeech;->getEngines()Ljava/util/List;

    move-result-object v1

    .line 459
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v1, :cond_1

    :cond_0
    return v0

    :cond_1
    const/4 v0, 0x0

    :catch_0
    return v0
.end method

.method public isInit()Z
    .locals 1

    .line 68
    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->ttsEngine:Landroid/speech/tts/TextToSpeech;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isMp3()Z
    .locals 1

    .line 615
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    .line 616
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/model/BookCSS;->mp3BookPathGet()Ljava/lang/String;

    move-result-object v0

    .line 615
    invoke-static {v0}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public isMp3PlayPause()Z
    .locals 2

    .line 583
    invoke-virtual {p0}, Lcom/foobnix/tts/TTSEngine;->isMp3()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 584
    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->mp:Landroid/media/MediaPlayer;

    if-nez v0, :cond_0

    .line 585
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    .line 586
    invoke-virtual {v0}, Lcom/foobnix/pdf/info/model/BookCSS;->mp3BookPathGet()Ljava/lang/String;

    move-result-object v0

    .line 585
    invoke-virtual {p0, v0}, Lcom/foobnix/tts/TTSEngine;->loadMP3(Ljava/lang/String;)V

    .line 588
    :cond_0
    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->mp:Landroid/media/MediaPlayer;

    if-nez v0, :cond_1

    return v1

    .line 591
    :cond_1
    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 592
    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V

    goto :goto_0

    .line 594
    :cond_2
    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    .line 596
    :goto_0
    invoke-static {}, Lcom/foobnix/tts/TTSNotification;->showLast()V

    const/4 v0, 0x1

    return v0

    :cond_3
    return v1
.end method

.method public isPlaying()Z
    .locals 4

    .line 441
    sget-boolean v0, Lcom/foobnix/sys/TempHolder;->isRecordTTS:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 444
    :cond_0
    invoke-virtual {p0}, Lcom/foobnix/tts/TTSEngine;->isMp3()Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    .line 445
    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->mp:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_1

    return v2

    :cond_1
    return v1

    .line 448
    :cond_2
    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->helpObject:Ljava/lang/Object;

    monitor-enter v0

    .line 449
    :try_start_0
    iget-object v3, p0, Lcom/foobnix/tts/TTSEngine;->ttsEngine:Landroid/speech/tts/TextToSpeech;

    if-nez v3, :cond_3

    .line 450
    monitor-exit v0

    return v1

    .line 452
    :cond_3
    iget-object v3, p0, Lcom/foobnix/tts/TTSEngine;->ttsEngine:Landroid/speech/tts/TextToSpeech;

    if-eqz v3, :cond_4

    iget-object v3, p0, Lcom/foobnix/tts/TTSEngine;->ttsEngine:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v3}, Landroid/speech/tts/TextToSpeech;->isSpeaking()Z

    move-result v3

    if-eqz v3, :cond_4

    move v1, v2

    :cond_4
    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    .line 453
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public declared-synchronized isShutdown()Z
    .locals 1

    monitor-enter p0

    .line 178
    :try_start_0
    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->ttsEngine:Landroid/speech/tts/TextToSpeech;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public isTempPausing()Z
    .locals 2

    .line 434
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-boolean v0, v0, Lcom/foobnix/model/AppState;->isEnableAccessibility:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 437
    :cond_0
    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->mp:Landroid/media/MediaPlayer;

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->ttsEngine:Landroid/speech/tts/TextToSpeech;

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    return v0

    :cond_2
    :goto_0
    return v1
.end method

.method public loadMP3(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 511
    invoke-virtual {p0, p1, v0}, Lcom/foobnix/tts/TTSEngine;->loadMP3(Ljava/lang/String;Z)V

    return-void
.end method

.method public loadMP3(Ljava/lang/String;Z)V
    .locals 8

    .line 515
    const-string v0, "loadMP3-"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 516
    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 521
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lcom/foobnix/tts/TTSEngine;->mp3Destroy()V

    .line 522
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v0, p0, Lcom/foobnix/tts/TTSEngine;->mp:Landroid/media/MediaPlayer;

    .line 523
    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0, p1}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    .line 524
    iget-object p1, p0, Lcom/foobnix/tts/TTSEngine;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->prepare()V

    .line 525
    iget-object p1, p0, Lcom/foobnix/tts/TTSEngine;->mp:Landroid/media/MediaPlayer;

    new-instance v0, Lcom/foobnix/tts/TTSEngine$4;

    invoke-direct {v0, p0}, Lcom/foobnix/tts/TTSEngine$4;-><init>(Lcom/foobnix/tts/TTSEngine;)V

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    if-eqz p2, :cond_1

    .line 532
    iget-object p1, p0, Lcom/foobnix/tts/TTSEngine;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V

    .line 535
    :cond_1
    new-instance v2, Ljava/util/Timer;

    invoke-direct {v2}, Ljava/util/Timer;-><init>()V

    iput-object v2, p0, Lcom/foobnix/tts/TTSEngine;->mTimer:Ljava/util/Timer;

    .line 537
    new-instance v3, Lcom/foobnix/tts/TTSEngine$5;

    invoke-direct {v3, p0}, Lcom/foobnix/tts/TTSEngine$5;-><init>(Lcom/foobnix/tts/TTSEngine;)V

    const-wide/16 v4, 0x3e8

    const-wide/16 v6, 0x3e8

    invoke-virtual/range {v2 .. v7}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    move-object p1, v0

    .line 550
    new-array p2, v1, [Ljava/lang/Object;

    invoke-static {p1, p2}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void

    .line 517
    :cond_2
    :goto_0
    const-string p1, "loadMP3-skip mp3"

    new-array p2, v1, [Ljava/lang/Object;

    invoke-static {p1, p2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method

.method public mp3Destroy()V
    .locals 2

    .line 559
    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->mp:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 560
    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V

    .line 561
    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V

    const/4 v0, 0x0

    .line 562
    iput-object v0, p0, Lcom/foobnix/tts/TTSEngine;->mp:Landroid/media/MediaPlayer;

    .line 563
    iget-object v1, p0, Lcom/foobnix/tts/TTSEngine;->mTimer:Ljava/util/Timer;

    if-eqz v1, :cond_0

    .line 564
    invoke-virtual {v1}, Ljava/util/Timer;->purge()I

    .line 565
    iget-object v1, p0, Lcom/foobnix/tts/TTSEngine;->mTimer:Ljava/util/Timer;

    invoke-virtual {v1}, Ljava/util/Timer;->cancel()V

    .line 566
    iput-object v0, p0, Lcom/foobnix/tts/TTSEngine;->mTimer:Ljava/util/Timer;

    :cond_0
    const/4 v0, 0x0

    .line 569
    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "mp3Desproy"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method

.method public mp3Next()V
    .locals 2

    .line 573
    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v0

    .line 574
    iget-object v1, p0, Lcom/foobnix/tts/TTSEngine;->mp:Landroid/media/MediaPlayer;

    add-int/lit16 v0, v0, 0x1388

    invoke-virtual {v1, v0}, Landroid/media/MediaPlayer;->seekTo(I)V

    return-void
.end method

.method public mp3Prev()V
    .locals 2

    .line 578
    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v0

    .line 579
    iget-object v1, p0, Lcom/foobnix/tts/TTSEngine;->mp:Landroid/media/MediaPlayer;

    add-int/lit16 v0, v0, -0x1388

    invoke-virtual {v1, v0}, Landroid/media/MediaPlayer;->seekTo(I)V

    return-void
.end method

.method public pauseMp3()V
    .locals 1

    .line 609
    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->mp:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 610
    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V

    :cond_0
    return-void
.end method

.method public playMp3()V
    .locals 1

    .line 603
    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->mp:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 604
    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    :cond_0
    return-void
.end method

.method public seekTo(I)V
    .locals 1

    .line 620
    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->mp:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 621
    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0, p1}, Landroid/media/MediaPlayer;->seekTo(I)V

    :cond_0
    return-void
.end method

.method public setTTSWithEngine(Ljava/lang/String;)Landroid/speech/tts/TextToSpeech;
    .locals 4

    .line 228
    invoke-virtual {p0}, Lcom/foobnix/tts/TTSEngine;->shutdown()V

    .line 229
    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->helpObject:Ljava/lang/Object;

    monitor-enter v0

    .line 230
    :try_start_0
    new-instance v1, Landroid/speech/tts/TextToSpeech;

    sget-object v2, Lcom/foobnix/LibreraApp;->context:Landroid/content/Context;

    iget-object v3, p0, Lcom/foobnix/tts/TTSEngine;->listener:Landroid/speech/tts/TextToSpeech$OnInitListener;

    invoke-direct {v1, v2, v3, p1}, Landroid/speech/tts/TextToSpeech;-><init>(Landroid/content/Context;Landroid/speech/tts/TextToSpeech$OnInitListener;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/foobnix/tts/TTSEngine;->ttsEngine:Landroid/speech/tts/TextToSpeech;

    .line 231
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 232
    iget-object p1, p0, Lcom/foobnix/tts/TTSEngine;->ttsEngine:Landroid/speech/tts/TextToSpeech;

    return-object p1

    :catchall_0
    move-exception p1

    .line 231
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public shutdown()V
    .locals 2

    .line 134
    const-string v0, "TTSEngine"

    const-string v1, "shutdown"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 136
    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->helpObject:Ljava/lang/Object;

    monitor-enter v0

    .line 137
    :try_start_0
    iget-object v1, p0, Lcom/foobnix/tts/TTSEngine;->ttsEngine:Landroid/speech/tts/TextToSpeech;

    if-eqz v1, :cond_0

    .line 139
    iget-object v1, p0, Lcom/foobnix/tts/TTSEngine;->ttsEngine:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v1}, Landroid/speech/tts/TextToSpeech;->shutdown()V

    :cond_0
    const/4 v1, 0x0

    .line 141
    iput-object v1, p0, Lcom/foobnix/tts/TTSEngine;->ttsEngine:Landroid/speech/tts/TextToSpeech;

    .line 142
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public speakToFile(Lcom/foobnix/pdf/info/wrapper/DocumentController;ILjava/lang/String;Lcom/foobnix/android/utils/ResultResponse;II)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/foobnix/pdf/info/wrapper/DocumentController;",
            "I",
            "Ljava/lang/String;",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Ljava/lang/String;",
            ">;II)V"
        }
    .end annotation

    move/from16 v6, p6

    .line 341
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getPageCount()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "speakToFile"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 342
    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->ttsEngine:Landroid/speech/tts/TextToSpeech;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 343
    const-string p2, "TTS is null"

    new-array p3, v1, [Ljava/lang/Object;

    invoke-static {p2, p3}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    if-eqz p1, :cond_0

    .line 344
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 345
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object p1

    sget p2, Lcom/foobnix/pdf/info/R$string;->msg_unexpected_error:I

    invoke-static {p1, p2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    .line 346
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_0
    return-void

    .line 351
    :cond_1
    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->ttsEngine:Landroid/speech/tts/TextToSpeech;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget v2, v2, Lcom/foobnix/model/AppState;->ttsPitch:F

    invoke-virtual {v0, v2}, Landroid/speech/tts/TextToSpeech;->setPitch(F)I

    .line 352
    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->ttsEngine:Landroid/speech/tts/TextToSpeech;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v2

    iget v2, v2, Lcom/foobnix/model/AppState;->ttsSpeed:F

    invoke-virtual {v0, v2}, Landroid/speech/tts/TextToSpeech;->setSpeechRate(F)I

    if-ge p2, v6, :cond_5

    .line 354
    sget-boolean v0, Lcom/foobnix/sys/TempHolder;->isRecordTTS:Z

    if-nez v0, :cond_2

    goto/16 :goto_0

    .line 362
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v2, p2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " / "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p4, v0}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    .line 364
    new-instance v0, Ljava/text/DecimalFormat;

    const-string v1, "0000"

    invoke-direct {v0, v1}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V

    .line 365
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "page-"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    int-to-long v3, v2

    invoke-virtual {v0, v3, v4}, Ljava/text/DecimalFormat;->format(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 366
    new-instance v1, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ".wav"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, p3, v0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v7

    .line 367
    invoke-virtual/range {p1 .. p2}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getTextForPage(I)Ljava/lang/String;

    move-result-object v8

    .line 368
    invoke-virtual/range {p1 .. p2}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->recyclePage(I)V

    .line 370
    const-string v0, "synthesizeToFile"

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 371
    invoke-static {v8}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    move-object v0, p0

    move-object v1, p1

    move-object v3, p3

    move-object v4, p4

    move v5, p5

    .line 372
    invoke-virtual/range {v0 .. v6}, Lcom/foobnix/tts/TTSEngine;->speakToFile(Lcom/foobnix/pdf/info/wrapper/DocumentController;ILjava/lang/String;Lcom/foobnix/android/utils/ResultResponse;II)V

    return-void

    .line 375
    :cond_3
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0xf6e

    if-le v2, v3, :cond_4

    .line 376
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 377
    invoke-static {v8, v3}, Lcom/foobnix/android/utils/TxtUtils;->substringSmart(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget v3, Lcom/foobnix/pdf/info/R$string;->text_is_too_long:I

    invoke-virtual {p1, v3}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 378
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "Text-too-long"

    invoke-static {v3, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 381
    :cond_4
    iget-object v2, p0, Lcom/foobnix/tts/TTSEngine;->ttsEngine:Landroid/speech/tts/TextToSpeech;

    iget-object v3, p0, Lcom/foobnix/tts/TTSEngine;->map:Ljava/util/HashMap;

    invoke-virtual {v2, v8, v3, v7}, Landroid/speech/tts/TextToSpeech;->synthesizeToFile(Ljava/lang/String;Ljava/util/HashMap;Ljava/lang/String;)I

    .line 383
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object v2

    .line 384
    invoke-virtual {v2}, Lcom/foobnix/tts/TTSEngine;->getTTS()Landroid/speech/tts/TextToSpeech;

    move-result-object v9

    new-instance v0, Lcom/foobnix/tts/TTSEngine$3;

    move-object v1, p0

    move-object v3, p1

    move v2, p2

    move-object v5, p3

    move-object v6, p4

    move/from16 v8, p6

    move-object v4, v7

    move v7, p5

    invoke-direct/range {v0 .. v8}, Lcom/foobnix/tts/TTSEngine$3;-><init>(Lcom/foobnix/tts/TTSEngine;ILcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/String;Ljava/lang/String;Lcom/foobnix/android/utils/ResultResponse;II)V

    .line 385
    invoke-virtual {v9, v0}, Landroid/speech/tts/TextToSpeech;->setOnUtteranceCompletedListener(Landroid/speech/tts/TextToSpeech$OnUtteranceCompletedListener;)I

    return-void

    .line 355
    :cond_5
    :goto_0
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getPageCount()I

    move-result p3

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    filled-new-array {p2, p3}, [Ljava/lang/Object;

    move-result-object p2

    const-string p3, "speakToFile finish"

    invoke-static {p3, p2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 356
    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object p1

    sget p2, Lcom/foobnix/pdf/info/R$string;->success:I

    .line 357
    invoke-virtual {p1, p2}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 356
    invoke-interface {p4, p1}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    .line 358
    sput-boolean v1, Lcom/foobnix/sys/TempHolder;->isRecordTTS:Z

    return-void
.end method

.method public speakToFile(Lcom/foobnix/pdf/info/wrapper/DocumentController;Lcom/foobnix/android/utils/ResultResponse;II)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/foobnix/pdf/info/wrapper/DocumentController;",
            "Lcom/foobnix/android/utils/ResultResponse<",
            "Ljava/lang/String;",
            ">;II)V"
        }
    .end annotation

    .line 324
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/pdf/info/model/BookCSS;->ttsSpeakPath:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "TTS_"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getCurrentBook()Ljava/io/File;

    move-result-object v3

    .line 325
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 326
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 327
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 329
    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1

    .line 330
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object p1

    sget p4, Lcom/foobnix/pdf/info/R$string;->file_not_found:I

    .line 331
    invoke-virtual {p1, p4}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 330
    invoke-interface {p2, p1}, Lcom/foobnix/android/utils/ResultResponse;->onResultRecive(Ljava/lang/Object;)Z

    return-void

    .line 335
    :cond_1
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    add-int/lit8 v2, p3, -0x1

    move v5, v2

    move-object v0, p0

    move-object v1, p1

    move-object v4, p2

    move v6, p4

    .line 336
    invoke-virtual/range {v0 .. v6}, Lcom/foobnix/tts/TTSEngine;->speakToFile(Lcom/foobnix/pdf/info/wrapper/DocumentController;ILjava/lang/String;Lcom/foobnix/android/utils/ResultResponse;II)V

    return-void
.end method

.method public declared-synchronized speek(Ljava/lang/String;)V
    .locals 10

    monitor-enter p0

    .line 236
    :try_start_0
    iput-object p1, p0, Lcom/foobnix/tts/TTSEngine;->text:Ljava/lang/String;

    .line 238
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppSP;->tempBookPage:I

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppSP;->lastBookPage:I

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    .line 239
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppSP;->lastBookPage:I

    iput v1, v0, Lcom/foobnix/model/AppSP;->tempBookPage:I

    .line 240
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iput v2, v0, Lcom/foobnix/model/AppSP;->lastBookParagraph:I

    .line 243
    :cond_0
    const-string v0, "TTSEngine"

    const-string v1, "speek"

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v3

    iget v3, v3, Lcom/foobnix/model/AppSP;->lastBookPage:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "par"

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v5

    iget v5, v5, Lcom/foobnix/model/AppSP;->lastBookParagraph:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v1, v3, v4, v5}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 245
    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_1

    .line 246
    monitor-exit p0

    return-void

    .line 248
    :cond_1
    :try_start_1
    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->ttsEngine:Landroid/speech/tts/TextToSpeech;

    if-nez v0, :cond_2

    .line 249
    const-string v0, "getTTS-status was null"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    goto :goto_0

    .line 251
    :cond_2
    const-string v0, "getTTS-status not null"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 254
    :goto_0
    new-instance v0, Lcom/foobnix/tts/TTSEngine$2;

    invoke-direct {v0, p0, p1}, Lcom/foobnix/tts/TTSEngine$2;-><init>(Lcom/foobnix/tts/TTSEngine;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/foobnix/tts/TTSEngine;->getTTS(Landroid/speech/tts/TextToSpeech$OnInitListener;)Landroid/speech/tts/TextToSpeech;

    move-result-object v0

    iput-object v0, p0, Lcom/foobnix/tts/TTSEngine;->ttsEngine:Landroid/speech/tts/TextToSpeech;

    .line 268
    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->ttsEngine:Landroid/speech/tts/TextToSpeech;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->ttsPitch:F

    invoke-virtual {v0, v1}, Landroid/speech/tts/TextToSpeech;->setPitch(F)I

    .line 269
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->ttsSpeed:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_3

    .line 270
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    const v1, 0x3c23d70a    # 0.01f

    iput v1, v0, Lcom/foobnix/model/AppState;->ttsSpeed:F

    .line 272
    :cond_3
    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->ttsEngine:Landroid/speech/tts/TextToSpeech;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppState;->ttsSpeed:F

    invoke-virtual {v0, v1}, Landroid/speech/tts/TextToSpeech;->setSpeechRate(F)I

    .line 273
    const-string v0, "TTSEngine"

    const-string v1, "Speek s"

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget v3, v3, Lcom/foobnix/model/AppState;->ttsSpeed:F

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    filled-new-array {v1, v3}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 274
    const-string v0, "TTSEngine"

    const-string v1, "Speek AppSP.get().lastBookParagraph"

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v3

    iget v3, v3, Lcom/foobnix/model/AppSP;->lastBookParagraph:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v1, v3}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 276
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppState;->ttsPauseDuration:I

    if-lez v0, :cond_a

    const-string v0, "ttsPAUSE"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 277
    const-string v0, "ttsPAUSE"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 278
    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->ttsEngine:Landroid/speech/tts/TextToSpeech;

    iget-object v1, p0, Lcom/foobnix/tts/TTSEngine;->mapTemp:Ljava/util/HashMap;

    const-wide/16 v3, 0x0

    invoke-virtual {v0, v3, v4, v2, v1}, Landroid/speech/tts/TextToSpeech;->playSilence(JILjava/util/HashMap;)I

    .line 279
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    iget v0, v0, Lcom/foobnix/model/AppSP;->lastBookParagraph:I

    :goto_1
    array-length v1, p1

    const/4 v5, 0x1

    if-ge v0, v1, :cond_9

    .line 281
    aget-object v1, p1, v0

    .line 282
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 284
    invoke-static {v1}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_8

    .line 285
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v6

    if-ne v6, v5, :cond_4

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v6

    if-nez v6, :cond_4

    .line 286
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Skip: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-array v5, v2, [Ljava/lang/Object;

    invoke-static {v1, v5}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    goto/16 :goto_2

    .line 290
    :cond_4
    const-string v6, "ttsSKIP"

    invoke-virtual {v1, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_5

    goto/16 :goto_2

    .line 294
    :cond_5
    const-string v6, "ttsSTOP"

    invoke-virtual {v1, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_6

    .line 295
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    .line 296
    const-string v7, "utteranceId"

    const-string v8, "Stoped"

    invoke-virtual {v6, v7, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 297
    iget-object v7, p0, Lcom/foobnix/tts/TTSEngine;->ttsEngine:Landroid/speech/tts/TextToSpeech;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v8

    iget v8, v8, Lcom/foobnix/model/AppState;->ttsPauseDuration:I

    int-to-long v8, v8

    invoke-virtual {v7, v8, v9, v5, v6}, Landroid/speech/tts/TextToSpeech;->playSilence(JILjava/util/HashMap;)I

    .line 298
    const-string v6, "Add stop signal"

    new-array v7, v2, [Ljava/lang/Object;

    invoke-static {v6, v7}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 300
    :cond_6
    const-string v6, "ttsNEXT"

    invoke-virtual {v1, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_7

    .line 301
    iget-object p1, p0, Lcom/foobnix/tts/TTSEngine;->ttsEngine:Landroid/speech/tts/TextToSpeech;

    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->map:Ljava/util/HashMap;

    invoke-virtual {p1, v3, v4, v5, v0}, Landroid/speech/tts/TextToSpeech;->playSilence(JILjava/util/HashMap;)I

    .line 302
    const-string p1, "next-page signal"

    new-array v0, v2, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    goto :goto_3

    .line 306
    :cond_7
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    .line 307
    const-string v7, "utteranceId"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Finished"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v7, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 309
    iget-object v7, p0, Lcom/foobnix/tts/TTSEngine;->ttsEngine:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v7, v1, v5, v6}, Landroid/speech/tts/TextToSpeech;->speak(Ljava/lang/String;ILjava/util/HashMap;)I

    .line 310
    iget-object v6, p0, Lcom/foobnix/tts/TTSEngine;->ttsEngine:Landroid/speech/tts/TextToSpeech;

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v7

    iget v7, v7, Lcom/foobnix/model/AppState;->ttsPauseDuration:I

    int-to-long v7, v7

    iget-object v9, p0, Lcom/foobnix/tts/TTSEngine;->mapTemp:Ljava/util/HashMap;

    invoke-virtual {v6, v7, v8, v5, v9}, Landroid/speech/tts/TextToSpeech;->playSilence(JILjava/util/HashMap;)I

    .line 311
    const-string v5, "pageHTML-parts"

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v6, v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v5, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    :cond_8
    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_1

    .line 314
    :cond_9
    :goto_3
    iget-object p1, p0, Lcom/foobnix/tts/TTSEngine;->ttsEngine:Landroid/speech/tts/TextToSpeech;

    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->map:Ljava/util/HashMap;

    invoke-virtual {p1, v3, v4, v5, v0}, Landroid/speech/tts/TextToSpeech;->playSilence(JILjava/util/HashMap;)I

    goto :goto_4

    .line 316
    :cond_a
    const-string v0, "ttsPAUSE"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 317
    const-string v1, "pageHTML-parts-single"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 318
    iget-object p1, p0, Lcom/foobnix/tts/TTSEngine;->ttsEngine:Landroid/speech/tts/TextToSpeech;

    iget-object v1, p0, Lcom/foobnix/tts/TTSEngine;->map:Ljava/util/HashMap;

    invoke-virtual {p1, v0, v2, v1}, Landroid/speech/tts/TextToSpeech;->speak(Ljava/lang/String;ILjava/util/HashMap;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 321
    :goto_4
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public stop()V
    .locals 1

    const/4 v0, 0x0

    .line 182
    invoke-virtual {p0, v0}, Lcom/foobnix/tts/TTSEngine;->stop(Landroid/support/v4/media/session/MediaSessionCompat;)V

    return-void
.end method

.method public stop(Landroid/support/v4/media/session/MediaSessionCompat;)V
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 187
    invoke-virtual {p1, v0}, Landroid/support/v4/media/session/MediaSessionCompat;->setActive(Z)V

    .line 189
    :cond_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object p1

    iget-boolean p1, p1, Lcom/foobnix/model/AppState;->allowOtherMusic:Z

    const/4 v1, 0x0

    if-nez p1, :cond_1

    .line 192
    :try_start_0
    sget-object p1, Lcom/foobnix/LibreraApp;->context:Landroid/content/Context;

    const-string v2, "audio"

    invoke-virtual {p1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/AudioManager;

    .line 193
    invoke-virtual {p1, v1}, Landroid/media/AudioManager;->abandonAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 195
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 199
    :cond_1
    :goto_0
    const-string p1, "TTSEngine"

    const-string v0, "stop"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 200
    iget-object p1, p0, Lcom/foobnix/tts/TTSEngine;->helpObject:Ljava/lang/Object;

    monitor-enter p1

    .line 202
    :try_start_1
    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->ttsEngine:Landroid/speech/tts/TextToSpeech;

    if-eqz v0, :cond_2

    .line 204
    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->ttsEngine:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v0, v1}, Landroid/speech/tts/TextToSpeech;->setOnUtteranceProgressListener(Landroid/speech/tts/UtteranceProgressListener;)I

    .line 208
    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->ttsEngine:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v0}, Landroid/speech/tts/TextToSpeech;->stop()I

    .line 209
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v1, Lcom/foobnix/tts/TtsStatus;

    invoke-direct {v1}, Lcom/foobnix/tts/TtsStatus;-><init>()V

    .line 210
    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 212
    :cond_2
    monitor-exit p1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public stopDestroy()V
    .locals 2

    .line 216
    const-string v0, "TTSEngine"

    const-string v1, "stop"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 217
    const-string v0, ""

    sput-object v0, Lcom/foobnix/android/utils/TxtUtils;->dictHash:Ljava/lang/String;

    .line 218
    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine;->helpObject:Ljava/lang/Object;

    monitor-enter v0

    .line 219
    :try_start_0
    iget-object v1, p0, Lcom/foobnix/tts/TTSEngine;->ttsEngine:Landroid/speech/tts/TextToSpeech;

    if-eqz v1, :cond_0

    .line 220
    iget-object v1, p0, Lcom/foobnix/tts/TTSEngine;->ttsEngine:Landroid/speech/tts/TextToSpeech;

    invoke-virtual {v1}, Landroid/speech/tts/TextToSpeech;->shutdown()V

    :cond_0
    const/4 v1, 0x0

    .line 222
    iput-object v1, p0, Lcom/foobnix/tts/TTSEngine;->ttsEngine:Landroid/speech/tts/TextToSpeech;

    .line 223
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 224
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    const/4 v1, 0x0

    iput v1, v0, Lcom/foobnix/model/AppSP;->lastBookParagraph:I

    return-void

    :catchall_0
    move-exception v1

    .line 223
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method
