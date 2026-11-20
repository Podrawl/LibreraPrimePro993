.class Lcom/foobnix/pdf/info/view/DragingPopup$6;
.super Ljava/lang/Object;
.source "DragingPopup.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/DragingPopup;->show(Ljava/lang/String;ZZ)Lcom/foobnix/pdf/info/view/DragingPopup;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/view/DragingPopup;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/view/DragingPopup;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 304
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/DragingPopup$6;->this$0:Lcom/foobnix/pdf/info/view/DragingPopup;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 308
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/DragingPopup$6;->this$0:Lcom/foobnix/pdf/info/view/DragingPopup;

    invoke-static {v0}, Lcom/foobnix/pdf/info/view/DragingPopup;->-$$Nest$msaveLayout(Lcom/foobnix/pdf/info/view/DragingPopup;)V

    return-void
.end method
