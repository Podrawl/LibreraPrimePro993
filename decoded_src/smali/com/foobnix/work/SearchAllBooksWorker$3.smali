.class Lcom/foobnix/work/SearchAllBooksWorker$3;
.super Ljava/lang/Object;
.source "SearchAllBooksWorker.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/foobnix/work/SearchAllBooksWorker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/foobnix/work/SearchAllBooksWorker;


# direct methods
.method constructor <init>(Lcom/foobnix/work/SearchAllBooksWorker;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 281
    iput-object p1, p0, Lcom/foobnix/work/SearchAllBooksWorker$3;->this$0:Lcom/foobnix/work/SearchAllBooksWorker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    const/4 v0, 0x0

    .line 285
    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "timer2"

    invoke-static {v1, v0}, Lcom/foobnix/android/utils/LOG;->d(Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 286
    iget-object v0, p0, Lcom/foobnix/work/SearchAllBooksWorker$3;->this$0:Lcom/foobnix/work/SearchAllBooksWorker;

    invoke-virtual {v0}, Lcom/foobnix/work/SearchAllBooksWorker;->sendBuildingLibrary()V

    .line 287
    iget-object v0, p0, Lcom/foobnix/work/SearchAllBooksWorker$3;->this$0:Lcom/foobnix/work/SearchAllBooksWorker;

    iget-object v0, v0, Lcom/foobnix/work/SearchAllBooksWorker;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/foobnix/work/SearchAllBooksWorker$3;->this$0:Lcom/foobnix/work/SearchAllBooksWorker;

    iget-object v1, v1, Lcom/foobnix/work/SearchAllBooksWorker;->refreshTimer:Ljava/lang/Runnable;

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
