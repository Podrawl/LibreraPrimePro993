.class Lcom/foobnix/pdf/info/view/DragingDialogs$12$15;
.super Lcom/foobnix/pdf/info/view/SmallTextWatcher;
.source "DragingDialogs.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$12;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$12;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1094
    invoke-direct {p0}, Lcom/foobnix/pdf/info/view/SmallTextWatcher;-><init>()V

    return-void
.end method


# virtual methods
.method public onTextChanged(Ljava/lang/String;)V
    .locals 1

    .line 1096
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iput-object p1, v0, Lcom/foobnix/model/AppState;->ttsSentecesDivs:Ljava/lang/String;

    .line 1097
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object p1

    invoke-virtual {p1}, Lcom/foobnix/tts/TTSEngine;->stop()V

    return-void
.end method
