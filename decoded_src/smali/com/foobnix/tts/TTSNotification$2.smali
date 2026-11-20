.class Lcom/foobnix/tts/TTSNotification$2;
.super Lcom/bumptech/glide/request/target/CustomTarget;
.source "TTSNotification.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/tts/TTSNotification;->show(Ljava/lang/String;II)V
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
.field final synthetic val$builder:Landroidx/core/app/NotificationCompat$Builder;

.field final synthetic val$color:I

.field final synthetic val$contentIntent:Landroid/app/PendingIntent;

.field final synthetic val$nm:Landroid/app/NotificationManager;

.field final synthetic val$remoteViews:Landroid/widget/RemoteViews;

.field final synthetic val$remoteViewsSmall:Landroid/widget/RemoteViews;


# direct methods
.method constructor <init>(Landroid/widget/RemoteViews;Landroid/widget/RemoteViews;Landroidx/core/app/NotificationCompat$Builder;Landroid/app/PendingIntent;ILandroid/app/NotificationManager;)V
    .locals 0

    .line 197
    iput-object p1, p0, Lcom/foobnix/tts/TTSNotification$2;->val$remoteViews:Landroid/widget/RemoteViews;

    iput-object p2, p0, Lcom/foobnix/tts/TTSNotification$2;->val$remoteViewsSmall:Landroid/widget/RemoteViews;

    iput-object p3, p0, Lcom/foobnix/tts/TTSNotification$2;->val$builder:Landroidx/core/app/NotificationCompat$Builder;

    iput-object p4, p0, Lcom/foobnix/tts/TTSNotification$2;->val$contentIntent:Landroid/app/PendingIntent;

    iput p5, p0, Lcom/foobnix/tts/TTSNotification$2;->val$color:I

    iput-object p6, p0, Lcom/foobnix/tts/TTSNotification$2;->val$nm:Landroid/app/NotificationManager;

    invoke-direct {p0}, Lcom/bumptech/glide/request/target/CustomTarget;-><init>()V

    return-void
.end method


# virtual methods
.method public onLoadCleared(Landroid/graphics/drawable/Drawable;)V
    .locals 0

    return-void
.end method

.method public onResourceReady(Landroid/graphics/Bitmap;Lcom/bumptech/glide/request/transition/Transition;)V
    .locals 1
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

    .line 200
    iget-object p2, p0, Lcom/foobnix/tts/TTSNotification$2;->val$remoteViews:Landroid/widget/RemoteViews;

    sget v0, Lcom/foobnix/pdf/info/R$id;->ttsIcon:I

    invoke-virtual {p2, v0, p1}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    .line 201
    iget-object p2, p0, Lcom/foobnix/tts/TTSNotification$2;->val$remoteViewsSmall:Landroid/widget/RemoteViews;

    sget v0, Lcom/foobnix/pdf/info/R$id;->ttsIcon:I

    invoke-virtual {p2, v0, p1}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    .line 203
    iget-object p1, p0, Lcom/foobnix/tts/TTSNotification$2;->val$builder:Landroidx/core/app/NotificationCompat$Builder;

    iget-object p2, p0, Lcom/foobnix/tts/TTSNotification$2;->val$contentIntent:Landroid/app/PendingIntent;

    invoke-virtual {p1, p2}, Landroidx/core/app/NotificationCompat$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p1

    sget p2, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_smileys_100_headphones:I

    .line 204
    invoke-virtual {p1, p2}, Landroidx/core/app/NotificationCompat$Builder;->setSmallIcon(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p1

    iget p2, p0, Lcom/foobnix/tts/TTSNotification$2;->val$color:I

    .line 205
    invoke-virtual {p1, p2}, Landroidx/core/app/NotificationCompat$Builder;->setColor(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p1

    const/4 p2, 0x1

    .line 206
    invoke-virtual {p1, p2}, Landroidx/core/app/NotificationCompat$Builder;->setOngoing(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p1

    .line 207
    invoke-virtual {p1, p2}, Landroidx/core/app/NotificationCompat$Builder;->setPriority(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p1

    .line 208
    invoke-virtual {p1, p2}, Landroidx/core/app/NotificationCompat$Builder;->setVisibility(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p1

    new-instance v0, Landroidx/media/app/NotificationCompat$MediaStyle;

    invoke-direct {v0}, Landroidx/media/app/NotificationCompat$MediaStyle;-><init>()V

    .line 209
    invoke-virtual {p1, v0}, Landroidx/core/app/NotificationCompat$Builder;->setStyle(Landroidx/core/app/NotificationCompat$Style;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p1

    .line 210
    invoke-virtual {p1, p2}, Landroidx/core/app/NotificationCompat$Builder;->setSilent(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p1

    iget-object p2, p0, Lcom/foobnix/tts/TTSNotification$2;->val$remoteViews:Landroid/widget/RemoteViews;

    .line 211
    invoke-virtual {p1, p2}, Landroidx/core/app/NotificationCompat$Builder;->setCustomBigContentView(Landroid/widget/RemoteViews;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p1

    iget-object p2, p0, Lcom/foobnix/tts/TTSNotification$2;->val$remoteViewsSmall:Landroid/widget/RemoteViews;

    .line 212
    invoke-virtual {p1, p2}, Landroidx/core/app/NotificationCompat$Builder;->setCustomContentView(Landroid/widget/RemoteViews;)Landroidx/core/app/NotificationCompat$Builder;

    .line 213
    iget-object p1, p0, Lcom/foobnix/tts/TTSNotification$2;->val$builder:Landroidx/core/app/NotificationCompat$Builder;

    invoke-virtual {p1}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    .line 215
    iget-object p2, p0, Lcom/foobnix/tts/TTSNotification$2;->val$nm:Landroid/app/NotificationManager;

    const/16 v0, 0xa

    invoke-virtual {p2, v0, p1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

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

    .line 197
    check-cast p1, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1, p2}, Lcom/foobnix/tts/TTSNotification$2;->onResourceReady(Landroid/graphics/Bitmap;Lcom/bumptech/glide/request/transition/Transition;)V

    return-void
.end method
