.class Lcom/foobnix/pdf/info/view/DragingDialogs$19$5;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$19;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

.field final synthetic val$editText:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$19;Landroid/widget/EditText;)V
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

    .line 1850
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$5;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$5;->val$editText:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1852
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object p1

    invoke-virtual {p1}, Lcom/foobnix/tts/TTSEngine;->stop()V

    .line 1854
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$5;->val$editText:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 1855
    invoke-static {p1}, Lcom/foobnix/android/utils/TxtUtils;->replaceHTMLforTTS(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1856
    const-string v0, "ttsPAUSE"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 1858
    invoke-static {}, Lcom/foobnix/tts/TTSEngine;->get()Lcom/foobnix/tts/TTSEngine;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/foobnix/tts/TTSEngine;->speek(Ljava/lang/String;)V

    .line 1859
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$19$5;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$19;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$19;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->getActivity()Landroid/app/Activity;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method
