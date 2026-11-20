.class Lcom/foobnix/pdf/info/view/Dialogs$33;
.super Ljava/lang/Object;
.source "Dialogs.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/pdf/info/view/Dialogs;->getBCView(Landroid/app/Activity;Ljava/lang/Runnable;)Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$action:Ljava/lang/Runnable;

.field final synthetic val$handler:Landroid/os/Handler;


# direct methods
.method constructor <init>(Landroid/os/Handler;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 943
    iput-object p1, p0, Lcom/foobnix/pdf/info/view/Dialogs$33;->val$handler:Landroid/os/Handler;

    iput-object p2, p0, Lcom/foobnix/pdf/info/view/Dialogs$33;->val$action:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 947
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/Dialogs$33;->val$handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/Dialogs$33;->val$action:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 948
    iget-object v0, p0, Lcom/foobnix/pdf/info/view/Dialogs$33;->val$handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/foobnix/pdf/info/view/Dialogs$33;->val$action:Ljava/lang/Runnable;

    const-wide/16 v2, 0x64

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
