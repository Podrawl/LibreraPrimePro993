.class Lcom/foobnix/tts/TTSService$1;
.super Landroid/content/BroadcastReceiver;
.source "TTSService.java"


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

    .line 71
    iput-object p1, p0, Lcom/foobnix/tts/TTSService$1;->this$0:Lcom/foobnix/tts/TTSService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 73
    const-string p1, "blueToothReceiver"

    filled-new-array {p2}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 74
    iget-object p1, p0, Lcom/foobnix/tts/TTSService$1;->this$0:Lcom/foobnix/tts/TTSService;

    invoke-static {p1}, Lcom/foobnix/tts/TTSService;->-$$Nest$mstopMediaSesstionAndReleaweWakeLock(Lcom/foobnix/tts/TTSService;)V

    .line 75
    invoke-static {}, Lcom/foobnix/tts/TTSNotification;->showLast()V

    return-void
.end method
