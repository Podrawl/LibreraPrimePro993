.class Lcom/foobnix/pdf/info/DialogSpeedRead$6$2;
.super Ljava/lang/Object;
.source "DialogSpeedRead.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/DialogSpeedRead$6;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/DialogSpeedRead$6;

.field final synthetic val$wordFinal:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/DialogSpeedRead$6;Ljava/lang/String;)V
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

    .line 224
    iput-object p1, p0, Lcom/foobnix/pdf/info/DialogSpeedRead$6$2;->this$0:Lcom/foobnix/pdf/info/DialogSpeedRead$6;

    iput-object p2, p0, Lcom/foobnix/pdf/info/DialogSpeedRead$6$2;->val$wordFinal:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 228
    iget-object v0, p0, Lcom/foobnix/pdf/info/DialogSpeedRead$6$2;->this$0:Lcom/foobnix/pdf/info/DialogSpeedRead$6;

    iget-object v0, v0, Lcom/foobnix/pdf/info/DialogSpeedRead$6;->val$textWord:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/foobnix/pdf/info/DialogSpeedRead$6$2;->val$wordFinal:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 229
    iget-object v0, p0, Lcom/foobnix/pdf/info/DialogSpeedRead$6$2;->val$wordFinal:Ljava/lang/String;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "RSPV-show text"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void
.end method
