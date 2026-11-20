.class Lcom/foobnix/pdf/info/widget/ShareDialog$5$1$1;
.super Ljava/lang/Object;
.source "ShareDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/widget/ShareDialog$5$1;->onResultRecive(Ljava/lang/String;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/widget/ShareDialog$5$1;

.field final synthetic val$string:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/widget/ShareDialog$5$1;Ljava/lang/String;)V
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

    .line 368
    iput-object p1, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5$1$1;->this$1:Lcom/foobnix/pdf/info/widget/ShareDialog$5$1;

    iput-object p2, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5$1$1;->val$string:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 371
    iget-object v0, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5$1$1;->this$1:Lcom/foobnix/pdf/info/widget/ShareDialog$5$1;

    iget-object v0, v0, Lcom/foobnix/pdf/info/widget/ShareDialog$5$1;->this$0:Lcom/foobnix/pdf/info/widget/ShareDialog$5;

    iget-object v0, v0, Lcom/foobnix/pdf/info/widget/ShareDialog$5;->val$a:Landroid/app/Activity;

    new-instance v1, Lcom/foobnix/dao2/FileMeta;

    iget-object v2, p0, Lcom/foobnix/pdf/info/widget/ShareDialog$5$1$1;->val$string:Ljava/lang/String;

    invoke-direct {v1, v2}, Lcom/foobnix/dao2/FileMeta;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcom/foobnix/pdf/info/ExtUtils;->openFile(Landroid/app/Activity;Lcom/foobnix/dao2/FileMeta;)V

    return-void
.end method
