.class Lcom/foobnix/ui2/fragment/FavoritesFragment2$13$1;
.super Ljava/lang/Object;
.source "FavoritesFragment2.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/FavoritesFragment2$13;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/FavoritesFragment2$13;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/FavoritesFragment2$13;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 268
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2$13$1;->this$1:Lcom/foobnix/ui2/fragment/FavoritesFragment2$13;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 271
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/FavoritesFragment2$13$1;->this$1:Lcom/foobnix/ui2/fragment/FavoritesFragment2$13;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/FavoritesFragment2$13;->this$0:Lcom/foobnix/ui2/fragment/FavoritesFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/FavoritesFragment2;->resetFragment()V

    .line 272
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    new-instance v1, Lcom/foobnix/pdf/search/activity/msg/NotifyAllFragments;

    invoke-direct {v1}, Lcom/foobnix/pdf/search/activity/msg/NotifyAllFragments;-><init>()V

    .line 273
    invoke-virtual {v0, v1}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void
.end method
