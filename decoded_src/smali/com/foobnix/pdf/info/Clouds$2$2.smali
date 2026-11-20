.class Lcom/foobnix/pdf/info/Clouds$2$2;
.super Ljava/lang/Object;
.source "Clouds.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/Clouds$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/pdf/info/Clouds$2;


# direct methods
.method constructor <init>(Lcom/foobnix/pdf/info/Clouds$2;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 541
    iput-object p1, p0, Lcom/foobnix/pdf/info/Clouds$2$2;->this$1:Lcom/foobnix/pdf/info/Clouds$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 545
    iget-object v0, p0, Lcom/foobnix/pdf/info/Clouds$2$2;->this$1:Lcom/foobnix/pdf/info/Clouds$2;

    iget-object v0, v0, Lcom/foobnix/pdf/info/Clouds$2;->val$a:Landroid/app/Activity;

    sget v1, Lcom/foobnix/pdf/info/R$string;->msg_unexpected_error:I

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method
