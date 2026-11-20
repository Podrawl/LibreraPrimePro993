.class Lcom/foobnix/pdf/info/DialogSpeedRead$6$1;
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

.field final synthetic val$currentPage1:I


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/DialogSpeedRead$6;I)V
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

    .line 153
    iput-object p1, p0, Lcom/foobnix/pdf/info/DialogSpeedRead$6$1;->this$0:Lcom/foobnix/pdf/info/DialogSpeedRead$6;

    iput p2, p0, Lcom/foobnix/pdf/info/DialogSpeedRead$6$1;->val$currentPage1:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 157
    sget-object v0, Lcom/foobnix/sys/TempHolder;->isActiveSpeedRead:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 158
    iget-object v0, p0, Lcom/foobnix/pdf/info/DialogSpeedRead$6$1;->this$0:Lcom/foobnix/pdf/info/DialogSpeedRead$6;

    iget-object v0, v0, Lcom/foobnix/pdf/info/DialogSpeedRead$6;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iget v1, p0, Lcom/foobnix/pdf/info/DialogSpeedRead$6$1;->val$currentPage1:I

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->onGoToPage(I)V

    :cond_0
    return-void
.end method
