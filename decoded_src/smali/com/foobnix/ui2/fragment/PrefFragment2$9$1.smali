.class Lcom/foobnix/ui2/fragment/PrefFragment2$9$1;
.super Ljava/lang/Object;
.source "PrefFragment2.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/foobnix/ui2/fragment/PrefFragment2$9;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$9;


# direct methods
.method constructor <init>(Lcom/foobnix/ui2/fragment/PrefFragment2$9;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 463
    iput-object p1, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$9$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$9;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 466
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v0

    iget-object v0, v0, Lcom/foobnix/model/AppState;->tabsOrder9:Ljava/lang/String;

    monitor-enter v0

    .line 467
    :try_start_0
    invoke-static {}, Lcom/foobnix/model/AppState;->get()Lcom/foobnix/model/AppState;

    move-result-object v1

    const-string v2, "0#1,1#1,2#1,3#1,4#1,5#0,6#0,7#0"

    iput-object v2, v1, Lcom/foobnix/model/AppState;->tabsOrder9:Ljava/lang/String;

    .line 468
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 469
    iget-object v0, p0, Lcom/foobnix/ui2/fragment/PrefFragment2$9$1;->this$1:Lcom/foobnix/ui2/fragment/PrefFragment2$9;

    iget-object v0, v0, Lcom/foobnix/ui2/fragment/PrefFragment2$9;->this$0:Lcom/foobnix/ui2/fragment/PrefFragment2;

    invoke-virtual {v0}, Lcom/foobnix/ui2/fragment/PrefFragment2;->onTheme()V

    return-void

    :catchall_0
    move-exception v1

    .line 468
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method
