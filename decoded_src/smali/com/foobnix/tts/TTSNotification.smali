.class public Lcom/foobnix/tts/TTSNotification;
.super Ljava/lang/Object;
.source "TTSNotification.java"


# static fields
.field public static final ACTION_TTS:Ljava/lang/String; = "TTSNotification_TTS"

.field public static final DEFAULT:Ljava/lang/String; = "default"

.field private static final KEY_TEXT_REPLY:Ljava/lang/String; = "key_text_reply"

.field public static final NOT_ID:I = 0xa

.field public static final NOT_ID_2:I = 0xb

.field public static final TTS_NEXT:Ljava/lang/String; = "TTS_NEXT"

.field public static final TTS_PAUSE:Ljava/lang/String; = "TTS_PAUSE"

.field public static final TTS_PLAY:Ljava/lang/String; = "TTS_PLAY"

.field public static final TTS_PLAY_PAUSE:Ljava/lang/String; = "TTS_PLAY_PAUSE"

.field public static final TTS_PREV:Ljava/lang/String; = "TTS_PREV"

.field public static final TTS_STOP_DESTROY:Ljava/lang/String; = "TTS_STOP_DESTROY"

.field static bookPath1:Ljava/lang/String;

.field private static context:Landroid/content/Context;

.field private static handler:Landroid/os/Handler;

.field static page1:I

.field static pageCount:I

.field static run:Ljava/lang/Runnable;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 64
    new-instance v0, Lcom/foobnix/tts/TTSNotification$1;

    invoke-direct {v0}, Lcom/foobnix/tts/TTSNotification$1;-><init>()V

    sput-object v0, Lcom/foobnix/tts/TTSNotification;->run:Ljava/lang/Runnable;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static hideNotification()V
    .locals 3

    const/4 v0, 0x0

    .line 240
    :try_start_0
    const-string v1, "Notification hideNotification"

    new-array v2, v0, [Ljava/lang/Object;

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 241
    sget-object v1, Lcom/foobnix/LibreraApp;->context:Landroid/content/Context;

    const-string v2, "notification"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    const/16 v2, 0xa

    .line 242
    invoke-virtual {v1, v2}, Landroid/app/NotificationManager;->cancel(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v1

    .line 244
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public static initChannels(Landroid/content/Context;)V
    .locals 4

    .line 75
    sput-object p0, Lcom/foobnix/tts/TTSNotification;->context:Landroid/content/Context;

    .line 76
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/foobnix/tts/TTSNotification;->handler:Landroid/os/Handler;

    .line 78
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-ge v0, v1, :cond_0

    return-void

    .line 81
    :cond_0
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 82
    new-instance v1, Landroid/app/NotificationChannel;

    invoke-static {p0}, Lcom/foobnix/android/utils/Apps;->getApplicationName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    const/4 v2, 0x2

    const-string v3, "default"

    invoke-direct {v1, v3, p0, v2}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    const/4 p0, 0x1

    .line 84
    invoke-virtual {v1, p0}, Landroid/app/NotificationChannel;->setLockscreenVisibility(I)V

    .line 90
    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    return-void
.end method

.method public static show(Ljava/lang/String;II)V
    .locals 20

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    .line 95
    const-string v3, " "

    const-string v4, "setColorFilter"

    .line 0
    const-string v5, "["

    const-string v6, "("

    .line 95
    sput-object v0, Lcom/foobnix/tts/TTSNotification;->bookPath1:Ljava/lang/String;

    .line 96
    sput v1, Lcom/foobnix/tts/TTSNotification;->page1:I

    .line 97
    sput v2, Lcom/foobnix/tts/TTSNotification;->pageCount:I

    const/4 v7, 0x0

    .line 99
    :try_start_0
    sget-object v8, Lcom/foobnix/tts/TTSNotification;->context:Landroid/content/Context;

    const-string v9, "notification"

    invoke-virtual {v8, v9}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    move-object v15, v8

    check-cast v15, Landroid/app/NotificationManager;

    .line 101
    new-instance v12, Landroidx/core/app/NotificationCompat$Builder;

    sget-object v8, Lcom/foobnix/tts/TTSNotification;->context:Landroid/content/Context;

    const-string v9, "default"

    invoke-direct {v12, v8, v9}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 103
    invoke-static {}, Lcom/foobnix/ui2/AppDB;->get()Lcom/foobnix/ui2/AppDB;

    move-result-object v8

    invoke-virtual {v8, v0}, Lcom/foobnix/ui2/AppDB;->getOrCreate(Ljava/lang/String;)Lcom/foobnix/dao2/FileMeta;

    move-result-object v8

    .line 105
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v9

    iget v9, v9, Lcom/foobnix/model/AppSP;->readingMode:I

    const/4 v10, 0x2

    if-ne v9, v10, :cond_0

    const/4 v9, 0x1

    goto :goto_0

    :cond_0
    move v9, v7

    .line 107
    :goto_0
    new-instance v10, Landroid/content/Intent;

    sget-object v11, Lcom/foobnix/tts/TTSNotification;->context:Landroid/content/Context;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    if-eqz v9, :cond_1

    :try_start_1
    const-class v9, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    move v12, v7

    goto/16 :goto_4

    :cond_1
    :try_start_2
    const-class v9, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;

    :goto_1
    invoke-direct {v10, v11, v9}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 108
    const-string v9, "TTSNotification_TTS"

    invoke-virtual {v10, v9}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 109
    new-instance v9, Ljava/io/File;

    invoke-direct {v9, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v9}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v9

    invoke-virtual {v10, v9}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    if-lez v1, :cond_2

    .line 111
    :try_start_3
    const-string v9, "page"

    add-int/lit8 v11, v1, -0x1

    invoke-virtual {v10, v9, v11}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    .line 114
    :cond_2
    :try_start_4
    sget-object v9, Lcom/foobnix/tts/TTSNotification;->context:Landroid/content/Context;

    const/high16 v11, 0x4000000

    invoke-static {v9, v7, v10, v11}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v13

    .line 116
    sget-object v9, Lcom/foobnix/tts/TTSNotification;->context:Landroid/content/Context;

    new-instance v10, Landroid/content/Intent;

    const-string v14, "TTS_PLAY_PAUSE"

    sget-object v7, Lcom/foobnix/tts/TTSNotification;->context:Landroid/content/Context;

    const-class v11, Lcom/foobnix/tts/TTSService;

    move-object/from16 v16, v8

    const/4 v8, 0x0

    invoke-direct {v10, v14, v8, v7, v11}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v7, 0x4000000

    const/4 v11, 0x0

    invoke-static {v9, v11, v10, v7}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v9

    .line 117
    sget-object v7, Lcom/foobnix/tts/TTSNotification;->context:Landroid/content/Context;

    new-instance v10, Landroid/content/Intent;

    const-string v11, "TTS_PAUSE"

    sget-object v14, Lcom/foobnix/tts/TTSNotification;->context:Landroid/content/Context;

    move-object/from16 v17, v12

    const-class v12, Lcom/foobnix/tts/TTSService;

    invoke-direct {v10, v11, v8, v14, v12}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v11, 0x4000000

    const/4 v12, 0x0

    invoke-static {v7, v12, v10, v11}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    .line 118
    sget-object v7, Lcom/foobnix/tts/TTSNotification;->context:Landroid/content/Context;

    new-instance v10, Landroid/content/Intent;

    const-string v11, "TTS_PLAY"

    sget-object v12, Lcom/foobnix/tts/TTSNotification;->context:Landroid/content/Context;

    const-class v14, Lcom/foobnix/tts/TTSService;

    invoke-direct {v10, v11, v8, v12, v14}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v11, 0x4000000

    const/4 v12, 0x0

    invoke-static {v7, v12, v10, v11}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    .line 119
    sget-object v7, Lcom/foobnix/tts/TTSNotification;->context:Landroid/content/Context;

    new-instance v10, Landroid/content/Intent;

    const-string v11, "TTS_NEXT"

    sget-object v12, Lcom/foobnix/tts/TTSNotification;->context:Landroid/content/Context;

    const-class v14, Lcom/foobnix/tts/TTSService;

    invoke-direct {v10, v11, v8, v12, v14}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v11, 0x4000000

    const/4 v12, 0x0

    invoke-static {v7, v12, v10, v11}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v7

    .line 120
    sget-object v10, Lcom/foobnix/tts/TTSNotification;->context:Landroid/content/Context;

    new-instance v11, Landroid/content/Intent;

    const-string v12, "TTS_PREV"

    sget-object v14, Lcom/foobnix/tts/TTSNotification;->context:Landroid/content/Context;

    move-object/from16 v18, v13

    const-class v13, Lcom/foobnix/tts/TTSService;

    invoke-direct {v11, v12, v8, v14, v13}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v12, 0x4000000

    const/4 v13, 0x0

    invoke-static {v10, v13, v11, v12}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v10

    .line 121
    sget-object v11, Lcom/foobnix/tts/TTSNotification;->context:Landroid/content/Context;

    new-instance v12, Landroid/content/Intent;

    const-string v13, "TTS_STOP_DESTROY"

    sget-object v14, Lcom/foobnix/tts/TTSNotification;->context:Landroid/content/Context;

    move-object/from16 v19, v15

    const-class v15, Lcom/foobnix/tts/TTSService;

    invoke-direct {v12, v13, v8, v14, v15}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v13, 0x4000000

    const/4 v14, 0x0

    invoke-static {v11, v14, v12, v13}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v11

    .line 123
    new-instance v12, Landroid/widget/RemoteViews;

    sget-object v13, Lcom/foobnix/tts/TTSNotification;->context:Landroid/content/Context;

    invoke-virtual {v13}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v13

    sget v14, Lcom/foobnix/pdf/info/R$layout;->notification_tts_line:I

    invoke-direct {v12, v13, v14}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    .line 124
    new-instance v13, Landroid/widget/RemoteViews;

    sget-object v14, Lcom/foobnix/tts/TTSNotification;->context:Landroid/content/Context;

    invoke-virtual {v14}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v14

    sget v15, Lcom/foobnix/pdf/info/R$layout;->notification_tts_line_small:I

    invoke-direct {v13, v14, v15}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    .line 128
    sget v14, Lcom/foobnix/pdf/info/R$id;->ttsPlay:I

    invoke-virtual {v12, v14, v9}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 129
    sget v14, Lcom/foobnix/pdf/info/R$id;->ttsNext:I

    invoke-virtual {v12, v14, v7}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 130
    sget v14, Lcom/foobnix/pdf/info/R$id;->ttsPrev:I

    invoke-virtual {v12, v14, v10}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 131
    sget v14, Lcom/foobnix/pdf/info/R$id;->ttsStop:I

    invoke-virtual {v12, v14, v11}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 135
    sget v14, Lcom/foobnix/pdf/info/R$id;->ttsPlay:I

    invoke-virtual {v13, v14, v9}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 136
    sget v9, Lcom/foobnix/pdf/info/R$id;->ttsNext:I

    invoke-virtual {v13, v9, v7}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 137
    sget v7, Lcom/foobnix/pdf/info/R$id;->ttsPrev:I

    invoke-virtual {v13, v7, v10}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 138
    sget v7, Lcom/foobnix/pdf/info/R$id;->ttsStop:I

    invoke-virtual {v13, v7, v11}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 141
    sget v7, Lcom/foobnix/pdf/info/R$id;->ttsNextTrack:I

    const/16 v9, 0x8

    invoke-virtual {v12, v7, v9}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 142
    sget v7, Lcom/foobnix/pdf/info/R$id;->ttsPrevTrack:I

    invoke-virtual {v12, v7, v9}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 144
    sget v7, Lcom/foobnix/pdf/info/R$id;->ttsNextTrack:I

    invoke-virtual {v13, v7, v9}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 145
    sget v7, Lcom/foobnix/pdf/info/R$id;->ttsPrevTrack:I

    invoke-virtual {v13, v7, v9}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 148
    sget v7, Lcom/foobnix/pdf/info/R$id;->ttsDialog:I

    invoke-virtual {v12, v7, v9}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 149
    sget v7, Lcom/foobnix/pdf/info/R$id;->ttsDialog:I

    invoke-virtual {v13, v7, v9}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 151
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object v7

    invoke-virtual {v7}, Lcom/foobnix/tts/TTSEngine;->isPlaying()Z

    move-result v7

    if-eqz v7, :cond_3

    .line 152
    sget v7, Lcom/foobnix/pdf/info/R$id;->ttsPlay:I

    sget v9, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_174_pause:I

    invoke-virtual {v12, v7, v9}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    .line 153
    sget v7, Lcom/foobnix/pdf/info/R$id;->ttsPlay:I

    sget v9, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_174_pause:I

    invoke-virtual {v13, v7, v9}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    goto :goto_2

    .line 155
    :cond_3
    sget v7, Lcom/foobnix/pdf/info/R$id;->ttsPlay:I

    sget v9, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_175_play:I

    invoke-virtual {v12, v7, v9}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    .line 156
    sget v7, Lcom/foobnix/pdf/info/R$id;->ttsPlay:I

    sget v9, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_175_play:I

    invoke-virtual {v13, v7, v9}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    .line 159
    :goto_2
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v7

    iget-boolean v7, v7, Lcom/foobnix/model/AppState;->isUiTextColor:Z

    if-eqz v7, :cond_4

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v7

    iget v7, v7, Lcom/foobnix/model/AppState;->uiTextColor:I

    goto :goto_3

    :cond_4
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v7

    iget v7, v7, Lcom/foobnix/model/AppState;->tintColor:I

    :goto_3
    move v14, v7

    .line 162
    sget v7, Lcom/foobnix/pdf/info/R$id;->ttsPlay:I

    invoke-virtual {v12, v7, v4, v14}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    .line 163
    sget v7, Lcom/foobnix/pdf/info/R$id;->ttsNext:I

    invoke-virtual {v12, v7, v4, v14}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    .line 164
    sget v7, Lcom/foobnix/pdf/info/R$id;->ttsPrev:I

    invoke-virtual {v12, v7, v4, v14}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    .line 165
    sget v7, Lcom/foobnix/pdf/info/R$id;->ttsStop:I

    invoke-virtual {v12, v7, v4, v14}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    .line 167
    sget v7, Lcom/foobnix/pdf/info/R$id;->ttsPlay:I

    invoke-virtual {v13, v7, v4, v14}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    .line 168
    sget v7, Lcom/foobnix/pdf/info/R$id;->ttsNext:I

    invoke-virtual {v13, v7, v4, v14}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    .line 169
    sget v7, Lcom/foobnix/pdf/info/R$id;->ttsPrev:I

    invoke-virtual {v13, v7, v4, v14}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    .line 170
    sget v7, Lcom/foobnix/pdf/info/R$id;->ttsStop:I

    invoke-virtual {v13, v7, v4, v14}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    .line 172
    invoke-static/range {v16 .. v16}, Lcom/foobnix/android/utils/TxtUtils;->getFileMetaBookName(Lcom/foobnix/dao2/FileMeta;)Ljava/lang/String;

    move-result-object v4

    .line 174
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static/range {p1 .. p2}, Lcom/foobnix/android/utils/TxtUtils;->getProgressPercent(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ")"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v7, -0x1

    if-eq v1, v7, :cond_5

    if-ne v2, v7, :cond_6

    .line 177
    :cond_5
    const-string v6, ""

    .line 180
    :cond_6
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 182
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v2

    invoke-virtual {v2}, Lcom/foobnix/pdf/info/model/BookCSS;->mp3BookPathGet()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 183
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v4

    invoke-virtual {v4}, Lcom/foobnix/pdf/info/model/BookCSS;->mp3BookPathGet()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/foobnix/pdf/info/ExtUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "] "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 186
    :cond_7
    sget v2, Lcom/foobnix/pdf/info/R$id;->bookInfo:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, Lcom/foobnix/android/utils/TxtUtils;->LONG_DASH1:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v12, v2, v3}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 189
    sget v2, Lcom/foobnix/pdf/info/R$id;->bookInfo:I

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v13, v2, v3}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 197
    sget-object v2, Lcom/foobnix/LibreraApp;->context:Landroid/content/Context;

    invoke-static {v2, v0, v8}, Lcom/foobnix/pdf/info/IMG;->getCoverPageWithEffect(Landroid/content/Context;Ljava/lang/String;Lcom/foobnix/pdf/info/IMG$ResourceReady;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v2

    new-instance v9, Lcom/foobnix/tts/TTSNotification$2;

    move-object v10, v12

    move-object v11, v13

    move-object/from16 v12, v17

    move-object/from16 v13, v18

    move-object/from16 v15, v19

    invoke-direct/range {v9 .. v15}, Lcom/foobnix/tts/TTSNotification$2;-><init>(Landroid/widget/RemoteViews;Landroid/widget/RemoteViews;Landroidx/core/app/NotificationCompat$Builder;Landroid/app/PendingIntent;ILandroid/app/NotificationManager;)V

    invoke-virtual {v2, v9}, Lcom/bumptech/glide/RequestBuilder;->into(Lcom/bumptech/glide/request/target/Target;)Lcom/bumptech/glide/request/target/Target;

    .line 227
    new-instance v2, Landroid/content/Intent;

    sget-object v3, Lcom/foobnix/LibreraApp;->context:Landroid/content/Context;

    const-class v4, Lcom/foobnix/pdf/info/widget/TTSWidget;

    invoke-direct {v2, v3, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 228
    const-string v3, "android.appwidget.action.APPWIDGET_UPDATE"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 229
    const-string v3, "android.intent.extra.TEXT"

    invoke-virtual {v2, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 230
    const-string v1, "bookPath"

    invoke-virtual {v2, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 231
    sget-object v0, Lcom/foobnix/LibreraApp;->context:Landroid/content/Context;

    invoke-virtual {v0, v2}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    return-void

    :catch_1
    move-exception v0

    const/4 v12, 0x0

    .line 233
    :goto_4
    new-array v1, v12, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method

.method public static showLast()V
    .locals 4

    const/4 v0, 0x0

    .line 249
    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "Notification showLast"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 250
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/tts/TTSEngine;->isShutdown()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 251
    invoke-static {}, Lcom/foobnix/tts/TTSNotification;->hideNotification()V

    return-void

    .line 252
    :cond_0
    sget-object v0, Lcom/foobnix/tts/TTSNotification;->handler:Landroid/os/Handler;

    if-eqz v0, :cond_1

    .line 253
    sget-object v1, Lcom/foobnix/tts/TTSNotification;->run:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 254
    sget-object v0, Lcom/foobnix/tts/TTSNotification;->handler:Landroid/os/Handler;

    sget-object v1, Lcom/foobnix/tts/TTSNotification;->run:Ljava/lang/Runnable;

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    return-void
.end method
