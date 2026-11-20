.class Lcom/foobnix/zipmanager/SendReceiveActivity$1;
.super Lcom/foobnix/pdf/search/view/AsyncProgressTask;
.source "SendReceiveActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/zipmanager/SendReceiveActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/foobnix/pdf/search/view/AsyncProgressTask<",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/zipmanager/SendReceiveActivity;


# direct methods
.method constructor <init>(Lcom/foobnix/zipmanager/SendReceiveActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 44
    iput-object p1, p0, Lcom/foobnix/zipmanager/SendReceiveActivity$1;->this$0:Lcom/foobnix/zipmanager/SendReceiveActivity;

    invoke-direct {p0}, Lcom/foobnix/pdf/search/view/AsyncProgressTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 51
    :try_start_0
    iget-object p1, p0, Lcom/foobnix/zipmanager/SendReceiveActivity$1;->this$0:Lcom/foobnix/zipmanager/SendReceiveActivity;

    invoke-static {p1}, Lcom/foobnix/zipmanager/SendReceiveActivity;->-$$Nest$mupdateIntent(Lcom/foobnix/zipmanager/SendReceiveActivity;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const/4 v0, 0x0

    .line 53
    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p1, v0}, Lcom/foobnix/android/utils/LOG;->e(Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/foobnix/zipmanager/SendReceiveActivity$1;->this$0:Lcom/foobnix/zipmanager/SendReceiveActivity;

    return-object v0
.end method

.method protected onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 59
    invoke-super {p0, p1}, Lcom/foobnix/pdf/search/view/AsyncProgressTask;->onPostExecute(Ljava/lang/Object;)V

    .line 60
    iget-object p1, p0, Lcom/foobnix/zipmanager/SendReceiveActivity$1;->this$0:Lcom/foobnix/zipmanager/SendReceiveActivity;

    invoke-static {p1}, Lcom/foobnix/zipmanager/SendReceiveActivity;->-$$Nest$mstartShareIntent(Lcom/foobnix/zipmanager/SendReceiveActivity;)V

    return-void
.end method
