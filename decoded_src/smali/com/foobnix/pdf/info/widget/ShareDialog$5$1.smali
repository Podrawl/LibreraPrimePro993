.class Lcom/foobnix/pdf/info/widget/ShareDialog$5$1;
.super Ljava/lang/Object;
.source "ShareDialog.java"

# interfaces
.implements Lcom/foobnix/StringResponse;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/ShareDialog$5;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/widget/ShareDialog$5;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/widget/ShareDialog$5;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 365
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5$1;->this$0:Lcom/foobnix/pdf/info/widget/ShareDialog$5;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResultRecive(Ljava/lang/String;)Z
    .locals 2

    .line 367
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5$1;->this$0:Lcom/foobnix/pdf/info/widget/ShareDialog$5;

    iget-object v0, v0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$a:Landroid/app/Activity;

    instance-of v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5$1;->this$0:Lcom/foobnix/pdf/info/widget/ShareDialog$5;

    iget-object v0, v0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$a:Landroid/app/Activity;

    instance-of v0, v0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;

    if-eqz v0, :cond_1

    :cond_0
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5$1;->this$0:Lcom/foobnix/pdf/info/widget/ShareDialog$5;

    iget-object v0, v0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    if-eqz v0, :cond_1

    .line 368
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5$1;->this$0:Lcom/foobnix/pdf/info/widget/ShareDialog$5;

    iget-object v0, v0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$dc:Lcom/foobnix/pdf/info/wrapper/DocumentController;

    new-instance v1, Lcom/foobnix/pdf/info/widget/ShareDialog$5$1$1;

    invoke-direct {v1, p0, p1}, Lcom/foobnix/pdf/info/widget/ShareDialog$5$1$1;-><init>(Lcom/foobnix/pdf/info/widget/ShareDialog$5$1;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/wrapper/DocumentController;->onCloseActivityFinal(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 376
    :cond_1
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5$1;->this$0:Lcom/foobnix/pdf/info/widget/ShareDialog$5;

    iget-object v0, v0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$a:Landroid/app/Activity;

    new-instance v1, Lcom/foobnix/dao2/FileMeta;

    invoke-direct {v1, p1}, Lcom/foobnix/dao2/FileMeta;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/ExtUtils;->openFile(Landroid/app/Activity;Lcom/foobnix/dao2/FileMeta;)V

    :goto_0
    const/4 p1, 0x0

    return p1
.end method
