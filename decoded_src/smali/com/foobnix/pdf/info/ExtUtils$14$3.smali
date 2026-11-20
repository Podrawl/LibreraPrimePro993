.class Lcom/foobnix/pdf/info/ExtUtils$14$3;
.super Ljava/lang/Object;
.source "ExtUtils.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/ExtUtils$14;->onPostExecute(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/pdf/info/ExtUtils$14;

.field final synthetic val$result:Ljava/lang/Object;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/ExtUtils$14;Ljava/lang/Object;)V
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

    .line 1445
    iput-object p1, p0, Lcom/foobnix/pdf/info/ExtUtils$14$3;->this$0:Lcom/foobnix/pdf/info/ExtUtils$14;

    iput-object p2, p0, Lcom/foobnix/pdf/info/ExtUtils$14$3;->val$result:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1447
    iget-object v0, p0, Lcom/foobnix/pdf/info/ExtUtils$14$3;->this$0:Lcom/foobnix/pdf/info/ExtUtils$14;

    iget-object v0, v0, Lcom/foobnix/pdf/info/ExtUtils$14;->val$a:Landroid/app/Activity;

    instance-of v0, v0, Lorg/ebookdroid/ui/viewer/VerticalViewActivity;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1448
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    const/4 v2, 0x1

    iput v2, v0, Lcom/foobnix/model/AppSP;->readingMode:I

    .line 1449
    iget-object v0, p0, Lcom/foobnix/pdf/info/ExtUtils$14$3;->this$0:Lcom/foobnix/pdf/info/ExtUtils$14;

    iget-object v0, v0, Lcom/foobnix/pdf/info/ExtUtils$14;->val$a:Landroid/app/Activity;

    iget-object v2, p0, Lcom/foobnix/pdf/info/ExtUtils$14$3;->val$result:Ljava/lang/Object;

    check-cast v2, Ljava/io/File;

    invoke-static {v0, v2, v1}, Lcom/foobnix/pdf/info/ExtUtils;->showDocumentWithoutDialog(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)V

    return-void

    .line 1450
    :cond_0
    iget-object v0, p0, Lcom/foobnix/pdf/info/ExtUtils$14$3;->this$0:Lcom/foobnix/pdf/info/ExtUtils$14;

    iget-object v0, v0, Lcom/foobnix/pdf/info/ExtUtils$14;->val$a:Landroid/app/Activity;

    instance-of v0, v0, Lcom/foobnix/pdf/search/activity/HorizontalViewActivity;

    if-eqz v0, :cond_1

    .line 1451
    invoke-static {}, Lcom/foobnix/model/AppSP;->get()Lcom/foobnix/model/AppSP;

    move-result-object v0

    const/4 v2, 0x2

    iput v2, v0, Lcom/foobnix/model/AppSP;->readingMode:I

    .line 1452
    iget-object v0, p0, Lcom/foobnix/pdf/info/ExtUtils$14$3;->this$0:Lcom/foobnix/pdf/info/ExtUtils$14;

    iget-object v0, v0, Lcom/foobnix/pdf/info/ExtUtils$14;->val$a:Landroid/app/Activity;

    iget-object v2, p0, Lcom/foobnix/pdf/info/ExtUtils$14$3;->val$result:Ljava/lang/Object;

    check-cast v2, Ljava/io/File;

    invoke-static {v0, v2, v1}, Lcom/foobnix/pdf/info/ExtUtils;->showDocumentWithoutDialog(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)V

    return-void

    .line 1454
    :cond_1
    iget-object v0, p0, Lcom/foobnix/pdf/info/ExtUtils$14$3;->this$0:Lcom/foobnix/pdf/info/ExtUtils$14;

    iget-object v0, v0, Lcom/foobnix/pdf/info/ExtUtils$14;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lcom/foobnix/pdf/info/ExtUtils$14$3;->val$result:Ljava/lang/Object;

    check-cast v1, Ljava/io/File;

    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/ExtUtils;->showDocumentWithoutDialog2(Landroid/content/Context;Ljava/io/File;)Z

    return-void
.end method
