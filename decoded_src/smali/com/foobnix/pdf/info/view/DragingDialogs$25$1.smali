.class Lcom/foobnix/pdf/info/view/DragingDialogs$25$1;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$25;->getContentView(Landroid/view/LayoutInflater;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$25;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$25;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 2728
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$25$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$25;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 2730
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$25$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$25;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$25;->closeDialog()V

    return-void
.end method
