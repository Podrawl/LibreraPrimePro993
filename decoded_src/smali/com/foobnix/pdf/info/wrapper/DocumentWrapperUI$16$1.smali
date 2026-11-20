.class Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$16$1;
.super Ljava/lang/Object;
.source "DocumentWrapperUI.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$16;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$16;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$16;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 269
    iput-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$16$1;->this$1:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$16;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 273
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$16$1;->this$1:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$16;

    iget-object v0, v0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$16;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v0, v0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->onBC:Lcom/foobnix/pdf/info/view/UnderlineImageView;

    invoke-static {v0}, Lcom/foobnix/pdf/search/activity/ViewBinder;->updateBrightness(Lcom/foobnix/pdf/info/view/UnderlineImageView;)V

    .line 274
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$16$1;->this$1:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$16;

    iget-object v0, v0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI$16;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;

    iget-object v0, v0, Lcom/foobnix/pdf/info/wrapper/DocumentWrapperUI;->dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-virtual {v0}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->updateRendering()V

    return-void
.end method
