.class Lcom/foobnix/tts/TTSControlsView$9$1;
.super Ljava/lang/Object;
.source "TTSControlsView.java"

# interfaces
.implements Landroid/view/MenuItem$OnMenuItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/tts/TTSControlsView$9;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/tts/TTSControlsView$9;

.field final synthetic val$file:Ljava/io/File;


# direct methods
.method constructor <init>(Lcom/foobnix/tts/TTSControlsView$9;Ljava/io/File;)V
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

    .line 263
    iput-object p1, p0, Lcom/foobnix/tts/TTSControlsView$9$1;->this$1:Lcom/foobnix/tts/TTSControlsView$9;

    iput-object p2, p0, Lcom/foobnix/tts/TTSControlsView$9$1;->val$file:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onMenuItemClick(Landroid/view/MenuItem;)Z
    .locals 2

    .line 267
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object p1

    invoke-virtual {p1}, Lcom/foobnix/tts/TTSEngine;->stop()V

    .line 268
    invoke-static {}, Lcom/foobnix/pdf/info/model/BookCSS;->get()Lcom/foobnix/pdf/info/model/BookCSS;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/tts/TTSControlsView$9$1;->val$file:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/foobnix/pdf/info/model/BookCSS;->mp3BookPath(Ljava/lang/String;)V

    .line 269
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object p1

    iget-object v0, p0, Lcom/foobnix/tts/TTSControlsView$9$1;->val$file:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lcom/foobnix/tts/TTSEngine;->loadMP3(Ljava/lang/String;Z)V

    .line 270
    iget-object p1, p0, Lcom/foobnix/tts/TTSControlsView$9$1;->this$1:Lcom/foobnix/tts/TTSControlsView$9;

    iget-object p1, p1, Lcom/foobnix/tts/TTSControlsView$9;->this$0:Lcom/foobnix/tts/TTSControlsView;

    invoke-virtual {p1}, Lcom/foobnix/tts/TTSControlsView;->udateButtons()V

    const/4 p1, 0x0

    return p1
.end method
