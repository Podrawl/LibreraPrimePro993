.class Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$45$1;
.super Ljava/lang/Object;
.source "DocumentWrapperUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$45;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$45;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$45;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1606
    iput-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$45$1;->this$1:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$45;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 1610
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$45$1;->this$1:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$45;

    iget-object v0, v0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$45;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->showHideHistory()V

    .line 1611
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$45$1;->this$1:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$45;

    iget-object v0, v0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$45;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->showPagesHelper()V

    .line 1612
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$45$1;->this$1:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$45;

    iget-object v0, v0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$45;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->updateUI()V

    return-void
.end method
