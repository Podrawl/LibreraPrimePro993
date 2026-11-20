.class Lcom/foobnix/tts/TTSEngine$2;
.super Ljava/lang/Object;
.source "TTSEngine.java"

# interfaces
.implements Landroid/speech/tts/TextToSpeech$OnInitListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/tts/TTSEngine;->speek(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/tts/TTSEngine;

.field final synthetic val$text:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/foobnix/tts/TTSEngine;Ljava/lang/String;)V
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

    .line 254
    iput-object p1, p0, Lcom/foobnix/tts/TTSEngine$2;->this$0:Lcom/foobnix/tts/TTSEngine;

    iput-object p2, p0, Lcom/foobnix/tts/TTSEngine$2;->val$text:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onInit(I)V
    .locals 2

    .line 257
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "getTTS-status"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    if-nez p1, :cond_0

    const-wide/16 v0, 0x3e8

    .line 260
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 263
    :catch_0
    iget-object p1, p0, Lcom/foobnix/tts/TTSEngine$2;->this$0:Lcom/foobnix/tts/TTSEngine;

    iget-object v0, p0, Lcom/foobnix/tts/TTSEngine$2;->val$text:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lcom/foobnix/tts/TTSEngine;->speek(Ljava/lang/String;)V

    :cond_0
    return-void
.end method
