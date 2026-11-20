.class Lcom/foobnix/pdf/info/wrapper/DocumentController$4;
.super Ljava/lang/Object;
.source "DocumentController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/wrapper/DocumentController;->restartActivity()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/wrapper/DocumentController;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/wrapper/DocumentController;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 732
    iput-object p1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController$4;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 736
    invoke-static {}, Lcom/foobnix/sys/ImageExtractor;->clearCodeDocument()V

    .line 737
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController$4;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iget-object v0, v0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    .line 738
    iget-object v0, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController$4;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iget-object v0, v0, Lcom/foobnix/pdf/info/wrapper/DocumentController;->activity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/foobnix/pdf/info/wrapper/DocumentController$4;->this$0:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    iget-object v1, v1, Lcom/foobnix/pdf/info/wrapper/DocumentController;->activity:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
