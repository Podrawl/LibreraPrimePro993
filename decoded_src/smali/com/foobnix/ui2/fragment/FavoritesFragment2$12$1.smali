.class Lcom/foobnix/ui2/fragment/FavoritesFragment2$12$1;
.super Ljava/lang/Object;
.source "FavoritesFragment2.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/FavoritesFragment2$12;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/FavoritesFragment2$12;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/FavoritesFragment2$12;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 253
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2$12$1;->this$1:Lcom/foobnix/ui2/fragment/FavoritesFragment2$12;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 256
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2$12$1;->this$1:Lcom/foobnix/ui2/fragment/FavoritesFragment2$12;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/FavoritesFragment2$12;->this$0:Lcom/foobnix/ui2/fragment/FavoritesFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->resetFragment()V

    .line 257
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/search/activity/msg/NotifyAllFragments;

    invoke-direct {v1}, Lcom/foobnix/pdf/search/activity/msg/NotifyAllFragments;-><init>()V

    .line 258
    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void
.end method
