.class Lcom/foobnix/ui2/fragment/RecentFragment2$4$1;
.super Ljava/lang/Object;
.source "RecentFragment2.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/RecentFragment2$4;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/RecentFragment2$4;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/RecentFragment2$4;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 107
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/RecentFragment2$4$1;->this$1:Lcom/foobnix/ui2/fragment/RecentFragment2$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 111
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/RecentFragment2$4$1;->this$1:Lcom/foobnix/ui2/fragment/RecentFragment2$4;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/RecentFragment2$4;->this$0:Lcom/foobnix/ui2/fragment/RecentFragment2;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/RecentFragment2;->clearAllRecent:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void
.end method
