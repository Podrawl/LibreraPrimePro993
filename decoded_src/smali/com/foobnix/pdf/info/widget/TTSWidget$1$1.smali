.class Lcom/foobnix/pdf/info/widget/TTSWidget$1$1;
.super Lcom/bumptech/glide/request/target/CustomTarget;
.source "TTSWidget.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/TTSWidget$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/bumptech/glide/request/target/CustomTarget<",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/widget/TTSWidget$1;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/widget/TTSWidget$1;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 87
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/TTSWidget$1$1;->this$1:Lcom/foobnix/pdf/info/widget/TTSWidget$1;

    invoke-direct {p0}, Lcom/bumptech/glide/request/target/CustomTarget;-><init>()V

    return-void
.end method


# virtual methods
.method public onLoadCleared(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    return-void
.end method

.method public onResourceReady(Landroid/graphics/Bitmap;Lcom/bumptech/glide/request/transition/Transition;)V
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Bitmap;",
            "Lcom/bumptech/glide/request/transition/Transition<",
            "-",
            "Landroid/graphics/Bitmap;",
            ">;)V"
        }
    .end annotation

    const/4 p2, 0x0

    move v0, p2

    .line 90
    :goto_0
    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/TTSWidget$1$1;->this$1:Lcom/foobnix/pdf/info/widget/TTSWidget$1;

    iget-object v1, v1, Lcom/foobnix/pdf/info/widget/TTSWidget$1;->val$appWidgetIds:[I

    array-length v1, v1

    if-ge v0, v1, :cond_2

    .line 91
    iget-object v1, p0, Lcom/foobnix/pdf/info/widget/TTSWidget$1$1;->this$1:Lcom/foobnix/pdf/info/widget/TTSWidget$1;

    iget-object v1, v1, Lcom/foobnix/pdf/info/widget/TTSWidget$1;->val$appWidgetIds:[I

    aget v1, v1, v0

    .line 92
    new-instance v2, Landroid/widget/RemoteViews;

    iget-object v3, p0, Lcom/foobnix/pdf/info/widget/TTSWidget$1$1;->this$1:Lcom/foobnix/pdf/info/widget/TTSWidget$1;

    iget-object v3, v3, Lcom/foobnix/pdf/info/widget/TTSWidget$1;->val$context:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    sget v4, Lcom/foobnix/pdf/info/R$layout;->notification_tts_line:I

    invoke-direct {v2, v3, v4}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    .line 93
    sget v3, Lcom/foobnix/pdf/info/R$id;->ttsIcon:I

    invoke-virtual {v2, v3, p1}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    .line 95
    sget v3, Lcom/foobnix/pdf/info/R$id;->rootView:I

    const/16 v4, 0x64

    const/16 v5, 0xff

    invoke-static {v4, v5, v5, v5}, Landroid/graphics/Color;->argb(IIII)I

    move-result v4

    const-string v5, "setBackgroundColor"

    invoke-virtual {v2, v3, v5, v4}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    .line 96
    sget v3, Lcom/foobnix/pdf/info/R$id;->rootView:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/widget/RemoteViews;->setViewPadding(IIIII)V

    .line 97
    sget v3, Lcom/foobnix/pdf/info/R$id;->ttsDialog:I

    const/16 v4, 0x8

    invoke-virtual {v2, v3, v4}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 98
    sget v3, Lcom/foobnix/pdf/info/R$id;->ttsPrevTrack:I

    invoke-virtual {v2, v3, v4}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 99
    sget v3, Lcom/foobnix/pdf/info/R$id;->ttsNextTrack:I

    invoke-virtual {v2, v3, v4}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 100
    sget v3, Lcom/foobnix/pdf/info/R$id;->ttsStop:I

    invoke-virtual {v2, v3, v4}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 103
    iget-object v3, p0, Lcom/foobnix/pdf/info/widget/TTSWidget$1$1;->this$1:Lcom/foobnix/pdf/info/widget/TTSWidget$1;

    iget-object v3, v3, Lcom/foobnix/pdf/info/widget/TTSWidget$1;->val$context:Landroid/content/Context;

    new-instance v4, Landroid/content/Intent;

    iget-object v5, p0, Lcom/foobnix/pdf/info/widget/TTSWidget$1$1;->this$1:Lcom/foobnix/pdf/info/widget/TTSWidget$1;

    iget-object v5, v5, Lcom/foobnix/pdf/info/widget/TTSWidget$1;->val$context:Landroid/content/Context;

    const-class v6, Lcom/foobnix/tts/TTSService;

    const-string v7, "TTS_NEXT"

    const/4 v8, 0x0

    invoke-direct {v4, v7, v8, v5, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v5, 0x4000000

    invoke-static {v3, p2, v4, v5}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v3

    .line 104
    iget-object v4, p0, Lcom/foobnix/pdf/info/widget/TTSWidget$1$1;->this$1:Lcom/foobnix/pdf/info/widget/TTSWidget$1;

    iget-object v4, v4, Lcom/foobnix/pdf/info/widget/TTSWidget$1;->val$context:Landroid/content/Context;

    new-instance v6, Landroid/content/Intent;

    iget-object v7, p0, Lcom/foobnix/pdf/info/widget/TTSWidget$1$1;->this$1:Lcom/foobnix/pdf/info/widget/TTSWidget$1;

    iget-object v7, v7, Lcom/foobnix/pdf/info/widget/TTSWidget$1;->val$context:Landroid/content/Context;

    const-class v9, Lcom/foobnix/tts/TTSService;

    const-string v10, "TTS_PREV"

    invoke-direct {v6, v10, v8, v7, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;Landroid/content/Context;Ljava/lang/Class;)V

    invoke-static {v4, p2, v6, v5}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v4

    .line 105
    iget-object v6, p0, Lcom/foobnix/pdf/info/widget/TTSWidget$1$1;->this$1:Lcom/foobnix/pdf/info/widget/TTSWidget$1;

    iget-object v6, v6, Lcom/foobnix/pdf/info/widget/TTSWidget$1;->val$context:Landroid/content/Context;

    new-instance v7, Landroid/content/Intent;

    iget-object v9, p0, Lcom/foobnix/pdf/info/widget/TTSWidget$1$1;->this$1:Lcom/foobnix/pdf/info/widget/TTSWidget$1;

    iget-object v9, v9, Lcom/foobnix/pdf/info/widget/TTSWidget$1;->val$context:Landroid/content/Context;

    const-class v10, Lcom/foobnix/tts/TTSService;

    const-string v11, "TTS_PLAY_PAUSE"

    invoke-direct {v7, v11, v8, v9, v10}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;Landroid/content/Context;Ljava/lang/Class;)V

    invoke-static {v6, p2, v7, v5}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v6

    .line 108
    sget v7, Lcom/foobnix/pdf/info/R$id;->ttsPlay:I

    invoke-virtual {v2, v7, v6}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 109
    sget v6, Lcom/foobnix/pdf/info/R$id;->ttsPrev:I

    invoke-virtual {v2, v6, v4}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 110
    sget v4, Lcom/foobnix/pdf/info/R$id;->ttsNext:I

    invoke-virtual {v2, v4, v3}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 111
    sget v3, Lcom/foobnix/pdf/info/R$id;->bookInfo:I

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, ""

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, p0, Lcom/foobnix/pdf/info/widget/TTSWidget$1$1;->this$1:Lcom/foobnix/pdf/info/widget/TTSWidget$1;

    iget-object v6, v6, Lcom/foobnix/pdf/info/widget/TTSWidget$1;->this$0:Lcom/foobnix/pdf/info/widget/TTSWidget;

    iget-object v6, v6, Lcom/foobnix/pdf/info/widget/TTSWidget;->textUpdate:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 115
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object v3

    invoke-virtual {v3}, Lcom/foobnix/tts/TTSEngine;->isPlaying()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 116
    sget v3, Lcom/foobnix/pdf/info/R$id;->ttsPlay:I

    sget v4, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_174_pause:I

    invoke-virtual {v2, v3, v4}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    goto :goto_1

    .line 118
    :cond_0
    sget v3, Lcom/foobnix/pdf/info/R$id;->ttsPlay:I

    sget v4, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_175_play:I

    invoke-virtual {v2, v3, v4}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    .line 122
    :goto_1
    sget-object v3, Lcom/foobnix/pdf/info/wrapper/UITab;->RecentFragment:Lcom/foobnix/pdf/info/wrapper/UITab;

    invoke-static {v3}, Lcom/foobnix/pdf/info/wrapper/UITab;->getCurrentTabIndex(Lcom/foobnix/pdf/info/wrapper/UITab;)I

    move-result v3

    .line 123
    new-instance v4, Landroid/content/Intent;

    iget-object v6, p0, Lcom/foobnix/pdf/info/widget/TTSWidget$1$1;->this$1:Lcom/foobnix/pdf/info/widget/TTSWidget$1;

    iget-object v6, v6, Lcom/foobnix/pdf/info/widget/TTSWidget$1;->val$context:Landroid/content/Context;

    const-class v7, Lcom/foobnix/ui2/MainTabs2;

    invoke-direct {v4, v6, v7}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 124
    const-string v6, "EXTRA_SHOW_TABS"

    const/4 v7, 0x1

    invoke-virtual {v4, v6, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 125
    sget-object v6, Lcom/foobnix/ui2/MainTabs2;->EXTRA_PAGE_NUMBER:Ljava/lang/String;

    invoke-virtual {v4, v6, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 126
    iget-object v3, p0, Lcom/foobnix/pdf/info/widget/TTSWidget$1$1;->this$1:Lcom/foobnix/pdf/info/widget/TTSWidget$1;

    iget-object v3, v3, Lcom/foobnix/pdf/info/widget/TTSWidget$1;->val$context:Landroid/content/Context;

    invoke-static {v3, p2, v4, v5}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v3

    .line 127
    sget v4, Lcom/foobnix/pdf/info/R$id;->ttsIcon:I

    invoke-virtual {v2, v4, v3}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 130
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget-boolean v3, v3, Lcom/foobnix/model/AppState;->isUiTextColor:Z

    if-eqz v3, :cond_1

    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget v3, v3, Lcom/foobnix/model/AppState;->uiTextColor:I

    goto :goto_2

    :cond_1
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v3

    iget v3, v3, Lcom/foobnix/model/AppState;->tintColor:I

    .line 133
    :goto_2
    sget v4, Lcom/foobnix/pdf/info/R$id;->ttsPlay:I

    const-string v5, "setColorFilter"

    invoke-virtual {v2, v4, v5, v3}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    .line 134
    sget v4, Lcom/foobnix/pdf/info/R$id;->ttsNext:I

    invoke-virtual {v2, v4, v5, v3}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    .line 135
    sget v4, Lcom/foobnix/pdf/info/R$id;->ttsPrev:I

    invoke-virtual {v2, v4, v5, v3}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    .line 136
    sget v4, Lcom/foobnix/pdf/info/R$id;->ttsStop:I

    invoke-virtual {v2, v4, v5, v3}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    .line 138
    iget-object v3, p0, Lcom/foobnix/pdf/info/widget/TTSWidget$1$1;->this$1:Lcom/foobnix/pdf/info/widget/TTSWidget$1;

    iget-object v3, v3, Lcom/foobnix/pdf/info/widget/TTSWidget$1;->val$appWidgetManager:Landroid/appwidget/AppWidgetManager;

    invoke-virtual {v3, v1, v2}, Landroid/appwidget/AppWidgetManager;->updateAppWidget(ILandroid/widget/RemoteViews;)V

    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    :cond_2
    return-void
.end method

.method public bridge synthetic onResourceReady(Ljava/lang/Object;Lcom/bumptech/glide/request/transition/Transition;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 87
    check-cast p1, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1, p2}, Lcom/foobnix/pdf/info/widget/TTSWidget$1$1;->onResourceReady(Landroid/graphics/Bitmap;Lcom/bumptech/glide/request/transition/Transition;)V

    return-void
.end method
