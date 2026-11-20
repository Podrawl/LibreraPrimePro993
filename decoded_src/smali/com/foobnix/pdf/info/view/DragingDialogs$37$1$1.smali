.class Lcom/foobnix/pdf/info/view/DragingDialogs$37$1$1;
.super Ljava/lang/Object;
.source "DragingDialogs.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingDialogs$37$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$37$1;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingDialogs$37$1;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 3827
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$1$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$37$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 3829
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$1$1;->this$1:Lcom/foobnix/pdf/info/view/DragingDialogs$37$1;

    iget-object v0, v0, Lcom/foobnix/pdf/info/view/DragingDialogs$37$1;->this$0:Lcom/foobnix/pdf/info/view/DragingDialogs$37;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/view/DragingDialogs$37;->closeDialog()V

    return-void
.end method
