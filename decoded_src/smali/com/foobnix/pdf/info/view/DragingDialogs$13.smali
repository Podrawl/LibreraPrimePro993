.class Lcom/foobnix/pdf/info/view/DragingDialogs$13;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs;->dialogTextToSpeech(Landroid/widget/FrameLayout;Lcom/foobnix/pdf/info/wrapper/DocumentController;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1371
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$13;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 1373
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$13;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->stopTimer()V

    return-void
.end method
