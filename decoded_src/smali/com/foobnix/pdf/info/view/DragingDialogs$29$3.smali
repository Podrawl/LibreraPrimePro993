.class Lcom/foobnix/pdf/info/view/DragingDialogs$29$3;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$29;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$29;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$29;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 2855
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29$3;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$29;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 2857
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29$3;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$29;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->val$controller:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-static {p1}, Lcom/foobnix/tts/TTSEngine;->fastTTSBookmakr(Lcom/foobnix/pdf/info/wrapper/DocumentController;)Lcom/foobnix/model/AppBookmark;

    .line 2858
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29$3;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$29;

    invoke-virtual {p1}, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->closeDialog()V

    .line 2859
    iget-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$29$3;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$29;

    iget-object p1, p1, Lcom/foobnix/pdf/info/view/DragingDialogs$29;->val$onRefeshUI:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method
