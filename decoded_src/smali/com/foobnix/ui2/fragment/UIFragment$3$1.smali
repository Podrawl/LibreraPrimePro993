.class Lcom/foobnix/ui2/fragment/UIFragment$3$1;
.super Ljava/lang/Object;
.source "UIFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/UIFragment$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/UIFragment$3;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/UIFragment$3;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 282
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/UIFragment$3$1;->this$1:Lcom/foobnix/ui2/fragment/UIFragment$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 286
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/UIFragment$3$1;->this$1:Lcom/foobnix/ui2/fragment/UIFragment$3;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/UIFragment$3;->this$0:Lcom/foobnix/ui2/fragment/UIFragment;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/UIFragment;->MyProgressBar:Lcom/foobnix/pdf/info/view/MyProgressBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/foobnix/pdf/info/view/MyProgressBar;->setVisibility(I)V

    return-void
.end method
