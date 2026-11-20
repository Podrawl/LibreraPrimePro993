.class Lcom/foobnix/ui2/fragment/UIFragment$3;
.super Ljava/lang/Object;
.source "UIFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/UIFragment;->populate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/ui2/fragment/UIFragment;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/UIFragment;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 278
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/UIFragment$3;->this$0:Lcom/foobnix/ui2/fragment/UIFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 281
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/UIFragment$3;->this$0:Lcom/foobnix/ui2/fragment/UIFragment;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/UIFragment;->MyProgressBar:Lcom/foobnix/pdf/info/view/MyProgressBar;

    if-eqz v0, :cond_0

    .line 282
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/UIFragment$3;->this$0:Lcom/foobnix/ui2/fragment/UIFragment;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/UIFragment;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/foobnix/ui2/fragment/UIFragment$3$1;

    invoke-direct {v1, p0}, Lcom/foobnix/ui2/fragment/UIFragment$3$1;-><init>(Lcom/foobnix/ui2/fragment/UIFragment$3;)V

    const-wide/16 v2, 0x64

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method
