.class Lcom/foobnix/tts/TTSService$6;
.super Ljava/lang/Object;
.source "TTSService.java"

# interfaces
.implements Landroid/speech/tts/TextToSpeech$OnUtteranceCompletedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/tts/TTSService;->playPage(Ljava/lang/String;ILjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/tts/TTSService;

.field final synthetic val$preText1:Ljava/lang/String;

.field final synthetic val$secondPart:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/foobnix/tts/TTSService;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 751
    iput-object p1, p0, Lcom/foobnix/tts/TTSService$6;->this$0:Lcom/foobnix/tts/TTSService;

    iput-object p2, p0, Lcom/foobnix/tts/TTSService$6;->val$preText1:Ljava/lang/String;

    iput-object p3, p0, Lcom/foobnix/tts/TTSService$6;->val$secondPart:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onUtteranceCompleted(Ljava/lang/String;)V
    .locals 6

    .line 753
    const-string v0, "Stoped"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 754
    iget-object p1, p0, Lcom/foobnix/tts/TTSService$6;->this$0:Lcom/foobnix/tts/TTSService;

    invoke-static {p1}, Lcom/foobnix/tts/TTSService;->-$$Nest$mstopMediaSesstionAndReleaweWakeLock(Lcom/foobnix/tts/TTSService;)V

    return-void

    .line 758
    :cond_0
    const-string v0, "Finished"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const-string v2, ""

    if-eqz v1, :cond_2

    .line 759
    iget-object v1, p0, Lcom/foobnix/tts/TTSService$6;->val$preText1:Ljava/lang/String;

    invoke-static {v1}, Lcom/foobnix/android/utils/TxtUtils;->isNotEmpty(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 760
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    .line 761
    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, v1, Lcom/foobnix/model/AppSP;->lastBookParagraph:I

    return-void

    .line 763
    :cond_1
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    .line 764
    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 763
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    iput p1, v1, Lcom/foobnix/model/AppSP;->lastBookParagraph:I

    return-void

    .line 769
    :cond_2
    const-string v0, "LirbiReader"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "TTSService"

    if-nez v0, :cond_3

    .line 770
    const-string p1, "onUtteranceCompleted skip"

    filled-new-array {p1, v2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 774
    :cond_3
    const-string v0, "onUtteranceCompleted"

    filled-new-array {v0, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 775
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {}, Lcom/foobnix/sys/TempHolder;->get()Lcom/foobnix/sys/TempHolder;

    move-result-object p1

    iget-wide v4, p1, Lcom/foobnix/sys/TempHolder;->timerFinishTime:J

    cmp-long p1, v2, v4

    if-lez p1, :cond_4

    .line 776
    const-string p1, "Update-timer-Stop2"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 777
    iget-object p1, p0, Lcom/foobnix/tts/TTSService$6;->this$0:Lcom/foobnix/tts/TTSService;

    invoke-static {p1}, Lcom/foobnix/tts/TTSService;->-$$Nest$mstopMediaSesstionAndReleaweWakeLock(Lcom/foobnix/tts/TTSService;)V

    .line 778
    iget-object p1, p0, Lcom/foobnix/tts/TTSService$6;->this$0:Lcom/foobnix/tts/TTSService;

    invoke-virtual {p1}, Lcom/foobnix/tts/TTSService;->stopSelf()V

    return-void

    .line 782
    :cond_4
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object p1

    const/4 v0, 0x0

    iput v0, p1, Lcom/foobnix/model/AppSP;->lastBookParagraph:I

    .line 783
    iget-object p1, p0, Lcom/foobnix/tts/TTSService$6;->this$0:Lcom/foobnix/tts/TTSService;

    iget-object v0, p0, Lcom/foobnix/tts/TTSService$6;->val$secondPart:Ljava/lang/String;

    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v1

    iget v1, v1, Lcom/foobnix/model/AppSP;->lastBookPage:I

    add-int/lit8 v1, v1, 0x1

    const/4 v2, 0x0

    invoke-static {p1, v0, v1, v2}, Lcom/foobnix/tts/TTSService;->-$$Nest$mplayPage(Lcom/foobnix/tts/TTSService;Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method
