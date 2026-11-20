.class Lcom/foobnix/tts/TTSControlsView$7;
.super Ljava/lang/Object;
.source "TTSControlsView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/tts/TTSControlsView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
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

    .line 221
    iput-object p1, p0, Lcom/foobnix/tts/TTSControlsView$7;->this$0:Lcom/foobnix/tts/TTSControlsView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 225
    invoke-static {}, Lcom/foobnix/tts/TTSTracks;->getPrevTrack()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 227
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/foobnix/pdf/info/model/BookCSS;->mp3BookPath(Ljava/lang/String;)V

    .line 228
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lcom/foobnix/tts/TTSEngine;->loadMP3(Ljava/lang/String;Z)V

    .line 229
    iget-object p1, p0, Lcom/foobnix/tts/TTSControlsView$7;->this$0:Lcom/foobnix/tts/TTSControlsView;

    invoke-virtual {p1}, Lcom/foobnix/tts/TTSControlsView;->udateButtons()V

    :cond_0
    return-void
.end method
