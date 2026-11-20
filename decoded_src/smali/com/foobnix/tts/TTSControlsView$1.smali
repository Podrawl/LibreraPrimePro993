.class Lcom/foobnix/tts/TTSControlsView$1;
.super Ljava/lang/Object;
.source "TTSControlsView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/tts/TTSControlsView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/tts/TTSControlsView;


# direct methods
.method constructor <init>(Lcom/foobnix/tts/TTSControlsView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 54
    iput-object p1, p0, Lcom/foobnix/tts/TTSControlsView$1;->this$0:Lcom/foobnix/tts/TTSControlsView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 59
    :try_start_0
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/foobnix/tts/TTSEngine;->isMp3()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 60
    iget-object v0, p0, Lcom/foobnix/tts/TTSControlsView$1;->this$0:Lcom/foobnix/tts/TTSControlsView;

    invoke-virtual {v0}, Lcom/foobnix/tts/TTSControlsView;->initMp3()V

    .line 61
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/tts/TTSEngine;->mp:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_1

    .line 62
    iget-object v0, p0, Lcom/foobnix/tts/TTSControlsView$1;->this$0:Lcom/foobnix/tts/TTSControlsView;

    invoke-static {v0}, Lcom/foobnix/tts/TTSControlsView;->-$$Nest$fgetseekCurrent(Lcom/foobnix/tts/TTSControlsView;)Landroid/widget/TextView;

    move-result-object v0

    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/tts/TTSEngine;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v1

    int-to-long v1, v1

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/TxtUtils;->getMp3TimeString(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 63
    iget-object v0, p0, Lcom/foobnix/tts/TTSControlsView$1;->this$0:Lcom/foobnix/tts/TTSControlsView;

    invoke-static {v0}, Lcom/foobnix/tts/TTSControlsView;->-$$Nest$fgetseekMax(Lcom/foobnix/tts/TTSControlsView;)Landroid/widget/TextView;

    move-result-object v0

    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/tts/TTSEngine;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v1

    int-to-long v1, v1

    invoke-static {v1, v2}, Lcom/foobnix/android/utils/TxtUtils;->getMp3TimeString(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 65
    iget-object v0, p0, Lcom/foobnix/tts/TTSControlsView$1;->this$0:Lcom/foobnix/tts/TTSControlsView;

    invoke-static {v0}, Lcom/foobnix/tts/TTSControlsView;->-$$Nest$fgetseekMp3(Lcom/foobnix/tts/TTSControlsView;)Landroid/widget/SeekBar;

    move-result-object v0

    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/tts/TTSEngine;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setMax(I)V

    .line 66
    iget-object v0, p0, Lcom/foobnix/tts/TTSControlsView$1;->this$0:Lcom/foobnix/tts/TTSControlsView;

    invoke-static {v0}, Lcom/foobnix/tts/TTSControlsView;->-$$Nest$fgetseekMp3(Lcom/foobnix/tts/TTSControlsView;)Landroid/widget/SeekBar;

    move-result-object v0

    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object v1

    iget-object v1, v1, Lcom/foobnix/tts/TTSEngine;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 68
    iget-object v0, p0, Lcom/foobnix/tts/TTSControlsView$1;->this$0:Lcom/foobnix/tts/TTSControlsView;

    invoke-virtual {v0}, Lcom/foobnix/tts/TTSControlsView;->udateButtons()V

    goto :goto_0

    .line 72
    :cond_0
    iget-object v0, p0, Lcom/foobnix/tts/TTSControlsView$1;->this$0:Lcom/foobnix/tts/TTSControlsView;

    invoke-static {v0}, Lcom/foobnix/tts/TTSControlsView;->-$$Nest$fgetlayoutMp3(Lcom/foobnix/tts/TTSControlsView;)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 73
    iget-object v0, p0, Lcom/foobnix/tts/TTSControlsView$1;->this$0:Lcom/foobnix/tts/TTSControlsView;

    invoke-static {v0}, Lcom/foobnix/tts/TTSControlsView;->-$$Nest$fgettrackName(Lcom/foobnix/tts/TTSControlsView;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 76
    :cond_1
    :goto_0
    const-string v0, "TtsStatus-isPlaying"

    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object v1

    invoke-virtual {v1}, Lcom/foobnix/tts/TTSEngine;->isPlaying()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 77
    iget-object v0, p0, Lcom/foobnix/tts/TTSControlsView$1;->this$0:Lcom/foobnix/tts/TTSControlsView;

    invoke-static {v0}, Lcom/foobnix/tts/TTSControlsView;->-$$Nest$fgetttsPlayPause(Lcom/foobnix/tts/TTSControlsView;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object v1

    invoke-virtual {v1}, Lcom/foobnix/tts/TTSEngine;->isPlaying()Z

    move-result v1

    if-eqz v1, :cond_2

    sget v1, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_174_pause:I

    goto :goto_1

    :cond_2
    sget v1, Lcom/foobnix/pdf/info/R$drawable;->glyphicons_175_play:I

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    .line 79
    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    return-void
.end method
